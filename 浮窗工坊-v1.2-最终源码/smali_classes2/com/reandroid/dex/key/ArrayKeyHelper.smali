.class Lcom/reandroid/dex/key/ArrayKeyHelper;
.super Ljava/lang/Object;
.source "ArrayKeyHelper.java"


# direct methods
.method constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getInt(Lcom/reandroid/dex/key/ArrayKey;I)I
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/ArrayKey<",
            "*>;I)I"
        }
    .end annotation

    .line 21
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/ArrayKey;->get(I)Lcom/reandroid/dex/key/Key;

    move-result-object p0

    .line 22
    instance-of p1, p0, Lcom/reandroid/dex/key/PrimitiveKey;

    if-eqz p1, :cond_0

    .line 23
    check-cast p0, Lcom/reandroid/dex/key/PrimitiveKey;

    invoke-virtual {p0}, Lcom/reandroid/dex/key/PrimitiveKey;->getValueAsLong()J

    move-result-wide p0

    long-to-int p0, p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static getString(Lcom/reandroid/dex/key/ArrayKey;I)Ljava/lang/String;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/ArrayKey<",
            "*>;I)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 28
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/ArrayKey;->get(I)Lcom/reandroid/dex/key/Key;

    move-result-object p0

    .line 29
    instance-of p1, p0, Lcom/reandroid/dex/key/StringKey;

    if-eqz p1, :cond_0

    .line 30
    check-cast p0, Lcom/reandroid/dex/key/StringKey;

    invoke-virtual {p0}, Lcom/reandroid/dex/key/StringKey;->getString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static isAllTypeOf(Ljava/lang/Class;Lcom/reandroid/dex/key/ArrayKey;)Z
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "+",
            "Lcom/reandroid/dex/key/Key;",
            ">;",
            "Lcom/reandroid/dex/key/ArrayKey<",
            "*>;)Z"
        }
    .end annotation

    .line 35
    invoke-virtual {p1}, Lcom/reandroid/dex/key/ArrayKey;->size()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_3

    .line 38
    invoke-virtual {p1, v2}, Lcom/reandroid/dex/key/ArrayKey;->get(I)Lcom/reandroid/dex/key/Key;

    move-result-object v3

    .line 39
    invoke-virtual {p0, v3}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2

    .line 40
    instance-of v3, v3, Lcom/reandroid/dex/key/NullValueKey;

    if-eqz v3, :cond_1

    .line 41
    const-class v3, Lcom/reandroid/dex/key/PrimitiveKey;

    invoke-virtual {v3, p0}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v3

    if-eqz v3, :cond_2

    :cond_1
    return v1

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    const/4 p0, 0x1

    return p0
.end method

.method public static toBooleanValues(Lcom/reandroid/dex/key/ArrayKey;)[Z
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/ArrayKey<",
            "*>;)[Z"
        }
    .end annotation

    .line 237
    const-class v0, Lcom/reandroid/dex/key/PrimitiveKey$BooleanKey;

    invoke-static {v0, p0}, Lcom/reandroid/dex/key/ArrayKeyHelper;->isAllTypeOf(Ljava/lang/Class;Lcom/reandroid/dex/key/ArrayKey;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 238
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ArrayKey;->size()I

    move-result v0

    .line 239
    new-array v1, v0, [Z

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_1

    .line 241
    invoke-virtual {p0, v2}, Lcom/reandroid/dex/key/ArrayKey;->get(I)Lcom/reandroid/dex/key/Key;

    move-result-object v3

    check-cast v3, Lcom/reandroid/dex/key/PrimitiveKey$BooleanKey;

    invoke-virtual {v3}, Lcom/reandroid/dex/key/PrimitiveKey$BooleanKey;->value()Z

    move-result v3

    aput-boolean v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-object v1
.end method

.method public static toByteValues(Lcom/reandroid/dex/key/ArrayKey;)[B
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/ArrayKey<",
            "*>;)[B"
        }
    .end annotation

    .line 167
    const-class v0, Lcom/reandroid/dex/key/PrimitiveKey$ByteKey;

    invoke-static {v0, p0}, Lcom/reandroid/dex/key/ArrayKeyHelper;->isAllTypeOf(Ljava/lang/Class;Lcom/reandroid/dex/key/ArrayKey;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 168
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ArrayKey;->size()I

    move-result v0

    .line 169
    new-array v1, v0, [B

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_1

    .line 171
    invoke-virtual {p0, v2}, Lcom/reandroid/dex/key/ArrayKey;->get(I)Lcom/reandroid/dex/key/Key;

    move-result-object v3

    check-cast v3, Lcom/reandroid/dex/key/PrimitiveKey$ByteKey;

    invoke-virtual {v3}, Lcom/reandroid/dex/key/PrimitiveKey$ByteKey;->value()B

    move-result v3

    aput-byte v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-object v1
.end method

.method public static toCharValues(Lcom/reandroid/dex/key/ArrayKey;)[C
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/ArrayKey<",
            "*>;)[C"
        }
    .end annotation

    .line 227
    const-class v0, Lcom/reandroid/dex/key/PrimitiveKey$CharKey;

    invoke-static {v0, p0}, Lcom/reandroid/dex/key/ArrayKeyHelper;->isAllTypeOf(Ljava/lang/Class;Lcom/reandroid/dex/key/ArrayKey;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 228
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ArrayKey;->size()I

    move-result v0

    .line 229
    new-array v1, v0, [C

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_1

    .line 231
    invoke-virtual {p0, v2}, Lcom/reandroid/dex/key/ArrayKey;->get(I)Lcom/reandroid/dex/key/Key;

    move-result-object v3

    check-cast v3, Lcom/reandroid/dex/key/PrimitiveKey$CharKey;

    invoke-virtual {v3}, Lcom/reandroid/dex/key/PrimitiveKey$CharKey;->value()C

    move-result v3

    aput-char v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-object v1
.end method

.method public static toDoubleValues(Lcom/reandroid/dex/key/ArrayKey;)[D
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/ArrayKey<",
            "*>;)[D"
        }
    .end annotation

    .line 217
    const-class v0, Lcom/reandroid/dex/key/PrimitiveKey$DoubleKey;

    invoke-static {v0, p0}, Lcom/reandroid/dex/key/ArrayKeyHelper;->isAllTypeOf(Ljava/lang/Class;Lcom/reandroid/dex/key/ArrayKey;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 218
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ArrayKey;->size()I

    move-result v0

    .line 219
    new-array v1, v0, [D

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_1

    .line 221
    invoke-virtual {p0, v2}, Lcom/reandroid/dex/key/ArrayKey;->get(I)Lcom/reandroid/dex/key/Key;

    move-result-object v3

    check-cast v3, Lcom/reandroid/dex/key/PrimitiveKey$DoubleKey;

    invoke-virtual {v3}, Lcom/reandroid/dex/key/PrimitiveKey$DoubleKey;->value()D

    move-result-wide v3

    aput-wide v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-object v1
.end method

.method public static toFloatValues(Lcom/reandroid/dex/key/ArrayKey;)[F
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/ArrayKey<",
            "*>;)[F"
        }
    .end annotation

    .line 207
    const-class v0, Lcom/reandroid/dex/key/PrimitiveKey$FloatKey;

    invoke-static {v0, p0}, Lcom/reandroid/dex/key/ArrayKeyHelper;->isAllTypeOf(Ljava/lang/Class;Lcom/reandroid/dex/key/ArrayKey;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 208
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ArrayKey;->size()I

    move-result v0

    .line 209
    new-array v1, v0, [F

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_1

    .line 211
    invoke-virtual {p0, v2}, Lcom/reandroid/dex/key/ArrayKey;->get(I)Lcom/reandroid/dex/key/Key;

    move-result-object v3

    check-cast v3, Lcom/reandroid/dex/key/PrimitiveKey$FloatKey;

    invoke-virtual {v3}, Lcom/reandroid/dex/key/PrimitiveKey$FloatKey;->value()F

    move-result v3

    aput v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-object v1
.end method

.method public static toIntValues(Lcom/reandroid/dex/key/ArrayKey;)[I
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/ArrayKey<",
            "*>;)[I"
        }
    .end annotation

    .line 187
    const-class v0, Lcom/reandroid/dex/key/PrimitiveKey$IntegerKey;

    invoke-static {v0, p0}, Lcom/reandroid/dex/key/ArrayKeyHelper;->isAllTypeOf(Ljava/lang/Class;Lcom/reandroid/dex/key/ArrayKey;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 188
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ArrayKey;->size()I

    move-result v0

    .line 189
    new-array v1, v0, [I

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_1

    .line 191
    invoke-virtual {p0, v2}, Lcom/reandroid/dex/key/ArrayKey;->get(I)Lcom/reandroid/dex/key/Key;

    move-result-object v3

    check-cast v3, Lcom/reandroid/dex/key/PrimitiveKey$IntegerKey;

    invoke-virtual {v3}, Lcom/reandroid/dex/key/PrimitiveKey$IntegerKey;->value()I

    move-result v3

    aput v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-object v1
.end method

.method public static toLongValues(Lcom/reandroid/dex/key/ArrayKey;)[J
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/ArrayKey<",
            "*>;)[J"
        }
    .end annotation

    .line 197
    const-class v0, Lcom/reandroid/dex/key/PrimitiveKey$LongKey;

    invoke-static {v0, p0}, Lcom/reandroid/dex/key/ArrayKeyHelper;->isAllTypeOf(Ljava/lang/Class;Lcom/reandroid/dex/key/ArrayKey;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 198
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ArrayKey;->size()I

    move-result v0

    .line 199
    new-array v1, v0, [J

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_1

    .line 201
    invoke-virtual {p0, v2}, Lcom/reandroid/dex/key/ArrayKey;->get(I)Lcom/reandroid/dex/key/Key;

    move-result-object v3

    check-cast v3, Lcom/reandroid/dex/key/PrimitiveKey$LongKey;

    invoke-virtual {v3}, Lcom/reandroid/dex/key/PrimitiveKey$LongKey;->value()J

    move-result-wide v3

    aput-wide v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-object v1
.end method

.method public static toNumberValues(Lcom/reandroid/dex/key/ArrayKey;)[J
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/ArrayKey<",
            "*>;)[J"
        }
    .end annotation

    .line 247
    const-class v0, Lcom/reandroid/dex/key/PrimitiveKey$NumberKey;

    invoke-static {v0, p0}, Lcom/reandroid/dex/key/ArrayKeyHelper;->isAllTypeOf(Ljava/lang/Class;Lcom/reandroid/dex/key/ArrayKey;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 248
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ArrayKey;->size()I

    move-result v0

    .line 249
    new-array v1, v0, [J

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_1

    .line 251
    invoke-virtual {p0, v2}, Lcom/reandroid/dex/key/ArrayKey;->get(I)Lcom/reandroid/dex/key/Key;

    move-result-object v3

    check-cast v3, Lcom/reandroid/dex/key/PrimitiveKey$NumberKey;

    invoke-virtual {v3}, Lcom/reandroid/dex/key/PrimitiveKey$NumberKey;->getValueAsLong()J

    move-result-wide v3

    aput-wide v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-object v1
.end method

.method public static toPrimitiveKeys([B)[Lcom/reandroid/dex/key/Key;
    .locals 4

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 67
    :cond_0
    array-length v1, p0

    if-nez v1, :cond_1

    return-object v0

    .line 69
    :cond_1
    new-array v0, v1, [Lcom/reandroid/dex/key/Key;

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    .line 71
    aget-byte v3, p0, v2

    invoke-static {v3}, Lcom/reandroid/dex/key/PrimitiveKey;->of(B)Lcom/reandroid/dex/key/PrimitiveKey;

    move-result-object v3

    aput-object v3, v0, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method public static toPrimitiveKeys([C)[Lcom/reandroid/dex/key/Key;
    .locals 4

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 133
    :cond_0
    array-length v1, p0

    if-nez v1, :cond_1

    return-object v0

    .line 135
    :cond_1
    new-array v0, v1, [Lcom/reandroid/dex/key/Key;

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    .line 137
    aget-char v3, p0, v2

    invoke-static {v3}, Lcom/reandroid/dex/key/PrimitiveKey;->of(C)Lcom/reandroid/dex/key/PrimitiveKey;

    move-result-object v3

    aput-object v3, v0, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method public static toPrimitiveKeys([D)[Lcom/reandroid/dex/key/Key;
    .locals 5

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 122
    :cond_0
    array-length v1, p0

    if-nez v1, :cond_1

    return-object v0

    .line 124
    :cond_1
    new-array v0, v1, [Lcom/reandroid/dex/key/Key;

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    .line 126
    aget-wide v3, p0, v2

    invoke-static {v3, v4}, Lcom/reandroid/dex/key/PrimitiveKey;->of(D)Lcom/reandroid/dex/key/PrimitiveKey;

    move-result-object v3

    aput-object v3, v0, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method public static toPrimitiveKeys([F)[Lcom/reandroid/dex/key/Key;
    .locals 4

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 111
    :cond_0
    array-length v1, p0

    if-nez v1, :cond_1

    return-object v0

    .line 113
    :cond_1
    new-array v0, v1, [Lcom/reandroid/dex/key/Key;

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    .line 115
    aget v3, p0, v2

    invoke-static {v3}, Lcom/reandroid/dex/key/PrimitiveKey;->of(F)Lcom/reandroid/dex/key/PrimitiveKey;

    move-result-object v3

    aput-object v3, v0, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method public static toPrimitiveKeys([I)[Lcom/reandroid/dex/key/Key;
    .locals 4

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 89
    :cond_0
    array-length v1, p0

    if-nez v1, :cond_1

    return-object v0

    .line 91
    :cond_1
    new-array v0, v1, [Lcom/reandroid/dex/key/Key;

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    .line 93
    aget v3, p0, v2

    invoke-static {v3}, Lcom/reandroid/dex/key/PrimitiveKey;->of(I)Lcom/reandroid/dex/key/PrimitiveKey;

    move-result-object v3

    aput-object v3, v0, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method public static toPrimitiveKeys([J)[Lcom/reandroid/dex/key/Key;
    .locals 5

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 100
    :cond_0
    array-length v1, p0

    if-nez v1, :cond_1

    return-object v0

    .line 102
    :cond_1
    new-array v0, v1, [Lcom/reandroid/dex/key/Key;

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    .line 104
    aget-wide v3, p0, v2

    invoke-static {v3, v4}, Lcom/reandroid/dex/key/PrimitiveKey;->of(J)Lcom/reandroid/dex/key/PrimitiveKey;

    move-result-object v3

    aput-object v3, v0, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method public static toPrimitiveKeys([S)[Lcom/reandroid/dex/key/Key;
    .locals 4

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 78
    :cond_0
    array-length v1, p0

    if-nez v1, :cond_1

    return-object v0

    .line 80
    :cond_1
    new-array v0, v1, [Lcom/reandroid/dex/key/Key;

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    .line 82
    aget-short v3, p0, v2

    invoke-static {v3}, Lcom/reandroid/dex/key/PrimitiveKey;->of(S)Lcom/reandroid/dex/key/PrimitiveKey;

    move-result-object v3

    aput-object v3, v0, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method public static toPrimitiveKeys([Z)[Lcom/reandroid/dex/key/Key;
    .locals 4

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 144
    :cond_0
    array-length v1, p0

    if-nez v1, :cond_1

    return-object v0

    .line 146
    :cond_1
    new-array v0, v1, [Lcom/reandroid/dex/key/Key;

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    .line 148
    aget-boolean v3, p0, v2

    invoke-static {v3}, Lcom/reandroid/dex/key/PrimitiveKey;->of(Z)Lcom/reandroid/dex/key/PrimitiveKey;

    move-result-object v3

    aput-object v3, v0, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method public static toShortValues(Lcom/reandroid/dex/key/ArrayKey;)[S
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/ArrayKey<",
            "*>;)[S"
        }
    .end annotation

    .line 177
    const-class v0, Lcom/reandroid/dex/key/PrimitiveKey$ShortKey;

    invoke-static {v0, p0}, Lcom/reandroid/dex/key/ArrayKeyHelper;->isAllTypeOf(Ljava/lang/Class;Lcom/reandroid/dex/key/ArrayKey;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 178
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ArrayKey;->size()I

    move-result v0

    .line 179
    new-array v1, v0, [S

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_1

    .line 181
    invoke-virtual {p0, v2}, Lcom/reandroid/dex/key/ArrayKey;->get(I)Lcom/reandroid/dex/key/Key;

    move-result-object v3

    check-cast v3, Lcom/reandroid/dex/key/PrimitiveKey$ShortKey;

    invoke-virtual {v3}, Lcom/reandroid/dex/key/PrimitiveKey$ShortKey;->value()S

    move-result v3

    aput-short v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-object v1
.end method

.method public static toStringKeys([Ljava/lang/String;)[Lcom/reandroid/dex/key/Key;
    .locals 4

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 54
    :cond_0
    array-length v1, p0

    if-nez v1, :cond_1

    return-object v0

    .line 58
    :cond_1
    new-array v0, v1, [Lcom/reandroid/dex/key/Key;

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    .line 60
    aget-object v3, p0, v2

    invoke-static {v3}, Lcom/reandroid/dex/key/StringKey;->create(Ljava/lang/String;)Lcom/reandroid/dex/key/StringKey;

    move-result-object v3

    aput-object v3, v0, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method public static toStringValues(Lcom/reandroid/dex/key/ArrayKey;)[Ljava/lang/String;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/ArrayKey<",
            "*>;)[",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 154
    const-class v0, Lcom/reandroid/dex/key/StringKey;

    invoke-static {v0, p0}, Lcom/reandroid/dex/key/ArrayKeyHelper;->isAllTypeOf(Ljava/lang/Class;Lcom/reandroid/dex/key/ArrayKey;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 155
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ArrayKey;->size()I

    move-result v0

    .line 156
    new-array v1, v0, [Ljava/lang/String;

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_2

    .line 158
    invoke-virtual {p0, v2}, Lcom/reandroid/dex/key/ArrayKey;->get(I)Lcom/reandroid/dex/key/Key;

    move-result-object v3

    .line 159
    instance-of v4, v3, Lcom/reandroid/dex/key/StringKey;

    if-eqz v4, :cond_1

    .line 160
    check-cast v3, Lcom/reandroid/dex/key/StringKey;

    invoke-virtual {v3}, Lcom/reandroid/dex/key/StringKey;->getString()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return-object v1
.end method
