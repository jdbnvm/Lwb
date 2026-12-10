.class Lcom/reandroid/dex/key/PrimitiveKeyHelper;
.super Ljava/lang/Object;
.source "PrimitiveKeyHelper.java"


# direct methods
.method constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static isFloatOrDouble(Ljava/lang/String;)Z
    .locals 2

    const/16 v0, 0x2e

    .line 264
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    const/4 v1, 0x1

    if-ltz v0, :cond_0

    return v1

    .line 267
    :cond_0
    const-string v0, "NaN"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "Infinity"

    .line 268
    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_1

    const/4 p0, 0x0

    return p0

    :cond_1
    return v1
.end method

.method private static isNumbersPrefix(C)Z
    .locals 2

    const/16 v0, 0x30

    const/4 v1, 0x1

    if-lt p0, v0, :cond_0

    const/16 v0, 0x39

    if-gt p0, v0, :cond_0

    return v1

    :cond_0
    const/16 v0, 0x2d

    if-eq p0, v0, :cond_1

    const/16 v0, 0x2b

    if-eq p0, v0, :cond_1

    const/16 v0, 0x4e

    if-eq p0, v0, :cond_1

    const/16 v0, 0x49

    if-eq p0, v0, :cond_1

    const/4 p0, 0x0

    return p0

    :cond_1
    return v1
.end method

.method public static parse(Ljava/lang/String;)Lcom/reandroid/dex/key/PrimitiveKey;
    .locals 3

    const/4 v0, 0x0

    if-eqz p0, :cond_3

    .line 24
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_3

    const/4 v1, 0x0

    .line 27
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    .line 28
    invoke-static {v1}, Lcom/reandroid/dex/key/PrimitiveKeyHelper;->isNumbersPrefix(C)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 29
    invoke-static {p0}, Lcom/reandroid/dex/key/PrimitiveKeyHelper;->parseNumbers(Ljava/lang/String;)Lcom/reandroid/dex/key/PrimitiveKey;

    move-result-object p0

    return-object p0

    :cond_0
    const/16 v2, 0x27

    if-ne v1, v2, :cond_1

    .line 32
    invoke-static {p0}, Lcom/reandroid/dex/key/PrimitiveKeyHelper;->parseChar(Ljava/lang/String;)Lcom/reandroid/dex/key/PrimitiveKey;

    move-result-object p0

    return-object p0

    :cond_1
    const/16 v2, 0x74

    if-eq v1, v2, :cond_2

    const/16 v2, 0x66

    if-eq v1, v2, :cond_2

    return-object v0

    .line 35
    :cond_2
    invoke-static {p0}, Lcom/reandroid/dex/key/PrimitiveKeyHelper;->parseBoolean(Ljava/lang/String;)Lcom/reandroid/dex/key/PrimitiveKey;

    move-result-object p0

    return-object p0

    :cond_3
    return-object v0
.end method

.method private static parseBoolean(Ljava/lang/String;)Lcom/reandroid/dex/key/PrimitiveKey;
    .locals 1

    .line 164
    const-string v0, "true"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x1

    .line 165
    invoke-static {p0}, Lcom/reandroid/dex/key/PrimitiveKey;->of(Z)Lcom/reandroid/dex/key/PrimitiveKey;

    move-result-object p0

    return-object p0

    .line 167
    :cond_0
    const-string v0, "false"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x0

    .line 168
    invoke-static {p0}, Lcom/reandroid/dex/key/PrimitiveKey;->of(Z)Lcom/reandroid/dex/key/PrimitiveKey;

    move-result-object p0

    return-object p0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private static parseChar(Ljava/lang/String;)Lcom/reandroid/dex/key/PrimitiveKey;
    .locals 6

    .line 98
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x3

    const/4 v2, 0x0

    if-ge v0, v1, :cond_0

    return-object v2

    :cond_0
    const/4 v0, 0x0

    .line 101
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v3, 0x27

    if-eq v1, v3, :cond_1

    return-object v2

    .line 104
    :cond_1
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v4, 0x1

    sub-int/2addr v1, v4

    .line 105
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v5

    if-eq v5, v3, :cond_2

    return-object v2

    .line 108
    :cond_2
    invoke-virtual {p0, v4, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 109
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    .line 110
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-ne v1, v4, :cond_3

    .line 111
    invoke-static {v0}, Lcom/reandroid/dex/key/PrimitiveKey;->of(C)Lcom/reandroid/dex/key/PrimitiveKey;

    move-result-object p0

    return-object p0

    :cond_3
    const/16 v1, 0x5c

    if-eq v0, v1, :cond_4

    return-object v2

    .line 116
    :cond_4
    invoke-virtual {p0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x75

    const/4 v3, 0x2

    if-ne v0, v1, :cond_5

    .line 119
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x6

    if-ne v0, v1, :cond_a

    .line 121
    :try_start_0
    invoke-virtual {p0, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/HexUtil;->parseHex(Ljava/lang/String;)I

    move-result p0

    int-to-char p0, p0

    invoke-static {p0}, Lcom/reandroid/dex/key/PrimitiveKey;->of(C)Lcom/reandroid/dex/key/PrimitiveKey;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 125
    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    if-ne p0, v3, :cond_a

    const/16 p0, 0x62

    if-ne v0, p0, :cond_6

    const/16 p0, 0x8

    goto :goto_0

    :cond_6
    const/16 p0, 0x66

    if-ne v0, p0, :cond_7

    const/16 p0, 0xc

    goto :goto_0

    :cond_7
    const/16 p0, 0x6e

    if-ne v0, p0, :cond_8

    const/16 p0, 0xa

    goto :goto_0

    :cond_8
    const/16 p0, 0x72

    if-ne v0, p0, :cond_9

    const/16 p0, 0xd

    goto :goto_0

    :cond_9
    const/16 p0, 0x74

    if-ne v0, p0, :cond_a

    const/16 p0, 0x9

    .line 139
    :goto_0
    invoke-static {p0}, Lcom/reandroid/dex/key/PrimitiveKey;->of(C)Lcom/reandroid/dex/key/PrimitiveKey;

    move-result-object p0

    return-object p0

    :catch_0
    :cond_a
    return-object v2
.end method

.method private static parseFloatOrDouble(Ljava/lang/String;)Lcom/reandroid/dex/key/PrimitiveKey;
    .locals 3

    .line 256
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .line 257
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v2, 0x66

    if-ne v1, v2, :cond_0

    const/4 v1, 0x0

    .line 258
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 259
    invoke-static {p0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p0

    invoke-static {p0}, Lcom/reandroid/dex/key/PrimitiveKey;->of(F)Lcom/reandroid/dex/key/PrimitiveKey;

    move-result-object p0

    return-object p0

    .line 261
    :cond_0
    invoke-static {p0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/reandroid/dex/key/PrimitiveKey;->of(D)Lcom/reandroid/dex/key/PrimitiveKey;

    move-result-object p0

    return-object p0
.end method

.method private static parseNumbers(Ljava/lang/String;)Lcom/reandroid/dex/key/PrimitiveKey;
    .locals 7

    const/4 v0, 0x0

    .line 212
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    .line 213
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v3, 0x2b

    const/4 v4, 0x1

    if-le v2, v4, :cond_1

    const/16 v5, 0x2d

    if-eq v1, v5, :cond_0

    if-ne v1, v3, :cond_1

    .line 215
    :cond_0
    invoke-virtual {p0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v1

    move v5, v4

    goto :goto_0

    :cond_1
    move v5, v0

    :goto_0
    add-int/2addr v5, v4

    if-le v2, v5, :cond_2

    .line 220
    invoke-virtual {p0, v5}, Ljava/lang/String;->charAt(I)C

    move-result v2

    goto :goto_1

    :cond_2
    move v2, v0

    :goto_1
    const/16 v5, 0x30

    const/4 v6, 0x0

    if-ne v1, v5, :cond_3

    const/16 v1, 0x78

    if-ne v2, v1, :cond_3

    .line 225
    :try_start_0
    invoke-static {p0}, Lcom/reandroid/dex/key/PrimitiveKeyHelper;->readHex(Ljava/lang/String;)Lcom/reandroid/dex/key/PrimitiveKey;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    return-object v6

    .line 230
    :cond_3
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    if-ne v0, v3, :cond_4

    .line 231
    invoke-virtual {p0, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 233
    :cond_4
    invoke-static {p0}, Lcom/reandroid/dex/key/PrimitiveKeyHelper;->isFloatOrDouble(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 235
    :try_start_1
    invoke-static {p0}, Lcom/reandroid/dex/key/PrimitiveKeyHelper;->parseFloatOrDouble(Ljava/lang/String;)Lcom/reandroid/dex/key/PrimitiveKey;

    move-result-object p0

    return-object p0

    .line 240
    :cond_5
    invoke-static {p0}, Lcom/reandroid/dex/key/PrimitiveKeyHelper;->parsePlainNumber(Ljava/lang/String;)Lcom/reandroid/dex/key/PrimitiveKey;

    move-result-object p0
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_1

    return-object p0

    :catch_1
    return-object v6
.end method

.method private static parsePlainNumber(Ljava/lang/String;)Lcom/reandroid/dex/key/PrimitiveKey;
    .locals 2

    .line 248
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x4c

    if-eq v0, v1, :cond_0

    const/16 v1, 0x6c

    if-eq v0, v1, :cond_0

    .line 253
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    invoke-static {p0}, Lcom/reandroid/dex/key/PrimitiveKey;->of(I)Lcom/reandroid/dex/key/PrimitiveKey;

    move-result-object p0

    return-object p0

    .line 250
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 251
    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/reandroid/dex/key/PrimitiveKey;->of(J)Lcom/reandroid/dex/key/PrimitiveKey;

    move-result-object p0

    return-object p0
.end method

.method private static readBoolean(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/PrimitiveKey;
    .locals 4

    .line 144
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->position()I

    move-result v0

    .line 145
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->readASCII()C

    move-result v1

    const/16 v2, 0x74

    const/16 v3, 0x65

    if-ne v1, v2, :cond_0

    .line 147
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->read()B

    move-result v1

    const/16 v2, 0x72

    if-ne v1, v2, :cond_1

    .line 148
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->read()B

    move-result v1

    const/16 v2, 0x75

    if-ne v1, v2, :cond_1

    .line 149
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->read()B

    move-result v1

    if-ne v1, v3, :cond_1

    const/4 p0, 0x1

    .line 150
    invoke-static {p0}, Lcom/reandroid/dex/key/PrimitiveKey;->of(Z)Lcom/reandroid/dex/key/PrimitiveKey;

    move-result-object p0

    return-object p0

    :cond_0
    const/16 v2, 0x66

    if-ne v1, v2, :cond_1

    .line 153
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->read()B

    move-result v1

    const/16 v2, 0x61

    if-ne v1, v2, :cond_1

    .line 154
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->read()B

    move-result v1

    const/16 v2, 0x6c

    if-ne v1, v2, :cond_1

    .line 155
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->read()B

    move-result v1

    const/16 v2, 0x73

    if-ne v1, v2, :cond_1

    .line 156
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->read()B

    move-result v1

    if-ne v1, v3, :cond_1

    const/4 p0, 0x0

    .line 157
    invoke-static {p0}, Lcom/reandroid/dex/key/PrimitiveKey;->of(Z)Lcom/reandroid/dex/key/PrimitiveKey;

    move-result-object p0

    return-object p0

    .line 160
    :cond_1
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/SmaliReader;->position(I)V

    const/4 p0, 0x0

    return-object p0
.end method

.method private static readChar(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/PrimitiveKey;
    .locals 5

    .line 58
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->position()I

    move-result v0

    .line 59
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->read()B

    move-result v1

    const/4 v2, 0x0

    const/16 v3, 0x27

    if-eq v1, v3, :cond_0

    .line 60
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/SmaliReader;->position(I)V

    return-object v2

    .line 63
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->readASCII()C

    move-result v1

    const/16 v4, 0x5c

    if-ne v1, v4, :cond_7

    .line 65
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->readASCII()C

    move-result v1

    const/16 v4, 0x75

    if-ne v1, v4, :cond_1

    const/4 v1, 0x4

    .line 68
    :try_start_0
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/smali/SmaliReader;->readString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/reandroid/utils/HexUtil;->parseHex(Ljava/lang/String;)I

    move-result v1
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    int-to-char v1, v1

    goto :goto_0

    .line 71
    :catch_0
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/SmaliReader;->position(I)V

    return-object v2

    :cond_1
    const/16 v4, 0x62

    if-ne v1, v4, :cond_2

    const/16 v1, 0x8

    goto :goto_0

    :cond_2
    const/16 v4, 0x66

    if-ne v1, v4, :cond_3

    const/16 v1, 0xc

    goto :goto_0

    :cond_3
    const/16 v4, 0x6e

    if-ne v1, v4, :cond_4

    const/16 v1, 0xa

    goto :goto_0

    :cond_4
    const/16 v4, 0x72

    if-ne v1, v4, :cond_5

    const/16 v1, 0xd

    goto :goto_0

    :cond_5
    const/16 v4, 0x74

    if-ne v1, v4, :cond_6

    const/16 v1, 0x9

    goto :goto_0

    .line 86
    :cond_6
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/SmaliReader;->position(I)V

    return-object v2

    .line 91
    :cond_7
    :goto_0
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->read()B

    move-result v4

    if-eq v4, v3, :cond_8

    .line 92
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/SmaliReader;->position(I)V

    return-object v2

    .line 95
    :cond_8
    invoke-static {v1}, Lcom/reandroid/dex/key/PrimitiveKey;->of(C)Lcom/reandroid/dex/key/PrimitiveKey;

    move-result-object p0

    return-object p0
.end method

.method private static readHex(Ljava/lang/String;)Lcom/reandroid/dex/key/PrimitiveKey;
    .locals 2

    .line 271
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x4c

    if-ne v0, v1, :cond_0

    .line 273
    invoke-static {p0}, Lcom/reandroid/utils/HexUtil;->parseHexLong(Ljava/lang/String;)J

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/reandroid/dex/key/PrimitiveKey;->of(J)Lcom/reandroid/dex/key/PrimitiveKey;

    move-result-object p0

    return-object p0

    :cond_0
    const/16 v1, 0x53

    if-eq v0, v1, :cond_2

    const/16 v1, 0x73

    if-eq v0, v1, :cond_2

    const/16 v1, 0x74

    if-ne v0, v1, :cond_1

    .line 279
    invoke-static {p0}, Lcom/reandroid/utils/HexUtil;->parseHexByte(Ljava/lang/String;)B

    move-result p0

    invoke-static {p0}, Lcom/reandroid/dex/key/PrimitiveKey;->of(B)Lcom/reandroid/dex/key/PrimitiveKey;

    move-result-object p0

    return-object p0

    .line 281
    :cond_1
    invoke-static {p0}, Lcom/reandroid/utils/HexUtil;->parseHexInteger(Ljava/lang/String;)I

    move-result p0

    invoke-static {p0}, Lcom/reandroid/dex/key/PrimitiveKey;->of(I)Lcom/reandroid/dex/key/PrimitiveKey;

    move-result-object p0

    return-object p0

    .line 276
    :cond_2
    invoke-static {p0}, Lcom/reandroid/utils/HexUtil;->parseHexShort(Ljava/lang/String;)S

    move-result p0

    invoke-static {p0}, Lcom/reandroid/dex/key/PrimitiveKey;->of(S)Lcom/reandroid/dex/key/PrimitiveKey;

    move-result-object p0

    return-object p0
.end method

.method private static readNumbers(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/PrimitiveKey;
    .locals 8

    .line 173
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->position()I

    move-result v0

    .line 174
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->readASCII()C

    move-result v1

    const/16 v2, 0x2d

    const/16 v3, 0x2b

    if-eq v1, v2, :cond_0

    if-ne v1, v3, :cond_1

    .line 176
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->readASCII()C

    move-result v1

    .line 179
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->finished()Z

    move-result v2

    const/4 v4, 0x0

    if-nez v2, :cond_2

    .line 180
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->readASCII()C

    move-result v2

    goto :goto_0

    :cond_2
    move v2, v4

    .line 182
    :goto_0
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/SmaliReader;->position(I)V

    .line 183
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->readStringForNumber()Ljava/lang/String;

    move-result-object v5

    const/16 v6, 0x30

    const/4 v7, 0x0

    if-ne v1, v6, :cond_3

    const/16 v1, 0x78

    if-ne v2, v1, :cond_3

    .line 186
    :try_start_0
    invoke-static {v5}, Lcom/reandroid/dex/key/PrimitiveKeyHelper;->readHex(Ljava/lang/String;)Lcom/reandroid/dex/key/PrimitiveKey;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 188
    :catch_0
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/SmaliReader;->position(I)V

    return-object v7

    .line 192
    :cond_3
    invoke-virtual {v5, v4}, Ljava/lang/String;->charAt(I)C

    move-result v1

    if-ne v1, v3, :cond_4

    const/4 v1, 0x1

    .line 193
    invoke-virtual {v5, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    .line 195
    :cond_4
    invoke-static {v5}, Lcom/reandroid/dex/key/PrimitiveKeyHelper;->isFloatOrDouble(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 197
    :try_start_1
    invoke-static {v5}, Lcom/reandroid/dex/key/PrimitiveKeyHelper;->parseFloatOrDouble(Ljava/lang/String;)Lcom/reandroid/dex/key/PrimitiveKey;

    move-result-object p0

    return-object p0

    .line 202
    :cond_5
    invoke-static {v5}, Lcom/reandroid/dex/key/PrimitiveKeyHelper;->parsePlainNumber(Ljava/lang/String;)Lcom/reandroid/dex/key/PrimitiveKey;

    move-result-object p0
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_1

    return-object p0

    .line 206
    :catch_1
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/SmaliReader;->position(I)V

    return-object v7
.end method

.method public static readSafe(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/PrimitiveKey;
    .locals 4

    .line 40
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->finished()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return-object v1

    .line 43
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->position()I

    move-result v0

    .line 44
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/SmaliReader;->getASCII(I)C

    move-result v2

    .line 45
    invoke-static {v2}, Lcom/reandroid/dex/key/PrimitiveKeyHelper;->isNumbersPrefix(C)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 46
    invoke-static {p0}, Lcom/reandroid/dex/key/PrimitiveKeyHelper;->readNumbers(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/PrimitiveKey;

    move-result-object p0

    return-object p0

    :cond_1
    const/16 v3, 0x27

    if-ne v2, v3, :cond_2

    .line 49
    invoke-static {p0}, Lcom/reandroid/dex/key/PrimitiveKeyHelper;->readChar(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/PrimitiveKey;

    move-result-object p0

    return-object p0

    :cond_2
    const/16 v3, 0x74

    if-eq v2, v3, :cond_3

    const/16 v3, 0x66

    if-eq v2, v3, :cond_3

    .line 54
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/SmaliReader;->position(I)V

    return-object v1

    .line 52
    :cond_3
    invoke-static {p0}, Lcom/reandroid/dex/key/PrimitiveKeyHelper;->readBoolean(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/PrimitiveKey;

    move-result-object p0

    return-object p0
.end method
