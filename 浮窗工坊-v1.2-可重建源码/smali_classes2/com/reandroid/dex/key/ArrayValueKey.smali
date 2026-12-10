.class public Lcom/reandroid/dex/key/ArrayValueKey;
.super Lcom/reandroid/dex/key/ArrayKey;
.source "ArrayValueKey.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/key/ArrayKey<",
        "Lcom/reandroid/dex/key/Key;",
        ">;"
    }
.end annotation


# static fields
.field private static final EMPTY:Lcom/reandroid/dex/key/ArrayValueKey;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 33
    new-instance v0, Lcom/reandroid/dex/key/ArrayValueKey;

    sget-object v1, Lcom/reandroid/dex/key/ArrayValueKey;->EMPTY_ARRAY:[Lcom/reandroid/dex/key/Key;

    invoke-direct {v0, v1}, Lcom/reandroid/dex/key/ArrayValueKey;-><init>([Lcom/reandroid/dex/key/Key;)V

    sput-object v0, Lcom/reandroid/dex/key/ArrayValueKey;->EMPTY:Lcom/reandroid/dex/key/ArrayValueKey;

    return-void
.end method

.method private constructor <init>([Lcom/reandroid/dex/key/Key;)V
    .locals 0

    .line 37
    invoke-direct {p0, p1}, Lcom/reandroid/dex/key/ArrayKey;-><init>([Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method public static create(Lcom/reandroid/dex/key/ArrayKey;)Lcom/reandroid/dex/key/ArrayValueKey;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/ArrayKey<",
            "*>;)",
            "Lcom/reandroid/dex/key/ArrayValueKey;"
        }
    .end annotation

    .line 193
    instance-of v0, p0, Lcom/reandroid/dex/key/ArrayValueKey;

    if-eqz v0, :cond_0

    .line 194
    check-cast p0, Lcom/reandroid/dex/key/ArrayValueKey;

    return-object p0

    .line 196
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ArrayKey;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 197
    invoke-static {}, Lcom/reandroid/dex/key/ArrayValueKey;->empty()Lcom/reandroid/dex/key/ArrayValueKey;

    move-result-object p0

    return-object p0

    .line 199
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ArrayKey;->getElements()[Lcom/reandroid/dex/key/Key;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/dex/key/ArrayValueKey;->of([Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ArrayValueKey;

    move-result-object p0

    return-object p0
.end method

.method public static empty()Lcom/reandroid/dex/key/ArrayValueKey;
    .locals 1

    .line 184
    sget-object v0, Lcom/reandroid/dex/key/ArrayValueKey;->EMPTY:Lcom/reandroid/dex/key/ArrayValueKey;

    return-object v0
.end method

.method public static of([B)Lcom/reandroid/dex/key/ArrayValueKey;
    .locals 0

    .line 216
    invoke-static {p0}, Lcom/reandroid/dex/key/ArrayKeyHelper;->toPrimitiveKeys([B)[Lcom/reandroid/dex/key/Key;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/dex/key/ArrayValueKey;->of([Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ArrayValueKey;

    move-result-object p0

    return-object p0
.end method

.method public static of([C)Lcom/reandroid/dex/key/ArrayValueKey;
    .locals 0

    .line 234
    invoke-static {p0}, Lcom/reandroid/dex/key/ArrayKeyHelper;->toPrimitiveKeys([C)[Lcom/reandroid/dex/key/Key;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/dex/key/ArrayValueKey;->of([Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ArrayValueKey;

    move-result-object p0

    return-object p0
.end method

.method public static of([D)Lcom/reandroid/dex/key/ArrayValueKey;
    .locals 0

    .line 231
    invoke-static {p0}, Lcom/reandroid/dex/key/ArrayKeyHelper;->toPrimitiveKeys([D)[Lcom/reandroid/dex/key/Key;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/dex/key/ArrayValueKey;->of([Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ArrayValueKey;

    move-result-object p0

    return-object p0
.end method

.method public static of([F)Lcom/reandroid/dex/key/ArrayValueKey;
    .locals 0

    .line 228
    invoke-static {p0}, Lcom/reandroid/dex/key/ArrayKeyHelper;->toPrimitiveKeys([F)[Lcom/reandroid/dex/key/Key;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/dex/key/ArrayValueKey;->of([Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ArrayValueKey;

    move-result-object p0

    return-object p0
.end method

.method public static of([I)Lcom/reandroid/dex/key/ArrayValueKey;
    .locals 0

    .line 222
    invoke-static {p0}, Lcom/reandroid/dex/key/ArrayKeyHelper;->toPrimitiveKeys([I)[Lcom/reandroid/dex/key/Key;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/dex/key/ArrayValueKey;->of([Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ArrayValueKey;

    move-result-object p0

    return-object p0
.end method

.method public static of([J)Lcom/reandroid/dex/key/ArrayValueKey;
    .locals 0

    .line 225
    invoke-static {p0}, Lcom/reandroid/dex/key/ArrayKeyHelper;->toPrimitiveKeys([J)[Lcom/reandroid/dex/key/Key;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/dex/key/ArrayValueKey;->of([Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ArrayValueKey;

    move-result-object p0

    return-object p0
.end method

.method public static varargs of([Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ArrayValueKey;
    .locals 1

    if-eqz p0, :cond_0

    .line 187
    array-length v0, p0

    if-eqz v0, :cond_0

    .line 190
    new-instance v0, Lcom/reandroid/dex/key/ArrayValueKey;

    invoke-direct {v0, p0}, Lcom/reandroid/dex/key/ArrayValueKey;-><init>([Lcom/reandroid/dex/key/Key;)V

    return-object v0

    .line 188
    :cond_0
    invoke-static {}, Lcom/reandroid/dex/key/ArrayValueKey;->empty()Lcom/reandroid/dex/key/ArrayValueKey;

    move-result-object p0

    return-object p0
.end method

.method public static of([Ljava/lang/String;)Lcom/reandroid/dex/key/ArrayValueKey;
    .locals 0

    .line 213
    invoke-static {p0}, Lcom/reandroid/dex/key/ArrayKeyHelper;->toStringKeys([Ljava/lang/String;)[Lcom/reandroid/dex/key/Key;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/dex/key/ArrayValueKey;->of([Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ArrayValueKey;

    move-result-object p0

    return-object p0
.end method

.method public static of([S)Lcom/reandroid/dex/key/ArrayValueKey;
    .locals 0

    .line 219
    invoke-static {p0}, Lcom/reandroid/dex/key/ArrayKeyHelper;->toPrimitiveKeys([S)[Lcom/reandroid/dex/key/Key;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/dex/key/ArrayValueKey;->of([Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ArrayValueKey;

    move-result-object p0

    return-object p0
.end method

.method public static of([Z)Lcom/reandroid/dex/key/ArrayValueKey;
    .locals 0

    .line 237
    invoke-static {p0}, Lcom/reandroid/dex/key/ArrayKeyHelper;->toPrimitiveKeys([Z)[Lcom/reandroid/dex/key/Key;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/dex/key/ArrayValueKey;->of([Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ArrayValueKey;

    move-result-object p0

    return-object p0
.end method

.method public static parse(Ljava/lang/String;)Lcom/reandroid/dex/key/ArrayValueKey;
    .locals 1

    .line 209
    new-instance p0, Ljava/lang/RuntimeException;

    const-string v0, "ArrayValueKey.parse not implemented"

    invoke-direct {p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static read(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/ArrayValueKey;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x7b

    .line 203
    invoke-static {p0, v0}, Lcom/reandroid/dex/smali/SmaliParseException;->expect(Lcom/reandroid/dex/smali/SmaliReader;C)V

    const/16 v0, 0x7d

    .line 204
    invoke-static {p0, v0}, Lcom/reandroid/dex/key/ArrayValueKey;->readElements(Lcom/reandroid/dex/smali/SmaliReader;C)[Lcom/reandroid/dex/key/Key;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/dex/key/ArrayValueKey;->of([Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ArrayValueKey;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public bridge synthetic add(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ArrayKey;
    .locals 0

    .line 28
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/ArrayValueKey;->add(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ArrayValueKey;

    move-result-object p0

    return-object p0
.end method

.method public add(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ArrayValueKey;
    .locals 0

    .line 112
    invoke-super {p0, p1}, Lcom/reandroid/dex/key/ArrayKey;->add(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ArrayKey;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/ArrayValueKey;

    return-object p0
.end method

.method public bridge synthetic add(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/KeyList;
    .locals 0

    .line 28
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/ArrayValueKey;->add(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ArrayValueKey;

    move-result-object p0

    return-object p0
.end method

.method public append(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 159
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ArrayValueKey;->size()I

    move-result v0

    const/16 v1, 0x7b

    .line 160
    invoke-virtual {p1, v1}, Lcom/reandroid/dex/smali/SmaliWriter;->append(C)Lcom/reandroid/dex/smali/SmaliWriter;

    .line 161
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->indentPlus()V

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 163
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/key/ArrayValueKey;->get(I)Lcom/reandroid/dex/key/Key;

    move-result-object v2

    if-eqz v1, :cond_0

    const/16 v3, 0x2c

    .line 165
    invoke-virtual {p1, v3}, Lcom/reandroid/dex/smali/SmaliWriter;->append(C)Lcom/reandroid/dex/smali/SmaliWriter;

    .line 167
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->newLine()V

    .line 168
    invoke-interface {v2, p1}, Lcom/reandroid/dex/key/Key;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 170
    :cond_1
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->indentMinus()V

    if-eqz v0, :cond_2

    .line 172
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->newLine()V

    :cond_2
    const/16 p0, 0x7d

    .line 174
    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(C)Lcom/reandroid/dex/smali/SmaliWriter;

    return-void
.end method

.method public bridge synthetic clearDuplicates()Lcom/reandroid/dex/key/ArrayKey;
    .locals 0

    .line 28
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ArrayValueKey;->clearDuplicates()Lcom/reandroid/dex/key/ArrayValueKey;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic clearDuplicates(Ljava/util/Comparator;)Lcom/reandroid/dex/key/ArrayKey;
    .locals 0

    .line 28
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/ArrayValueKey;->clearDuplicates(Ljava/util/Comparator;)Lcom/reandroid/dex/key/ArrayValueKey;

    move-result-object p0

    return-object p0
.end method

.method public clearDuplicates()Lcom/reandroid/dex/key/ArrayValueKey;
    .locals 0

    .line 140
    invoke-super {p0}, Lcom/reandroid/dex/key/ArrayKey;->clearDuplicates()Lcom/reandroid/dex/key/ArrayKey;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/ArrayValueKey;

    return-object p0
.end method

.method public clearDuplicates(Ljava/util/Comparator;)Lcom/reandroid/dex/key/ArrayValueKey;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Comparator<",
            "-",
            "Lcom/reandroid/dex/key/Key;",
            ">;)",
            "Lcom/reandroid/dex/key/ArrayValueKey;"
        }
    .end annotation

    .line 144
    invoke-super {p0, p1}, Lcom/reandroid/dex/key/ArrayKey;->clearDuplicates(Ljava/util/Comparator;)Lcom/reandroid/dex/key/ArrayKey;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/ArrayValueKey;

    return-object p0
.end method

.method public bridge synthetic clearDuplicates()Lcom/reandroid/dex/key/KeyList;
    .locals 0

    .line 28
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ArrayValueKey;->clearDuplicates()Lcom/reandroid/dex/key/ArrayValueKey;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic clearDuplicates(Ljava/util/Comparator;)Lcom/reandroid/dex/key/KeyList;
    .locals 0

    .line 28
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/ArrayValueKey;->clearDuplicates(Ljava/util/Comparator;)Lcom/reandroid/dex/key/ArrayValueKey;

    move-result-object p0

    return-object p0
.end method

.method public getBooleanValues()[Z
    .locals 0

    .line 104
    invoke-static {p0}, Lcom/reandroid/dex/key/ArrayKeyHelper;->toBooleanValues(Lcom/reandroid/dex/key/ArrayKey;)[Z

    move-result-object p0

    return-object p0
.end method

.method public getByteValues()[B
    .locals 0

    .line 83
    invoke-static {p0}, Lcom/reandroid/dex/key/ArrayKeyHelper;->toByteValues(Lcom/reandroid/dex/key/ArrayKey;)[B

    move-result-object p0

    return-object p0
.end method

.method public getCharValues()[C
    .locals 0

    .line 101
    invoke-static {p0}, Lcom/reandroid/dex/key/ArrayKeyHelper;->toCharValues(Lcom/reandroid/dex/key/ArrayKey;)[C

    move-result-object p0

    return-object p0
.end method

.method public getDoubleValues()[D
    .locals 0

    .line 98
    invoke-static {p0}, Lcom/reandroid/dex/key/ArrayKeyHelper;->toDoubleValues(Lcom/reandroid/dex/key/ArrayKey;)[D

    move-result-object p0

    return-object p0
.end method

.method public getFloatValues()[F
    .locals 0

    .line 95
    invoke-static {p0}, Lcom/reandroid/dex/key/ArrayKeyHelper;->toFloatValues(Lcom/reandroid/dex/key/ArrayKey;)[F

    move-result-object p0

    return-object p0
.end method

.method public getIntegerValues()[I
    .locals 0

    .line 89
    invoke-static {p0}, Lcom/reandroid/dex/key/ArrayKeyHelper;->toIntValues(Lcom/reandroid/dex/key/ArrayKey;)[I

    move-result-object p0

    return-object p0
.end method

.method public getLongValues()[J
    .locals 0

    .line 92
    invoke-static {p0}, Lcom/reandroid/dex/key/ArrayKeyHelper;->toLongValues(Lcom/reandroid/dex/key/ArrayKey;)[J

    move-result-object p0

    return-object p0
.end method

.method public getNumberValues()[J
    .locals 0

    .line 107
    invoke-static {p0}, Lcom/reandroid/dex/key/ArrayKeyHelper;->toNumberValues(Lcom/reandroid/dex/key/ArrayKey;)[J

    move-result-object p0

    return-object p0
.end method

.method public getShortValues()[S
    .locals 0

    .line 86
    invoke-static {p0}, Lcom/reandroid/dex/key/ArrayKeyHelper;->toShortValues(Lcom/reandroid/dex/key/ArrayKey;)[S

    move-result-object p0

    return-object p0
.end method

.method public getStringValues()[Ljava/lang/String;
    .locals 0

    .line 80
    invoke-static {p0}, Lcom/reandroid/dex/key/ArrayKeyHelper;->toStringValues(Lcom/reandroid/dex/key/ArrayKey;)[Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public isBooleans()Z
    .locals 1

    .line 69
    const-class v0, Lcom/reandroid/dex/key/PrimitiveKey$BooleanKey;

    invoke-static {v0, p0}, Lcom/reandroid/dex/key/ArrayKeyHelper;->isAllTypeOf(Ljava/lang/Class;Lcom/reandroid/dex/key/ArrayKey;)Z

    move-result p0

    return p0
.end method

.method public isBytes()Z
    .locals 1

    .line 48
    const-class v0, Lcom/reandroid/dex/key/PrimitiveKey$ByteKey;

    invoke-static {v0, p0}, Lcom/reandroid/dex/key/ArrayKeyHelper;->isAllTypeOf(Ljava/lang/Class;Lcom/reandroid/dex/key/ArrayKey;)Z

    move-result p0

    return p0
.end method

.method public isChars()Z
    .locals 1

    .line 72
    const-class v0, Lcom/reandroid/dex/key/PrimitiveKey$CharKey;

    invoke-static {v0, p0}, Lcom/reandroid/dex/key/ArrayKeyHelper;->isAllTypeOf(Ljava/lang/Class;Lcom/reandroid/dex/key/ArrayKey;)Z

    move-result p0

    return p0
.end method

.method public isDoubles()Z
    .locals 1

    .line 63
    const-class v0, Lcom/reandroid/dex/key/PrimitiveKey$DoubleKey;

    invoke-static {v0, p0}, Lcom/reandroid/dex/key/ArrayKeyHelper;->isAllTypeOf(Ljava/lang/Class;Lcom/reandroid/dex/key/ArrayKey;)Z

    move-result p0

    return p0
.end method

.method public isFloats()Z
    .locals 1

    .line 60
    const-class v0, Lcom/reandroid/dex/key/PrimitiveKey$FloatKey;

    invoke-static {v0, p0}, Lcom/reandroid/dex/key/ArrayKeyHelper;->isAllTypeOf(Ljava/lang/Class;Lcom/reandroid/dex/key/ArrayKey;)Z

    move-result p0

    return p0
.end method

.method public isIntegers()Z
    .locals 1

    .line 54
    const-class v0, Lcom/reandroid/dex/key/PrimitiveKey$IntegerKey;

    invoke-static {v0, p0}, Lcom/reandroid/dex/key/ArrayKeyHelper;->isAllTypeOf(Ljava/lang/Class;Lcom/reandroid/dex/key/ArrayKey;)Z

    move-result p0

    return p0
.end method

.method public isLongs()Z
    .locals 1

    .line 57
    const-class v0, Lcom/reandroid/dex/key/PrimitiveKey$LongKey;

    invoke-static {v0, p0}, Lcom/reandroid/dex/key/ArrayKeyHelper;->isAllTypeOf(Ljava/lang/Class;Lcom/reandroid/dex/key/ArrayKey;)Z

    move-result p0

    return p0
.end method

.method public isNumbers()Z
    .locals 1

    .line 66
    const-class v0, Lcom/reandroid/dex/key/PrimitiveKey$NumberKey;

    invoke-static {v0, p0}, Lcom/reandroid/dex/key/ArrayKeyHelper;->isAllTypeOf(Ljava/lang/Class;Lcom/reandroid/dex/key/ArrayKey;)Z

    move-result p0

    return p0
.end method

.method public isShorts()Z
    .locals 1

    .line 51
    const-class v0, Lcom/reandroid/dex/key/PrimitiveKey$ShortKey;

    invoke-static {v0, p0}, Lcom/reandroid/dex/key/ArrayKeyHelper;->isAllTypeOf(Ljava/lang/Class;Lcom/reandroid/dex/key/ArrayKey;)Z

    move-result p0

    return p0
.end method

.method public isStrings()Z
    .locals 1

    .line 45
    const-class v0, Lcom/reandroid/dex/key/StringKey;

    invoke-static {v0, p0}, Lcom/reandroid/dex/key/ArrayKeyHelper;->isAllTypeOf(Ljava/lang/Class;Lcom/reandroid/dex/key/ArrayKey;)Z

    move-result p0

    return p0
.end method

.method public isValuesTypeOfKey(Ljava/lang/Class;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "+",
            "Lcom/reandroid/dex/key/Key;",
            ">;)Z"
        }
    .end annotation

    .line 75
    invoke-static {p1, p0}, Lcom/reandroid/dex/key/ArrayKeyHelper;->isAllTypeOf(Ljava/lang/Class;Lcom/reandroid/dex/key/ArrayKey;)Z

    move-result p0

    return p0
.end method

.method protected bridge synthetic newInstance([Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ArrayKey;
    .locals 0

    .line 28
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/ArrayValueKey;->newInstance([Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ArrayValueKey;

    move-result-object p0

    return-object p0
.end method

.method protected newInstance([Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ArrayValueKey;
    .locals 0

    .line 154
    invoke-static {p1}, Lcom/reandroid/dex/key/ArrayValueKey;->of([Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ArrayValueKey;

    move-result-object p0

    return-object p0
.end method

.method protected bridge synthetic newInstance([Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/KeyList;
    .locals 0

    .line 28
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/ArrayValueKey;->newInstance([Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ArrayValueKey;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic remove(I)Lcom/reandroid/dex/key/ArrayKey;
    .locals 0

    .line 28
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/ArrayValueKey;->remove(I)Lcom/reandroid/dex/key/ArrayValueKey;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic remove(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ArrayKey;
    .locals 0

    .line 28
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/ArrayValueKey;->remove(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ArrayValueKey;

    move-result-object p0

    return-object p0
.end method

.method public remove(I)Lcom/reandroid/dex/key/ArrayValueKey;
    .locals 0

    .line 120
    invoke-super {p0, p1}, Lcom/reandroid/dex/key/ArrayKey;->remove(I)Lcom/reandroid/dex/key/ArrayKey;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/ArrayValueKey;

    return-object p0
.end method

.method public remove(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ArrayValueKey;
    .locals 0

    .line 116
    invoke-super {p0, p1}, Lcom/reandroid/dex/key/ArrayKey;->remove(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ArrayKey;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/ArrayValueKey;

    return-object p0
.end method

.method public bridge synthetic remove(I)Lcom/reandroid/dex/key/KeyList;
    .locals 0

    .line 28
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/ArrayValueKey;->remove(I)Lcom/reandroid/dex/key/ArrayValueKey;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic remove(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/KeyList;
    .locals 0

    .line 28
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/ArrayValueKey;->remove(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ArrayValueKey;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic removeIf(Ljava/util/function/Predicate;)Lcom/reandroid/dex/key/ArrayKey;
    .locals 0

    .line 28
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/ArrayValueKey;->removeIf(Ljava/util/function/Predicate;)Lcom/reandroid/dex/key/ArrayValueKey;

    move-result-object p0

    return-object p0
.end method

.method public removeIf(Ljava/util/function/Predicate;)Lcom/reandroid/dex/key/ArrayValueKey;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "-",
            "Lcom/reandroid/dex/key/Key;",
            ">;)",
            "Lcom/reandroid/dex/key/ArrayValueKey;"
        }
    .end annotation

    .line 124
    invoke-super {p0, p1}, Lcom/reandroid/dex/key/ArrayKey;->removeIf(Ljava/util/function/Predicate;)Lcom/reandroid/dex/key/ArrayKey;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/ArrayValueKey;

    return-object p0
.end method

.method public bridge synthetic removeIf(Ljava/util/function/Predicate;)Lcom/reandroid/dex/key/KeyList;
    .locals 0

    .line 28
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/ArrayValueKey;->removeIf(Ljava/util/function/Predicate;)Lcom/reandroid/dex/key/ArrayValueKey;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ArrayKey;
    .locals 0

    .line 28
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/key/ArrayValueKey;->replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ArrayValueKey;

    move-result-object p0

    return-object p0
.end method

.method public replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ArrayValueKey;
    .locals 0

    .line 149
    invoke-super {p0, p1, p2}, Lcom/reandroid/dex/key/ArrayKey;->replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ArrayKey;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/ArrayValueKey;

    return-object p0
.end method

.method public bridge synthetic replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 28
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/key/ArrayValueKey;->replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ArrayValueKey;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/KeyList;
    .locals 0

    .line 28
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/key/ArrayValueKey;->replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ArrayValueKey;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic set(ILcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ArrayKey;
    .locals 0

    .line 28
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/key/ArrayValueKey;->set(ILcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ArrayValueKey;

    move-result-object p0

    return-object p0
.end method

.method public set(ILcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ArrayValueKey;
    .locals 0

    .line 128
    invoke-super {p0, p1, p2}, Lcom/reandroid/dex/key/ArrayKey;->set(ILcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ArrayKey;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/ArrayValueKey;

    return-object p0
.end method

.method public bridge synthetic set(ILcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/KeyList;
    .locals 0

    .line 28
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/key/ArrayValueKey;->set(ILcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ArrayValueKey;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic setSize(ILcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ArrayKey;
    .locals 0

    .line 28
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/key/ArrayValueKey;->setSize(ILcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ArrayValueKey;

    move-result-object p0

    return-object p0
.end method

.method public setSize(ILcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ArrayValueKey;
    .locals 0

    .line 132
    invoke-super {p0, p1, p2}, Lcom/reandroid/dex/key/ArrayKey;->setSize(ILcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ArrayKey;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/ArrayValueKey;

    return-object p0
.end method

.method public bridge synthetic setSize(ILcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/KeyList;
    .locals 0

    .line 28
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/key/ArrayValueKey;->setSize(ILcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ArrayValueKey;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic sort(Ljava/util/Comparator;)Lcom/reandroid/dex/key/ArrayKey;
    .locals 0

    .line 28
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/ArrayValueKey;->sort(Ljava/util/Comparator;)Lcom/reandroid/dex/key/ArrayValueKey;

    move-result-object p0

    return-object p0
.end method

.method public sort(Ljava/util/Comparator;)Lcom/reandroid/dex/key/ArrayValueKey;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Comparator<",
            "-",
            "Lcom/reandroid/dex/key/Key;",
            ">;)",
            "Lcom/reandroid/dex/key/ArrayValueKey;"
        }
    .end annotation

    .line 136
    invoke-super {p0, p1}, Lcom/reandroid/dex/key/ArrayKey;->sort(Ljava/util/Comparator;)Lcom/reandroid/dex/key/ArrayKey;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/ArrayValueKey;

    return-object p0
.end method

.method public bridge synthetic sort(Ljava/util/Comparator;)Lcom/reandroid/dex/key/KeyList;
    .locals 0

    .line 28
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/ArrayValueKey;->sort(Ljava/util/Comparator;)Lcom/reandroid/dex/key/ArrayValueKey;

    move-result-object p0

    return-object p0
.end method

.method public stringValuesIterator()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 41
    const-class v0, Lcom/reandroid/dex/key/StringKey;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/key/ArrayValueKey;->iterator(Ljava/lang/Class;)Ljava/util/Iterator;

    move-result-object p0

    new-instance v0, Lcom/reandroid/dex/key/ArrayValueKey$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/reandroid/dex/key/ArrayValueKey$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {p0, v0}, Lcom/reandroid/utils/collection/ComputeIterator;->of(Ljava/util/Iterator;Ljava/util/function/Function;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 179
    invoke-static {p0}, Lcom/reandroid/dex/smali/SmaliWriter;->toStringSafe(Lcom/reandroid/dex/smali/SmaliFormat;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
