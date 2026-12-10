#pragma once

#include <cstdint>
#include <string>
#include <vector>

namespace mem_engine {
namespace hwbp {

// 断点类型，与 perf_event 的 HW_BREAKPOINT_* 对应
enum class Type : int {
    EXECUTE = 4,
    WRITE = 2,
    READ_WRITE = 3,
};

struct HitRecord {
    int id = 0;              // 断点句柄
    int tid = 0;             // 命中的线程
    uint64_t timeNs = 0;     // 命中时间戳
    uint64_t ip = 0;         // 命中时指令地址
    uint64_t sp = 0;         // 命中时栈指针
    bool hasRegs = false;
    int regCount = 0;
    uint64_t regs[33] = {};  // arm64: X0~X30, SP, PC
};

// 返回句柄 id（>=1），失败返回 -1
int add(int pid, uint64_t addr, Type type, int len);

// 删除单个断点
bool remove(int id);

// 删除全部断点
void removeAll();

// 已注册断点，返回格式化行："<id> <pid> <addr> <type> <len>"
std::vector<std::string> list();

// 一次性取走所有命中的环形缓冲记录
std::vector<HitRecord> poll();

// 当前内核是否允许 perf 硬件断点
bool available();

} // namespace hwbp
} // namespace mem_engine
