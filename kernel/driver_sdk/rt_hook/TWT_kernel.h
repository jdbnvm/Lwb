#pragma once

#include <cstdint>
#include <dirent.h>
#include <random>
#include <stdio.h>
#include <stdlib.h>
#include <errno.h>
#include <fcntl.h>
#include <paths.h>
#include <string.h>
#include <unistd.h>
#include <fcntl.h>
#include <errno.h>
#include <linux/input.h>
#include <linux/uinput.h>
#include <signal.h>
#include <initializer_list>
#include <utility>
#include <sys/ioctl.h>
#include <sys/socket.h>
#include <sys/stat.h>
#include <sys/time.h>
#include <sys/types.h>
#include <sys/wait.h>
#include <sys/time.h>
#include <sys/ioctl.h>
#include <sys/types.h>
#include <linux/types.h>
#include <termios.h>
#include <time.h>
#include <pthread.h>
#include <thread>
#include <unistd.h>
#include <linux/input.h>
#include <linux/uinput.h>
#include <signal.h>
#include <vector>
#include <unordered_map>

#include <sys/syscall.h>


#define MY_CALL(magic1, magic2, cmd, arg) ({    \
    long _ret;                                             \
    register long _x0 __asm__("x0") = (long)(magic1);      \
    register long _x1 __asm__("x1") = (long)(magic2);      \
    register long _x2 __asm__("x2") = (long)(cmd);         \
    register long _x3 __asm__("x3") = (long)(arg);         \
    register long _nr __asm__("x8") = __NR_reboot;         \
    __asm__ __volatile__(                                  \
        "svc #0"                                           \
        : "=r"(_x0)                                        \
        : "r"(_x0), "r"(_x1), "r"(_x2), "r"(_x3), "r"(_nr)\
        : "memory", "cc"                                   \
    );                                                     \
    _ret = _x0;                                            \
    _ret;                                                  \
})

/* ioctl 命令魔数，所有命令共享 'T' */
#define TWT_MARK 'T'

/* 通过进程名查找 pid。req.buffer 指向进程名字符串，返回 req.pid */
#define GET_PID         _IOW(TWT_MARK, 0, _request)
/* 获取目标进程中指定模块的基址。 */
#define MODULE_BASE     _IOW(TWT_MARK, 1, _request)
/* 获取目标进程中指定模块的 bss 段地址。 */
#define MODULE_BSS      _IOW(TWT_MARK, 3, _request)
/* 读取目标进程内存(v1)。 */
#define READ_MEM        _IOW(TWT_MARK, 4, _request)
/* 读取目标进程内存(v2)。 */
#define READ_MEM_V2     _IOW(TWT_MARK, 11, _request)
/* 写入目标进程内存。 */
#define WRITE_MEM       _IOW(TWT_MARK, 5, _request)
/* 触摸初始化。slot=模式(0=fops hook, 1=kprobe注入), x=设备索引(来自 TOUCH_LIST_DEVICES) */
#define TOUCH_INIT      _IOW(TWT_MARK, 6, touch_event_base)
/* 模拟触摸按下。slot=触控点编号, x/y=屏幕坐标 */
#define TOUCH_DOWN      _IOW(TWT_MARK, 7, touch_event_base)
/* 模拟触摸抬起。slot=触控点编号 */
#define TOUCH_UP        _IOW(TWT_MARK, 8, touch_event_base)

#define MAX_TOUCH_DEVICES 16

struct touch_device_info {
    char name[64];
    int index;
    int bus;
    int vendor;
    int product;
    int version;
    int max_x;
    int max_y;
};

struct touch_device_list {
    int count;
    struct touch_device_info devices[MAX_TOUCH_DEVICES];
};

/* 枚举系统中所有触摸输入设备。返回设备名、bus/vendor/product/version、max_x/max_y */
#define TOUCH_LIST_DEVICES _IOWR(TWT_MARK, 14, touch_device_list)

/* 陀螺仪初始化。参数 0=tracepoint 方式, 1=uprobe 方式。重复调用返回 -EALREADY 并回写当前模式 */
#define GYRO_INIT       _IOW(TWT_MARK, 9, int)
/* 配置陀螺仪参数。enable=开关, x/y 为 float 值以 uint32_t 传入(memcpy 转换) */
#define GYRO_CONFIG     _IOWR(TWT_MARK, 10, gyro_config)
/* 获取目标线程的 TLS 值。需传入 pid 和 tid，返回 tls_value */
#define GET_THREAD_TLS  _IOWR(TWT_MARK, 12, twt_tls_request)
/* 以目标进程的 APGAKey 执行 PACGA 指令。需 ARMv8.3 generic auth 硬件支持，不支持时 ok=0 */
#define EXEC_PACGA      _IOWR(TWT_MARK, 13, twt_pacga_request)



#define TWT_FILE_HIDE_DIRECTORY_MAX 256
#define TWT_FILE_HIDE_KEYWORD_MAX   128
#define TWT_FILE_HIDE_PATH_MAX      TWT_FILE_HIDE_DIRECTORY_MAX

/* Compatibility names retained for existing user-space callers. */
#ifndef FILE_HIDE_PATH_MAX
#define FILE_HIDE_PATH_MAX          TWT_FILE_HIDE_PATH_MAX
#endif
#ifndef FILE_HIDE_KEYWORD_MAX
#define FILE_HIDE_KEYWORD_MAX      TWT_FILE_HIDE_KEYWORD_MAX
#endif

struct twt_file_hide_config
{
    char directory[TWT_FILE_HIDE_DIRECTORY_MAX];
    char keyword[TWT_FILE_HIDE_KEYWORD_MAX];
    __u32 enabled;
};

struct twt_file_hide_status
{
    char directory[TWT_FILE_HIDE_DIRECTORY_MAX];
    char keyword[TWT_FILE_HIDE_KEYWORD_MAX];
    __u32 enabled;
    __u32 hook_active;
};

static_assert(sizeof(twt_file_hide_config) == 388,
              "unexpected file-hide config ioctl ABI size");
static_assert(sizeof(twt_file_hide_status) == 392,
              "unexpected file-hide status ioctl ABI size");

/* Compatibility names for callers that use the request-style API. */
using twt_file_hide_request = twt_file_hide_config;

/* 初始化文件隐藏子系统*/
#define FILE_HIDE_INIT   _IO(TWT_MARK, 34)
/* 设置隐藏规则：指定目录路径 + 关键字，匹配的目录条目将被过滤 */
#define FILE_HIDE_SET    _IOW(TWT_MARK, 31, struct twt_file_hide_config)
/* 清除当前隐藏规则并停止过滤 */
#define FILE_HIDE_CLEAR  _IO(TWT_MARK, 32)
/* 查询当前隐藏状态：返回已配置的 directory/keyword/enabled 以及 hook_active 标志 */
#define FILE_HIDE_STATUS _IOR(TWT_MARK, 33, struct twt_file_hide_status)
#define FILE_HIDE_CONFIG  FILE_HIDE_SET
#define FILE_HIDE_DISABLE FILE_HIDE_CLEAR

/* --- 多规则文件隐藏 ABI (commands 40-50) ---
   与单规则 FILE_HIDE_SET 不同，此接口支持同时添加多条隐藏路径。
   使用前需先调用 FILE_HIDE_INIT 初始化 hook。 */

#define FH_MAX_PATHNAME 256

struct fh_path_request {
    char pathname[FH_MAX_PATHNAME];
};

struct fh_counts {
    __u32 path_count;
    __u32 hooks_installed;
};

/* 添加一条隐藏路径规则。pathname 为完整路径，如 "/data/local/tmp/xxx" */
#define FH_ADD_PATH       _IOW(TWT_MARK, 40, struct fh_path_request)
/* 删除一条隐藏路径规则 */
#define FH_DEL_PATH       _IOW(TWT_MARK, 41, struct fh_path_request)
/* 清除所有多规则隐藏路径 */
#define FH_CLEAR_ALL      _IO(TWT_MARK, 49)
/* 查询已添加的路径数量和 hook 安装状态 */
#define FH_GET_COUNTS     _IOR(TWT_MARK, 50, struct fh_counts)


#define TWT_UDP_CAP_MAX_PAYLOAD 2048U   /* 单包最大 payload 长度 */
#define TWT_UDP_CAP_READ_MAX    32U     /* 单次 read 最多返回的包数 */
#define TWT_UDP_CAP_F_TRUNC     (1U << 0) /* flags: payload 因超过 max_payload 被截断 */

struct twt_udp_cap_packet {
    uint64_t seq;       /* 包序号，全局递增 */
    uint64_t ts_ns;     /* 内核态抓包时间戳(纳秒，ktime_get_ns) */
    uint32_t src_ip;    /* 源 IP (网络字节序) */
    uint32_t dst_ip;    /* 目的 IP (网络字节序) */
    uint16_t src_port;  /* 源端口 (网络字节序) */
    uint16_t dst_port;  /* 目的端口 (网络字节序) */
    uint16_t payload_len; /* 实际 payload 长度 (截断后) */
    uint16_t flags;     /* TWT_UDP_CAP_F_TRUNC 等标志 */
    uint32_t sock_uid;  /* socket 所属 uid */
    uint32_t reserved;
    uint8_t  payload[TWT_UDP_CAP_MAX_PAYLOAD];
};

struct twt_udp_cap_init_req {
    int32_t  pid;         /* 目标进程 pid，只抓该 uid 的 UDP 包 */
    uint32_t reserved0;
    uint16_t min_payload; /* payload 低于此长度的包被丢弃，0=不过滤 */
    uint16_t max_payload; /* payload 超过此长度截断并置 F_TRUNC，0=使用默认 2048 */
    uint32_t reserved1;
};

struct twt_udp_cap_read_req {
    uint64_t buf;        /* 用户空间 twt_udp_cap_packet 数组的指针 */
    uint32_t max_count;  /* buf 中最多容纳的包数，不超过 TWT_UDP_CAP_READ_MAX(32) */
    uint32_t out_count;  /* [输出] 实际写入的包数 */
    uint64_t overflow;   /* [输出] 因环形 buffer 满而丢弃的包总数 */
    uint64_t captured;   /* [输出] 已抓到的包总数 */
    uint32_t reserved;
};

#define TWT_UDP_CAP_BIND_ABI_VERSION 1U

/* 绑定到目标进程的指定 socket fd，只抓该 socket 的包。
   未 bind 时按 uid 匹配所有 UDP socket，bind 后精确匹配单个 socket。 */
struct twt_udp_cap_bind_req {
    uint32_t version;        /* 必须为 TWT_UDP_CAP_BIND_ABI_VERSION (1) */
    int32_t  pid;            /* 目标进程 pid */
    int32_t  target_fd;      /* 目标进程中的 socket fd 编号 */
    uint32_t flags;
    uint64_t out_generation; /* [输出] bind 世代号，每次重新 bind 递增 */
    uint64_t out_cutover_ns; /* [输出] 切换时间戳(纳秒)，此时间之前的包属于旧 socket */
    uint64_t reserved[2];
};

#define TWT_UDP_CAP_READ_ABI_VERSION 1U
#define TWT_UDP_CAP_STATE_RUNNING      (1U << 0) /* out_flags: 抓包正在运行 */
#define TWT_UDP_CAP_STATE_EXACT_BOUND  (1U << 1) /* out_flags: 已精确绑定到某个 socket */

/* read_v2 在 read_v1 基础上增加了 generation/cutover_ns/out_flags，
   用于在 bind 切换期间区分新旧 socket 的包 */
struct twt_udp_cap_read_v2_req {
    uint32_t version;      /* 必须为 TWT_UDP_CAP_READ_ABI_VERSION (1) */
    uint32_t reserved;
    uint64_t buf;          /* 用户空间 twt_udp_cap_packet 数组指针 */
    uint32_t max_count;    /* 最多读取的包数 */
    uint32_t out_count;    /* [输出] 实际返回的包数 */
    uint64_t overflow;     /* [输出] 丢弃的包总数 */
    uint64_t captured;     /* [输出] 已抓到的包总数 */
    uint64_t generation;   /* [输出] 当前 bind 世代号 */
    uint64_t cutover_ns;   /* [输出] 当前 bind 的切换时间戳 */
    uint32_t out_flags;    /* [输出] TWT_UDP_CAP_STATE_* 标志位 */
    uint32_t reserved2;
};

static_assert(sizeof(twt_udp_cap_packet) == 2088,
              "unexpected UDP cap packet ABI size");
static_assert(sizeof(twt_udp_cap_init_req) == 16,
              "unexpected UDP cap init ABI size");
static_assert(sizeof(twt_udp_cap_read_req) == 40,
              "unexpected UDP cap read ABI size");
static_assert(sizeof(twt_udp_cap_bind_req) == 48,
              "unexpected UDP cap bind ABI size");
static_assert(sizeof(twt_udp_cap_read_v2_req) == 64,
              "unexpected UDP cap read_v2 ABI size");

/* 开启 UDP 抓包，安装 kprobe hook */
#define UDP_CAP_ENABLE_CMD  _IOW(TWT_MARK, 60, twt_udp_cap_init_req)
/* 批量读取已抓到的包(v1) */
#define UDP_CAP_READ_CMD    _IOWR(TWT_MARK, 61, twt_udp_cap_read_req)
/* 停止抓包并卸载 hook */
#define UDP_CAP_STOP_CMD    _IO(TWT_MARK, 62)
/* 绑定到目标进程的指定 socket fd，从 uid 粗匹配切换为精确匹配 */
#define UDP_CAP_BIND_FD_CMD _IOWR(TWT_MARK, 63, twt_udp_cap_bind_req)
/* 批量读取已抓到的包(v2)，额外返回 generation/cutover/flags */
#define UDP_CAP_READ_V2_CMD _IOWR(TWT_MARK, 64, twt_udp_cap_read_v2_req)

/* --- 硬件断点 ABI ---
   利用 ARM64 硬件断点/观察点寄存器(DBGBCR/DBGWCR)实现进程级断点。
   使用流程: BP_INIT_CMD → BP_INST(安装) → BP_GET_HIT_COUNT/BP_GET_HIT_ITEMS(获取命中)
             → BP_MODIFY(修改寄存器) → BP_UNINST(卸载)
   断点触发时内核侧保存完整的 pt_regs + NEON 寄存器快照。 */

/* 初始化断点子系统。仅需调用一次，重复调用返回 -EALREADY */
#define BP_INIT_CMD        _IO(TWT_MARK, 19)
/* 检查断点子系统是否已初始化。已初始化返回 0，否则 -EAGAIN */
#define BP_CHECK_INITED    _IO(TWT_MARK, 30)
/* 查询当前 CPU 支持的硬件断点寄存器数量(DBGBCR)，返回值即数量 */
#define BP_GET_NUM_BRPS    _IO(TWT_MARK, 20)
/* 查询当前 CPU 支持的硬件观察点寄存器数量(DBGWCR)，返回值即数量 */
#define BP_GET_NUM_WRPS    _IO(TWT_MARK, 21)
/* 在目标进程指定地址安装断点/观察点。传入 bp_inst_args，返回 handle(args.addr 回写) */
#define BP_INST            _IOWR(TWT_MARK, 22, char *)
/* 卸载一个断点/观察点。传入 handle */
#define BP_UNINST          _IOW(TWT_MARK, 23, char *)
/* 暂停一个断点，不卸载但停止触发 */
#define BP_SUSPEND         _IOW(TWT_MARK, 24, char *)
/* 恢复一个已暂停的断点 */
#define BP_RESUME          _IOW(TWT_MARK, 25, char *)
/* 获取断点命中统计。返回总命中次数和当前 ring buffer 中的记录数 */
#define BP_GET_HIT_COUNT   _IOWR(TWT_MARK, 26, char *)
/* 修改断点触发时的寄存器覆写规则。可设置目标线程在断点命中后 x0-x30/sp/pc/pstate/v0-v31 的值 */
#define BP_MODIFY          _IOW(TWT_MARK, 27, char *)
/* 批量读取断点命中记录(bp_hit_item)，包含命中地址、时间戳、完整寄存器快照 */
#define BP_GET_HIT_ITEMS   _IOWR(TWT_MARK, 28, char *)

/* 观察点监控长度(字节)，对应 DBGWCR.BAS 位域 */
#define HW_BREAKPOINT_LEN_1 1
#define HW_BREAKPOINT_LEN_2 2
#define HW_BREAKPOINT_LEN_3 3
#define HW_BREAKPOINT_LEN_4 4
#define HW_BREAKPOINT_LEN_5 5
#define HW_BREAKPOINT_LEN_6 6
#define HW_BREAKPOINT_LEN_7 7
#define HW_BREAKPOINT_LEN_8 8

/* 断点/观察点类型，用于 bp_inst_args.bp_type */
#define HW_BREAKPOINT_EMPTY   0
#define HW_BREAKPOINT_R       1   /* 读观察点 */
#define HW_BREAKPOINT_W       2   /* 写观察点 */
#define HW_BREAKPOINT_RW      (HW_BREAKPOINT_R | HW_BREAKPOINT_W) /* 读写观察点 */
#define HW_BREAKPOINT_X       4   /* 执行断点 */

/* 寄存器覆写掩码，用于 bp_inst_args.reg_modify_mask / bp_modify_args.reg_modify_mask */
#define REG_MODIFY_X(N)     (1ULL << (N))  /* 通用寄存器 x0-x30, N=0..30 */
#define REG_MODIFY_SP     (1ULL << 31)     /* 栈指针 SP */
#define REG_MODIFY_PC     (1ULL << 32)     /* 程序计数器 PC */
#define REG_MODIFY_PSTATE (1ULL << 33)     /* 处理器状态 PSTATE */

/* bp_inst_args.flags: 启用命中记录，命中时保存完整寄存器快照到 ring buffer */
#define BP_FLAG_RECORD    0x1

/* 断点命中时保存的完整寄存器快照（与内核 struct pt_regs 布局对齐，附加 NEON） */
#pragma pack(1)
struct bp_user_pt_regs
{
    uint64_t regs[31];     /* x0-x30 通用寄存器 */
    uint64_t sp;           /* 栈指针 */
    uint64_t pc;           /* 程序计数器 */
    uint64_t pstate;       /* 处理器状态寄存器 */
    uint64_t orig_x0;      /* 系统调用前的 x0 值 */
    uint64_t syscallno;    /* 系统调用号 */
    __uint128_t vregs[32]; /* v0-v31 NEON/浮点寄存器 */
};

/* 单次断点命中记录 */
struct bp_hit_item
{
    uint64_t task_id;   /* 命中线程的 tid */
    uint64_t hit_addr;  /* 触发断点的地址 */
    uint64_t hit_time;  /* 命中时间戳(纳秒) */
    struct bp_user_pt_regs regs_info; /* 命中瞬间的完整寄存器快照 */
};

/* BP_GET_HIT_COUNT 的参数 */
struct bp_get_hit_count_arg
{
    uint64_t handle;             /* [输入] 断点 handle */
    uint64_t hit_total_count;    /* [输出] 总命中次数(含已被覆盖的) */
    uint64_t hit_item_arr_count; /* [输出] ring buffer 中当前可读的记录数 */
};

/* BP_GET_HIT_ITEMS 的参数 */
struct bp_get_hit_items_args
{
    uint64_t handle;          /* [输入] 断点 handle */
    uint64_t user_buffer_ptr; /* [输入] 用户空间 bp_hit_item 数组指针 */
    uint64_t max_bytes;       /* [输入] 用户 buffer 总字节数 */
    uint64_t items_copied;    /* [输出] 实际拷贝的记录数 */
};

/* BP_INST 的参数：安装断点/观察点 */
struct bp_inst_args
{
    int32_t pid;                /* 目标进程 pid */
    uint64_t addr;              /* [输入] 断点地址 / [输出] 安装成功后回写 handle */
    uint32_t bp_len;            /* 观察点长度，HW_BREAKPOINT_LEN_1..8；执行断点固定为 4 */
    uint32_t bp_type;           /* HW_BREAKPOINT_X / R / W / RW */
    uint64_t reg_modify_mask;   /* 命中时覆写的通用寄存器掩码 (REG_MODIFY_X/SP/PC/PSTATE) */
    uint64_t fp_reg_modify_mask;/* 命中时覆写的 NEON 寄存器掩码 (bit N = vN) */
    uint64_t regs_to_set_ptr;   /* 指向 bp_user_pt_regs 的指针，包含要覆写的值 */
    uint32_t flags;             /* BP_FLAG_RECORD: 启用命中记录 */
};

/* BP_MODIFY 的参数：修改已安装断点的寄存器覆写规则 */
struct bp_modify_args
{
    uint64_t handle;             /* 断点 handle */
    uint64_t reg_modify_mask;    /* 新的通用寄存器覆写掩码 */
    uint64_t fp_reg_modify_mask; /* 新的 NEON 寄存器覆写掩码 */
    uint64_t regs_to_set_ptr;    /* 指向新的 bp_user_pt_regs 的指针 */
};
#pragma pack()

/* GET_THREAD_TLS 的参数：读取目标线程的 TPIDR_EL0 (线程局部存储基址) */
struct twt_tls_request
{
    int32_t pid;         /* [输入] 目标进程 pid */
    int32_t tid;         /* [输入] 目标线程 tid */
    uint64_t tls_value;  /* [输出] TPIDR_EL0 的值 */
    int32_t result;      /* [输出] 内核返回码，0=成功 */
    uint32_t reserved;
};

/* EXEC_PACGA 的参数：借用目标进程的 APGAKey 执行 PACGA(value, modifier)
   用于计算 PAC 签名，常见场景：验证目标进程的指针认证签名值 */
struct twt_pacga_request
{
    int32_t pid;           /* [输入] 目标进程 pid (使用其 APGAKey_EL1) */
    uint32_t reserved0;
    uint64_t value;        /* [输入] PACGA 第一个操作数 */
    uint64_t modifier;     /* [输入] PACGA 第二个操作数(上下文/盐值) */
    uint64_t result_pac;   /* [输出] PACGA 计算结果 */
    int32_t ok;            /* [输出] 1=成功，0=硬件不支持 generic auth */
    uint32_t reserved1;
};

static_assert(sizeof(twt_tls_request) == 24, "unexpected TLS ioctl ABI size");
static_assert(sizeof(twt_pacga_request) == 40, "unexpected PACGA ioctl ABI size");

/* 断点寄存器覆写批量构建器。链式调用设置要覆写的寄存器值，然后传给 bp_inst 或 bp_apply。
   示例：bp_reg_batch batch; batch.x(0, 0x1234).x(1, 0x5678).pc(new_pc);
         driver.bp_inst(pid, addr, HW_BREAKPOINT_LEN_4, HW_BREAKPOINT_X, batch); */
struct bp_reg_batch
{
    bp_user_pt_regs regs = {};
    uint64_t reg_mask = 0;
    uint64_t fp_mask = 0;

    bp_reg_batch &x(int idx, uint64_t val)
    {
        if (idx >= 0 && idx <= 30) {
            regs.regs[idx] = val;
            reg_mask |= 1ULL << idx;
        }
        return *this;
    }

    bp_reg_batch &sp(uint64_t val)
    {
        regs.sp = val;
        reg_mask |= REG_MODIFY_SP;
        return *this;
    }

    bp_reg_batch &pc(uint64_t val)
    {
        regs.pc = val;
        reg_mask |= REG_MODIFY_PC;
        return *this;
    }

    bp_reg_batch &pstate(uint64_t val)
    {
        regs.pstate = val;
        reg_mask |= REG_MODIFY_PSTATE;
        return *this;
    }

    bp_reg_batch &vf(int idx, float val)
    {
        if (idx >= 0 && idx <= 31) {
            __uint128_t v = 0;
            memcpy(&v, &val, sizeof(float));
            regs.vregs[idx] = v;
            fp_mask |= 1ULL << idx;
        }
        return *this;
    }

    bp_reg_batch &vd(int idx, double val)
    {
        if (idx >= 0 && idx <= 31) {
            __uint128_t v = 0;
            memcpy(&v, &val, sizeof(double));
            regs.vregs[idx] = v;
            fp_mask |= 1ULL << idx;
        }
        return *this;
    }

    bp_reg_batch &reset()
    {
        memset(&regs, 0, sizeof(regs));
        reg_mask = 0;
        fp_mask = 0;
        return *this;
    }

    bool empty() const { return reg_mask == 0 && fp_mask == 0; }
};


class c_driver
{
private:
    int fd = -1;
    pid_t pid = -1;

    /* 通用 ioctl 请求结构，对应内核侧 struct twt_request */
    typedef struct _request
    {
        pid_t pid;
        uintptr_t addr;
        void *buffer;
        size_t size;
    } request, *Prequest;

    typedef struct _touch_event_base
    {
        int slot;
        int x;
        int y;
    } touch_event_base, *Ptouch_event_base;

    /* 陀螺仪配置，x/y 实际存储 float 值的位表示(通过 memcpy 转换) */
    typedef struct gyro_config {
        uint32_t enable;
        uint32_t x;
        uint32_t y;
    } gyro_config, *Pgyro_config;


    __attribute__((visibility("hidden"))) int getFd(const char *str)
    {
        DIR *dir;
        struct dirent *entry;
        char path[PATH_MAX], link[PATH_MAX];
        int found_fd = -1;

        dir = opendir("/proc/self/fd");
        if (!dir)
        {
            return -1;
        }

        while ((entry = readdir(dir)) != NULL)
        {
            if (strcmp(entry->d_name, ".") == 0 || strcmp(entry->d_name, "..") == 0)
            {
                continue;
            }

            snprintf(path, sizeof(path), "/proc/self/fd/%s", entry->d_name);

            ssize_t len = readlink(path, link, sizeof(link) - 1);
            if (len == -1)
            {
                continue;
            }
            link[len] = '\0';

            if (strstr(link, str) != NULL && strstr(link, "anon_inode:") != NULL)
            {
                found_fd = atoi(entry->d_name);
                break;
            }
        }
        closedir(dir);

        return found_fd;
    }
   
public:
    c_driver()
    {
        fd = -1;
        MY_CALL(0x114514, 0x1919810, 0x2778, &fd);
        if (fd < 0)
            fd = getFd("TwT_driver");
        if (fd < 0)
        {
            printf("驱动对接失败\n");
            exit(0);
        } else {
            printf("驱动对接成功\n");
        }

        int choice = -1;

        printf("\n===== 陀螺仪初始化 =====\n");
        printf("0: tracepoint 方式\n");
        printf("1: uprobe 方式\n");
        printf("2: 不启用陀螺仪\n");
        printf("请选择: ");
        scanf("%d", &choice);
        if (choice >= 0 && choice <= 1) {
            if (gyro_init(choice))
                printf("陀螺仪初始化成功 (模式 %d)\n", choice);
            else
                printf("陀螺仪初始化失败\n");
        } else {
            printf("跳过陀螺仪初始化\n");
        }

        printf("\n===== 触摸初始化 =====\n");

        touch_device_list devlist = {};
        int dev_count = touch_list_devices(&devlist);
        if (dev_count > 0) {
            printf("发现 %d 个触摸设备:\n", dev_count);
            for (int i = 0; i < dev_count; i++) {
                printf("  [%d] %s (bus=%d vendor=%d product=%d version=%d)\n",
                       devlist.devices[i].index,
                       devlist.devices[i].name,
                       devlist.devices[i].bus,
                       devlist.devices[i].vendor,
                       devlist.devices[i].product,
                       devlist.devices[i].version);
            }
        } else {
            printf("未发现触摸设备 (枚举失败或无设备)\n");
        }

        int dev_idx = 0;
        if (dev_count > 1) {
            printf("请选择触摸设备 [0-%d]: ", dev_count - 1);
            scanf("%d", &dev_idx);
            if (dev_idx < 0 || dev_idx >= dev_count)
                dev_idx = 0;
        }

        printf("0: 触摸模式 0 (fops hook)\n");
        printf("1: 触摸模式 1 (kprobe注入)\n");
        printf("2: 不启用触摸\n");
        printf("请选择: ");
        scanf("%d", &choice);
        if (choice >= 0 && choice <= 1) {
            if (touch_init(choice, dev_idx))
                printf("触摸初始化成功 (模式=%d 设备=%d)\n", choice, dev_idx);
            else
                printf("触摸初始化失败: %s\n", strerror(errno));
        } else {
            printf("跳过触摸初始化\n");
        }
    }

    ~c_driver()
    {
        if (fd >= 0)
        {
            close(fd);
        }
    }

    /* 检查驱动是否已成功连接 */
    bool is_ready() const
    {
        return fd >= 0;
    }

    /* 设定目标进程 pid。后续 read/write/get_module_base 等操作均针对此进程 */
    bool initialize(pid_t pid)
    {
        if (pid <= 0)
            return false;
        this->pid = pid;
        return true;
    }

    /* 读取目标进程内存(v1)。*/
    bool read(uintptr_t addr, void *buffer, size_t size)
    {
        request req = {};
        if (fd < 0 || pid <= 0)
            return false;

        addr &= 0xFFFFFFFFFFFF;
        req.pid = pid;
        req.addr = addr;
        req.buffer = buffer;
        req.size = size;

        if (ioctl(fd, READ_MEM, &req) != 0)
        {
            return false;
        }
        return true;
    }

    /* 模板读取：driver.read<int>(addr) 返回指定类型的值，失败返回零初始化值 */
    template <typename T>
    T read(uintptr_t addr)
    {
        T res;
        if (read(addr, &res, sizeof(T)))
            return res;
        return {};
    }

    /* 读取目标进程内存(v2)。*/
    bool read_v2(uintptr_t addr, void *buffer, size_t size)
    {
        request req = {};
        if (fd < 0 || pid <= 0)
            return false;

        addr &= 0xFFFFFFFFFFFF;
        req.pid = pid;
        req.addr = addr;
        req.buffer = buffer;
        req.size = size;

        if (ioctl(fd, READ_MEM_V2, &req) != 0)
        {
            return false;
        }
        return true;
    }

    template <typename T>
    T read_v2(uintptr_t addr)
    {
        T res;
        if (read_v2(addr, &res, sizeof(T)))
            return res;
        return {};
    }

    /* 写入目标进程内存。*/
    bool write(uintptr_t addr, void *buffer, size_t size)
    {
        request req = {};
        if (fd < 0 || pid <= 0)
            return false;

        addr &= 0xFFFFFFFFFFFF;
        req.pid = this->pid;
        req.addr = addr;
        req.buffer = buffer;
        req.size = size;
        
        if (ioctl(fd, WRITE_MEM, &req) != 0)
        {
            return false;
        }
        return true;
    }

    template <typename T>
    T write(uintptr_t addr)
    {
        T res;
        if (write(addr, &res, sizeof(T)))
            return res;
        return {};
    }

    /* 通过进程名获取 pid */
    pid_t get_name_pid(const char *name)
    {
        request req = {};
        char buf[0x100];
        if (fd < 0 || !name)
            return -1;

        snprintf(buf, sizeof(buf), "%s", name);
        req.pid = 0;
        req.buffer = buf;

        if(ioctl(fd, GET_PID, &req) != 0)
        {
            return -1;
        }
        return req.pid;
    }

    /* 获取目标进程中指定模块的加载基址。 */
    uintptr_t get_module_base(const char *name)
    {
        request req = {};
        char buf[0x100];
        if (fd < 0 || pid <= 0 || !name)
            return 0;

        snprintf(buf, sizeof(buf), "%s", name);
        req.pid = this->pid;
        req.addr = 0;
        req.buffer = buf;

        if (ioctl(fd, MODULE_BASE, &req) != 0)
        {
            return 0;
        }
        return req.addr;
    }
    
    /* 获取目标进程中指定模块的 bss 段地址。 */
    uintptr_t get_module_bss(const char *name)
    {
        request req = {};
        char buf[0x100];
        if (fd < 0 || pid <= 0 || !name)
            return 0;

        snprintf(buf, sizeof(buf), "%s", name);
        req.pid = this->pid;
        req.addr = 0;
        req.buffer = buf;

        if (ioctl(fd, MODULE_BSS, &req) != 0)
        {
            return 0;
        }
        return req.addr;
    }

    /* 枚举系统所有触摸输入设备。 */
    int touch_list_devices(touch_device_list *list)
    {
        if (fd < 0 || !list) {
            errno = EINVAL;
            return -1;
        }
        memset(list, 0, sizeof(*list));
        if (ioctl(fd, TOUCH_LIST_DEVICES, list) != 0)
            return -1;
        return list->count;
    }

    /* 初始化触摸模拟。*/
    bool touch_init(int touch_mode, int device_index = 0)
    {
        touch_event_base teb = {};
        if (fd < 0)
            return false;
        if (touch_mode > 1 || touch_mode < 0) {
            printf("不支持的触摸模式\n");
            return false;
        }
        teb.slot = touch_mode;
        teb.x = device_index;
        if (ioctl(fd, TOUCH_INIT, &teb) != 0)
        {
            if (errno == EALREADY) {
                printf("触摸已开启，当前模式: %d\n", teb.slot);
                return true;
            }
            return false;
        }
        return true;
    }

    /* 模拟触摸按下。slot=触控点编号(支持多点触控), x/y=屏幕像素坐标 */
    bool touch_down(int slot, int x, int y)
    {
        touch_event_base teb = {};
        if (fd < 0 || slot < 0)
            return false;

        teb.slot = slot;
        teb.x = x;
        teb.y = y;
        
        if (ioctl(fd, TOUCH_DOWN, &teb) != 0)
        {
            return false;
        }
        return true;
    }

    /* 模拟触摸抬起。slot=要释放的触控点编号 */
    bool touch_up(int slot)
    {
        touch_event_base teb = {};
        if (fd < 0 || slot < 0)
            return false;

        teb.slot = slot;
        teb.x = 0;
        teb.y = 0;

        if (ioctl(fd, TOUCH_UP, &teb) != 0)
        {
            return false;
        }
        return true;
    }

    /* 初始化陀螺仪 hook。 */
    bool gyro_init(int method)
    {
        int current_method = method;
        if (fd < 0)
            return false;
        if (method < 0 || method > 1) {
            printf("不支持的陀螺仪模式\n");
            return false;
        }
        if (ioctl(fd, GYRO_INIT, &current_method) != 0)
        {
            if (errno == EALREADY) {
                printf("陀螺仪已开启，当前模式: %d\n", current_method);
                return true;
            }
            return false;
        }
        return true;
    }

    /* 设置陀螺仪覆写值。x/y 为 float 类型的角速度值，通过 memcpy 以 uint32_t 传入内核。
       启用后内核侧在 sensor 数据上报时用这组值替换真实陀螺仪读数 */
    bool gyro_modify(float x, float y)
    {
        gyro_config config = {};
        if (fd < 0)
            return false;

        config.enable = 1;
        memcpy(&config.x, &x, sizeof(uint32_t));
        memcpy(&config.y, &y, sizeof(uint32_t));

        if (ioctl(fd, GYRO_CONFIG, &config) != 0)
        {
            return false;
        }
        
        return true;
    }

    /* 关闭陀螺仪覆写，恢复上报真实传感器数据 */
    bool gyro_disable()
    {
        gyro_config config = {};
        if (fd < 0)
            return false;

        config.enable = 0;
        config.x = 0;
        config.y = 0;

        if (ioctl(fd, GYRO_CONFIG, &config) != 0)
        {
            return false;
        }
        return true;
    }

    /* 初始化文件隐藏子系统。仅需调用一次 */
    bool file_hide_init()
    {
        if (fd < 0) {
            errno = EBADF;
            return false;
        }
        return ioctl(fd, FILE_HIDE_INIT, 0) == 0;
    }

    /* 设置单规则文件隐藏。 */
    bool file_hide_set(const char *directory, const char *keyword,
                       bool enabled = true)
    {
        twt_file_hide_config config = {};
        if (fd < 0 || !directory || !keyword) {
            errno = EINVAL;
            return false;
        }

        const size_t directory_len = strnlen(directory, sizeof(config.directory));
        const size_t keyword_len = strnlen(keyword, sizeof(config.keyword));
        if (directory_len == 0 || keyword_len == 0) {
            errno = EINVAL;
            return false;
        }
        if (directory_len >= sizeof(config.directory) ||
            keyword_len >= sizeof(config.keyword)) {
            errno = ENAMETOOLONG;
            return false;
        }

        memcpy(config.directory, directory, directory_len);
        memcpy(config.keyword, keyword, keyword_len);
        config.enabled = enabled ? 1U : 0U;
        return ioctl(fd, FILE_HIDE_SET, &config) == 0;
    }

    /* 清除单规则隐藏配置并停止过滤 */
    bool file_hide_clear()
    {
        if (fd < 0) {
            errno = EBADF;
            return false;
        }
        return ioctl(fd, FILE_HIDE_CLEAR, 0) == 0;
    }

    /* 便捷接口：enabled=true 时等同 file_hide_set，enabled=false 时等同 file_hide_clear */
    bool file_hide(const char *directory, const char *keyword,
                   bool enabled = true)
    {
        if (!enabled)
            return file_hide_clear();
        return file_hide_set(directory, keyword, true);
    }

    /* 查询当前文件隐藏状态：已配置的目录/关键字、是否启用、hook 是否活跃 */
    bool file_hide_status(twt_file_hide_status *status)
    {
        if (fd < 0 || !status) {
            errno = EINVAL;
            return false;
        }
        memset(status, 0, sizeof(*status));
        return ioctl(fd, FILE_HIDE_STATUS, status) == 0;
    }

    /* Keep the pre-status-ABI request usable for callers that only need the
     * configured directory, keyword, and enabled bit. */
    bool file_hide_status(twt_file_hide_request *status)
    {
        twt_file_hide_status current = {};

        if (!status) {
            errno = EINVAL;
            return false;
        }
        if (!file_hide_status(&current))
            return false;
        memset(status, 0, sizeof(*status));
        memcpy(status->directory, current.directory,
               sizeof(status->directory));
        memcpy(status->keyword, current.keyword, sizeof(status->keyword));
        status->enabled = current.enabled;
        return true;
    }

    twt_file_hide_status file_hide_status()
    {
        twt_file_hide_status status = {};
        file_hide_status(&status);
        return status;
    }

    /* --- 多规则文件隐藏 API ---
       与单规则不同，支持同时添加多条完整路径。需先调用 file_hide_init() */

    /* 添加一条隐藏路径。pathname 为完整路径，如 "/data/local/tmp/module.ko" */
    bool fh_add_path(const char *pathname)
    {
        fh_path_request req = {};
        if (fd < 0 || !pathname) { errno = EINVAL; return false; }
        strncpy(req.pathname, pathname, sizeof(req.pathname) - 1);
        return ioctl(fd, FH_ADD_PATH, &req) == 0;
    }

    /* 删除一条已添加的隐藏路径 */
    bool fh_del_path(const char *pathname)
    {
        fh_path_request req = {};
        if (fd < 0 || !pathname) { errno = EINVAL; return false; }
        strncpy(req.pathname, pathname, sizeof(req.pathname) - 1);
        return ioctl(fd, FH_DEL_PATH, &req) == 0;
    }

    /* 清除所有多规则隐藏路径 */
    bool fh_clear_all()
    {
        if (fd < 0) { errno = EBADF; return false; }
        return ioctl(fd, FH_CLEAR_ALL, 0) == 0;
    }

    /* 查询多规则隐藏状态：已添加的路径数量和 hook 安装标志 */
    bool fh_get_counts(fh_counts *counts)
    {
        if (fd < 0 || !counts) { errno = EINVAL; return false; }
        memset(counts, 0, sizeof(*counts));
        return ioctl(fd, FH_GET_COUNTS, counts) == 0;
    }

    fh_counts fh_get_counts()
    {
        fh_counts c = {};
        fh_get_counts(&c);
        return c;
    }

    /* 读取目标线程的 TLS 基址(TPIDR_EL0)。 */
    bool get_thread_tls(pid_t target_pid, pid_t target_tid, uint64_t *tls_value)
    {
        twt_tls_request req = {};
        if (fd < 0 || target_pid <= 0 || !tls_value) {
            errno = EINVAL;
            return false;
        }

        req.pid = target_pid;
        req.tid = target_tid;
        if (ioctl(fd, GET_THREAD_TLS, &req) != 0)
            return false;
        if (req.result != 0) {
            errno = -req.result;
            return false;
        }

        *tls_value = req.tls_value;
        return true;
    }


    bool exec_pacga(pid_t target_pid, uint64_t value, uint64_t modifier,
                    uint64_t *result_pac)
    {
        twt_pacga_request req = {};
        if (fd < 0 || target_pid <= 0 || !result_pac) {
            errno = EINVAL;
            return false;
        }

        req.pid = target_pid;
        req.value = value;
        req.modifier = modifier;
        if (ioctl(fd, EXEC_PACGA, &req) != 0)
            return false;
        if (!req.ok) {
            errno = EIO;
            return false;
        }

        *result_pac = req.result_pac;
        return true;
    }

    /* 检查断点子系统是否已初始化。已初始化返回 true */
    bool bp_check_inited()
    {
        if (fd < 0)
            return false;
        return ioctl(fd, BP_CHECK_INITED, 0) == 0;
    }

    /* 初始化断点子系统。注册硬件断点 step handler，仅需调用一次 */
    bool bp_init_driver()
    {
        if (fd < 0)
            return false;
        return ioctl(fd, BP_INIT_CMD, 0) == 0;
    }

    /* 查询 CPU 支持的硬件执行断点寄存器数量(通常 2-6 个) */
    int bp_get_num_brps()
    {
        if (fd < 0)
            return -1;
        return ioctl(fd, BP_GET_NUM_BRPS, 0);
    }

    /* 查询 CPU 支持的硬件观察点寄存器数量(通常 2-4 个) */
    int bp_get_num_wrps()
    {
        if (fd < 0)
            return -1;
        return ioctl(fd, BP_GET_NUM_WRPS, 0);
    }

    /* 安装硬件断点/观察点。
       target_pid: 目标进程 pid
       addr: 断点地址
       bp_len: 观察点监控字节数(HW_BREAKPOINT_LEN_1..8)，执行断点用 4
       bp_type: HW_BREAKPOINT_X(执行) / R(读) / W(写) / RW(读写)
       reg_modify_mask/fp_reg_modify_mask: 命中时自动覆写的寄存器掩码
       regs_to_set: 要覆写的值
       flags: BP_FLAG_RECORD 启用命中记录
       返回 handle(非零=成功)，后续用 handle 操作该断点 */
    uint64_t bp_inst(pid_t target_pid, uint64_t addr, uint32_t bp_len,
                     uint32_t bp_type, uint64_t reg_modify_mask = 0,
                     uint64_t fp_reg_modify_mask = 0,
                     struct bp_user_pt_regs *regs_to_set = nullptr,
                     uint32_t flags = 0)
    {
        struct bp_inst_args args = {};
        if (fd < 0)
            return 0;

        args.pid = target_pid;
        args.addr = addr;
        args.bp_len = bp_len;
        args.bp_type = bp_type;
        args.reg_modify_mask = reg_modify_mask;
        args.fp_reg_modify_mask = fp_reg_modify_mask;
        args.regs_to_set_ptr = (uint64_t)regs_to_set;
        args.flags = flags;

        if (ioctl(fd, BP_INST, &args) != 0)
            return 0;

        return args.addr;
    }

    /* bp_inst 的 bp_reg_batch 便捷重载 */
    uint64_t bp_inst(pid_t target_pid, uint64_t addr, uint32_t bp_len,
                     uint32_t bp_type, bp_reg_batch &batch,
                     uint32_t flags = 0)
    {
        return bp_inst(target_pid, addr, bp_len, bp_type,
                       batch.reg_mask, batch.fp_mask,
                       batch.empty() ? nullptr : &batch.regs, flags);
    }

    /* 卸载断点/观察点。释放硬件寄存器 */
    bool bp_uninst(uint64_t handle)
    {
        if (fd < 0 || !handle)
            return false;
        return ioctl(fd, BP_UNINST, &handle) == 0;
    }

    /* 暂停断点，保留配置但停止触发 */
    bool bp_suspend(uint64_t handle)
    {
        if (fd < 0 || !handle)
            return false;
        return ioctl(fd, BP_SUSPEND, &handle) == 0;
    }

    /* 恢复已暂停的断点 */
    bool bp_resume(uint64_t handle)
    {
        if (fd < 0 || !handle)
            return false;
        return ioctl(fd, BP_RESUME, &handle) == 0;
    }

    /* 获取断点命中统计。total_count=总命中次数, item_arr_count=ring buffer 中可读记录数 */
    bool bp_get_hit_count(uint64_t handle, uint64_t *total_count,
                          uint64_t *item_arr_count)
    {
        struct bp_get_hit_count_arg arg = {};
        if (fd < 0 || !handle)
            return false;

        arg.handle = handle;
        if (ioctl(fd, BP_GET_HIT_COUNT, &arg) != 0)
            return false;

        if (total_count)
            *total_count = arg.hit_total_count;
        if (item_arr_count)
            *item_arr_count = arg.hit_item_arr_count;
        return true;
    }

    /* 修改断点的寄存器覆写规则。可在运行时更改命中后自动设置的寄存器值 */
    bool bp_modify(uint64_t handle, uint64_t reg_modify_mask,
                   uint64_t fp_reg_modify_mask,
                   struct bp_user_pt_regs *regs_to_set)
    {
        struct bp_modify_args args = {};
        if (fd < 0 || !handle)
            return false;

        args.handle = handle;
        args.reg_modify_mask = reg_modify_mask;
        args.fp_reg_modify_mask = fp_reg_modify_mask;
        args.regs_to_set_ptr = (uint64_t)regs_to_set;

        return ioctl(fd, BP_MODIFY, &args) == 0;
    }

    /* 批量读取断点命中记录。每条记录包含 tid、命中地址、时间戳和完整寄存器快照。
       返回实际拷贝的记录数 */
    size_t bp_get_hit_items(uint64_t handle, struct bp_hit_item *buffer,
                            size_t max_bytes)
    {
        struct bp_get_hit_items_args args = {};
        if (fd < 0 || !handle || !buffer || max_bytes == 0)
            return 0;

        args.handle = handle;
        args.user_buffer_ptr = (uint64_t)buffer;
        args.max_bytes = max_bytes;
        args.items_copied = 0;

        if (ioctl(fd, BP_GET_HIT_ITEMS, &args) != 0)
            return 0;

        return (size_t)args.items_copied;
    }

    /* 便捷接口：获取断点命中记录，返回 vector。先查数量再批量读取 */
    std::vector<bp_hit_item> bp_get_hits(uint64_t handle, size_t max_items = 100)
    {
        std::vector<bp_hit_item> result;
        if (fd < 0 || !handle || max_items == 0)
            return result;

        uint64_t total = 0, arr_count = 0;
        if (!bp_get_hit_count(handle, &total, &arr_count) || arr_count == 0)
            return result;

        size_t count = (arr_count < max_items) ? (size_t)arr_count : max_items;
        result.resize(count);
        size_t copied = bp_get_hit_items(handle, result.data(), count * sizeof(bp_hit_item));
        result.resize(copied);
        return result;
    }

    /* 设置断点命中时覆写单个通用寄存器。reg_idx: 0-30 对应 x0-x30 */
    bool bp_set_reg(uint64_t handle, int reg_idx, uint64_t value)
    {
        if (reg_idx < 0 || reg_idx > 30)
            return false;
        struct bp_user_pt_regs regs = {};
        regs.regs[reg_idx] = value;
        return bp_modify(handle, 1ULL << reg_idx, 0, &regs);
    }

    /* 批量设置断点命中时覆写多个通用寄存器。示例: bp_set_regs(h, {{0, val0}, {1, val1}}) */
    bool bp_set_regs(uint64_t handle, std::initializer_list<std::pair<int, uint64_t>> regs)
    {
        struct bp_user_pt_regs pt_regs = {};
        uint64_t mask = 0;
        for (const auto &r : regs) {
            if (r.first < 0 || r.first > 30)
                continue;
            pt_regs.regs[r.first] = r.second;
            mask |= 1ULL << r.first;
        }
        if (mask == 0)
            return false;
        return bp_modify(handle, mask, 0, &pt_regs);
    }

    /* 从命中记录中读取通用寄存器值。reg_idx: 0-30 */
    static uint64_t get_xregs(const bp_hit_item &hit, int reg_idx)
    {
        if (reg_idx < 0 || reg_idx > 30)
            return 0;
        return hit.regs_info.regs[reg_idx];
    }

    /* 从命中记录中读取 NEON 寄存器的 float 值(取 128-bit 寄存器的低 32 位) */
    static float get_vregs_float(const bp_hit_item &hit, int vreg_idx)
    {
        float val = 0;
        if (vreg_idx < 0 || vreg_idx > 31)
            return val;
        memcpy(&val, &hit.regs_info.vregs[vreg_idx], sizeof(float));
        return val;
    }

    /* 从命中记录中读取 NEON 寄存器的 double 值(取 128-bit 寄存器的低 64 位) */
    static double get_vregs_double(const bp_hit_item &hit, int vreg_idx)
    {
        double val = 0;
        if (vreg_idx < 0 || vreg_idx > 31)
            return val;
        memcpy(&val, &hit.regs_info.vregs[vreg_idx], sizeof(double));
        return val;
    }

    /* 从命中记录中读取 PC 值(断点触发时的指令地址) */
    static uint64_t get_pc(const bp_hit_item &hit)
    {
        return hit.regs_info.pc;
    }

    /* 从命中记录中读取 PSTATE 值 */
    static uint64_t get_pstate(const bp_hit_item &hit)
    {
        return hit.regs_info.pstate;
    }

    /* 设置断点命中时覆写单个 NEON 寄存器的 float 值 */
    bool bp_set_vreg_float(uint64_t handle, int vreg_idx, float value)
    {
        if (vreg_idx < 0 || vreg_idx > 31)
            return false;
        struct bp_user_pt_regs regs = {};
        __uint128_t v = 0;
        memcpy(&v, &value, sizeof(float));
        regs.vregs[vreg_idx] = v;
        return bp_modify(handle, 0, 1ULL << vreg_idx, &regs);
    }

    /* 设置断点命中时覆写单个 NEON 寄存器的 double 值 */
    bool bp_set_vreg_double(uint64_t handle, int vreg_idx, double value)
    {
        if (vreg_idx < 0 || vreg_idx > 31)
            return false;
        struct bp_user_pt_regs regs = {};
        __uint128_t v = 0;
        memcpy(&v, &value, sizeof(double));
        regs.vregs[vreg_idx] = v;
        return bp_modify(handle, 0, 1ULL << vreg_idx, &regs);
    }

    /* 批量设置断点命中时覆写多个 NEON float 寄存器 */
    bool bp_set_vregs_float(uint64_t handle, std::initializer_list<std::pair<int, float>> vregs)
    {
        struct bp_user_pt_regs pt_regs = {};
        uint64_t mask = 0;
        for (const auto &r : vregs) {
            if (r.first < 0 || r.first > 31)
                continue;
            __uint128_t v = 0;
            memcpy(&v, &r.second, sizeof(float));
            pt_regs.vregs[r.first] = v;
            mask |= 1ULL << r.first;
        }
        if (mask == 0)
            return false;
        return bp_modify(handle, 0, mask, &pt_regs);
    }

    /* 批量设置断点命中时覆写多个 NEON double 寄存器 */
    bool bp_set_vregs_double(uint64_t handle, std::initializer_list<std::pair<int, double>> vregs)
    {
        struct bp_user_pt_regs pt_regs = {};
        uint64_t mask = 0;
        for (const auto &r : vregs) {
            if (r.first < 0 || r.first > 31)
                continue;
            __uint128_t v = 0;
            memcpy(&v, &r.second, sizeof(double));
            pt_regs.vregs[r.first] = v;
            mask |= 1ULL << r.first;
        }
        if (mask == 0)
            return false;
        return bp_modify(handle, 0, mask, &pt_regs);
    }

    /* 设置断点命中时覆写 PC。可用于实现跳转/重定向执行流 */
    bool bp_set_pc(uint64_t handle, uint64_t pc)
    {
        struct bp_user_pt_regs regs = {};
        regs.pc = pc;
        return bp_modify(handle, REG_MODIFY_PC, 0, &regs);
    }

    /* 设置断点命中时覆写 PSTATE */
    bool bp_set_pstate(uint64_t handle, uint64_t pstate)
    {
        struct bp_user_pt_regs regs = {};
        regs.pstate = pstate;
        return bp_modify(handle, REG_MODIFY_PSTATE, 0, &regs);
    }

    /* 应用 bp_reg_batch 构建的寄存器覆写规则到已安装的断点 */
    bool bp_apply(uint64_t handle, bp_reg_batch &batch)
    {
        if (batch.reg_mask == 0 && batch.fp_mask == 0)
            return false;
        return bp_modify(handle, batch.reg_mask, batch.fp_mask, &batch.regs);
    }

    /* --- UDP 抓包 API --- */

    /* 开启 UDP 抓包。target_pid 用于确定目标 uid，只抓该 uid 的 UDP 收发包。
       min_payload/max_payload 过滤 payload 长度范围，0 表示不限 */
    bool udp_capture_enable(pid_t target_pid, uint16_t min_payload = 0,
                            uint16_t max_payload = 0)
    {
        twt_udp_cap_init_req req = {};
        if (fd < 0 || target_pid <= 0) {
            errno = EINVAL;
            return false;
        }
        req.pid = target_pid;
        req.min_payload = min_payload;
        req.max_payload = max_payload;
        return ioctl(fd, UDP_CAP_ENABLE_CMD, &req) == 0;
    }

    /* 批量读取已抓到的 UDP 包(v1)。max_count 不超过 32。
       out_overflow: 因 buffer 满丢弃的包数, out_captured: 总抓包数 */
    std::vector<twt_udp_cap_packet> udp_capture_read(
        uint32_t max_count,
        uint64_t *out_overflow = nullptr,
        uint64_t *out_captured = nullptr)
    {
        std::vector<twt_udp_cap_packet> result;
        if (fd < 0 || max_count == 0 || max_count > TWT_UDP_CAP_READ_MAX) {
            errno = EINVAL;
            return result;
        }
        result.resize(max_count);
        twt_udp_cap_read_req req = {};
        req.buf = (uint64_t)(uintptr_t)result.data();
        req.max_count = max_count;
        if (ioctl(fd, UDP_CAP_READ_CMD, &req) != 0) {
            result.clear();
            return result;
        }
        result.resize(req.out_count);
        if (out_overflow) *out_overflow = req.overflow;
        if (out_captured) *out_captured = req.captured;
        return result;
    }

    /* 绑定抓包到目标进程的指定 socket fd。绑定后只抓该 socket 的包(精确匹配)，
       不绑定则按 uid 匹配所有 UDP socket。
       out_generation: bind 世代号, out_cutover_ns: 切换时间戳(用于区分新旧 socket 的包) */
    bool udp_capture_bind_fd(pid_t target_pid, int target_fd,
                            uint64_t *out_generation = nullptr,
                            uint64_t *out_cutover_ns = nullptr)
    {
        twt_udp_cap_bind_req req = {};
        if (fd < 0 || target_pid <= 0 || target_fd < 0) {
            errno = EINVAL;
            return false;
        }
        req.version = TWT_UDP_CAP_BIND_ABI_VERSION;
        req.pid = target_pid;
        req.target_fd = target_fd;
        if (ioctl(fd, UDP_CAP_BIND_FD_CMD, &req) != 0)
            return false;
        if (out_generation) *out_generation = req.out_generation;
        if (out_cutover_ns) *out_cutover_ns = req.out_cutover_ns;
        return true;
    }

    /* 批量读取已抓到的 UDP 包(v2)。在 v1 基础上额外返回 generation/cutover_ns/flags，
       可用于在 bind 切换期间正确归属每个包。
       out_flags: TWT_UDP_CAP_STATE_RUNNING(运行中) | TWT_UDP_CAP_STATE_EXACT_BOUND(已绑定 socket) */
    std::vector<twt_udp_cap_packet> udp_capture_read_v2(
        uint32_t max_count,
        uint64_t *out_overflow = nullptr,
        uint64_t *out_captured = nullptr,
        uint64_t *out_generation = nullptr,
        uint64_t *out_cutover_ns = nullptr,
        uint32_t *out_flags = nullptr)
    {
        std::vector<twt_udp_cap_packet> result;
        if (fd < 0 || max_count == 0 || max_count > TWT_UDP_CAP_READ_MAX) {
            errno = EINVAL;
            return result;
        }
        result.resize(max_count);
        twt_udp_cap_read_v2_req req = {};
        req.version = TWT_UDP_CAP_READ_ABI_VERSION;
        req.buf = (uint64_t)(uintptr_t)result.data();
        req.max_count = max_count;
        if (ioctl(fd, UDP_CAP_READ_V2_CMD, &req) != 0) {
            result.clear();
            return result;
        }
        result.resize(req.out_count);
        if (out_overflow)   *out_overflow   = req.overflow;
        if (out_captured)   *out_captured   = req.captured;
        if (out_generation) *out_generation = req.generation;
        if (out_cutover_ns) *out_cutover_ns = req.cutover_ns;
        if (out_flags)      *out_flags      = req.out_flags;
        return result;
    }

    /* 停止 UDP 抓包，卸载 kprobe hook 并清空 buffer。关闭驱动 fd 时也会自动调用 */
    bool udp_capture_stop()
    {
        if (fd < 0) {
            errno = EBADF;
            return false;
        }
        return ioctl(fd, UDP_CAP_STOP_CMD, 0) == 0;
    }

};
