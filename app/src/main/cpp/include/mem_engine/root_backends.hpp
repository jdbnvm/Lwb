#pragma once

#include "types.hpp"
#include "maps_parser.hpp"

#include <cstdint>
#include <vector>

namespace root_backends {

enum class Backend : int {
    BUILTIN = 0,
    SCANMEM = 1,
    KITTY_MEMORY_EX = 2,
    HAKUTAKU = 3,
};

const char* name(Backend backend) noexcept;
bool supportsExact(mem_engine::DataType type) noexcept;
void cancel() noexcept;

mem_engine::EngineErrc searchExact(
    Backend backend,
    int pid,
    const std::vector<mem_engine::VmaRegion>& regions,
    mem_engine::DataType type,
    int64_t intTarget,
    double floatTarget,
    double epsilon,
    bool aligned,
    mem_engine::CancellationToken* token,
    mem_engine::ProgressCallback progress,
    std::vector<mem_engine::CandidateEntry>& out,
    size_t& totalMatched
);

} // namespace root_backends
