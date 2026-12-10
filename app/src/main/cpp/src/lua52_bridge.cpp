#if defined(GGLWB_LUA53_BRIDGE)
#include "mem_engine/lua53_bridge.h"
using GGLwbLua52Callbacks = GGLwbLua53Callbacks;
using GGLwbLua52RuntimeProps = GGLwbLua53RuntimeProps;
using GGLwbLua52Result = GGLwbLua53Result;
#define GGLWB_LUA52_EXPORT GGLWB_LUA53_EXPORT
#define gglwbLua52IsSupportedChunk gglwbLua53IsSupportedChunk
#define gglwbLua52Run gglwbLua53Run
#define gglwbLua52FreeResult gglwbLua53FreeResult
#define GGLWB_LUA_VM_NAME "Lua 5.3"
#define GGLWB_LUA_CHUNK_VERSION 0x53
#else
#include "mem_engine/lua52_bridge.h"
#define GGLWB_LUA_VM_NAME "Lua 5.2"
#define GGLWB_LUA_CHUNK_VERSION 0x52
#endif

#include "lua.hpp"
#include "lstate.h"

#include <algorithm>
#include <cctype>
#include <chrono>
#include <cinttypes>
#include <cmath>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <errno.h>
#include <fstream>
#include <sstream>
#include <string>
#include <sys/stat.h>
#include <thread>
#include <unordered_map>
#include <vector>

namespace {

constexpr const char* kCancelSentinel = "__GGLWB_LUA_CANCELLED__";
constexpr const char* kExitSentinelPrefix = "__GGLWB_LUA_EXIT__:";
int kContextRegKey = 0;

struct BridgeContext {
    const GGLwbLua52Callbacks* callbacks = nullptr;
    const char* scriptPath = "";
};

BridgeContext* getContext(lua_State* L) {
    lua_pushlightuserdata(L, &kContextRegKey);
    lua_rawget(L, LUA_REGISTRYINDEX);
    auto* ctx = static_cast<BridgeContext*>(lua_touserdata(L, -1));
    lua_pop(L, 1);
    return ctx;
}

bool isCancelled(lua_State* L) {
    auto* ctx = getContext(L);
    return ctx && ctx->callbacks && ctx->callbacks->isCancelled &&
           ctx->callbacks->isCancelled(ctx->callbacks->context) != 0;
}

bool isIntegralNumber(lua_State* L, int idx) {
    if (lua_type(L, idx) != LUA_TNUMBER) return false;
    const double d = static_cast<double>(lua_tonumber(L, idx));
    return std::isfinite(d) && std::floor(d) == d &&
           d >= -9223372036854775808.0 && d < 9223372036854775808.0;
}

bool ensureParentDirectories(const std::string& filePath) {
    auto slash = filePath.find_last_of('/');
    if (slash == std::string::npos || slash == 0) return true;
    std::string dir = filePath.substr(0, slash);
    std::string cur;
    size_t i = 0;
    if (!dir.empty() && dir[0] == '/') {
        cur.push_back('/');
        i = 1;
    }
    while (i < dir.size()) {
        size_t next = dir.find('/', i);
        if (next == std::string::npos) next = dir.size();
        const std::string part = dir.substr(i, next - i);
        if (!part.empty()) {
            if (cur.size() > 1 && cur.back() != '/') cur.push_back('/');
            cur += part;
            if (::mkdir(cur.c_str(), 0755) != 0 && errno != EEXIST) {
                struct stat st {};
                if (::stat(cur.c_str(), &st) != 0 || !S_ISDIR(st.st_mode)) return false;
            }
        }
        i = next + 1;
    }
    return true;
}

void appendJsonString(std::string& out, const char* data, size_t len) {
    out.push_back('"');
    for (size_t i = 0; i < len; ++i) {
        const unsigned char c = static_cast<unsigned char>(data[i]);
        switch (c) {
            case '"': out += "\\\""; break;
            case '\\': out += "\\\\"; break;
            case '\b': out += "\\b"; break;
            case '\f': out += "\\f"; break;
            case '\n': out += "\\n"; break;
            case '\r': out += "\\r"; break;
            case '\t': out += "\\t"; break;
            default:
                if (c < 0x20) {
                    char buf[8];
                    std::snprintf(buf, sizeof(buf), "\\u%04x", static_cast<unsigned>(c));
                    out += buf;
                } else {
                    out.push_back(static_cast<char>(c));
                }
        }
    }
    out.push_back('"');
}

void appendJsonString(std::string& out, const std::string& value) {
    appendJsonString(out, value.data(), value.size());
}

void luaValueToJson(lua_State* L, int idx, std::string& out, int depth) {
    if (depth > 24) {
        out += "null";
        return;
    }
    const int absIdx = lua_absindex(L, idx);
    switch (lua_type(L, absIdx)) {
        case LUA_TNIL:
        case LUA_TNONE:
            out += "null";
            break;
        case LUA_TBOOLEAN:
            out += lua_toboolean(L, absIdx) ? "true" : "false";
            break;
        case LUA_TNUMBER: {
            if (isIntegralNumber(L, absIdx)) {
                char buf[32];
                std::snprintf(buf, sizeof(buf), "%" PRId64,
                              static_cast<int64_t>(lua_tointeger(L, absIdx)));
                out += buf;
            } else {
                const double d = static_cast<double>(lua_tonumber(L, absIdx));
                if (!std::isfinite(d)) {
                    out += "null";
                } else {
                    char buf[48];
                    std::snprintf(buf, sizeof(buf), "%.17g", d);
                    out += buf;
                }
            }
            break;
        }
        case LUA_TSTRING: {
            size_t len = 0;
            const char* value = lua_tolstring(L, absIdx, &len);
            appendJsonString(out, value ? value : "", len);
            break;
        }
        case LUA_TTABLE: {
            luaL_checkstack(L, 8, "json encode stack");
            bool hasIntKey = false;
            bool hasStrKey = false;
            bool allDenseSeq = true;
            lua_Integer minInt = 0;
            lua_Integer maxInt = 0;
            size_t count = 0;
            lua_pushnil(L);
            while (lua_next(L, absIdx) != 0) {
                if (lua_type(L, -2) == LUA_TNUMBER && isIntegralNumber(L, -2)) {
                    const lua_Integer key = lua_tointeger(L, -2);
                    if (!hasIntKey) {
                        minInt = maxInt = key;
                    } else {
                        minInt = std::min(minInt, key);
                        maxInt = std::max(maxInt, key);
                    }
                    hasIntKey = true;
                    if (key < 1) allDenseSeq = false;
                } else if (lua_type(L, -2) == LUA_TSTRING) {
                    hasStrKey = true;
                    allDenseSeq = false;
                } else {
                    allDenseSeq = false;
                }
                ++count;
                lua_pop(L, 1);
            }
            if (count == 0) {
                out += "[]";
                break;
            }
            if (allDenseSeq && hasIntKey && !hasStrKey && minInt == 1 &&
                static_cast<uint64_t>(maxInt) == static_cast<uint64_t>(count)) {
                out.push_back('[');
                for (lua_Integer i = 1; i <= maxInt; ++i) {
                    if (i > 1) out.push_back(',');
                    lua_rawgeti(L, absIdx, static_cast<int>(i));
                    luaValueToJson(L, -1, out, depth + 1);
                    lua_pop(L, 1);
                }
                out.push_back(']');
                break;
            }
            if (hasStrKey && !hasIntKey) {
                out.push_back('{');
                bool first = true;
                lua_pushnil(L);
                while (lua_next(L, absIdx) != 0) {
                    if (lua_type(L, -2) == LUA_TSTRING) {
                        if (!first) out.push_back(',');
                        first = false;
                        size_t keyLen = 0;
                        const char* key = lua_tolstring(L, -2, &keyLen);
                        appendJsonString(out, key ? key : "", keyLen);
                        out.push_back(':');
                        luaValueToJson(L, -1, out, depth + 1);
                    }
                    lua_pop(L, 1);
                }
                out.push_back('}');
                break;
            }
            out += "{\"__lua_entries\":[";
            bool first = true;
            lua_pushnil(L);
            while (lua_next(L, absIdx) != 0) {
                const int keyType = lua_type(L, -2);
                if (keyType == LUA_TNUMBER && isIntegralNumber(L, -2)) {
                    if (!first) out.push_back(',');
                    first = false;
                    char keyBuf[32];
                    std::snprintf(keyBuf, sizeof(keyBuf), "%" PRId64,
                                  static_cast<int64_t>(lua_tointeger(L, -2)));
                    out += "[\"i\",";
                    out += keyBuf;
                    out.push_back(',');
                    luaValueToJson(L, -1, out, depth + 1);
                    out.push_back(']');
                } else if (keyType == LUA_TSTRING) {
                    if (!first) out.push_back(',');
                    first = false;
                    size_t keyLen = 0;
                    const char* key = lua_tolstring(L, -2, &keyLen);
                    out += "[\"s\",";
                    appendJsonString(out, key ? key : "", keyLen);
                    out.push_back(',');
                    luaValueToJson(L, -1, out, depth + 1);
                    out.push_back(']');
                }
                lua_pop(L, 1);
            }
            out += "]}";
            break;
        }
        default:
            out += "null";
    }
}

std::string encodeArgsToJsonArray(lua_State* L, int startIdx) {
    const int top = lua_gettop(L);
    std::string out = "[";
    for (int i = startIdx; i <= top; ++i) {
        if (i > startIdx) out.push_back(',');
        luaValueToJson(L, i, out, 0);
    }
    out.push_back(']');
    return out;
}

class JsonParser {
public:
    JsonParser(const char* data, size_t len) : cur_(data), end_(data + len) {}

    void skipWs() {
        while (cur_ < end_ && (*cur_ == ' ' || *cur_ == '\t' || *cur_ == '\r' || *cur_ == '\n')) ++cur_;
    }

    bool parseToLua(lua_State* L, int depth = 0) {
        if (depth > 32) {
            lua_pushnil(L);
            return false;
        }
        skipWs();
        if (cur_ >= end_) {
            lua_pushnil(L);
            return false;
        }
        const char c = *cur_;
        if (c == 'n' && end_ - cur_ >= 4 && std::memcmp(cur_, "null", 4) == 0) {
            cur_ += 4;
            lua_pushnil(L);
            return true;
        }
        if (c == 't' && end_ - cur_ >= 4 && std::memcmp(cur_, "true", 4) == 0) {
            cur_ += 4;
            lua_pushboolean(L, 1);
            return true;
        }
        if (c == 'f' && end_ - cur_ >= 5 && std::memcmp(cur_, "false", 5) == 0) {
            cur_ += 5;
            lua_pushboolean(L, 0);
            return true;
        }
        if (c == '"') {
            std::string value;
            if (!parseString(value)) return false;
            lua_pushlstring(L, value.data(), value.size());
            return true;
        }
        if (c == '[') {
            ++cur_;
            luaL_checkstack(L, 6, "json array decode");
            lua_newtable(L);
            skipWs();
            if (cur_ < end_ && *cur_ == ']') {
                ++cur_;
                return true;
            }
            int index = 1;
            while (cur_ < end_) {
                if (!parseToLua(L, depth + 1)) {
                    lua_pop(L, 1);
                    return false;
                }
                lua_rawseti(L, -2, index++);
                skipWs();
                if (cur_ < end_ && *cur_ == ',') {
                    ++cur_;
                } else if (cur_ < end_ && *cur_ == ']') {
                    ++cur_;
                    return true;
                } else {
                    lua_pop(L, 1);
                    return false;
                }
            }
            lua_pop(L, 1);
            return false;
        }
        if (c == '{') {
            ++cur_;
            luaL_checkstack(L, 8, "json object decode");
            lua_newtable(L);
            skipWs();
            if (cur_ < end_ && *cur_ == '}') {
                ++cur_;
                return true;
            }
            bool sparseEntries = false;
            int keyCount = 0;
            while (cur_ < end_) {
                skipWs();
                std::string key;
                if (!parseString(key)) {
                    lua_pop(L, 1);
                    return false;
                }
                skipWs();
                if (cur_ >= end_ || *cur_ != ':') {
                    lua_pop(L, 1);
                    return false;
                }
                ++cur_;
                ++keyCount;
                sparseEntries = keyCount == 1 && key == "__lua_entries";
                lua_pushlstring(L, key.data(), key.size());
                if (!parseToLua(L, depth + 1)) {
                    lua_pop(L, 2);
                    return false;
                }
                lua_rawset(L, -3);
                skipWs();
                if (cur_ < end_ && *cur_ == ',') {
                    ++cur_;
                } else if (cur_ < end_ && *cur_ == '}') {
                    ++cur_;
                    break;
                } else {
                    lua_pop(L, 1);
                    return false;
                }
            }
            if (sparseEntries && keyCount == 1) {
                lua_getfield(L, -1, "__lua_entries");
                if (lua_istable(L, -1)) {
                    lua_newtable(L);
                    const size_t count = lua_rawlen(L, -2);
                    for (size_t i = 1; i <= count; ++i) {
                        lua_rawgeti(L, -2, static_cast<int>(i));
                        if (lua_istable(L, -1)) {
                            lua_rawgeti(L, -1, 1);
                            const char* keyType = lua_tostring(L, -1);
                            lua_pop(L, 1);
                            lua_rawgeti(L, -1, 2);
                            lua_rawgeti(L, -2, 3);
                            if (keyType && keyType[0] == 'i' && isIntegralNumber(L, -2)) {
                                lua_rawset(L, -4);
                            } else if (keyType && keyType[0] == 's' && lua_isstring(L, -2)) {
                                lua_rawset(L, -4);
                            } else {
                                lua_pop(L, 2);
                            }
                        }
                        lua_pop(L, 1);
                    }
                    lua_replace(L, -3);
                    lua_pop(L, 1);
                } else {
                    lua_pop(L, 1);
                }
            }
            return true;
        }
        if (c == '-' || (c >= '0' && c <= '9')) return parseNumber(L);
        return false;
    }

private:
    static int hexDigit(char c) {
        if (c >= '0' && c <= '9') return c - '0';
        if (c >= 'a' && c <= 'f') return 10 + c - 'a';
        if (c >= 'A' && c <= 'F') return 10 + c - 'A';
        return -1;
    }

    static void appendUtf8(std::string& out, uint32_t cp) {
        if (cp <= 0x7F) {
            out.push_back(static_cast<char>(cp));
        } else if (cp <= 0x7FF) {
            out.push_back(static_cast<char>(0xC0 | (cp >> 6)));
            out.push_back(static_cast<char>(0x80 | (cp & 0x3F)));
        } else if (cp <= 0xFFFF) {
            out.push_back(static_cast<char>(0xE0 | (cp >> 12)));
            out.push_back(static_cast<char>(0x80 | ((cp >> 6) & 0x3F)));
            out.push_back(static_cast<char>(0x80 | (cp & 0x3F)));
        } else if (cp <= 0x10FFFF) {
            out.push_back(static_cast<char>(0xF0 | (cp >> 18)));
            out.push_back(static_cast<char>(0x80 | ((cp >> 12) & 0x3F)));
            out.push_back(static_cast<char>(0x80 | ((cp >> 6) & 0x3F)));
            out.push_back(static_cast<char>(0x80 | (cp & 0x3F)));
        }
    }

    bool parseHex4(uint32_t& out) {
        if (end_ - cur_ < 4) return false;
        uint32_t value = 0;
        for (int i = 0; i < 4; ++i) {
            const int digit = hexDigit(cur_[i]);
            if (digit < 0) return false;
            value = (value << 4) | static_cast<uint32_t>(digit);
        }
        cur_ += 4;
        out = value;
        return true;
    }

    bool parseString(std::string& out) {
        if (cur_ >= end_ || *cur_ != '"') return false;
        ++cur_;
        while (cur_ < end_) {
            const char c = *cur_++;
            if (c == '"') return true;
            if (c == '\\') {
                if (cur_ >= end_) return false;
                const char escaped = *cur_++;
                switch (escaped) {
                    case '"': out.push_back('"'); break;
                    case '\\': out.push_back('\\'); break;
                    case '/': out.push_back('/'); break;
                    case 'b': out.push_back('\b'); break;
                    case 'f': out.push_back('\f'); break;
                    case 'n': out.push_back('\n'); break;
                    case 'r': out.push_back('\r'); break;
                    case 't': out.push_back('\t'); break;
                    case 'u': {
                        uint32_t cp = 0;
                        if (!parseHex4(cp)) return false;
                        if (cp >= 0xD800 && cp <= 0xDBFF && end_ - cur_ >= 6 &&
                            cur_[0] == '\\' && cur_[1] == 'u') {
                            cur_ += 2;
                            uint32_t low = 0;
                            if (!parseHex4(low)) return false;
                            if (low >= 0xDC00 && low <= 0xDFFF) {
                                cp = 0x10000 + (((cp - 0xD800) << 10) | (low - 0xDC00));
                            }
                        }
                        appendUtf8(out, cp);
                        break;
                    }
                    default: out.push_back(escaped);
                }
            } else {
                out.push_back(c);
            }
        }
        return false;
    }

    bool parseNumber(lua_State* L) {
        const char* start = cur_;
        bool isFloat = false;
        if (*cur_ == '-') ++cur_;
        while (cur_ < end_ && *cur_ >= '0' && *cur_ <= '9') ++cur_;
        if (cur_ < end_ && *cur_ == '.') {
            isFloat = true;
            ++cur_;
            while (cur_ < end_ && *cur_ >= '0' && *cur_ <= '9') ++cur_;
        }
        if (cur_ < end_ && (*cur_ == 'e' || *cur_ == 'E')) {
            isFloat = true;
            ++cur_;
            if (cur_ < end_ && (*cur_ == '+' || *cur_ == '-')) ++cur_;
            while (cur_ < end_ && *cur_ >= '0' && *cur_ <= '9') ++cur_;
        }
        const std::string token(start, cur_);
        if (!isFloat) {
            errno = 0;
            char* end = nullptr;
            const long long value = std::strtoll(token.c_str(), &end, 10);
            if (errno == 0 && end && *end == '\0') {
                lua_pushinteger(L, static_cast<lua_Integer>(value));
                return true;
            }
        }
        char* end = nullptr;
        const double value = std::strtod(token.c_str(), &end);
        if (end && *end == '\0') {
            lua_pushnumber(L, value);
            return true;
        }
        return false;
    }

    const char* cur_;
    const char* end_;
};

int invokeHostAndPushResult(lua_State* L, const std::string& method, const std::string& argsJson) {
    constexpr size_t kMaxHostPayloadBytes = 8 * 1024 * 1024;
    if (argsJson.size() > kMaxHostPayloadBytes) {
        return luaL_error(L, "%s payload too large: %d bytes", method.c_str(),
                          static_cast<int>(argsJson.size()));
    }
    auto* ctx = getContext(L);
    if (!ctx || !ctx->callbacks || !ctx->callbacks->hostCall) {
        return luaL_error(L, "GGLwb host bridge not configured");
    }
    if (isCancelled(L)) {
        lua_pushstring(L, kCancelSentinel);
        return lua_error(L);
    }
    const char* responseRaw = ctx->callbacks->hostCall(
        ctx->callbacks->context, method.c_str(), argsJson.c_str());
    if (isCancelled(L)) {
        lua_pushstring(L, kCancelSentinel);
        return lua_error(L);
    }
    if (!responseRaw || responseRaw[0] == '\0') {
        lua_pushnil(L);
        return 1;
    }
    const std::string response(responseRaw);
    JsonParser parser(response.data(), response.size());
    if (!parser.parseToLua(L) || !lua_istable(L, -1)) {
        lua_pop(L, 1);
        lua_pushlstring(L, response.data(), response.size());
        return 1;
    }
    lua_getfield(L, -1, "cancelled");
    const bool hostCancelled = lua_toboolean(L, -1) != 0;
    lua_pop(L, 1);
    if (hostCancelled) {
        lua_pop(L, 1);
        lua_pushstring(L, kCancelSentinel);
        return lua_error(L);
    }
    lua_getfield(L, -1, "ok");
    const bool ok = lua_toboolean(L, -1) != 0;
    lua_pop(L, 1);
    if (!ok) {
        lua_getfield(L, -1, "raise");
        const bool shouldRaise = lua_toboolean(L, -1) != 0;
        lua_pop(L, 1);
        lua_getfield(L, -1, "error");
        const char* errorRaw = lua_isstring(L, -1) ? lua_tostring(L, -1) : "Host call failed";
        const std::string error = errorRaw ? errorRaw : "Host call failed";
        lua_pop(L, 2);
        if (shouldRaise) return luaL_error(L, "%s", error.c_str());
        lua_pushlstring(L, error.data(), error.size());
        return 1;
    }
    lua_getfield(L, -1, "multi");
    if (lua_istable(L, -1)) {
        const int arrayIdx = lua_gettop(L);
        int count = 0;
        lua_pushnil(L);
        while (lua_next(L, arrayIdx) != 0) {
            if (lua_type(L, -2) == LUA_TNUMBER) {
                count = std::max(count, static_cast<int>(lua_tointeger(L, -2)));
            }
            lua_pop(L, 1);
        }
        luaL_checkstack(L, count + 2, "multi return");
        for (int i = 1; i <= count; ++i) lua_rawgeti(L, arrayIdx, i);
        lua_remove(L, arrayIdx);
        lua_remove(L, arrayIdx - 1);
        return count;
    }
    lua_pop(L, 1);
    lua_getfield(L, -1, "value");
    lua_remove(L, -2);
    return 1;
}

int ggHostDispatch(lua_State* L) {
    const char* method = lua_tostring(L, lua_upvalueindex(1));
    return invokeHostAndPushResult(
        L, std::string("gg.") + (method ? method : ""), encodeArgsToJsonArray(L, 1));
}

int genericHostDispatch(lua_State* L) {
    const char* method = luaL_checkstring(L, 1);
    return invokeHostAndPushResult(L, method ? method : "", encodeArgsToJsonArray(L, 2));
}

void formatLuaValue(lua_State* L, int idx, std::string& out, int depth,
                    std::vector<const void*>& seen) {
    const int absIdx = lua_absindex(L, idx);
    switch (lua_type(L, absIdx)) {
        case LUA_TNIL: out += "nil"; break;
        case LUA_TBOOLEAN: out += lua_toboolean(L, absIdx) ? "true" : "false"; break;
        case LUA_TNUMBER: {
            char buf[48];
            if (isIntegralNumber(L, absIdx)) {
                std::snprintf(buf, sizeof(buf), "%" PRId64,
                              static_cast<int64_t>(lua_tointeger(L, absIdx)));
            } else {
                std::snprintf(buf, sizeof(buf), "%.14g",
                              static_cast<double>(lua_tonumber(L, absIdx)));
            }
            out += buf;
            break;
        }
        case LUA_TSTRING: {
            size_t len = 0;
            const char* value = lua_tolstring(L, absIdx, &len);
            if (depth > 0) out.push_back('\'');
            out.append(value ? value : "", len);
            if (depth > 0) out.push_back('\'');
            break;
        }
        case LUA_TTABLE: {
            if (depth >= 4) {
                out += "{...}";
                break;
            }
            const void* ptr = lua_topointer(L, absIdx);
            if (std::find(seen.begin(), seen.end(), ptr) != seen.end()) {
                out += "{<cycle>}";
                break;
            }
            seen.push_back(ptr);
            out += "{\n";
            int shown = 0;
            lua_pushnil(L);
            while (lua_next(L, absIdx) != 0) {
                if (shown >= 64) {
                    lua_pop(L, 2);
                    for (int i = 0; i <= depth; ++i) out += "  ";
                    out += "...\n";
                    break;
                }
                for (int i = 0; i <= depth; ++i) out += "  ";
                out.push_back('[');
                formatLuaValue(L, -2, out, depth + 1, seen);
                out += "] = ";
                formatLuaValue(L, -1, out, depth + 1, seen);
                out += ",\n";
                ++shown;
                lua_pop(L, 1);
            }
            for (int i = 0; i < depth; ++i) out += "  ";
            out.push_back('}');
            seen.pop_back();
            break;
        }
        default: {
            size_t len = 0;
            const char* value = luaL_tolstring(L, absIdx, &len);
            if (value) out.append(value, len);
            lua_pop(L, 1);
        }
    }
}

int safePrint(lua_State* L) {
    auto* ctx = getContext(L);
    std::string line;
    std::vector<const void*> seen;
    const int count = lua_gettop(L);
    for (int i = 1; i <= count; ++i) {
        if (i > 1) line.push_back('\t');
        formatLuaValue(L, i, line, 0, seen);
    }
    if (ctx && ctx->callbacks && ctx->callbacks->print) {
        ctx->callbacks->print(ctx->callbacks->context, line.c_str());
    }
    return 0;
}

int safeOsExit(lua_State* L) {
    int code = 0;
    if (lua_isboolean(L, 1)) {
        code = lua_toboolean(L, 1) ? 0 : 1;
    } else if (isIntegralNumber(L, 1)) {
        code = static_cast<int>(lua_tointeger(L, 1));
    }
    const std::string sentinel = std::string(kExitSentinelPrefix) + std::to_string(code);
    lua_pushlstring(L, sentinel.data(), sentinel.size());
    return lua_error(L);
}

int disabledShell(lua_State* L) {
    lua_pushnil(L);
    lua_pushliteral(L, "shell execution is disabled in GGLwb sandbox");
    return 2;
}

int wrappedIoOpen(lua_State* L) {
    const char* filename = luaL_checkstring(L, 1);
    const char* mode = luaL_optstring(L, 2, "r");
    if (filename && mode && (std::strchr(mode, 'w') || std::strchr(mode, 'a'))) {
        ensureParentDirectories(filename);
    }
    lua_pushvalue(L, lua_upvalueindex(1));
    lua_insert(L, 1);
    lua_call(L, lua_gettop(L) - 1, LUA_MULTRET);
    return lua_gettop(L);
}

int ggGetFile(lua_State* L) {
    auto* ctx = getContext(L);
    lua_Debug ar {};
    for (int level = 1; level <= 16; ++level) {
        if (!lua_getstack(L, level, &ar)) break;
        if (lua_getinfo(L, "S", &ar) && ar.source && ar.source[0] == '@') {
            lua_pushstring(L, ar.source + 1);
            return 1;
        }
    }
    lua_pushstring(L, ctx && ctx->scriptPath ? ctx->scriptPath : "");
    return 1;
}

int ggGetLine(lua_State* L) {
    lua_Debug ar {};
    for (int level = 1; level <= 16; ++level) {
        if (!lua_getstack(L, level, &ar)) break;
        if (lua_getinfo(L, "l", &ar) && ar.currentline > 0) {
            lua_pushinteger(L, ar.currentline);
            return 1;
        }
    }
    lua_pushinteger(L, 0);
    return 1;
}

int ggSleep(lua_State* L) {
    const lua_Integer milliseconds = luaL_checkinteger(L, 1);
    if (milliseconds <= 0) return 0;
    const auto deadline = std::chrono::steady_clock::now() + std::chrono::milliseconds(milliseconds);
    while (true) {
        if (isCancelled(L)) {
            lua_pushstring(L, kCancelSentinel);
            return lua_error(L);
        }
        const auto now = std::chrono::steady_clock::now();
        if (now >= deadline) break;
        const auto remaining = std::chrono::duration_cast<std::chrono::milliseconds>(deadline - now).count();
        std::this_thread::sleep_for(std::chrono::milliseconds(std::min<int64_t>(remaining, 20)));
    }
    return 0;
}

std::vector<uint32_t> decodeUtf8(const char* text, size_t len) {
    std::vector<uint32_t> out;
    size_t i = 0;
    while (i < len) {
        const uint8_t c = static_cast<uint8_t>(text[i]);
        if (c < 0x80) {
            out.push_back(c);
            ++i;
        } else if ((c & 0xE0) == 0xC0 && i + 1 < len) {
            out.push_back(((c & 0x1F) << 6) | (static_cast<uint8_t>(text[i + 1]) & 0x3F));
            i += 2;
        } else if ((c & 0xF0) == 0xE0 && i + 2 < len) {
            out.push_back(((c & 0x0F) << 12) |
                          ((static_cast<uint8_t>(text[i + 1]) & 0x3F) << 6) |
                          (static_cast<uint8_t>(text[i + 2]) & 0x3F));
            i += 3;
        } else if ((c & 0xF8) == 0xF0 && i + 3 < len) {
            out.push_back(((c & 0x07) << 18) |
                          ((static_cast<uint8_t>(text[i + 1]) & 0x3F) << 12) |
                          ((static_cast<uint8_t>(text[i + 2]) & 0x3F) << 6) |
                          (static_cast<uint8_t>(text[i + 3]) & 0x3F));
            i += 4;
        } else {
            out.push_back('?');
            ++i;
        }
    }
    return out;
}

int ggBytes(lua_State* L) {
    size_t len = 0;
    const char* text = luaL_checklstring(L, 1, &len);
    const char* encodingRaw = luaL_optstring(L, 2, "UTF-8");
    std::string encoding = encodingRaw ? encodingRaw : "UTF-8";
    std::transform(encoding.begin(), encoding.end(), encoding.begin(),
                   [](unsigned char c) { return static_cast<char>(std::toupper(c)); });
    std::vector<uint8_t> out;
    if (encoding == "UTF-8" || encoding == "UTF8") {
        out.assign(reinterpret_cast<const uint8_t*>(text),
                   reinterpret_cast<const uint8_t*>(text) + len);
    } else if (encoding == "US-ASCII" || encoding == "ASCII") {
        for (uint32_t cp : decodeUtf8(text, len)) out.push_back(cp <= 0x7F ? cp : '?');
    } else if (encoding == "ISO-8859-1" || encoding == "LATIN1") {
        for (uint32_t cp : decodeUtf8(text, len)) out.push_back(cp <= 0xFF ? cp : '?');
    } else if (encoding == "UTF-16LE" || encoding == "UTF-16BE" || encoding == "UTF-16") {
        const bool bigEndian = encoding == "UTF-16BE" || encoding == "UTF-16";
        if (encoding == "UTF-16") {
            out.push_back(0xFE);
            out.push_back(0xFF);
        }
        auto pushUnit = [&](uint16_t unit) {
            if (bigEndian) {
                out.push_back(static_cast<uint8_t>(unit >> 8));
                out.push_back(static_cast<uint8_t>(unit & 0xFF));
            } else {
                out.push_back(static_cast<uint8_t>(unit & 0xFF));
                out.push_back(static_cast<uint8_t>(unit >> 8));
            }
        };
        for (uint32_t cp : decodeUtf8(text, len)) {
            if (cp <= 0xFFFF) {
                pushUnit(static_cast<uint16_t>(cp));
            } else {
                const uint32_t value = cp - 0x10000;
                pushUnit(static_cast<uint16_t>(0xD800 + (value >> 10)));
                pushUnit(static_cast<uint16_t>(0xDC00 + (value & 0x3FF)));
            }
        }
    } else {
        out.assign(reinterpret_cast<const uint8_t*>(text),
                   reinterpret_cast<const uint8_t*>(text) + len);
    }
    lua_createtable(L, static_cast<int>(out.size()), 0);
    for (size_t i = 0; i < out.size(); ++i) {
        lua_pushinteger(L, out[i]);
        lua_rawseti(L, -2, static_cast<int>(i + 1));
    }
    return 1;
}

struct SaveVarContext {
    std::unordered_map<const void*, std::string> tableNames;
    std::ostringstream declarations;
    std::ostringstream assignments;
    int nextId = 1;

    static std::string quote(const char* data, size_t len) {
        std::string out = "\"";
        for (size_t i = 0; i < len; ++i) {
            const unsigned char c = static_cast<unsigned char>(data[i]);
            switch (c) {
                case '"': out += "\\\""; break;
                case '\\': out += "\\\\"; break;
                case '\n': out += "\\n"; break;
                case '\r': out += "\\r"; break;
                case '\t': out += "\\t"; break;
                case '\0': out += "\\000"; break;
                default:
                    if (c < 0x20 || c == 0x7F) {
                        char buf[8];
                        std::snprintf(buf, sizeof(buf), "\\%03u", static_cast<unsigned>(c));
                        out += buf;
                    } else {
                        out.push_back(static_cast<char>(c));
                    }
            }
        }
        out.push_back('"');
        return out;
    }

    std::string serialize(lua_State* L, int idx, int depth) {
        if (depth > 64) return "nil";
        const int absIdx = lua_absindex(L, idx);
        switch (lua_type(L, absIdx)) {
            case LUA_TNIL: return "nil";
            case LUA_TBOOLEAN: return lua_toboolean(L, absIdx) ? "true" : "false";
            case LUA_TNUMBER: {
                if (isIntegralNumber(L, absIdx)) {
                    char buf[32];
                    std::snprintf(buf, sizeof(buf), "%" PRId64,
                                  static_cast<int64_t>(lua_tointeger(L, absIdx)));
                    return buf;
                }
                const double value = lua_tonumber(L, absIdx);
                if (std::isnan(value)) return "(0/0)";
                if (std::isinf(value)) return value > 0 ? "(1/0)" : "(-1/0)";
                char buf[48];
                std::snprintf(buf, sizeof(buf), "%.17g", value);
                return buf;
            }
            case LUA_TSTRING: {
                size_t len = 0;
                const char* value = lua_tolstring(L, absIdx, &len);
                return quote(value ? value : "", len);
            }
            case LUA_TTABLE: {
                const void* ptr = lua_topointer(L, absIdx);
                auto found = tableNames.find(ptr);
                if (found != tableNames.end()) return found->second;
                const std::string name = "t" + std::to_string(nextId++);
                tableNames[ptr] = name;
                declarations << "local " << name << " = {}\n";
                luaL_checkstack(L, 6, "saveVariable");
                lua_pushnil(L);
                while (lua_next(L, absIdx) != 0) {
                    const int keyType = lua_type(L, -2);
                    const int valueType = lua_type(L, -1);
                    auto serializable = [](int type) {
                        return type == LUA_TNUMBER || type == LUA_TSTRING ||
                               type == LUA_TBOOLEAN || type == LUA_TTABLE;
                    };
                    if (serializable(keyType) && serializable(valueType)) {
                        const std::string key = serialize(L, -2, depth + 1);
                        const std::string value = serialize(L, -1, depth + 1);
                        assignments << name << "[" << key << "] = " << value << "\n";
                    }
                    lua_pop(L, 1);
                }
                return name;
            }
            default: return "nil";
        }
    }
};

int ggSaveVariable(lua_State* L) {
    const char* filename = luaL_checkstring(L, 2);
    if (!filename || filename[0] == '\0') {
        lua_pushliteral(L, "Invalid filename");
        return 1;
    }
    ensureParentDirectories(filename);
    SaveVarContext context;
    const std::string root = context.serialize(L, 1, 0);
    std::ofstream out(filename, std::ios::out | std::ios::binary | std::ios::trunc);
    if (!out.is_open()) {
        const std::string error = std::string("Failed to open file for writing: ") + filename;
        lua_pushlstring(L, error.data(), error.size());
        return 1;
    }
    out << context.declarations.str() << context.assignments.str() << "return " << root << "\n";
    out.close();
    if (out.fail()) {
        const std::string error = std::string("Failed to write file: ") + filename;
        lua_pushlstring(L, error.data(), error.size());
        return 1;
    }
    lua_pushboolean(L, 1);
    return 1;
}

void rememberFunctionName(lua_State* L, const char* name) {
    luaL_getsubtable(L, LUA_REGISTRYINDEX, "_GGLWB_FUNCTION_NAMES");
    lua_pushvalue(L, -2);
    lua_pushstring(L, name);
    lua_rawset(L, -3);
    lua_pop(L, 1);
}

void registerSandbox(lua_State* L) {
    lua_pushcfunction(L, safePrint);
    rememberFunctionName(L, "print");
    lua_setglobal(L, "print");
    lua_getglobal(L, "os");
    if (lua_istable(L, -1)) {
        lua_pushcfunction(L, safeOsExit);
        rememberFunctionName(L, "exit");
        lua_setfield(L, -2, "exit");
        lua_pushstring(L, "execute");
        lua_pushcclosure(L, disabledShell, 1);
        rememberFunctionName(L, "execute");
        lua_setfield(L, -2, "execute");
    }
    lua_pop(L, 1);
    lua_getglobal(L, "io");
    if (lua_istable(L, -1)) {
        lua_pushstring(L, "popen");
        lua_pushcclosure(L, disabledShell, 1);
        rememberFunctionName(L, "popen");
        lua_setfield(L, -2, "popen");
        lua_getfield(L, -1, "open");
        if (lua_isfunction(L, -1)) {
            lua_pushcclosure(L, wrappedIoOpen, 1);
            rememberFunctionName(L, "open");
            lua_setfield(L, -2, "open");
        } else {
            lua_pop(L, 1);
        }
    }
    lua_pop(L, 1);
}

void registerGgModule(lua_State* L, const GGLwbLua52RuntimeProps* props) {
    lua_newtable(L);
    auto setInt = [&](const char* key, lua_Integer value) {
        lua_pushinteger(L, value);
        lua_setfield(L, -2, key);
    };
    auto setStr = [&](const char* key, const char* value) {
        lua_pushstring(L, value ? value : "");
        lua_setfield(L, -2, key);
    };
    auto setHostFn = [&](const char* name) {
        lua_pushstring(L, name);
        lua_pushcclosure(L, ggHostDispatch, 1);
        rememberFunctionName(L, name);
        lua_setfield(L, -2, name);
    };
    auto setNativeFn = [&](const char* name, lua_CFunction fn) {
        lua_pushcfunction(L, fn);
        rememberFunctionName(L, name);
        lua_setfield(L, -2, name);
    };
    setStr("ANDROID_SDK_INT", props->androidSdkInt);
    setStr("PACKAGE", props->packageName);
    setStr("VERSION", props->version);
    setInt("VERSION_INT", props->versionInt);
    setInt("BUILD", props->build);
    setStr("FILES_DIR", props->filesDir);
    setStr("CACHE_DIR", props->cacheDir);
    setStr("EXT_FILES_DIR", props->extFilesDir);
    setStr("EXT_CACHE_DIR", props->extCacheDir);
    setStr("EXT_STORAGE", props->extStorage);
    setInt("TYPE_BYTE", 1);
    setInt("TYPE_WORD", 2);
    setInt("TYPE_DWORD", 4);
    setInt("TYPE_XOR", 8);
    setInt("TYPE_FLOAT", 16);
    setInt("TYPE_QWORD", 32);
    setInt("TYPE_DOUBLE", 64);
    setInt("TYPE_AUTO", 127);
    setInt("SIGN_EQUAL", 0x20000000);
    setInt("SIGN_NOT_EQUAL", 0x10000000);
    setInt("SIGN_LESS_OR_EQUAL", 0x08000000);
    setInt("SIGN_GREATER_OR_EQUAL", 0x04000000);
    setInt("SIGN_FUZZY_EQUAL", 0x20000000);
    setInt("SIGN_FUZZY_NOT_EQUAL", 0x10000000);
    setInt("SIGN_FUZZY_LESS", 0x08000000);
    setInt("SIGN_FUZZY_GREATER", 0x04000000);
    setInt("REGION_C_HEAP", 1);
    setInt("REGION_JAVA_HEAP", 2);
    setInt("REGION_C_ALLOC", 4);
    setInt("REGION_C_DATA", 8);
    setInt("REGION_C_BSS", 16);
    setInt("REGION_ANONYMOUS", 32);
    setInt("REGION_STACK", 64);
    setInt("REGION_CODE_APP", 16384);
    setInt("REGION_CODE_SYS", 32768);
    setInt("REGION_JAVA", 65536);
    setInt("REGION_BAD", 131072);
    setInt("REGION_PPSSPP", 262144);
    setInt("REGION_ASHMEM", 524288);
    setInt("REGION_VIDEO", 1048576);
    setInt("REGION_OTHER", -2080896);
    setInt("LOAD_VALUES", 2);
    setInt("LOAD_VALUES_FREEZE", 3);
    setInt("LOAD_APPEND", 8);
    setInt("SAVE_AS_TEXT", 1);
    setInt("FREEZE_NORMAL", 0);
    setInt("FREEZE_MAY_INCREASE", 1);
    setInt("FREEZE_MAY_DECREASE", 2);
    setInt("FREEZE_IN_RANGE", 3);
    setInt("PROT_NONE", 0);
    setInt("PROT_READ", 1);
    setInt("PROT_WRITE", 2);
    setInt("PROT_EXEC", 4);
    setInt("POINTER_EXECUTABLE_WRITABLE", 1);
    setInt("POINTER_EXECUTABLE", 2);
    setInt("POINTER_NO", 4);
    setInt("POINTER_READ_ONLY", 8);
    setInt("POINTER_WRITABLE", 16);
    setInt("DUMP_SKIP_SYSTEM_LIBS", 1);
    setInt("TAB_SETTINGS", 0);
    setInt("TAB_SEARCH", 1);
    setInt("TAB_SAVED_LIST", 2);
    setInt("TAB_MEMORY_EDITOR", 3);
    setInt("ASM_ARM", 4);
    setInt("ASM_THUMB", 5);
    setInt("ASM_ARM64", 6);
    setNativeFn("getFile", ggGetFile);
    setNativeFn("getLine", ggGetLine);
    setNativeFn("sleep", ggSleep);
    setNativeFn("bytes", ggBytes);
    setNativeFn("saveVariable", ggSaveVariable);
    static const char* hostMethods[] = {
        "allocatePage", "copyMemory", "copyText", "disasm", "dumpMemory",
        "getRangesList", "getTargetInfo", "getTargetPackage", "isPackageInstalled",
        "makeRequest", "processKill", "require", "skipRestoreState", "unrandomizer",
        "playMusic", "playVideo", "setProcessX", "toast", "alert", "prompt",
        "choice", "multiChoice", "isVisible", "setVisible", "getActiveTab",
        "showUiButton", "hideUiButton", "isClickedUiButton", "getRanges", "setRanges",
        "searchNumber", "refineNumber", "startFuzzy", "searchFuzzy", "searchAddress",
        "refineAddress", "searchPointer", "getResultCount", "getResultsCount",
        "getResults", "clearResults", "removeResults", "loadResults", "getSelectedResults",
        "editAll", "setValues", "getValues", "getValuesRange", "gotoAddress",
        "getSelectedElements", "readPointer", "isPointer", "ExclusiveoutputG", "getRaw", "command",
        "processPause", "processResume", "processToggle",
        "isProcessPaused", "timeJump", "getSpeed", "setSpeed", "manageTimeHooks",
        "runScript", "manageBreakpoints", "bpModifyRegister", "getBreakpointTrace",
        "inspectSoModule", "loadList", "saveList", "clearList", "addListItems",
        "getListItems", "removeListItems", "getSelectedListItems", "getLocale",
        "numberToLocale", "numberFromLocale",
        "structDefine", "structRead", "structWrite", "pointerValidate",
        "getTids", "logWrite", "addWatchItem",
        "isAddressWritable", "regionInfo", "bitFields", "exportCeXml", "importAddressText",
        "patchBackup", "patchRestore", "patchList"
    };
    for (const char* method : hostMethods) setHostFn(method);
    lua_setglobal(L, "gg");
    lua_getglobal(L, "package");
    if (lua_istable(L, -1)) {
        lua_getfield(L, -1, "loaded");
        if (lua_istable(L, -1)) {
            lua_getglobal(L, "gg");
            lua_setfield(L, -2, "gg");
        }
        lua_pop(L, 1);
    }
    lua_pop(L, 1);
}

void configurePackagePaths(lua_State* L, const char* scriptPath, const char* pluginDir) {
    lua_getglobal(L, "package");
    if (!lua_istable(L, -1)) {
        lua_pop(L, 1);
        return;
    }
    std::string extra;
    auto addDir = [&](std::string dir) {
        if (dir.empty()) return;
        while (dir.size() > 1 && dir.back() == '/') dir.pop_back();
        if (!extra.empty()) extra.push_back(';');
        extra += dir + "/?.lua;" + dir + "/?/init.lua";
    };
    const std::string path = scriptPath ? scriptPath : "";
    const auto slash = path.find_last_of('/');
    if (slash != std::string::npos && slash > 0) addDir(path.substr(0, slash));
    addDir(pluginDir ? pluginDir : "");
    if (!extra.empty()) {
        lua_getfield(L, -1, "path");
        const std::string current = lua_isstring(L, -1) ? lua_tostring(L, -1) : "";
        lua_pop(L, 1);
        lua_pushlstring(L, (extra + ";" + current).data(), extra.size() + 1 + current.size());
        lua_setfield(L, -2, "path");
    }
    lua_pop(L, 1);
}

const char kCompatibilityBootstrap[] =
    "loadstring = loadstring or load\n"
    "unpack = unpack or table.unpack\n"
    "table.getn = table.getn or function(t) return #t end\n"
    "table.maxn = table.maxn or function(t) local n=0 for k,_ in pairs(t) do "
    "if type(k)=='number' and k>n then n=k end end return n end\n"
    "table.foreach = table.foreach or function(t,f) for k,v in pairs(t) do "
    "local r=f(k,v) if r~=nil then return r end end end\n"
    "table.foreachi = table.foreachi or function(t,f) for i,v in ipairs(t) do "
    "local r=f(i,v) if r~=nil then return r end end end\n"
    "math.pow = math.pow or function(x,y) return x^y end\n"
    "math.log10 = math.log10 or function(x) return math.log(x)/math.log(10) end\n";

char* duplicateString(const std::string& value) {
    if (value.empty()) return nullptr;
    auto* out = static_cast<char*>(std::malloc(value.size() + 1));
    if (!out) return nullptr;
    std::memcpy(out, value.c_str(), value.size() + 1);
    return out;
}

void setError(GGLwbLua52Result* result, const std::string& error) {
    if (!result) return;
    std::free(result->error);
    result->error = duplicateString(error);
    result->ok = 0;
}

std::string luaError(lua_State* L, const char* fallback) {
    const char* error = lua_tostring(L, -1);
    return error ? error : fallback;
}

void runLua52(const char* source, size_t sourceSize, const char* chunkName,
              const char* scriptPath, const GGLwbLua52RuntimeProps* props,
              const GGLwbLua52Callbacks* callbacks, GGLwbLua52Result* result) {
    lua_State* L = luaL_newstate();
    if (!L) {
        setError(result, "Failed to initialize " GGLWB_LUA_VM_NAME " compatibility VM");
        return;
    }
    BridgeContext context;
    context.callbacks = callbacks;
    context.scriptPath = scriptPath ? scriptPath : "";
    luaL_openlibs(L);
    lua_pushlightuserdata(L, &kContextRegKey);
    lua_pushlightuserdata(L, &context);
    lua_rawset(L, LUA_REGISTRYINDEX);
    G(L)->gglwbCancelContext = callbacks->context;
    G(L)->gglwbIsCancelled = callbacks->isCancelled;
    registerSandbox(L);
    registerGgModule(L, props);
    configurePackagePaths(L, scriptPath, props->pluginDir);
    lua_pushcfunction(L, genericHostDispatch);
    lua_setglobal(L, "__rlggHostCall");
    int status = luaL_loadbufferx(L, kCompatibilityBootstrap,
                                  std::strlen(kCompatibilityBootstrap),
                                  "@gglwb_lua52_bootstrap", "t");
    if (status == LUA_OK) status = lua_pcall(L, 0, 0, 0);
    if (status != LUA_OK) {
        setError(result, std::string("[Bootstrap Error] ") + luaError(L, "unknown"));
        lua_close(L);
        return;
    }
    status = luaL_loadbufferx(L, source, sourceSize, chunkName, nullptr);
    if (status != LUA_OK) {
        setError(result, luaError(L, "Failed to load Lua script"));
        lua_close(L);
        return;
    }
    status = lua_pcall(L, 0, 0, 0);
    if (status == LUA_OK) {
        result->ok = 1;
        lua_close(L);
        return;
    }
    const std::string error = luaError(L, "Unknown Lua runtime error");
    if (error.find(kCancelSentinel) != std::string::npos || isCancelled(L)) {
        result->cancelled = 1;
        setError(result, "Script cancelled by user");
    } else {
        const auto exitPos = error.find(kExitSentinelPrefix);
        if (exitPos != std::string::npos) {
            result->ok = 1;
            result->exited = 1;
            result->exitCode = std::atoi(error.c_str() + exitPos + std::strlen(kExitSentinelPrefix));
        } else {
            setError(result, error);
        }
    }
    lua_close(L);
}

} // namespace

extern "C" {

GGLWB_LUA52_EXPORT int gglwbLua52IsSupportedChunk(const char* data, size_t size) {
    static const unsigned char expectedHeader[18] = {
        0x1B, 0x4C, 0x75, 0x61, GGLWB_LUA_CHUNK_VERSION, 0x00, 0x01, 0x04, 0x04,
        0x04, 0x08, 0x00, 0x19, 0x93, 0x0D, 0x0A, 0x1A, 0x0A
    };
    return data && size >= sizeof(expectedHeader) &&
           std::memcmp(data, expectedHeader, sizeof(expectedHeader)) == 0;
}

GGLWB_LUA52_EXPORT void gglwbLua52Run(
    const char* source,
    size_t sourceSize,
    const char* chunkName,
    const char* scriptPath,
    const GGLwbLua52RuntimeProps* props,
    const GGLwbLua52Callbacks* callbacks,
    GGLwbLua52Result* outResult
) {
    if (!outResult) return;
    *outResult = GGLwbLua52Result{};
    if (!source || !chunkName || !props || !callbacks) {
        setError(outResult, "Invalid " GGLWB_LUA_VM_NAME " bridge arguments");
        return;
    }
    try {
        runLua52(source, sourceSize, chunkName, scriptPath, props, callbacks, outResult);
    } catch (const std::exception& error) {
        setError(outResult, std::string(GGLWB_LUA_VM_NAME " bridge exception: ") + error.what());
    } catch (...) {
        setError(outResult, "Unknown " GGLWB_LUA_VM_NAME " bridge exception");
    }
}

GGLWB_LUA52_EXPORT void gglwbLua52FreeResult(GGLwbLua52Result* result) {
    if (!result) return;
    std::free(result->error);
    result->error = nullptr;
}

} // extern "C"
