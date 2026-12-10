#pragma once
#ifndef MEM_ENGINE_PROTECTED_VM_HPP
#define MEM_ENGINE_PROTECTED_VM_HPP

#include "mem_engine/types.hpp"

#include <cstddef>
#include <cstdint>

namespace mem_engine::protection {

struct AnchorSelection {
    bool found = false;
    size_t index = 0;
};

uint32_t vmComputeSelectivityScore(
    int op,
    DataType type,
    size_t dataTypeSize,
    int64_t iVal,
    double fVal
) noexcept;

uint64_t vmEncodeTargetBits(DataType type, int64_t logicalInt, double logicalFloat) noexcept;

AnchorSelection vmSelectPatternAnchor(
    const uint8_t* pattern,
    const uint8_t* mask,
    size_t patternLength
) noexcept;

} // namespace mem_engine::protection

#endif // MEM_ENGINE_PROTECTED_VM_HPP
