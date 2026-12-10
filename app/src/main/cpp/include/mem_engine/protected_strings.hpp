#pragma once
#ifndef MEM_ENGINE_PROTECTED_STRINGS_HPP
#define MEM_ENGINE_PROTECTED_STRINGS_HPP

#include <array>
#include <cstddef>
#include <string>

namespace mem_engine::protection {

template <size_t N>
class EncryptedString {
public:
    explicit consteval EncryptedString(const char (&plain)[N]) noexcept {
        for (size_t i = 0; i < N; ++i) {
            encrypted_[i] = static_cast<unsigned char>(plain[i]) ^ key(i);
        }
    }

    [[gnu::noinline]] std::string decode() const {
        std::string plain(N - 1, '\0');
        const volatile unsigned char* encrypted = encrypted_.data();
        for (size_t i = 0; i + 1 < N; ++i) {
            plain[i] = static_cast<char>(encrypted[i] ^ key(i));
        }
        return plain;
    }

private:
    static constexpr unsigned char key(size_t index) noexcept {
        return static_cast<unsigned char>(0xA5u ^ ((index * 73u + 41u) & 0xFFu));
    }

    std::array<unsigned char, N> encrypted_{};
};

template <size_t N>
consteval EncryptedString<N> encryptString(const char (&plain)[N]) noexcept {
    return EncryptedString<N>(plain);
}

} // namespace mem_engine::protection

#define MEM_ENCRYPT_STRING_LITERAL(literal) \
    ([]() { \
        static constexpr auto encrypted = ::mem_engine::protection::encryptString(literal); \
        return encrypted.decode(); \
    }())

#endif // MEM_ENGINE_PROTECTED_STRINGS_HPP
