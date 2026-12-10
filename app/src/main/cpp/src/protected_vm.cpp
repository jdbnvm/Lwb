#include "mem_engine/protected_vm.hpp"

#include <array>
#include <cstring>
#include <limits>

namespace mem_engine::protection {
namespace {

constexpr uint64_t kSeed = 0xD1B54A32D192ED03ULL;
constexpr size_t kInstructionSize = 8;
constexpr size_t kProgramInstructions = 192;
constexpr size_t kProgramBytes = kInstructionSize * kProgramInstructions;
constexpr size_t kInputCount = 5;
constexpr size_t kLocalCount = 8;
constexpr size_t kOutputCount = 2;
constexpr size_t kStackLimit = 16;
constexpr size_t kBaseStepLimit = 4096;
constexpr size_t kStepsPerInputByte = 64;

enum class Op : uint8_t {
    Nop = 1,
    Halt,
    Push,
    InputLoad,
    LocalLoad,
    LocalStore,
    OutputStore,
    Jump,
    JumpZero,
    Add,
    Sub,
    Mul,
    Div,
    BitAnd,
    BitOr,
    ShiftRight,
    Equal,
    NotEqual,
    Less,
    Greater,
    Not,
    PopCount,
    Float32Bits,
    PatternLoad,
    MaskLoad,
};

struct Program {
    std::array<uint8_t, kProgramBytes> bytes{};
};

struct ProgramBuilder {
    std::array<uint8_t, kProgramBytes> bytes{};
    size_t count = 0;

    constexpr size_t emit(Op op, uint8_t arg = 0, uint32_t immediate = 0) noexcept {
        const size_t instruction = count++;
        const size_t at = instruction * kInstructionSize;
        bytes[at] = static_cast<uint8_t>(op);
        bytes[at + 1] = arg;
        bytes[at + 4] = static_cast<uint8_t>(immediate);
        bytes[at + 5] = static_cast<uint8_t>(immediate >> 8);
        bytes[at + 6] = static_cast<uint8_t>(immediate >> 16);
        bytes[at + 7] = static_cast<uint8_t>(immediate >> 24);
        return instruction;
    }

    constexpr void patch(size_t instruction, size_t target) noexcept {
        const size_t at = instruction * kInstructionSize + 4;
        const uint32_t immediate = static_cast<uint32_t>(target);
        bytes[at] = static_cast<uint8_t>(immediate);
        bytes[at + 1] = static_cast<uint8_t>(immediate >> 8);
        bytes[at + 2] = static_cast<uint8_t>(immediate >> 16);
        bytes[at + 3] = static_cast<uint8_t>(immediate >> 24);
    }
};

constexpr uint8_t keyByte(uint32_t domain, size_t offset) noexcept {
    uint64_t x = kSeed;
    x ^= static_cast<uint64_t>(domain) * 0x9E3779B97F4A7C15ULL;
    x ^= static_cast<uint64_t>(offset) * 0xBF58476D1CE4E5B9ULL;
    x ^= x >> 30;
    x *= 0xBF58476D1CE4E5B9ULL;
    x ^= x >> 27;
    x *= 0x94D049BB133111EBULL;
    x ^= x >> 31;
    return static_cast<uint8_t>(x >> 56);
}

constexpr Program seal(ProgramBuilder builder, uint32_t domain) noexcept {
    while (builder.count < kProgramInstructions) {
        builder.emit(Op::Halt);
    }
    Program encrypted{};
    for (size_t i = 0; i < kProgramBytes; ++i) {
        encrypted.bytes[i] = static_cast<uint8_t>(builder.bytes[i] ^ keyByte(domain, i));
    }
    return encrypted;
}

constexpr uint32_t kScoreDomain = 0x53C07E11U;
constexpr uint32_t kEncodeDomain = 0xE11C0D22U;
constexpr uint32_t kAnchorDomain = 0xA11C4033U;

constexpr Program makeScoreProgram() noexcept {
    ProgramBuilder b{};
    auto returnConstant = [&](uint32_t value) {
        b.emit(Op::Push, 0, value);
        b.emit(Op::OutputStore, 0);
        b.emit(Op::Halt);
    };

    b.emit(Op::InputLoad, 0);
    b.emit(Op::Push, 0, 3);
    b.emit(Op::Equal);
    const size_t notWildcard = b.emit(Op::JumpZero);
    returnConstant(0);
    b.patch(notWildcard, b.count);

    b.emit(Op::InputLoad, 0);
    b.emit(Op::Push, 0, 2);
    b.emit(Op::Equal);
    const size_t notInverseRange = b.emit(Op::JumpZero);
    returnConstant(2);
    b.patch(notInverseRange, b.count);

    b.emit(Op::InputLoad, 0);
    b.emit(Op::Push, 0, 1);
    b.emit(Op::Equal);
    const size_t notRange = b.emit(Op::JumpZero);
    returnConstant(20);
    b.patch(notRange, b.count);

    b.emit(Op::InputLoad, 2);
    b.emit(Op::Push, 0, 100);
    b.emit(Op::Mul);
    b.emit(Op::LocalStore, 0);
    b.emit(Op::InputLoad, 2);
    b.emit(Op::LocalStore, 2);
    b.emit(Op::Push, 0, 0);
    b.emit(Op::LocalStore, 4);

    b.emit(Op::InputLoad, 1);
    b.emit(Op::Push, 0, static_cast<uint32_t>(DataType::FLOAT));
    b.emit(Op::Equal);
    const size_t notFloat = b.emit(Op::JumpZero);
    b.emit(Op::InputLoad, 4);
    b.emit(Op::Float32Bits);
    b.emit(Op::LocalStore, 1);
    const size_t rawReadyFromFloat = b.emit(Op::Jump);
    b.patch(notFloat, b.count);

    b.emit(Op::InputLoad, 1);
    b.emit(Op::Push, 0, static_cast<uint32_t>(DataType::DOUBLE));
    b.emit(Op::Equal);
    const size_t notDouble = b.emit(Op::JumpZero);
    b.emit(Op::InputLoad, 4);
    b.emit(Op::LocalStore, 1);
    const size_t rawReadyFromDouble = b.emit(Op::Jump);
    b.patch(notDouble, b.count);
    b.emit(Op::InputLoad, 3);
    b.emit(Op::LocalStore, 1);
    b.patch(rawReadyFromFloat, b.count);
    b.patch(rawReadyFromDouble, b.count);

    b.emit(Op::LocalLoad, 1);
    b.emit(Op::Push, 0, 0);
    b.emit(Op::Equal);
    const size_t rawNotZero = b.emit(Op::JumpZero);
    returnConstant(5);
    b.patch(rawNotZero, b.count);

    b.emit(Op::LocalLoad, 1);
    b.emit(Op::Push, 0, 1);
    b.emit(Op::Equal);
    b.emit(Op::LocalLoad, 1);
    b.emit(Op::Push, 0, 0xFFFFFFFFU);
    b.emit(Op::Equal);
    b.emit(Op::BitOr);
    b.emit(Op::LocalLoad, 1);
    b.emit(Op::Push, 0, 0);
    b.emit(Op::Not);
    b.emit(Op::Equal);
    b.emit(Op::BitOr);
    const size_t noThirdDivision = b.emit(Op::JumpZero);
    b.emit(Op::LocalLoad, 0);
    b.emit(Op::Push, 0, 3);
    b.emit(Op::Div);
    b.emit(Op::LocalStore, 0);
    b.patch(noThirdDivision, b.count);

    b.emit(Op::LocalLoad, 1);
    b.emit(Op::PopCount);
    b.emit(Op::Push, 0, 8);
    b.emit(Op::Mul);
    b.emit(Op::LocalLoad, 0);
    b.emit(Op::Add);
    b.emit(Op::LocalStore, 0);

    b.emit(Op::Push, 0, 0);
    b.emit(Op::LocalStore, 3);
    const size_t byteLoop = b.count;
    b.emit(Op::LocalLoad, 3);
    b.emit(Op::LocalLoad, 2);
    b.emit(Op::Less);
    const size_t bytesDone = b.emit(Op::JumpZero);

    b.emit(Op::LocalLoad, 1);
    b.emit(Op::LocalLoad, 3);
    b.emit(Op::Push, 0, 8);
    b.emit(Op::Mul);
    b.emit(Op::ShiftRight);
    b.emit(Op::Push, 0, 0xFF);
    b.emit(Op::BitAnd);
    b.emit(Op::LocalStore, 5);

    b.emit(Op::LocalLoad, 5);
    b.emit(Op::Push, 0, 0);
    b.emit(Op::NotEqual);
    b.emit(Op::LocalLoad, 5);
    b.emit(Op::Push, 0, 0xFF);
    b.emit(Op::NotEqual);
    b.emit(Op::BitAnd);
    const size_t notScoringByte = b.emit(Op::JumpZero);
    b.emit(Op::LocalLoad, 4);
    b.emit(Op::Push, 0, 1);
    b.emit(Op::Add);
    b.emit(Op::LocalStore, 4);
    b.patch(notScoringByte, b.count);

    b.emit(Op::LocalLoad, 3);
    b.emit(Op::Push, 0, 1);
    b.emit(Op::Add);
    b.emit(Op::LocalStore, 3);
    b.emit(Op::Jump, 0, static_cast<uint32_t>(byteLoop));
    b.patch(bytesDone, b.count);

    b.emit(Op::LocalLoad, 4);
    b.emit(Op::Push, 0, 45);
    b.emit(Op::Mul);
    b.emit(Op::LocalLoad, 0);
    b.emit(Op::Add);
    b.emit(Op::OutputStore, 0);
    b.emit(Op::Halt);
    return seal(b, kScoreDomain);
}

constexpr Program makeEncodeProgram() noexcept {
    ProgramBuilder b{};
    auto beginTypeCheck = [&](DataType type) {
        b.emit(Op::InputLoad, 0);
        b.emit(Op::Push, 0, static_cast<uint32_t>(type));
        b.emit(Op::Equal);
        return b.emit(Op::JumpZero);
    };
    auto returnIntegerMasked = [&](uint32_t mask) {
        b.emit(Op::InputLoad, 1);
        b.emit(Op::Push, 0, mask);
        b.emit(Op::BitAnd);
        b.emit(Op::OutputStore, 0);
        b.emit(Op::Halt);
    };

    const size_t notInt8 = beginTypeCheck(DataType::INT8);
    returnIntegerMasked(0xFFU);
    b.patch(notInt8, b.count);

    const size_t notInt16 = beginTypeCheck(DataType::INT16);
    returnIntegerMasked(0xFFFFU);
    b.patch(notInt16, b.count);

    const size_t notInt32 = beginTypeCheck(DataType::INT32);
    returnIntegerMasked(0xFFFFFFFFU);
    b.patch(notInt32, b.count);

    const size_t notInt64 = beginTypeCheck(DataType::INT64);
    b.emit(Op::InputLoad, 1);
    b.emit(Op::OutputStore, 0);
    b.emit(Op::Halt);
    b.patch(notInt64, b.count);

    const size_t notFloat = beginTypeCheck(DataType::FLOAT);
    b.emit(Op::InputLoad, 2);
    b.emit(Op::Float32Bits);
    b.emit(Op::OutputStore, 0);
    b.emit(Op::Halt);
    b.patch(notFloat, b.count);

    const size_t notDouble = beginTypeCheck(DataType::DOUBLE);
    b.emit(Op::InputLoad, 2);
    b.emit(Op::OutputStore, 0);
    b.emit(Op::Halt);
    b.patch(notDouble, b.count);

    returnIntegerMasked(0xFFFFFFFFU);
    return seal(b, kEncodeDomain);
}

constexpr Program makeAnchorProgram() noexcept {
    ProgramBuilder b{};
    for (uint8_t local = 0; local < 4; ++local) {
        b.emit(Op::Push, 0, 0);
        b.emit(Op::LocalStore, local);
    }

    const size_t loop = b.count;
    b.emit(Op::LocalLoad, 0);
    b.emit(Op::InputLoad, 0);
    b.emit(Op::Less);
    const size_t done = b.emit(Op::JumpZero);

    b.emit(Op::LocalLoad, 0);
    b.emit(Op::MaskLoad);
    b.emit(Op::Push, 0, 0xFF);
    b.emit(Op::Equal);
    const size_t maskedOut = b.emit(Op::JumpZero);

    b.emit(Op::LocalLoad, 0);
    b.emit(Op::PatternLoad);
    b.emit(Op::LocalStore, 4);
    b.emit(Op::Push, 0, 1);
    b.emit(Op::LocalStore, 5);

    b.emit(Op::LocalLoad, 4);
    b.emit(Op::Push, 0, 0);
    b.emit(Op::NotEqual);
    const size_t scoreReadyFromZero = b.emit(Op::JumpZero);
    b.emit(Op::Push, 0, 5);
    b.emit(Op::LocalStore, 5);
    b.emit(Op::LocalLoad, 4);
    b.emit(Op::Push, 0, 0xFF);
    b.emit(Op::NotEqual);
    const size_t scoreReadyFromFf = b.emit(Op::JumpZero);
    b.emit(Op::Push, 0, 10);
    b.emit(Op::LocalStore, 5);
    b.patch(scoreReadyFromZero, b.count);
    b.patch(scoreReadyFromFf, b.count);

    b.emit(Op::LocalLoad, 5);
    b.emit(Op::LocalLoad, 1);
    b.emit(Op::Greater);
    const size_t notBetter = b.emit(Op::JumpZero);
    b.emit(Op::LocalLoad, 5);
    b.emit(Op::LocalStore, 1);
    b.emit(Op::LocalLoad, 0);
    b.emit(Op::LocalStore, 2);
    b.emit(Op::Push, 0, 1);
    b.emit(Op::LocalStore, 3);
    b.emit(Op::LocalLoad, 5);
    b.emit(Op::Push, 0, 10);
    b.emit(Op::Equal);
    const size_t notPerfect = b.emit(Op::JumpZero);
    const size_t perfect = b.emit(Op::Jump);

    b.patch(notPerfect, b.count);
    b.patch(maskedOut, b.count);
    b.patch(notBetter, b.count);
    b.emit(Op::LocalLoad, 0);
    b.emit(Op::Push, 0, 1);
    b.emit(Op::Add);
    b.emit(Op::LocalStore, 0);
    b.emit(Op::Jump, 0, static_cast<uint32_t>(loop));

    b.patch(done, b.count);
    b.patch(perfect, b.count);
    b.emit(Op::LocalLoad, 3);
    b.emit(Op::OutputStore, 0);
    b.emit(Op::LocalLoad, 2);
    b.emit(Op::OutputStore, 1);
    b.emit(Op::Halt);
    return seal(b, kAnchorDomain);
}

constexpr Program kScoreProgram = makeScoreProgram();
constexpr Program kEncodeProgram = makeEncodeProgram();
constexpr Program kAnchorProgram = makeAnchorProgram();

struct VmInput {
    std::array<uint64_t, kInputCount> words{};
    const uint8_t* pattern = nullptr;
    const uint8_t* mask = nullptr;
    size_t length = 0;
};

struct VmOutput {
    std::array<uint64_t, kOutputCount> words{};
};

bool execute(
    const Program& program,
    uint32_t domain,
    const VmInput& input,
    VmOutput& output
) noexcept {
    output = {};
    VmOutput result{};
    std::array<uint64_t, kStackLimit> stack{};
    std::array<uint64_t, kLocalCount> locals{};
    size_t stackSize = 0;
    size_t pc = 0;
    size_t steps = 0;
    const size_t maxSteps = std::numeric_limits<size_t>::max();
    const size_t stepLimit = input.length > (maxSteps - kBaseStepLimit) / kStepsPerInputByte
        ? maxSteps : kBaseStepLimit + input.length * kStepsPerInputByte;

    auto push = [&](uint64_t value) {
        if (stackSize >= stack.size()) return false;
        stack[stackSize++] = value;
        return true;
    };
    auto pop = [&](uint64_t& value) {
        if (stackSize == 0) return false;
        value = stack[--stackSize];
        return true;
    };

    while (pc < kProgramInstructions) {
        if (steps >= stepLimit) return false;
        ++steps;

        std::array<uint8_t, kInstructionSize> decoded{};
        const size_t at = pc * kInstructionSize;
        for (size_t i = 0; i < kInstructionSize; ++i) {
            decoded[i] = static_cast<uint8_t>(program.bytes[at + i] ^ keyByte(domain, at + i));
        }

        if (decoded[0] < static_cast<uint8_t>(Op::Nop) ||
            decoded[0] > static_cast<uint8_t>(Op::MaskLoad)) {
            return false;
        }
        const Op op = static_cast<Op>(decoded[0]);
        const uint8_t arg = decoded[1];
        const uint32_t immediate = static_cast<uint32_t>(decoded[4]) |
            (static_cast<uint32_t>(decoded[5]) << 8) |
            (static_cast<uint32_t>(decoded[6]) << 16) |
            (static_cast<uint32_t>(decoded[7]) << 24);

        if (op == Op::Push || op == Op::Jump || op == Op::JumpZero) {
            if (decoded[1] != 0 || decoded[2] != 0 || decoded[3] != 0) return false;
        } else if (op == Op::InputLoad || op == Op::LocalLoad || op == Op::LocalStore ||
                   op == Op::OutputStore) {
            const size_t limit = (op == Op::InputLoad) ? kInputCount
                               : (op == Op::OutputStore) ? kOutputCount : kLocalCount;
            if (arg >= limit || decoded[2] != 0 || decoded[3] != 0 || immediate != 0) {
                return false;
            }
        } else {
            for (size_t i = 1; i < kInstructionSize; ++i) {
                if (decoded[i] != 0) return false;
            }
        }

        size_t nextPc = pc + 1;
        uint64_t lhs = 0;
        uint64_t rhs = 0;
        switch (op) {
            case Op::Nop:
                break;
            case Op::Halt:
                output = result;
                return true;
            case Op::Push:
                if (!push(immediate)) return false;
                break;
            case Op::InputLoad:
                if (!push(input.words[arg])) return false;
                break;
            case Op::LocalLoad:
                if (!push(locals[arg])) return false;
                break;
            case Op::LocalStore:
                if (!pop(locals[arg])) return false;
                break;
            case Op::OutputStore:
                if (!pop(result.words[arg])) return false;
                break;
            case Op::Jump:
                if (immediate >= kProgramInstructions) return false;
                nextPc = immediate;
                break;
            case Op::JumpZero:
                if (immediate >= kProgramInstructions || !pop(lhs)) return false;
                if (lhs == 0) nextPc = immediate;
                break;
            case Op::Add:
            case Op::Sub:
            case Op::Mul:
            case Op::Div:
            case Op::BitAnd:
            case Op::BitOr:
            case Op::ShiftRight:
            case Op::Equal:
            case Op::NotEqual:
            case Op::Less:
            case Op::Greater: {
                if (!pop(rhs) || !pop(lhs)) return false;
                uint64_t value = 0;
                switch (op) {
                    case Op::Add: value = lhs + rhs; break;
                    case Op::Sub: value = lhs - rhs; break;
                    case Op::Mul: value = lhs * rhs; break;
                    case Op::Div:
                        if (rhs == 0) return false;
                        value = lhs / rhs;
                        break;
                    case Op::BitAnd: value = lhs & rhs; break;
                    case Op::BitOr: value = lhs | rhs; break;
                    case Op::ShiftRight:
                        if (rhs >= 64) return false;
                        value = lhs >> rhs;
                        break;
                    case Op::Equal: value = (lhs == rhs) ? 1 : 0; break;
                    case Op::NotEqual: value = (lhs != rhs) ? 1 : 0; break;
                    case Op::Less: value = (lhs < rhs) ? 1 : 0; break;
                    case Op::Greater: value = (lhs > rhs) ? 1 : 0; break;
                    default: return false;
                }
                if (!push(value)) return false;
                break;
            }
            case Op::Not:
                if (!pop(lhs) || !push(~lhs)) return false;
                break;
            case Op::PopCount:
                if (!pop(lhs) || !push(static_cast<uint64_t>(__builtin_popcountll(lhs)))) {
                    return false;
                }
                break;
            case Op::Float32Bits: {
                static_assert(sizeof(double) == sizeof(uint64_t));
                static_assert(sizeof(float) == sizeof(uint32_t));
                if (!pop(lhs)) return false;
                double value = 0.0;
                std::memcpy(&value, &lhs, sizeof(value));
                const float narrowed = static_cast<float>(value);
                uint32_t bits = 0;
                std::memcpy(&bits, &narrowed, sizeof(bits));
                if (!push(bits)) return false;
                break;
            }
            case Op::PatternLoad:
                if (!pop(lhs) || lhs >= input.length || input.pattern == nullptr) return false;
                if (!push(input.pattern[static_cast<size_t>(lhs)])) return false;
                break;
            case Op::MaskLoad:
                if (!pop(lhs) || lhs >= input.length) return false;
                if (!push(input.mask == nullptr ? 0xFFU : input.mask[static_cast<size_t>(lhs)])) {
                    return false;
                }
                break;
        }
        pc = nextPc;
    }
    return false;
}

} // namespace

uint32_t vmComputeSelectivityScore(
    int op,
    DataType type,
    size_t dataTypeSize,
    int64_t iVal,
    double fVal
) noexcept {
    if (dataTypeSize > 8) return 0;
    VmInput input{};
    input.words[0] = static_cast<uint64_t>(static_cast<int64_t>(op));
    input.words[1] = static_cast<uint8_t>(type);
    input.words[2] = dataTypeSize;
    input.words[3] = static_cast<uint64_t>(iVal);
    std::memcpy(&input.words[4], &fVal, sizeof(fVal));
    VmOutput output{};
    (void)execute(kScoreProgram, kScoreDomain, input, output);
    return static_cast<uint32_t>(output.words[0]);
}

uint64_t vmEncodeTargetBits(DataType type, int64_t logicalInt, double logicalFloat) noexcept {
    VmInput input{};
    input.words[0] = static_cast<uint8_t>(type);
    input.words[1] = static_cast<uint64_t>(logicalInt);
    std::memcpy(&input.words[2], &logicalFloat, sizeof(logicalFloat));
    VmOutput output{};
    (void)execute(kEncodeProgram, kEncodeDomain, input, output);
    return output.words[0];
}

AnchorSelection vmSelectPatternAnchor(
    const uint8_t* pattern,
    const uint8_t* mask,
    size_t patternLength
) noexcept {
    if (patternLength != 0 && pattern == nullptr) return {};
    VmInput input{};
    input.words[0] = patternLength;
    input.pattern = pattern;
    input.mask = mask;
    input.length = patternLength;
    VmOutput output{};
    (void)execute(kAnchorProgram, kAnchorDomain, input, output);
    return {output.words[0] != 0, static_cast<size_t>(output.words[1])};
}

} // namespace mem_engine::protection
