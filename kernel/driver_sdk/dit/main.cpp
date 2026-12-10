#include "uapi.h"
#include <unistd.h>
#include <memory>
#include <dirent.h>
#include <vector>
#include <sys/mman.h>
#include <optional>

enum class DriverType : int {
    KNull = -1,
    KDitPro = 0,
    KDits = 1,
};

class Driver {
public:
    ~Driver() {
        if (this->fd_ > 0) {
            close(this->fd_);
        }
    }
    void InitPid(pid_t pid) { this->pid_ = pid; }
    int GetFd() { return this->pid_; }
    auto GetDriverType() { return this->driver_type_; }
    auto StartDrivers() {
        const auto value = FindAllDevice();
        if (std::get<0>(value) == DriverType::KNull) {
            printf("未刷入驱动程序或者不成功\n");
            return false;
        } else {
            std::array<const char *, 2> str = {
                "你好，亲爱的 ditpro_kpm  |  Hello，Dear ditpro_kpm",
                "你好，亲爱的 dits_ko  |  Hello，Dear dits_ko",
            };
            printf("%s\n", str[static_cast<int>(std::get<0>(value))]);
            driver_type_ = std::get<0>(value);
            this->fd_ = std::get<1>(value);
            printf("驱动版本：%u\n", std::get<2>(value));
            return true;
        }
    }

    long Read(std::uintptr_t address, void *buffer, std::size_t size) {
        struct AccessPvmStruct cm{ this->pid_, address, buffer, size, (this->no_cache_ == false ? 0 : 1UL << 1) };
        return Call(KCmd(SyscallCmd::MEM_READ), &cm);
    }

    // 最后一个参数就是目标地址，需要返回链条地址以及地址上的数据请调用这个
    long ReadChain(std::initializer_list<std::uint64_t> offset, void *buffer, std::size_t size, std::uintptr_t *ret_addr = nullptr) {
        std::uintptr_t tmp_ret_address;
        std::uint64_t flags = this->no_cache_ == false ? 0 : 1UL << 1;
        struct AccessPvmcStruct cm{ this->pid_, (ret_addr ? ret_addr : &tmp_ret_address), offset, buffer, size, flags };
        return Call(KCmd(SyscallCmd::MEM_READ_CHAIN), &cm);
    }

    /* 返回成功的对象数量，比如数组数量为1000，返回了200，说明有800条陷阱 */
    long ReadHeadArray(std::initializer_list<std::uint64_t> offset, unsigned int array_count, std::uintptr_t array_addr, std::size_t object_single_size, void *buffer) {
        std::uint64_t flags = this->no_cache_ == false ? 0 : 1UL << 1;
        struct AccessPvmArrObjStruct cm{ this->pid_, array_count, array_addr, offset, object_single_size, buffer, flags };
        return Call(KCmd(SyscallCmd::MEM_READ_ARROBJ), &cm);
    }

    // 单地址读取
    template<typename T>
    T Read(std::uintptr_t address) {
        T res;
        if (Read(address, &res, sizeof(T)) == 0) return res;
        return T{};
    }

    // 链条地址读取
    template<typename T>
    T Read(std::initializer_list<unsigned long> offset) {
        T res;
        if (ReadChain(offset, &res, sizeof(T)) == 0) return res;
        return T{};
    }

    template<typename T>
    long Write(std::uintptr_t address, T value) {
        struct AccessPvmStruct cm{ this->pid_, address, &value, sizeof(T), 0 };
        return Call(KCmd(SyscallCmd::MEM_WRITE), &cm);
    }

    [[nodiscard]] std::optional<pid_t> GetPid(std::string_view name) {
        if (auto result = Call(KCmd(SyscallCmd::PROC_PID), name.data()); result > 2) {
            return result;
        }
        return std::nullopt;
    }

    [[nodiscard]] std::optional<std::uintptr_t> GetBase(pid_t pid, std::string_view name, bool bss = false) {
        AccessModuleStruct cm{ pid, name.data(), bss, 0 };
        if (Call(KCmd(SyscallCmd::PROC_MODULE), &cm) == 0) {
            return cm.addr_start;
        }
        return std::nullopt;
    }

    [[nodiscard]] std::optional<std::pair<std::uintptr_t, std::uintptr_t>> GetBaseRange(pid_t pid, std::string_view name, bool bss = false) {
        AccessModuleStruct cm{ pid, name.data(), bss, 0 };
        if (Call(KCmd(SyscallCmd::PROC_MODULE), &cm) == 0) {
            return std::pair{ cm.addr_start, cm.addr_end };
        }
        return std::nullopt;
    }
    
    std::optional<std::vector<std::string>> GetMaps(int pid) {
        std::vector<std::string> vec;
        constexpr int len = 10000;
        constexpr int bufferSize = 512;
        struct AccessMapsStruct cm;
        cm.pid = pid;
        cm.count = len;
        cm.lists = (char *) malloc(len * bufferSize);
        if (!cm.lists) return std::nullopt;
        /* 手动分配物理页，防止编译器把malloc+memset给优化成calloc */
        for (int i = 0; i < len * bufferSize; i ++) {
            cm.lists[i] = 0;
        }    

        if (auto n = Call(KCmd(SyscallCmd::PROC_MAPS), &cm); n > 2) {
            for (int i = 0; i < n; i++) {
                vec.push_back(cm.lists + i * 512);
            }
            free(cm.lists);
            return vec;
        }
        free(cm.lists);
        return std::nullopt;
    }
    
    [[nodiscard]] int HideProc() {
        return Call(KCmd(SyscallCmd::PROC_PID_HIDE), getpid());
    }

    void UnHideProc() {
        Call(KCmd(SyscallCmd::PROC_PID_UNHIDE));
    }
    
    [[nodiscard]] int HideEntry(const char *name) {
        return Call(KCmd(SyscallCmd::DIRENTRY_HIDE), name);
    }

    void UnHideEntry() {
        Call(KCmd(SyscallCmd::DIRENTRY_UNHIDE));
    }

    /* 初始化，返回 0 成功 */
    int InitGyro() {
        return Call(KCmd(SyscallCmd::GYRO_INIT));
    }

    void SetGyro(int x, int y) {
        GyroArgs gyro_arg{ x, y, 0 };
        (void) Call(KCmd(SyscallCmd::GYRO_RUN), &gyro_arg);
    }
    
    int DestroyGyro() {
        return Call(KCmd(SyscallCmd::GYRO_DESTROY));
    }

    /* 返回 0 才是成功，读取世界对象除外 */
    template<typename... Args>
    long Call(Args &&...args) {
        switch (this->driver_type_) {
            case DriverType::KDitPro:
                return syscall(__NR_syscall_, std::forward<decltype(args)>(args)...);

            case DriverType::KDits:
                return ioctl(this->fd_, std::forward<decltype(args)>(args)...);
            default:
                return -1;
        }
    }

private:
    pid_t pid_{ -1 };
    static inline int fd_{ -1 };
    bool no_cache_ = true;
    DriverType driver_type_{ DriverType::KNull };

    /* 寻找dits还是ditpro */
    /* 驱动类型，fd，版本号 */
    std::tuple<DriverType, int, std::uint32_t> FindAllDevice() {
        std::tuple<DriverType, int, unsigned int> msg {DriverType::KNull, -1, 0};
        unsigned long version_type = 0;
        if (syscall(__NR_syscall_, KCmd(SyscallCmd::VERSION), &version_type) != 0) {
            return msg;
        }   
        /* 低位是版本号，第63位是驱动类型，不为0就是dits */
        std::get<0>(msg) = (((version_type >> 63UL) & 1UL) ? DriverType::KDits : DriverType::KDitPro);
        std::get<1>(msg) = syscall(__NR_syscall_, KCmd(SyscallCmd::LINK));
        std::get<2>(msg) = static_cast<std::uint32_t>(version_type);
        return msg;
    }
};

/* 硬件断点 */
class DriverHwbp {
private:
    struct HwbpRequestStruct hbr_{};
    struct HwbpOverrideStruct hbo_{};
    struct HwbpQueryStruct hbq_{};
    Driver &driver_;
    std::uint32_t cmd_;

public:
    ~DriverHwbp() { }
    long Update() const {
        if (cmd_ == KCmd(SyscallCmd::HWBP_OVERRIDE)) {
            struct HwbpOverrideStruct copy = hbo_;
            return driver_.Call(cmd_, &copy);
        } else if (cmd_ == KCmd(SyscallCmd::HWBP_INSTALL)) {
            struct HwbpRequestStruct copy = hbr_;
            return driver_.Call(cmd_, &copy);
        } else {
            struct HwbpQueryStruct copy = hbq_;
            return driver_.Call(cmd_, &copy);
        }
    }

    // 设置断点类型以及长度
    // R W RW EXE 1/2/4/8
    DriverHwbp &SetTypeLen(std::uint32_t bp_type, std::uint32_t bp_len) {
        hbr_.bp_type = bp_type;
        hbr_.bp_len = bp_len;
        return *this;
    }

    // 仅注册，命中不会触发
    DriverHwbp &OnlyRegister() {
        hbr_.flags = HWBP_FLAG_ONLY_REGISTER;
        return *this;
    }
    
    DriverHwbp &CaptureFp() {
        hbr_.flags |= HWBP_FLAG_CAPTURE_FP;
        return *this;
    }

    DriverHwbp(Driver &driver) : driver_(driver) {
        std::memset(&hbq_, 0, sizeof hbq_);
    }

    // 安装
    DriverHwbp &Install(pid_t tid, virt_addr_t address) {
        cmd_ = KCmd(SyscallCmd::HWBP_INSTALL);
        hbr_.tid = tid;
        hbr_.address = address;
        return *this;
    }

    // 移除
    DriverHwbp &Remove(pid_t tid, virt_addr_t address) {
        cmd_ = KCmd(SyscallCmd::HWBP_UNINSTALL);
        hbr_.tid = tid;
        hbr_.address = address;
        return *this;
    }
    
    // 命中后重新生效
    DriverHwbp &Enable(pid_t tid, virt_addr_t address) {
        cmd_ = KCmd(SyscallCmd::HWBP_ENABLE);
        hbr_.tid = tid;
        hbr_.address = address;
        return *this;
    }

    // 修改
    DriverHwbp &Override(pid_t tid, virt_addr_t address) {
        cmd_ = KCmd(SyscallCmd::HWBP_OVERRIDE);
        hbo_.tid = tid;
        hbo_.address = address;
        return *this;
    }

    // 改通用寄存器
    DriverHwbp &SetReg(int i, uint64_t v) {
        hbo_.reg_mask |= (1u << i);
        hbo_.regs[i] = v;
        return *this;
    }

    // 改浮点寄存器
    DriverHwbp &SetFpReg(int i, float v) {
        std::uint32_t u;
        std::memcpy(&u, &v, sizeof(std::uint32_t));
        hbo_.fp_mask |= (1u << i);
        hbo_.fp.lo[i] = u;
        return *this;
    }

    // 询问，喂喂喂把命中的寄存器快照给我
    DriverHwbp &Query(pid_t tid, virt_addr_t address) {
        cmd_ = KCmd(SyscallCmd::HWBP_QUERY);
        hbq_.tid = tid;
        hbq_.address = address;
        return *this;
    }

    // 遍历pid的所有tid
    static std::vector<pid_t> GetAllTids(pid_t pid) {
        std::vector<pid_t> tids;
        std::string path = "/proc/" + std::to_string(pid) + "/task";
        auto d = std::unique_ptr<DIR, decltype(&closedir)>(opendir(path.c_str()), closedir);
        if (!d.get()) return tids;
        while (auto *e = readdir(d.get())) {
            if (e->d_name[0] == '.') continue;
            tids.push_back(std::atoi(e->d_name));
        }
        return tids;
    }
};

/* 真实触摸 */
class PhysTouch {
public:
    long Init(Driver &driver, float screen_x, float screen_y) {
        auto driver_type = driver.GetDriverType();
        if (driver_type == DriverType::KNull) return -1;
        fd_ = driver.Call(KCmd(SyscallCmd::INPUT_FD));
        if (fd_ < 0) {
            printf("驱动链接标识符获取失败：%ld\n", errno);
            return -1;
        }    
        struct PhysInputMsg msg{};
        if (ioctl(fd_, KCmd(InputIoctlCmd::INPUT_INIT), &msg) != 0) {
            printf("真实触摸初始化失败：%ld\n", errno);
            close(fd_);
            return -1;
         }
         printf("max_x：%d  max_y：%d\n", msg.max_x, msg.max_y);
         if (screen_x > screen_y) {
             scale_x = msg.max_x / screen_y;
             scale_y = msg.max_y / screen_x;
         } else {
             scale_x = msg.max_x / screen_x;
             scale_y = msg.max_y / screen_y;
         }        
         return 0;   
    }   
    
    /* 按下就是按下，滑动就是滑动 */
    /* 注意：参数为屏幕物理坐标 */
    /* 比如 屏幕分辨率为 1080x2370 */
    /* 我要在200x300的位置按下 */
    /* 就是 200 * 比例，300 * 比例 */
    /* scale_* 就是比例 */
    void Down(float x, float y) {
        struct FingerOps ops {9, static_cast<int>(x), static_cast<int>(y)};
        (void)ioctl(fd_, KCmd(InputIoctlCmd::INPUT_DOWN), &ops);
    }
    void Move(float x, float y) {
        struct FingerOps ops {9, static_cast<int>(x), static_cast<int>(y)};
        (void)ioctl(fd_, KCmd(InputIoctlCmd::INPUT_MOVE), &ops);
    }
    void Up() {
        struct FingerOps ops {9, 0, 0};
        (void)ioctl(fd_, KCmd(InputIoctlCmd::INPUT_UP), &ops);
    }
         
    static auto &Get() {
        static PhysTouch pt;
        return pt;
    }   
    private:
        int fd_ {-1};
        /* 比例 */
        float scale_x {}, scale_y {};
        ~PhysTouch() {
            if (fd_ > 0) close(fd_);
            fd_ = -1;
         }   
};

inline Driver g_driver;

struct Vec3 {
    float x, y, z;
};

int main() {
    g_driver.StartDrivers();
    auto pid = g_driver.GetPid("com.YourCompany.FPSTrain").value_or(-1);
    printf("pid：%d\n", pid);
    auto base = g_driver.GetBase(pid, "libUE4.so").value_or(0);
    printf("module：%#lx\n", base);
    auto [base_start, base_end] = g_driver.GetBaseRange(pid, "libUE4.so").value_or(std::pair{ 0, 0 });
    printf("base_start：%#lx  base_end：%#lx\n", base_start, base_end);
    auto base_range_bss = g_driver.GetBaseRange(pid, "libUE4.so", true).value_or(std::pair{ 0, 0 });
    printf("start_bss：%#lx  end_bss：%#lx\n", base_range_bss.first, base_range_bss.second);

    g_driver.InitPid(pid);

    // 单地址
    printf("base read int %d\n", g_driver.Read<int>(base));
    char buf[4096]{};
    printf("base read 4096 bit %ld\n", g_driver.Read(base, buf, sizeof buf));
    printf("%ld\n", g_driver.Write(0x6EA95B5FFD, 1));
    base += 0xa6f2000;

    // 获取矩阵
    unsigned long matrix_addr{};
    std::array<float, 16> matrix{};
    auto ret = g_driver.ReadChain({ base + 0x2656a8, 0x20, 0x280 }, matrix.data(), sizeof matrix, &matrix_addr);
    printf("ret %ld  matrix_addr %#lx\n", ret, matrix_addr);
    for (std::size_t i = 0; i < 16; i++) {
        printf("matrix[%lu] %.2f\n", i, matrix[i]);
    }

    // 自身结构体
    auto self_addr = g_driver.Read<std::uintptr_t>({ base + 0x283E10, 0x0, 0xA0 });
    printf("self_addr %#lx\n", self_addr);
    Vec3 pos = g_driver.Read<Vec3>({ self_addr + 0x130, 0x1D0 });
    printf("self_pos %.1f  %.1f  %.1f\n", pos.x, pos.y, pos.z);

    auto array_addr = g_driver.Read<std::uintptr_t>({ base + 0x295050, 0x30, 0x98 });
    auto array_count = g_driver.Read<std::uint32_t>({ base + 0x295050, 0x30, 0xA0 });
    printf("数组地址：%#lx  数量：%u\n", array_addr, array_count);
    void *obj_buf = malloc(4096 * array_count);
    // void *obj_buf = mmap(NULL, 4096 * array_count, PROT_READ | PROT_WRITE, MAP_ANONYMOUS | MAP_PRIVATE | MAP_POPULATE, -1, 0);
    for (int i = 0; i < 4096 * array_count; i++) {
        *((char *) obj_buf + i) = 0;
    }
    auto succeed_count = g_driver.ReadHeadArray({ 0x8 }, array_count, array_addr, 4096, obj_buf);
    printf("成功数量：%ld\n", succeed_count);
    if constexpr (1) {
        for (int i = 0; i < succeed_count; i++) {
            auto obj_addr = *(std::uintptr_t *) ((char *) obj_buf + (i * 4096));
            printf("%#lx\n", obj_addr);
        }
    }
    //return 0;


    /* 断点例子 */
    {
        pid_t pid = 22362;
        std::uintptr_t address = 0x7A668D9FF4;
        auto tid_vec = DriverHwbp::GetAllTids(pid);
        // 注意是 "tid" 不是 "pid"
        for (pid_t tid: tid_vec) {
            // 安装可执行断点
            auto ret = DriverHwbp(g_driver).Install(tid, address).SetTypeLen(HWBP_TYPE_X, 4).CaptureFp().Update();
            if (ret == 0) {
                printf("线程：%d 断点安装成功\n", tid);
            } else {
                printf("线程：%d 断点安装失败，可能线程已经退出：%d\n", tid, errno);
                continue;
            }
            // 修改寄存器 [命中后把浮点寄存器[0]改成129]
            (void) DriverHwbp(g_driver).Override(tid, address).SetFpReg(0, 129.f).Update();
        }
        // 等待命中
        sleep(5);
        for (pid_t tid: tid_vec) {
            auto ret = DriverHwbp(g_driver).Remove(tid, address).Update();
            if (ret == 0) {
                printf("线程：%d 断点移除成功\n", tid);
            }
        }
    }
    return 0;
}
