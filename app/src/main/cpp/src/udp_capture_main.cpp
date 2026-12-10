// UDP 抓包辅助程序（需要 root）：AF_PACKET / SOCK_RAW / ETH_P_ALL 原始套接字。
//
// 仅把 UDP 报文按固定格式输出到 stdout，供 Kotlin 端逐行读取：
//   <unix_ms> <frame_len> <整帧十六进制小写>
// 帧长超过 1600 字节时截断，单行输出并立即 fflush。错误只写 stderr。

#include <arpa/inet.h>
#include <cerrno>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <ctime>
#include <linux/if_ether.h>
#include <linux/if_packet.h>
#include <net/ethernet.h>
#include <net/if.h>
#include <poll.h>
#include <signal.h>
#include <string>
#include <sys/socket.h>
#include <unistd.h>

namespace {

constexpr size_t kMaxFrame = 65536;
constexpr size_t kMaxLineBytes = 1600;

volatile sig_atomic_t g_stop = 0;

void on_signal(int) { g_stop = 1; }

void install_signals() {
    struct sigaction sa;
    std::memset(&sa, 0, sizeof(sa));
    sa.sa_handler = on_signal;
    sigemptyset(&sa.sa_mask);
    // 不使用 SA_RESTART：让阻塞中的系统调用被信号打断，便于快速退出。
    sa.sa_flags = 0;
    sigaction(SIGINT, &sa, nullptr);
    sigaction(SIGTERM, &sa, nullptr);
    signal(SIGPIPE, SIG_IGN);
}

long long now_ms() {
    struct timespec ts;
    if (clock_gettime(CLOCK_REALTIME, &ts) != 0) return 0;
    return static_cast<long long>(ts.tv_sec) * 1000LL + ts.tv_nsec / 1000000LL;
}

constexpr char kHex[] = "0123456789abcdef";

bool write_line(const std::string& line) {
    if (std::fwrite(line.data(), 1, line.size(), stdout) != line.size()) return false;
    if (std::fflush(stdout) != 0) return false;
    return std::ferror(stdout) == 0;
}

// 跳过 VLAN 标签（0x8100 / 0x88A8），只跳过一层。
size_t l3_offset(const unsigned char* buf, size_t len, uint16_t* ethertype) {
    if (len < 14) return 0;
    uint16_t type = static_cast<uint16_t>((buf[12] << 8) | buf[13]);
    if (type == 0x8100 || type == 0x88A8) {
        if (len < 18) return 0;
        type = static_cast<uint16_t>((buf[16] << 8) | buf[17]);
        *ethertype = type;
        return 18;
    }
    *ethertype = type;
    return 14;
}

bool is_udp_packet(const unsigned char* buf, size_t len) {
    uint16_t ethertype = 0;
    size_t off = l3_offset(buf, len, &ethertype);
    if (off == 0) return false;

    if (ethertype == ETH_P_IP) {
        if (len < off + 20) return false;
        const unsigned char* ip = buf + off;
        if ((ip[0] >> 4) != 4) return false;
        size_t ihl = static_cast<size_t>(ip[0] & 0x0f) * 4;
        if (ihl < 20 || len < off + ihl) return false;
        return ip[9] == 17; // UDP
    }
    if (ethertype == ETH_P_IPV6) {
        if (len < off + 40) return false;
        const unsigned char* ip6 = buf + off;
        if ((ip6[0] >> 4) != 6) return false;
        uint8_t next = ip6[6];
        // 简单跳过常见 IPv6 扩展头，找到传输层协议号。
        size_t cursor = off + 40;
        for (int depth = 0; depth < 8; ++depth) {
            if (next == 17) return true; // UDP
            if (next == 0 || next == 43 || next == 60) {
                if (len < cursor + 2) return false;
                uint8_t hdr_next = buf[cursor];
                size_t hdr_len = (static_cast<size_t>(buf[cursor + 1]) + 1) * 8;
                cursor += hdr_len;
                next = hdr_next;
            } else if (next == 44) { // Fragment
                if (len < cursor + 8) return false;
                next = buf[cursor];
                cursor += 8;
            } else {
                return false;
            }
        }
        return false;
    }
    return false;
}

} // namespace

int main(int argc, char** argv) {
    install_signals();

    const char* iface = nullptr;
    for (int i = 1; i < argc; ++i) {
        if (std::strcmp(argv[i], "--iface") == 0 && i + 1 < argc) {
            iface = argv[++i];
        }
    }

    int fd = ::socket(AF_PACKET, SOCK_RAW, htons(ETH_P_ALL));
    if (fd < 0) {
        std::fprintf(stderr, "udp_capture: socket(AF_PACKET) failed: %s\n", std::strerror(errno));
        return 1;
    }

    if (iface != nullptr) {
        unsigned int index = ::if_nametoindex(iface);
        if (index == 0) {
            std::fprintf(stderr, "udp_capture: unknown iface '%s'\n", iface);
            ::close(fd);
            return 1;
        }
        struct sockaddr_ll addr;
        std::memset(&addr, 0, sizeof(addr));
        addr.sll_family = AF_PACKET;
        addr.sll_protocol = htons(ETH_P_ALL);
        addr.sll_ifindex = static_cast<int>(index);
        if (::bind(fd, reinterpret_cast<struct sockaddr*>(&addr), sizeof(addr)) != 0) {
            std::fprintf(stderr, "udp_capture: bind(%s) failed: %s\n", iface, std::strerror(errno));
            ::close(fd);
            return 1;
        }
    }

    int rcvbuf = 4 * 1024 * 1024;
    ::setsockopt(fd, SOL_SOCKET, SO_RCVBUF, &rcvbuf, sizeof(rcvbuf));

    unsigned char* frame = static_cast<unsigned char*>(std::malloc(kMaxFrame));
    if (frame == nullptr) {
        std::fprintf(stderr, "udp_capture: out of memory\n");
        ::close(fd);
        return 1;
    }

    std::string line;
    line.reserve(64 + kMaxLineBytes * 2);

    while (!g_stop) {
        struct pollfd pfd;
        pfd.fd = fd;
        pfd.events = POLLIN;
        pfd.revents = 0;
        int ready = ::poll(&pfd, 1, 500);
        if (ready < 0) {
            if (errno == EINTR) continue;
            std::fprintf(stderr, "udp_capture: poll failed: %s\n", std::strerror(errno));
            break;
        }
        if (ready == 0) continue;
        if (g_stop) break;

        ssize_t n = ::recvfrom(fd, frame, kMaxFrame, 0, nullptr, nullptr);
        if (n < 0) {
            if (errno == EINTR) continue;
            std::fprintf(stderr, "udp_capture: recvfrom failed: %s\n", std::strerror(errno));
            break;
        }
        if (n <= 0) continue;

        size_t len = static_cast<size_t>(n);
        if (!is_udp_packet(frame, len)) continue;
        size_t out_len = len > kMaxLineBytes ? kMaxLineBytes : len;

        line.clear();
        char head[64];
        int head_len = std::snprintf(head, sizeof(head), "%lld %zu ", now_ms(), out_len);
        if (head_len > 0) line.append(head, static_cast<size_t>(head_len));
        for (size_t i = 0; i < out_len; ++i) {
            unsigned char b = frame[i];
            line.push_back(kHex[b >> 4]);
            line.push_back(kHex[b & 0x0f]);
        }
        line.push_back('\n');

        if (!write_line(line)) {
            std::fprintf(stderr, "udp_capture: stdout write failed, exiting\n");
            break;
        }
    }

    std::free(frame);
    ::close(fd);
    return 0;
}
