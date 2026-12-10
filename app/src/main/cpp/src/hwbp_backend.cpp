#include "mem_engine/hwbp_backend.hpp"

#include <linux/perf_event.h>

#include <sys/ioctl.h>
#include <sys/mman.h>
#include <sys/syscall.h>
#include <unistd.h>

#include <cerrno>
#include <cstdio>
#include <cstring>
#include <mutex>
#include <vector>

// 部分 NDK sysroot 缺少 linux/hw_breakpoint.h，这里自带常量
#ifndef HW_BREAKPOINT_R
#define HW_BREAKPOINT_R 1
#endif
#ifndef HW_BREAKPOINT_W
#define HW_BREAKPOINT_W 2
#endif
#ifndef HW_BREAKPOINT_RW
#define HW_BREAKPOINT_RW 3
#endif
#ifndef HW_BREAKPOINT_X
#define HW_BREAKPOINT_X 4
#endif
#ifndef HW_BREAKPOINT_LEN_1
#define HW_BREAKPOINT_LEN_1 1
#endif
#ifndef HW_BREAKPOINT_LEN_2
#define HW_BREAKPOINT_LEN_2 2
#endif
#ifndef HW_BREAKPOINT_LEN_4
#define HW_BREAKPOINT_LEN_4 4
#endif
#ifndef HW_BREAKPOINT_LEN_8
#define HW_BREAKPOINT_LEN_8 8
#endif

namespace mem_engine {
namespace hwbp {
namespace {

constexpr size_t kDataPages = 8;   // 环形缓冲数据页数（32 KiB）
constexpr size_t kMaxRegs = 33;    // arm64: X0~X30 + SP + PC

struct Handle {
    int id = 0;
    int fd = -1;
    perf_event_mmap_page* meta = nullptr;
    void* map = nullptr;
    size_t mapSize = 0;
    int pid = 0;
    uint64_t addr = 0;
    int type = 0;
    int len = 0;
    uint64_t lost = 0;
};

std::mutex g_mutex;
std::vector<Handle> g_handles;
int g_nextId = 1;

bool readExact(const char* src, size_t srcSize, size_t& pos, void* dst, size_t n) {
    if (pos + n > srcSize) {
        return false;
    }
    std::memcpy(dst, src + pos, n);
    pos += n;
    return true;
}

void drainHandle(Handle& h, std::vector<HitRecord>& out) {
    if (!h.meta) {
        return;
    }
    perf_event_mmap_page* meta = h.meta;
    const uint64_t head = meta->data_head;
    __sync_synchronize();
    uint64_t tail = meta->data_tail;
    if (head <= tail) {
        return;
    }

    const size_t dataSize = meta->data_size;
    if (dataSize == 0) {
        return;
    }
    char* data = reinterpret_cast<char*>(meta) + meta->data_offset;

    const size_t avail = static_cast<size_t>(head - tail);
    std::vector<char> buf(avail);
    const size_t offset = static_cast<size_t>(tail % dataSize);
    const size_t first = std::min(avail, dataSize - offset);
    std::memcpy(buf.data(), data + offset, first);
    if (avail > first) {
        std::memcpy(buf.data() + first, data, avail - first);
    }

    size_t pos = 0;
    while (pos + sizeof(perf_event_header) <= buf.size()) {
        perf_event_header hdr{};
        std::memcpy(&hdr, buf.data() + pos, sizeof(hdr));
        if (hdr.size < sizeof(hdr) || pos + hdr.size > buf.size()) {
            break;
        }
        const char* body = buf.data() + pos + sizeof(hdr);
        const size_t bodySize = hdr.size - sizeof(hdr);

        if (hdr.type == PERF_RECORD_SAMPLE) {
            size_t p = 0;
            uint32_t pid = 0;
            uint32_t tid = 0;
            uint64_t timeNs = 0;
            uint64_t ip = 0;
            HitRecord rec;
            rec.id = h.id;

            if (readExact(body, bodySize, p, &pid, sizeof(pid)) &&
                readExact(body, bodySize, p, &tid, sizeof(tid)) &&
                readExact(body, bodySize, p, &timeNs, sizeof(timeNs)) &&
                readExact(body, bodySize, p, &ip, sizeof(ip))) {
                rec.tid = static_cast<int>(tid);
                rec.timeNs = timeNs;
                rec.ip = ip;

#if defined(__aarch64__)
                uint64_t abi = 0;
                if (readExact(body, bodySize, p, &abi, sizeof(abi)) &&
                    abi == PERF_SAMPLE_REGS_ABI_64) {
                    rec.regCount = static_cast<int>(kMaxRegs);
                    rec.hasRegs = true;
                    for (size_t i = 0; i < kMaxRegs; ++i) {
                        if (!readExact(body, bodySize, p, &rec.regs[i], sizeof(uint64_t))) {
                            rec.hasRegs = false;
                            break;
                        }
                    }
                    if (rec.hasRegs) {
                        rec.sp = rec.regs[31];  // PERF_REG_ARM64_SP
                        if (rec.ip == 0) {
                            rec.ip = rec.regs[32];  // PERF_REG_ARM64_PC
                        }
                    }
                }
#endif
                out.push_back(rec);
            }
        } else if (hdr.type == PERF_RECORD_LOST) {
            size_t p = 0;
            uint64_t id = 0;
            uint64_t lost = 0;
            if (readExact(body, bodySize, p, &id, sizeof(id)) &&
                readExact(body, bodySize, p, &lost, sizeof(lost))) {
                h.lost += lost;
            }
        }
        pos += hdr.size;
    }

    meta->data_tail = head;
    __sync_synchronize();
}

} // namespace

int add(int pid, uint64_t addr, Type type, int len) {
    if (pid <= 0 || addr == 0) {
        return -1;
    }

    int bpType = static_cast<int>(type);
    int bpLen = len;
    if (bpType == HW_BREAKPOINT_X) {
        // 执行断点长度固定按指令对齐
        bpLen = HW_BREAKPOINT_LEN_4;
    } else if (bpLen != 1 && bpLen != 2 && bpLen != 4 && bpLen != 8) {
        bpLen = 4;
    }

    perf_event_attr attr{};
    attr.type = PERF_TYPE_BREAKPOINT;
    attr.size = sizeof(attr);
    attr.bp_type = static_cast<uint32_t>(bpType);
    attr.bp_addr = addr;
    attr.bp_len = static_cast<uint64_t>(bpLen);
    attr.sample_period = 1;
    attr.sample_type = PERF_SAMPLE_TID | PERF_SAMPLE_TIME | PERF_SAMPLE_IP;
#if defined(__aarch64__)
    attr.sample_type |= PERF_SAMPLE_REGS_USER;
    attr.sample_regs_user = (1ULL << kMaxRegs) - 1ULL;
#endif
    attr.disabled = 0;
    attr.exclude_kernel = 0;
    attr.exclude_hv = 1;
    attr.wakeup_events = 1;

    const int fd = static_cast<int>(syscall(
        __NR_perf_event_open, &attr, static_cast<pid_t>(pid), -1, -1,
        PERF_FLAG_FD_CLOEXEC));
    if (fd < 0) {
        return -1;
    }

    const long pageSize = sysconf(_SC_PAGESIZE);
    const size_t mapSize = static_cast<size_t>(pageSize) * (1 + kDataPages);
    void* map = mmap(nullptr, mapSize, PROT_READ | PROT_WRITE, MAP_SHARED, fd, 0);
    if (map == MAP_FAILED) {
        close(fd);
        return -1;
    }

    ioctl(fd, PERF_EVENT_IOC_RESET, 0);
    ioctl(fd, PERF_EVENT_IOC_ENABLE, 0);

    std::lock_guard<std::mutex> lk(g_mutex);
    Handle h;
    h.id = g_nextId++;
    h.fd = fd;
    h.map = map;
    h.mapSize = mapSize;
    h.meta = reinterpret_cast<perf_event_mmap_page*>(map);
    h.pid = pid;
    h.addr = addr;
    h.type = bpType;
    h.len = bpLen;
    g_handles.push_back(h);
    return h.id;
}

bool remove(int id) {
    std::lock_guard<std::mutex> lk(g_mutex);
    for (auto it = g_handles.begin(); it != g_handles.end(); ++it) {
        if (it->id != id) {
            continue;
        }
        ioctl(it->fd, PERF_EVENT_IOC_DISABLE, 0);
        if (it->map && it->map != MAP_FAILED) {
            munmap(it->map, it->mapSize);
        }
        if (it->fd >= 0) {
            close(it->fd);
        }
        g_handles.erase(it);
        return true;
    }
    return false;
}

void removeAll() {
    std::lock_guard<std::mutex> lk(g_mutex);
    for (auto& h : g_handles) {
        ioctl(h.fd, PERF_EVENT_IOC_DISABLE, 0);
        if (h.map && h.map != MAP_FAILED) {
            munmap(h.map, h.mapSize);
        }
        if (h.fd >= 0) {
            close(h.fd);
        }
    }
    g_handles.clear();
}

std::vector<std::string> list() {
    std::lock_guard<std::mutex> lk(g_mutex);
    std::vector<std::string> out;
    out.reserve(g_handles.size());
    char line[128];
    for (const auto& h : g_handles) {
        std::snprintf(
            line, sizeof(line), "%d %d %llx %d %d %llu",
            h.id, h.pid,
            static_cast<unsigned long long>(h.addr),
            h.type, h.len,
            static_cast<unsigned long long>(h.lost));
        out.emplace_back(line);
    }
    return out;
}

std::vector<HitRecord> poll() {
    std::lock_guard<std::mutex> lk(g_mutex);
    std::vector<HitRecord> out;
    for (auto& h : g_handles) {
        drainHandle(h, out);
    }
    return out;
}

bool available() {
    // 只要能对本进程成功开一个执行断点，就说明内核支持
    perf_event_attr attr{};
    attr.type = PERF_TYPE_BREAKPOINT;
    attr.size = sizeof(attr);
    attr.bp_type = HW_BREAKPOINT_X;
    attr.bp_addr = reinterpret_cast<uint64_t>(&available);
    attr.bp_len = HW_BREAKPOINT_LEN_4;
    attr.sample_period = 1;
    attr.sample_type = PERF_SAMPLE_IP;
    attr.disabled = 1;
    const int fd = static_cast<int>(syscall(
        __NR_perf_event_open, &attr, 0, -1, -1, PERF_FLAG_FD_CLOEXEC));
    if (fd < 0) {
        return false;
    }
    close(fd);
    return true;
}

} // namespace hwbp
} // namespace mem_engine
