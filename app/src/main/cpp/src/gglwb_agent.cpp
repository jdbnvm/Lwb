#include <atomic>
#include <cerrno>
#include <cmath>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <ctime>
#include <dlfcn.h>
#include <fcntl.h>
#include <mutex>
#include <sstream>
#include <string>
#include <sys/mman.h>
#include <sys/time.h>
#include <unistd.h>

#if defined(__ANDROID__)
#include <android/log.h>
#define AGENT_LOGI(...) __android_log_print(ANDROID_LOG_INFO, "GGLwbAgent", __VA_ARGS__)
#define AGENT_LOGW(...) __android_log_print(ANDROID_LOG_WARN, "GGLwbAgent", __VA_ARGS__)
#else
#define AGENT_LOGI(...) ((void)0)
#define AGENT_LOGW(...) ((void)0)
#endif

#include "xdl.h"

#if defined(__arm__) || defined(__aarch64__)
#include "shadowhook.h"
#define GGLWB_HAS_SHADOWHOOK 1
#else
#define GGLWB_HAS_SHADOWHOOK 0
#endif

namespace {

std::mutex g_clockMtx;
std::mutex g_hookMtx;
std::atomic<double> g_speedRate{1.0};
std::atomic<uint32_t> g_installedHookMask{0};
bool g_preloadInterposition = false;

constexpr uint32_t kClockGettimeBit = 1U << 0;
constexpr uint32_t kGettimeofdayBit = 1U << 1;
constexpr uint32_t kTimeBit         = 1U << 2;
constexpr uint32_t kUsleepBit       = 1U << 3;
constexpr uint32_t kNanosleepBit    = 1U << 4;
constexpr uint32_t kAllTimeHooks    = kClockGettimeBit | kGettimeofdayBit | kTimeBit |
                                      kUsleepBit | kNanosleepBit;

constexpr int kMaxClocks = 16;

struct ClockAnchor {
    bool initialized = false;
    int64_t realBaseNs = 0;
    int64_t virtBaseNs = 0;
    double lastRate = 1.0;
};

ClockAnchor g_anchors[kMaxClocks];
ClockAnchor g_gtodAnchor;
ClockAnchor g_timeAnchor;
std::atomic<int64_t> g_lastConfigCheckNs{0};

using FnClockGettime = int (*)(clockid_t, struct timespec*);
using FnGettimeofday = int (*)(struct timeval*, struct timezone*);
using FnTime         = time_t (*)(time_t*);
using FnUsleep       = int (*)(useconds_t);
using FnNanosleep    = int (*)(const struct timespec*, struct timespec*);

FnClockGettime g_origClockGettime = nullptr;
FnGettimeofday g_origGettimeofday = nullptr;
FnTime         g_origTime         = nullptr;
FnUsleep       g_origUsleep       = nullptr;
FnNanosleep    g_origNanosleep    = nullptr;

void* g_stubClockGettime = nullptr;
void* g_stubGettimeofday = nullptr;
void* g_stubTime         = nullptr;
void* g_stubUsleep       = nullptr;
void* g_stubNanosleep    = nullptr;

inline int64_t tsToNs(const struct timespec& ts) {
    return static_cast<int64_t>(ts.tv_sec) * 1000000000LL + static_cast<int64_t>(ts.tv_nsec);
}

inline void nsToTs(int64_t ns, struct timespec& ts) {
    if (ns < 0) ns = 0;
    ts.tv_sec = static_cast<time_t>(ns / 1000000000LL);
    ts.tv_nsec = static_cast<long>(ns % 1000000000LL);
}

inline int64_t tvToUs(const struct timeval& tv) {
    return static_cast<int64_t>(tv.tv_sec) * 1000000LL + static_cast<int64_t>(tv.tv_usec);
}

inline void usToTv(int64_t us, struct timeval& tv) {
    if (us < 0) us = 0;
    tv.tv_sec = static_cast<time_t>(us / 1000000LL);
    tv.tv_usec = static_cast<suseconds_t>(us % 1000000LL);
}

void pollExternalSpeedConfig(int64_t nowRealNs) {
    int64_t prev = g_lastConfigCheckNs.load(std::memory_order_relaxed);
    if (nowRealNs - prev < 50000000LL) return;
    if (!g_lastConfigCheckNs.compare_exchange_strong(prev, nowRealNs, std::memory_order_relaxed)) {
        return;
    }

    char path[96];
    std::snprintf(path, sizeof(path), "/data/local/tmp/.gglwb_spd_%d", static_cast<int>(::getpid()));
    int fd = ::open(path, O_RDONLY | O_CLOEXEC);
    if (fd < 0) return;

    char buf[64] = {0};
    ssize_t n = ::read(fd, buf, sizeof(buf) - 1);
    ::close(fd);
    if (n > 0) {
        double parsed = std::strtod(buf, nullptr);
        if (std::isfinite(parsed) && parsed >= 0.01 && parsed <= 100.0) {
            g_speedRate.store(parsed, std::memory_order_release);
        }
    }
}

void pollExternalSpeedConfigNow() {
    if (!g_origClockGettime) return;
    struct timespec now {};
    if (g_origClockGettime(CLOCK_MONOTONIC, &now) == 0) {
        pollExternalSpeedConfig(tsToNs(now));
    }
}

int64_t scaleMonotonic(ClockAnchor& anchor, int64_t realVal, double rate) {
    if (!anchor.initialized) {
        anchor.initialized = true;
        anchor.realBaseNs = realVal;
        anchor.virtBaseNs = realVal;
        anchor.lastRate = rate;
        return realVal;
    }
    int64_t delta = realVal - anchor.realBaseNs;
    int64_t scaled = anchor.virtBaseNs + static_cast<int64_t>(static_cast<double>(delta) * anchor.lastRate);
    if (std::fabs(rate - anchor.lastRate) > 1e-6) {
        anchor.realBaseNs = realVal;
        anchor.virtBaseNs = scaled;
        anchor.lastRate = rate;
    }
    return scaled;
}

int hooked_clock_gettime(clockid_t clk_id, struct timespec* tp) {
    int rc = g_origClockGettime ? g_origClockGettime(clk_id, tp) : -1;
    if (rc != 0 || !tp) return rc;

    int64_t realNs = tsToNs(*tp);
    pollExternalSpeedConfig(realNs);
    double rate = g_speedRate.load(std::memory_order_acquire);
    if (clk_id >= 0 && clk_id < kMaxClocks) {
        std::lock_guard<std::mutex> lk(g_clockMtx);
        int64_t virtNs = scaleMonotonic(g_anchors[clk_id], realNs, rate);
        nsToTs(virtNs, *tp);
    }
    return rc;
}

int hooked_gettimeofday(struct timeval* tv, struct timezone* tz) {
    int rc = g_origGettimeofday ? g_origGettimeofday(tv, tz) : -1;
    if (rc != 0 || !tv) return rc;

    int64_t realUs = tvToUs(*tv);
    pollExternalSpeedConfig(realUs * 1000LL);
    double rate = g_speedRate.load(std::memory_order_acquire);
    {
        std::lock_guard<std::mutex> lk(g_clockMtx);
        int64_t virtUs = scaleMonotonic(g_gtodAnchor, realUs, rate);
        usToTv(virtUs, *tv);
    }
    return rc;
}

time_t hooked_time(time_t* tloc) {
    time_t realSec = g_origTime ? g_origTime(nullptr) : static_cast<time_t>(-1);
    if (realSec == static_cast<time_t>(-1)) return realSec;

    pollExternalSpeedConfigNow();
    double rate = g_speedRate.load(std::memory_order_acquire);
    int64_t virtSec = realSec;
    {
        std::lock_guard<std::mutex> lk(g_clockMtx);
        virtSec = scaleMonotonic(g_timeAnchor, static_cast<int64_t>(realSec), rate);
    }
    if (tloc) *tloc = static_cast<time_t>(virtSec);
    return static_cast<time_t>(virtSec);
}

int hooked_usleep(useconds_t usec) {
    pollExternalSpeedConfigNow();
    double rate = g_speedRate.load(std::memory_order_acquire);
    if (rate > 0.01 && std::fabs(rate - 1.0) > 1e-4) {
        double adj = static_cast<double>(usec) / rate;
        if (adj < 1.0) adj = 1.0;
        if (adj > 60000000.0) adj = 60000000.0;
        usec = static_cast<useconds_t>(adj);
    }
    return g_origUsleep ? g_origUsleep(usec) : 0;
}

int hooked_nanosleep(const struct timespec* req, struct timespec* rem) {
    if (!req || !g_origNanosleep) {
        return g_origNanosleep ? g_origNanosleep(req, rem) : 0;
    }
    pollExternalSpeedConfigNow();
    double rate = g_speedRate.load(std::memory_order_acquire);
    if (rate > 0.01 && std::fabs(rate - 1.0) > 1e-4) {
        int64_t ns = tsToNs(*req);
        int64_t adjNs = static_cast<int64_t>(static_cast<double>(ns) / rate);
        if (adjNs < 1000LL) adjNs = 1000LL;
        struct timespec adjReq{};
        nsToTs(adjNs, adjReq);
        return g_origNanosleep(&adjReq, rem);
    }
    return g_origNanosleep(req, rem);
}

uint32_t currentHookMaskLocked() {
    uint32_t mask = 0;
    if (g_stubClockGettime) mask |= kClockGettimeBit;
    if (g_stubGettimeofday) mask |= kGettimeofdayBit;
    if (g_stubTime) mask |= kTimeBit;
    if (g_stubUsleep) mask |= kUsleepBit;
    if (g_stubNanosleep) mask |= kNanosleepBit;
    return mask;
}

void clearClockAnchorsLocked() {
    std::lock_guard<std::mutex> clockLock(g_clockMtx);
    for (auto& anchor : g_anchors) anchor = ClockAnchor{};
    g_gtodAnchor = ClockAnchor{};
    g_timeAnchor = ClockAnchor{};
    g_lastConfigCheckNs.store(0, std::memory_order_release);
}

uint32_t installTimeHooksLocked() {
#if GGLWB_HAS_SHADOWHOOK
    int initRc = shadowhook_init(SHADOWHOOK_MODE_UNIQUE, false);
    if (initRc != 0 && initRc != SHADOWHOOK_ERRNO_OK) {
        AGENT_LOGW("shadowhook_init returned %d (errno=%d)", initRc, shadowhook_get_init_errno());
    }

    auto installOne = [](void*& stub, const char* symbol, void* replacement, void** original) {
        if (stub) return;
        *original = nullptr;
        stub = shadowhook_hook_sym_name("libc.so", symbol, replacement, original);
        if (!stub) *original = nullptr;
    };
    installOne(g_stubClockGettime, "clock_gettime", reinterpret_cast<void*>(hooked_clock_gettime),
               reinterpret_cast<void**>(&g_origClockGettime));
    installOne(g_stubGettimeofday, "gettimeofday", reinterpret_cast<void*>(hooked_gettimeofday),
               reinterpret_cast<void**>(&g_origGettimeofday));
    installOne(g_stubTime, "time", reinterpret_cast<void*>(hooked_time),
               reinterpret_cast<void**>(&g_origTime));
    installOne(g_stubUsleep, "usleep", reinterpret_cast<void*>(hooked_usleep),
               reinterpret_cast<void**>(&g_origUsleep));
    installOne(g_stubNanosleep, "nanosleep", reinterpret_cast<void*>(hooked_nanosleep),
               reinterpret_cast<void**>(&g_origNanosleep));
#else
    // x86/x86_64 使用 LD_PRELOAD 的符号插入。普通 dlopen 不会接管目标进程的
    // libc 调用，因此没有预加载标记时必须失败，不能制造“已变速”的假状态。
    if (!g_preloadInterposition) {
        g_installedHookMask.store(0, std::memory_order_release);
        return 0;
    }
    auto resolveOne = [](void*& stub, const char* symbol, void* replacement, void** original) {
        if (stub) return;
        *original = ::dlsym(RTLD_NEXT, symbol);
        stub = *original ? replacement : nullptr;
    };
    resolveOne(g_stubClockGettime, "clock_gettime", reinterpret_cast<void*>(hooked_clock_gettime),
               reinterpret_cast<void**>(&g_origClockGettime));
    resolveOne(g_stubGettimeofday, "gettimeofday", reinterpret_cast<void*>(hooked_gettimeofday),
               reinterpret_cast<void**>(&g_origGettimeofday));
    resolveOne(g_stubTime, "time", reinterpret_cast<void*>(hooked_time),
               reinterpret_cast<void**>(&g_origTime));
    resolveOne(g_stubUsleep, "usleep", reinterpret_cast<void*>(hooked_usleep),
               reinterpret_cast<void**>(&g_origUsleep));
    resolveOne(g_stubNanosleep, "nanosleep", reinterpret_cast<void*>(hooked_nanosleep),
               reinterpret_cast<void**>(&g_origNanosleep));
#endif

    uint32_t mask = currentHookMaskLocked();
    g_installedHookMask.store(mask, std::memory_order_release);
    AGENT_LOGI("Fixed libc time-hook mask: 0x%x, preload=%d", mask, g_preloadInterposition ? 1 : 0);
    return mask;
}

uint32_t uninstallTimeHooksLocked() {
#if !GGLWB_HAS_SHADOWHOOK
    // LD_PRELOAD 符号不能被安全移除；保留原始函数转发并恢复 1x。
    g_speedRate.store(1.0, std::memory_order_release);
    clearClockAnchorsLocked();
    return g_preloadInterposition ? kAllTimeHooks : 0;
#else
    uint32_t failedMask = 0;
    auto uninstallOne = [&failedMask](void*& stub, const uint32_t bit, auto* originalStorage) {
        if (stub && shadowhook_unhook(stub) != 0) {
            failedMask |= bit;
            return;
        }
        stub = nullptr;
        *originalStorage = nullptr;
    };
    uninstallOne(g_stubClockGettime, kClockGettimeBit, &g_origClockGettime);
    uninstallOne(g_stubGettimeofday, kGettimeofdayBit, &g_origGettimeofday);
    uninstallOne(g_stubTime, kTimeBit, &g_origTime);
    uninstallOne(g_stubUsleep, kUsleepBit, &g_origUsleep);
    uninstallOne(g_stubNanosleep, kNanosleepBit, &g_origNanosleep);
    const uint32_t remainingMask = currentHookMaskLocked();
    if (remainingMask == 0) clearClockAnchorsLocked();
    g_installedHookMask.store(remainingMask, std::memory_order_release);
    return failedMask;
#endif
}

} // namespace

extern "C" {

#if !GGLWB_HAS_SHADOWHOOK
// LD_PRELOAD 在 x86/x86_64 上通过这些导出符号接管 PLT 调用。
__attribute__((visibility("default")))
int clock_gettime(clockid_t clk_id, struct timespec* tp) {
    return hooked_clock_gettime(clk_id, tp);
}
__attribute__((visibility("default")))
int gettimeofday(struct timeval* tv, struct timezone* tz) {
    return hooked_gettimeofday(tv, tz);
}
__attribute__((visibility("default")))
time_t time(time_t* tloc) {
    return hooked_time(tloc);
}
__attribute__((visibility("default")))
int usleep(useconds_t usec) {
    return hooked_usleep(usec);
}
__attribute__((visibility("default")))
int nanosleep(const struct timespec* req, struct timespec* rem) {
    return hooked_nanosleep(req, rem);
}
#endif

__attribute__((visibility("default")))
int gglwb_agent_install_hooks() {
    std::lock_guard<std::mutex> lk(g_hookMtx);
    return installTimeHooksLocked() != 0 ? 0 : -1;
}

__attribute__((visibility("default")))
void gglwb_agent_set_speed(float rate) {
    if (!std::isfinite(rate)) return;
    double clamped = static_cast<double>(rate);
    if (clamped < 0.01) clamped = 0.01;
    if (clamped > 100.0) clamped = 100.0;
    if (g_installedHookMask.load(std::memory_order_acquire) == 0) {
        gglwb_agent_install_hooks();
    }
    g_speedRate.store(clamped, std::memory_order_release);
}

__attribute__((visibility("default")))
float gglwb_agent_get_speed() {
    return static_cast<float>(g_speedRate.load(std::memory_order_acquire));
}

__attribute__((visibility("default")))
const char* gglwb_agent_manage_time_hooks(const char* action) {
    const std::string requested = action ? action : "status";
    const std::string actionName = requested.empty() ? "status" : requested;
    const bool valid = actionName == "status" || actionName == "install" ||
                       actionName == "uninstall" || actionName == "reinstall";
    uint32_t failedMask = 0;
    uint32_t mask = 0;
    uint32_t originalMask = 0;

    {
        std::lock_guard<std::mutex> lk(g_hookMtx);
        if (valid && actionName == "uninstall") {
            failedMask = uninstallTimeHooksLocked();
        } else if (valid && actionName == "reinstall") {
            failedMask = uninstallTimeHooksLocked();
            if (failedMask == 0) mask = installTimeHooksLocked();
        } else if (valid && actionName == "install") {
            mask = installTimeHooksLocked();
        }

        mask = currentHookMaskLocked();
        g_installedHookMask.store(mask, std::memory_order_release);
        if (g_origClockGettime) originalMask |= kClockGettimeBit;
        if (g_origGettimeofday) originalMask |= kGettimeofdayBit;
        if (g_origTime) originalMask |= kTimeBit;
        if (g_origUsleep) originalMask |= kUsleepBit;
        if (g_origNanosleep) originalMask |= kNanosleepBit;
    }

    if (actionName == "install" || actionName == "reinstall") {
        failedMask |= kAllTimeHooks & ~mask;
    }
    const bool success = valid && (actionName == "status" ||
                         (actionName == "uninstall" && failedMask == 0) ||
                         ((actionName == "install" || actionName == "reinstall") &&
                          failedMask == 0 && mask == kAllTimeHooks));
    std::string error;
    if (!valid) {
        error = "unsupported action; expected status, install, uninstall, or reinstall";
    } else if (!success && !GGLWB_HAS_SHADOWHOOK && !g_preloadInterposition &&
               (actionName == "install" || actionName == "reinstall")) {
        error = "x86/x86_64 time hooks require LD_PRELOAD with GGLWB_AUTO_SPEED=1";
    } else if (!success) {
        error = "one or more fixed libc time-hook operations failed";
    }

    std::ostringstream oss;
    oss << "{\"success\":" << (success ? "true" : "false")
        << ",\"action\":\"" << (valid ? actionName : "unknown") << "\""
        << ",\"scope\":\"current_process\""
        << ",\"supported\":" << ((GGLWB_HAS_SHADOWHOOK || g_preloadInterposition) ? "true" : "false")
        << ",\"installed_mask\":" << mask
        << ",\"installed_count\":" << __builtin_popcount(mask)
        << ",\"total_count\":5"
        << ",\"failed_mask\":" << failedMask
        << ",\"hooks\":[";
    bool first = true;
    auto appendHook = [&oss, &first, mask, originalMask](const char* name, uint32_t bit) {
        if (!first) oss << ',';
        first = false;
        oss << "{\"name\":\"" << name << "\",\"bit\":" << bit
            << ",\"installed\":" << ((mask & bit) ? "true" : "false")
            << ",\"original_ready\":" << ((originalMask & bit) ? "true" : "false") << '}';
    };
    appendHook("clock_gettime", kClockGettimeBit);
    appendHook("gettimeofday", kGettimeofdayBit);
    appendHook("time", kTimeBit);
    appendHook("usleep", kUsleepBit);
    appendHook("nanosleep", kNanosleepBit);
    oss << ']';
    if (!error.empty()) oss << ",\"error\":\"" << error << "\"";
    oss << '}';

    thread_local std::string response;
    response = oss.str();
    return response.c_str();
}

__attribute__((visibility("default")))
uint64_t gglwb_agent_alloc_page(uint64_t hintAddr, size_t size, int prot) {
    long pageSize = ::sysconf(_SC_PAGESIZE);
    if (pageSize <= 0) pageSize = 4096;
    size_t alignedLen = (size == 0) ? static_cast<size_t>(pageSize)
                                    : ((size + static_cast<size_t>(pageSize) - 1) & ~(static_cast<size_t>(pageSize) - 1));
    void* p = ::mmap(
        reinterpret_cast<void*>(static_cast<uintptr_t>(hintAddr)),
        alignedLen,
        prot,
        MAP_PRIVATE | MAP_ANONYMOUS,
        -1,
        0
    );
    if (p == MAP_FAILED) return 0;
    return static_cast<uint64_t>(reinterpret_cast<uintptr_t>(p));
}

__attribute__((visibility("default")))
int gglwb_agent_is_hook_active() {
    return g_installedHookMask.load(std::memory_order_acquire) != 0 ? 1 : 0;
}

__attribute__((constructor))
static void gglwb_agent_on_load() {
    // Auto-install hooks when loaded via LD_PRELOAD or wrap.<pkg>
    const char* autoEnv = std::getenv("GGLWB_AUTO_SPEED");
    g_preloadInterposition = autoEnv && autoEnv[0] == '1';
    if (g_preloadInterposition) {
        gglwb_agent_install_hooks();
    }
}

} // extern "C"
