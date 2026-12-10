package com.littlecodesauce.gglwb.lua

import java.lang.reflect.Array
import java.lang.reflect.Constructor
import java.lang.reflect.Field
import java.lang.reflect.Method
import java.lang.reflect.Modifier

internal data class RlggLuaCallback(val id: String)

/** Pure JVM overload selection and argument coercion shared by constructors and methods. */
internal object RlggReflection {

    fun bindClass(name: String, loader: ClassLoader): Class<*> {
        val clean = name.trim()
        require(clean.isNotEmpty()) { "Java class name is empty" }
        primitive(clean)?.let { return it }
        var lastError: ClassNotFoundException? = null
        try {
            return Class.forName(clean, true, loader)
        } catch (e: ClassNotFoundException) {
            lastError = e
        }
        val parts = clean.split('.').toMutableList()
        for (split in parts.lastIndex downTo 1) {
            val candidate = buildString {
                append(parts.subList(0, split).joinToString("."))
                append('.')
                append(parts.subList(split, parts.size).joinToString("$"))
            }
            try {
                return Class.forName(candidate, true, loader)
            } catch (e: ClassNotFoundException) {
                lastError = e
            }
        }
        throw ClassNotFoundException("Java class not found: $clean", lastError)
    }

    fun field(type: Class<*>, name: String): Field = try {
        type.getField(name)
    } catch (e: NoSuchFieldException) {
        throw NoSuchFieldException("Java field ${type.name}.$name not found")
    }

    fun constructors(type: Class<*>, args: List<Any?>): Constructor<*> =
        select(type.constructors.filter { !it.isSynthetic }, args, { it.parameterTypes }, { it.isVarArgs }, { it.toString() })
            ?: throw NoSuchMethodException(
                "No compatible constructor ${type.name}(${args.joinToString { argumentName(it) }})"
            )

    fun method(type: Class<*>, name: String, static: Boolean, args: List<Any?>): Method {
        val candidates = type.methods.filter {
            it.name == name && !it.isBridge && !it.isSynthetic && Modifier.isStatic(it.modifiers) == static
        }
        if (candidates.isEmpty()) {
            val kind = if (static) "static " else "instance "
            throw NoSuchMethodException("Java ${kind}method ${type.name}.$name not found")
        }
        return select(candidates, args, { it.parameterTypes }, { it.isVarArgs }, { it.toString() })
            ?: throw NoSuchMethodException(
                "No compatible overload ${type.name}.$name(${args.joinToString { argumentName(it) }})"
            )
    }

    fun hasMethod(type: Class<*>, name: String, static: Boolean): Boolean = type.methods.any {
        it.name == name && Modifier.isStatic(it.modifiers) == static
    }

    fun argument(
        raw: Any?,
        requested: Class<*>,
        callbackFactory: (RlggLuaCallback, Class<*>) -> Any
    ): Any? = convert(raw, requested, callbackFactory)

    fun arguments(
        method: Method,
        rawArgs: List<Any?>,
        callbackFactory: (RlggLuaCallback, Class<*>) -> Any
    ): kotlin.Array<Any?> = convertArguments(method.parameterTypes, method.isVarArgs, rawArgs, callbackFactory)

    fun arguments(
        constructor: Constructor<*>,
        rawArgs: List<Any?>,
        callbackFactory: (RlggLuaCallback, Class<*>) -> Any
    ): kotlin.Array<Any?> = convertArguments(constructor.parameterTypes, constructor.isVarArgs, rawArgs, callbackFactory)

    private fun convertArguments(
        parameters: kotlin.Array<Class<*>>,
        varArgs: Boolean,
        rawArgs: List<Any?>,
        callbackFactory: (RlggLuaCallback, Class<*>) -> Any
    ): kotlin.Array<Any?> {
        if (!varArgs) {
            require(parameters.size == rawArgs.size) { "Argument count changed during overload resolution" }
            return kotlin.Array(parameters.size) { index ->
                convert(rawArgs[index], parameters[index], callbackFactory)
            }
        }
        val fixedCount = parameters.size - 1
        require(rawArgs.size >= fixedCount) { "Not enough vararg arguments" }
        val result = arrayOfNulls<Any?>(parameters.size)
        for (index in 0 until fixedCount) {
            result[index] = convert(rawArgs[index], parameters[index], callbackFactory)
        }
        val arrayType = parameters.last()
        val componentType = arrayType.componentType
        if (rawArgs.size == parameters.size) {
            val last = rawArgs.last()
            if (last == null || arrayType.isInstance(last)) {
                result[fixedCount] = last
                return result
            }
            if (last is List<*>) {
                result[fixedCount] = convert(last, arrayType, callbackFactory)
                return result
            }
        }
        val varargArray = Array.newInstance(componentType, rawArgs.size - fixedCount)
        for (index in fixedCount until rawArgs.size) {
            Array.set(varargArray, index - fixedCount, convert(rawArgs[index], componentType, callbackFactory))
        }
        result[fixedCount] = varargArray
        return result
    }

    private fun <T> select(
        candidates: List<T>,
        args: List<Any?>,
        parameterTypes: (T) -> kotlin.Array<Class<*>>,
        varArgs: (T) -> Boolean,
        description: (T) -> String
    ): T? = candidates
        .mapNotNull { candidate ->
            score(parameterTypes(candidate), varArgs(candidate), args)?.let { candidate to it }
        }
        .sortedWith(compareBy<Pair<T, Int>> { it.second }.thenBy { description(it.first) })
        .firstOrNull()?.first

    private fun score(parameters: kotlin.Array<Class<*>>, varArgs: Boolean, args: List<Any?>): Int? {
        if (!varArgs && parameters.size != args.size) return null
        if (varArgs && args.size < parameters.size - 1) return null
        var total = if (varArgs) 4 else 0
        val fixedCount = if (varArgs) parameters.size - 1 else parameters.size
        for (index in 0 until fixedCount) {
            total += conversionCost(args[index], parameters[index]) ?: return null
        }
        if (varArgs) {
            val arrayType = parameters.last()
            val componentType = arrayType.componentType
            if (args.size == parameters.size) {
                val last = args.last()
                if (last == null || arrayType.isInstance(last) || last is List<*>) {
                    total += conversionCost(last, arrayType) ?: 2
                    return total
                }
            }
            for (index in fixedCount until args.size) {
                total += conversionCost(args[index], componentType) ?: return null
            }
        }
        return total
    }

    private fun conversionCost(raw: Any?, requested: Class<*>): Int? {
        val boxed = boxed(requested)
        if (raw == null) return if (requested.isPrimitive) null else 3
        if (raw is RlggLuaCallback) return if (requested.isInterface) 1 else null
        if (boxed == Any::class.java) return 8
        if (raw is Long && raw >= Int.MIN_VALUE.toLong() && raw <= Int.MAX_VALUE.toLong()) {
            if (boxed == java.lang.Integer::class.java) return 0
            if (boxed == java.lang.Long::class.java) return 1
        }
        if (boxed == raw.javaClass) return 0
        if (boxed.isInstance(raw)) return 1
        if (requested.isPrimitive || Number::class.java.isAssignableFrom(boxed)) {
            if (raw is Number) {
                return when (boxed) {
                    java.lang.Integer::class.java -> 1
                    java.lang.Long::class.java -> 2
                    java.lang.Float::class.java, java.lang.Double::class.java -> 2
                    java.lang.Short::class.java, java.lang.Byte::class.java -> 3
                    Character::class.java -> 5
                    else -> 4
                }
            }
            if (raw is Boolean && boxed == java.lang.Boolean::class.java) return 0
            if (raw is Char && boxed == Character::class.java) return 0
        }
        if (boxed == java.lang.Boolean::class.java && raw is Boolean) return 0
        if (boxed == Character::class.java && (raw is Char || raw is Number || raw is String)) return 3
        if (raw is String && (boxed == String::class.java || boxed == CharSequence::class.java)) return 0
        if (requested.isArray && (raw is List<*> || raw is Map<*, *> || raw.javaClass.isArray)) return 3
        if (raw is Map<*, *> && Map::class.java.isAssignableFrom(boxed)) return 2
        if (raw is List<*> && Collection::class.java.isAssignableFrom(boxed)) return 3
        return null
    }

    private fun convert(
        raw: Any?,
        requested: Class<*>,
        callbackFactory: (RlggLuaCallback, Class<*>) -> Any
    ): Any? {
        if (raw is RlggLuaCallback) {
            require(requested.isInterface) { "Lua callback requires a Java interface, got ${requested.name}" }
            return callbackFactory(raw, requested)
        }
        if (raw == null) {
            require(!requested.isPrimitive) { "nil cannot be passed as ${requested.name}" }
            return null
        }
        if (requested.isArray) {
            val component = requested.componentType
            val values: List<Any?> = when (raw) {
                is List<*> -> raw
                is Map<*, *> -> {
                    require(raw.keys.all { it is Number }) { "Java array tables must only have numeric keys" }
                    raw.entries.map { (key, value) -> (key as Number).toInt() to value }
                        .sortedBy { it.first }
                        .map { it.second }
                }
                else -> {
                    if (raw.javaClass.isArray) {
                        List(Array.getLength(raw)) { Array.get(raw, it) }
                    } else {
                        throw IllegalArgumentException("Cannot convert ${raw.javaClass.name} to ${requested.name}")
                    }
                }
            }
            return Array.newInstance(component, values.size).also { array ->
                values.forEachIndexed { index, value ->
                    Array.set(array, index, convert(value, component, callbackFactory))
                }
            }
        }
        if (boxed(requested) == Character::class.java) {
            return when (raw) {
                is Number -> raw.toInt().toChar()
                is String -> raw.firstOrNull() ?: '\u0000'
                is Char -> raw
                else -> throw IllegalArgumentException("Cannot convert ${raw.javaClass.name} to char")
            }
        }
        if (requested.isPrimitive || Number::class.java.isAssignableFrom(boxed(requested))) {
            return when (boxed(requested)) {
                java.lang.Byte::class.java -> (raw as Number).toByte()
                java.lang.Short::class.java -> (raw as Number).toShort()
                java.lang.Integer::class.java -> (raw as Number).toInt()
                java.lang.Long::class.java -> (raw as Number).toLong()
                java.lang.Float::class.java -> (raw as Number).toFloat()
                java.lang.Double::class.java -> (raw as Number).toDouble()
                java.lang.Boolean::class.java -> raw
                else -> raw
            }
        }
        if (requested == String::class.java && raw is CharSequence) return raw.toString()
        if (raw is List<*> && Collection::class.java.isAssignableFrom(requested)) return ArrayList(raw)
        if (raw is Map<*, *> && Map::class.java.isAssignableFrom(requested)) return LinkedHashMap(raw)
        return raw
    }

    private fun argumentName(value: Any?): String = when (value) {
        null -> "nil"
        is RlggLuaCallback -> "function"
        is Map<*, *>, is List<*> -> "table"
        else -> value.javaClass.simpleName
    }

    private fun boxed(type: Class<*>): Class<*> = when (type) {
        java.lang.Byte.TYPE -> java.lang.Byte::class.java
        java.lang.Short.TYPE -> java.lang.Short::class.java
        java.lang.Integer.TYPE -> java.lang.Integer::class.java
        java.lang.Long.TYPE -> java.lang.Long::class.java
        java.lang.Float.TYPE -> java.lang.Float::class.java
        java.lang.Double.TYPE -> java.lang.Double::class.java
        Character.TYPE -> Character::class.java
        java.lang.Boolean.TYPE -> java.lang.Boolean::class.java
        else -> type
    }

    private fun primitive(name: String): Class<*>? = when (name) {
        "byte" -> java.lang.Byte.TYPE
        "short" -> java.lang.Short.TYPE
        "int" -> java.lang.Integer.TYPE
        "long" -> java.lang.Long.TYPE
        "float" -> java.lang.Float.TYPE
        "double" -> java.lang.Double.TYPE
        "char" -> Character.TYPE
        "boolean" -> java.lang.Boolean.TYPE
        "void" -> Void.TYPE
        else -> null
    }
}
