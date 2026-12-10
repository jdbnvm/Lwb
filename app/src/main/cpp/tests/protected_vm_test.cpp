#include "mem_engine/protected_vm.hpp"

#include <array>
#include <cassert>
#include <cmath>
#include <cstddef>
#include <cstdint>
#include <cstring>
#include <limits>
#include <vector>

namespace mem_engine {
namespace {

uint32_t referenceScore(int op, DataType type, int64_t iVal, double fVal) noexcept {
    if (op == 3) return 0u;
    if (op == 2) return 2u;
    if (op == 1) return 20u;

    uint32_t score = static_cast<uint32_t>(dataTypeSize(type)) * 100u;
    uint64_t rawBits = 0;
    if (type == DataType::FLOAT) {
        float fv = static_cast<float>(fVal);
        uint32_t bits = 0;
        std::memcpy(&bits, &fv, sizeof(float));
        rawBits = bits;
    } else if (type == DataType::DOUBLE) {
        std::memcpy(&rawBits, &fVal, sizeof(double));
    } else {
        rawBits = static_cast<uint64_t>(iVal);
    }

    if (rawBits == 0) return 5u;
    if (rawBits == 1 || rawBits == 0xFFFFFFFFULL || rawBits == 0xFFFFFFFFFFFFFFFFULL) {
        score = score / 3u;
    }
    score += static_cast<uint32_t>(__builtin_popcountll(rawBits)) * 8u;

    const size_t width = dataTypeSize(type);
    uint32_t nonZeroBytes = 0;
    for (size_t b = 0; b < width; ++b) {
        const uint8_t byteVal = static_cast<uint8_t>((rawBits >> (b * 8)) & 0xFFu);
        if (byteVal != 0x00 && byteVal != 0xFF) ++nonZeroBytes;
    }
    score += nonZeroBytes * 45u;
    return score;
}

uint64_t referenceEncode(DataType type, int64_t logicalInt, double logicalFloat) noexcept {
    switch (type) {
        case DataType::INT8:
            return static_cast<uint8_t>(logicalInt);
        case DataType::INT16:
            return static_cast<uint16_t>(logicalInt);
        case DataType::INT32:
            return static_cast<uint32_t>(logicalInt);
        case DataType::INT64:
            return static_cast<uint64_t>(logicalInt);
        case DataType::FLOAT: {
            float fv = static_cast<float>(logicalFloat);
            uint32_t bits = 0;
            std::memcpy(&bits, &fv, 4);
            return bits;
        }
        case DataType::DOUBLE: {
            uint64_t bits = 0;
            std::memcpy(&bits, &logicalFloat, 8);
            return bits;
        }
        default:
            return static_cast<uint32_t>(logicalInt);
    }
}

protection::AnchorSelection referenceAnchor(
    const uint8_t* pattern,
    const uint8_t* mask,
    size_t patternLength
) noexcept {
    size_t anchorIdx = 0;
    bool hasAnchor = false;
    int bestScore = -1;
    for (size_t k = 0; k < patternLength; ++k) {
        if (!mask || mask[k] == 0xFF) {
            const uint8_t b = pattern[k];
            const int score = (b != 0x00 && b != 0xFF) ? 10 : (b != 0x00 ? 5 : 1);
            if (score > bestScore) {
                bestScore = score;
                anchorIdx = k;
                hasAnchor = true;
                if (score == 10) break;
            }
        }
    }
    return {hasAnchor, anchorIdx};
}

uint64_t randomState = 0x6A09E667F3BCC909ULL;
uint64_t nextRandom() noexcept {
    randomState ^= randomState >> 12;
    randomState ^= randomState << 25;
    randomState ^= randomState >> 27;
    return randomState * 0x2545F4914F6CDD1DULL;
}

void assertAnchorEqual(
    const std::vector<uint8_t>& pattern,
    const std::vector<uint8_t>& mask,
    bool useMask
) {
    const uint8_t* maskPtr = useMask ? mask.data() : nullptr;
    const auto expected = referenceAnchor(pattern.data(), maskPtr, pattern.size());
    const auto actual = protection::vmSelectPatternAnchor(pattern.data(), maskPtr, pattern.size());
    assert(actual.found == expected.found);
    assert(actual.index == expected.index);
}

} // namespace
} // namespace mem_engine

int main() {
    using namespace mem_engine;
    constexpr std::array<DataType, 11> types{
        DataType::INT8, DataType::INT16, DataType::INT32, DataType::INT64,
        DataType::FLOAT, DataType::DOUBLE, DataType::BYTE_ARRAY, DataType::UTF8,
        DataType::UTF16, DataType::AUTO, static_cast<DataType>(255)
    };
    constexpr std::array<int64_t, 9> integers{
        0, 1, -1, 0x12, 0xFF, 0x01020304, -0x01020304,
        std::numeric_limits<int64_t>::min(), std::numeric_limits<int64_t>::max()
    };
    const double nan = std::numeric_limits<double>::quiet_NaN();
    const std::array<double, 11> floats{
        0.0, -0.0, 1.0, -1.0, 1.5, -12345.75,
        std::numeric_limits<double>::infinity(), -std::numeric_limits<double>::infinity(),
        nan, -nan, std::numeric_limits<double>::denorm_min()
    };

    for (DataType type : types) {
        for (int op = 0; op <= 3; ++op) {
            for (int64_t integer : integers) {
                for (double floating : floats) {
                    const auto expected = referenceScore(op, type, integer, floating);
                    const auto actual = protection::vmComputeSelectivityScore(
                        op, type, dataTypeSize(type), integer, floating
                    );
                    assert(actual == expected);
                }
            }
        }
        for (int64_t integer : integers) {
            for (double floating : floats) {
                assert(protection::vmEncodeTargetBits(type, integer, floating) ==
                       referenceEncode(type, integer, floating));
            }
        }
    }

    for (size_t i = 0; i < 1500; ++i) {
        const DataType type = types[nextRandom() % types.size()];
        const int op = static_cast<int>(nextRandom() & 3U);
        const uint64_t integerBits = nextRandom();
        int64_t integer = 0;
        std::memcpy(&integer, &integerBits, sizeof(integer));
        const double floating = static_cast<double>(integer) / 256.0;
        assert(protection::vmComputeSelectivityScore(
                   op, type, dataTypeSize(type), integer, floating
               ) == referenceScore(op, type, integer, floating));
        assert(protection::vmEncodeTargetBits(type, integer, floating) ==
               referenceEncode(type, integer, floating));
    }

    assertAnchorEqual({0x00, 0x00, 0xFF, 0xFF}, {}, false);
    assertAnchorEqual({0x01, 0x02, 0x03}, {}, false);
    assertAnchorEqual({0x00, 0x01}, {0xFF, 0x7F}, true);
    assertAnchorEqual({0x01, 0x02}, {0x00, 0x00}, true);
    assertAnchorEqual({}, {}, false);

    for (size_t iteration = 0; iteration < 500; ++iteration) {
        const size_t length = static_cast<size_t>(nextRandom() % 33U);
        std::vector<uint8_t> pattern(length);
        std::vector<uint8_t> mask(length);
        for (size_t i = 0; i < length; ++i) {
            pattern[i] = static_cast<uint8_t>(nextRandom());
            const uint64_t selector = nextRandom() & 3U;
            mask[i] = selector == 0 ? 0x00 : selector == 1 ? 0xFF
                    : selector == 2 ? 0x7F : static_cast<uint8_t>(nextRandom());
        }
        assertAnchorEqual(pattern, mask, (iteration & 1U) != 0);
    }

    const auto empty = protection::vmSelectPatternAnchor(nullptr, nullptr, 0);
    assert(!empty.found && empty.index == 0);
    const auto invalid = protection::vmSelectPatternAnchor(nullptr, nullptr, 3);
    assert(!invalid.found && invalid.index == 0);
    assert(protection::vmComputeSelectivityScore(0, DataType::INT64, 9, 1, 0.0) == 0);
    return 0;
}
