#include "mem_engine/gglwb_mem_driver.hpp"
#include "gglwb_mem_uapi.h"

#include <algorithm>
#include <cerrno>
#include <cstring>
#include <fcntl.h>
#include <sys/ioctl.h>
#include <unistd.h>

namespace gglwbmem {
namespace {

constexpr size_t CHUNK_SIZE = 256U * 1024U;

int openDriver() noexcept {
    return ::open(GGLWB_MEM_DEVICE_PATH, O_RDWR | O_CLOEXEC);
}

long transfer(int fd, unsigned long command, int pid, uint64_t address, uint64_t buffer, uint32_t size) noexcept {
    if (fd < 0 || pid <= 0 || size == 0 || size > GGLWB_MEM_MAX_IO) return -EINVAL;
    gglwb_mem_io req{};
    req.address = address;
    req.buffer = buffer;
    req.pid = static_cast<__u32>(pid);
    req.size = size;
    const long rc = ::ioctl(fd, command, &req);
    return rc < 0 ? -errno : rc;
}

size_t typeSize(uint8_t type) noexcept {
    switch (type) {
        case 1: case 2: return 1;
        case 3: case 4: return 2;
        case 5: case 6: case 9: return 4;
        case 7: case 8: case 10: return 8;
        default: return 0;
    }
}

uint64_t rawValue(const uint8_t* raw, size_t size) noexcept {
    uint64_t value = 0;
    std::memcpy(&value, raw, size);
    return value;
}

int64_t signedValue(uint64_t raw, size_t size) noexcept {
    switch (size) {
        case 1: return static_cast<int8_t>(raw);
        case 2: return static_cast<int16_t>(raw);
        case 4: return static_cast<int32_t>(raw);
        default: return static_cast<int64_t>(raw);
    }
}

bool matches(const uint8_t* raw, uint8_t type, uint8_t op, uint64_t value,
             int64_t min_v, int64_t max_v) noexcept {
    const size_t size = typeSize(type);
    const uint64_t current = rawValue(raw, size);
    if (op == 1 || op == 4) {
        const uint64_t mask = size == 8 ? ~0ULL : ((1ULL << (size * 8U)) - 1ULL);
        const bool equal = (current & mask) == (value & mask);
        return op == 1 ? equal : !equal;
    }
    if (op != 2 && op != 5) return false;

    bool inside = false;
    if ((type & 1U) && type <= 7) {
        const int64_t v = signedValue(current, size);
        inside = v >= min_v && v <= max_v;
    } else if (type >= 2 && type <= 8 && !(type & 1U)) {
        const uint64_t lo = static_cast<uint64_t>(min_v);
        const uint64_t hi = static_cast<uint64_t>(max_v);
        inside = current >= lo && current <= hi;
    } else {
        return false;
    }
    return op == 2 ? inside : !inside;
}

} // namespace

ProbeResult probe() noexcept {
    ProbeResult result;
    const int fd = openDriver();
    if (fd < 0) {
        const int error = errno;
        // 驱动未安装与目标进程退出必须使用不同错误码，Kotlin 的 -2 专用于 ESRCH。
        result.err = (error == ENOENT || error == ENODEV) ? -ENOTSUP : -error;
        return result;
    }
    gglwb_mem_info info{};
    if (::ioctl(fd, GGLWB_MEM_IOC_GET_INFO, &info) < 0) {
        result.err = -errno;
    } else if (info.struct_size < sizeof(info) || info.version_major == 0) {
        result.err = -EPROTO;
    } else {
        result.ok = true;
        result.major = info.version_major;
        result.minor = info.version_minor;
        result.patch = info.version_patch;
        result.features = info.features;
        result.lockless = 1;
        result.page_size = info.page_size;
        result.err = 0;
    }
    ::close(fd);
    return result;
}

long readMemory(int pid, uint64_t address, void* out, uint32_t size) noexcept {
    const int fd = openDriver();
    if (fd < 0) return -errno;
    const long rc = transfer(fd, GGLWB_MEM_IOC_READ, pid, address,
                             reinterpret_cast<uint64_t>(out), size);
    ::close(fd);
    return rc;
}

long writeMemory(int pid, uint64_t address, const void* data, uint32_t size) noexcept {
    const int fd = openDriver();
    if (fd < 0) return -errno;
    const long rc = transfer(fd, GGLWB_MEM_IOC_WRITE, pid, address,
                             reinterpret_cast<uint64_t>(data), size);
    ::close(fd);
    return rc;
}

ScanResult scan(int32_t pid,
                uint8_t type,
                uint8_t op,
                uint8_t align,
                uint64_t value,
                int64_t min_v,
                int64_t max_v,
                const std::vector<ScanRange>& ranges,
                uint32_t max_matches) {
    ScanResult result;
    const size_t valueSize = typeSize(type);
    if (pid <= 0 || valueSize == 0 || ranges.empty() || ranges.size() > MAX_SCAN_RANGES) {
        result.err = -EINVAL;
        return result;
    }
    if (max_matches == 0 || max_matches > MAX_SCAN_MATCHES) {
        max_matches = max_matches == 0 ? 4096U : MAX_SCAN_MATCHES;
    }
    const int fd = openDriver();
    if (fd < 0) {
        result.err = -errno;
        return result;
    }

    const size_t step = align ? std::max<size_t>(align, 1) : 1;
    std::vector<uint8_t> buffer(CHUNK_SIZE + valueSize - 1);
    int firstError = 0;
    bool anyRead = false;
    for (const auto& range : ranges) {
        if (range.size == 0 || range.start_va > UINT64_MAX - range.size) continue;
        uint64_t offset = 0;
        while (offset < range.size) {
            const size_t logical = static_cast<size_t>(std::min<uint64_t>(CHUNK_SIZE, range.size - offset));
            const size_t requested = static_cast<size_t>(std::min<uint64_t>(
                logical + valueSize - 1, range.size - offset));
            const uint64_t address = range.start_va + offset;
            const long got = transfer(fd, GGLWB_MEM_IOC_READ, pid, address,
                                      reinterpret_cast<uint64_t>(buffer.data()),
                                      static_cast<uint32_t>(requested));
            if (got > 0) {
                anyRead = true;
                const size_t available = static_cast<size_t>(got);
                if (available >= valueSize) {
                    const size_t scanBytes = std::min(logical, available - valueSize + 1);
                    for (size_t pos = 0; pos < scanBytes; pos += step) {
                        const uint8_t* raw = buffer.data() + pos;
                        if (!matches(raw, type, op, value, min_v, max_v)) continue;
                        ++result.total;
                        if (result.matches.size() < max_matches) {
                            result.matches.push_back(ScanValMatch{address + pos, rawValue(raw, valueSize)});
                        }
                    }
                }
            } else if (firstError == 0) {
                firstError = static_cast<int>(got < 0 ? got : -EFAULT);
            }
            offset += logical;
        }
    }
    ::close(fd);
    result.err = (!anyRead && firstError != 0) ? firstError : 0;
    return result;
}

} // namespace gglwbmem
