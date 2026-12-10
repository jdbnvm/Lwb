.class public Lcom/reandroid/utils/HexUtil;
.super Ljava/lang/Object;
.source "HexUtil.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static decodeHex(Ljava/lang/String;I)I
    .locals 6

    const/4 v0, 0x0

    .line 226
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v2, 0x2d

    const/4 v3, 0x1

    if-ne v1, v2, :cond_0

    .line 227
    invoke-virtual {p0, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    move v1, v3

    goto :goto_0

    :cond_0
    move v1, v0

    .line 230
    :goto_0
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v4, 0x2b

    if-ne v2, v4, :cond_1

    .line 231
    invoke-virtual {p0, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 233
    :cond_1
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    sub-int/2addr v2, v3

    .line 234
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x4c

    if-ne v3, v4, :cond_2

    .line 235
    invoke-virtual {p0, v0, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 237
    :cond_2
    invoke-static {p0}, Lcom/reandroid/utils/HexUtil;->trim0x(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 239
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    move v3, v0

    :goto_1
    if-ge v0, v2, :cond_4

    shl-int/lit8 v3, v3, 0x4

    .line 242
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {v4}, Lcom/reandroid/utils/HexUtil;->decodeHexChar(C)I

    move-result v4

    const/4 v5, -0x1

    if-ne v4, v5, :cond_3

    return p1

    :cond_3
    or-int/2addr v3, v4

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_4
    if-eqz v1, :cond_5

    neg-int p0, v3

    return p0

    :cond_5
    return v3
.end method

.method public static decodeHexChar(B)I
    .locals 0

    and-int/lit16 p0, p0, 0xff

    int-to-char p0, p0

    .line 254
    invoke-static {p0}, Lcom/reandroid/utils/HexUtil;->decodeHexChar(C)I

    move-result p0

    return p0
.end method

.method public static decodeHexChar(C)I
    .locals 1

    const/16 v0, 0x39

    if-gt p0, v0, :cond_0

    const/16 v0, 0x30

    if-lt p0, v0, :cond_0

    sub-int/2addr p0, v0

    return p0

    :cond_0
    const/16 v0, 0x66

    if-gt p0, v0, :cond_1

    const/16 v0, 0x61

    if-lt p0, v0, :cond_1

    add-int/lit8 p0, p0, -0x57

    return p0

    :cond_1
    const/16 v0, 0x46

    if-gt p0, v0, :cond_2

    const/16 v0, 0x41

    if-lt p0, v0, :cond_2

    add-int/lit8 p0, p0, -0x37

    return p0

    :cond_2
    const/4 p0, -0x1

    return p0
.end method

.method public static fromHexSting(Ljava/lang/String;)[B
    .locals 6

    .line 125
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    .line 126
    rem-int/lit8 v1, v0, 0x2

    if-nez v1, :cond_1

    .line 129
    div-int/lit8 v1, v0, 0x2

    new-array v1, v1, [B

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    .line 131
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-static {v3}, Lcom/reandroid/utils/HexUtil;->decodeHexChar(C)I

    move-result v3

    shl-int/lit8 v3, v3, 0x4

    add-int/lit8 v4, v2, 0x1

    .line 133
    invoke-virtual {p0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v5

    invoke-static {v5}, Lcom/reandroid/utils/HexUtil;->decodeHexChar(C)I

    move-result v5

    or-int/2addr v3, v5

    .line 134
    div-int/lit8 v4, v4, 0x2

    and-int/lit16 v3, v3, 0xff

    int-to-byte v3, v3

    aput-byte v3, v1, v4

    add-int/lit8 v2, v2, 0x2

    goto :goto_0

    :cond_0
    return-object v1

    .line 127
    :cond_1
    new-instance p0, Ljava/lang/NumberFormatException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Odd hex string length: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static isHexChar(C)Z
    .locals 2

    const/16 v0, 0x39

    const/4 v1, 0x1

    if-gt p0, v0, :cond_0

    const/16 v0, 0x30

    if-lt p0, v0, :cond_0

    return v1

    :cond_0
    const/16 v0, 0x66

    if-gt p0, v0, :cond_1

    const/16 v0, 0x61

    if-lt p0, v0, :cond_1

    return v1

    :cond_1
    const/16 v0, 0x46

    if-gt p0, v0, :cond_2

    const/16 v0, 0x41

    if-lt p0, v0, :cond_2

    return v1

    :cond_2
    const/4 p0, 0x0

    return p0
.end method

.method public static parseHex(Ljava/lang/String;)I
    .locals 2

    .line 139
    invoke-static {p0}, Lcom/reandroid/utils/HexUtil;->parseHexLong(Ljava/lang/String;)J

    move-result-wide v0

    long-to-int p0, v0

    return p0
.end method

.method public static parseHexByte(Ljava/lang/String;)B
    .locals 6

    const/4 v0, 0x0

    .line 144
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v2, 0x2d

    const/4 v3, 0x1

    if-ne v1, v2, :cond_0

    .line 145
    invoke-virtual {p0, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    move v2, v3

    goto :goto_0

    :cond_0
    move-object v1, p0

    move v2, v0

    .line 148
    :goto_0
    invoke-virtual {v1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/16 v5, 0x2b

    if-ne v4, v5, :cond_1

    .line 149
    invoke-virtual {v1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    .line 151
    :cond_1
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    sub-int/2addr v4, v3

    .line 152
    invoke-virtual {v1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v5, 0x74

    if-ne v3, v5, :cond_2

    .line 153
    invoke-virtual {v1, v0, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    .line 155
    :cond_2
    invoke-static {v1}, Lcom/reandroid/utils/HexUtil;->trim0x(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x10

    .line 156
    invoke-static {v0, v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v0

    and-int/lit16 v1, v0, 0xff

    if-ne v1, v0, :cond_4

    if-eqz v2, :cond_3

    neg-int v0, v0

    :cond_3
    int-to-byte p0, v0

    return p0

    .line 158
    :cond_4
    new-instance v0, Ljava/lang/NumberFormatException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Invalid byte hex \'"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "\'"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static parseHexInteger(Ljava/lang/String;)I
    .locals 2

    .line 191
    invoke-static {p0}, Lcom/reandroid/utils/HexUtil;->parseHexLong(Ljava/lang/String;)J

    move-result-wide v0

    long-to-int p0, v0

    return p0
.end method

.method public static parseHexLong(Ljava/lang/String;)J
    .locals 7

    const/4 v0, 0x0

    .line 196
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v2, 0x2d

    const/4 v3, 0x1

    if-ne v1, v2, :cond_0

    .line 197
    invoke-virtual {p0, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    move v1, v3

    goto :goto_0

    :cond_0
    move v1, v0

    .line 200
    :goto_0
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v4, 0x2b

    if-ne v2, v4, :cond_1

    .line 201
    invoke-virtual {p0, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 203
    :cond_1
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    sub-int/2addr v2, v3

    .line 204
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x4c

    if-ne v3, v4, :cond_2

    .line 205
    invoke-virtual {p0, v0, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 207
    :cond_2
    invoke-static {p0}, Lcom/reandroid/utils/HexUtil;->trim0x(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 209
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    const-wide/16 v3, 0x0

    :goto_1
    if-ge v0, v2, :cond_4

    const/4 v5, 0x4

    shl-long/2addr v3, v5

    .line 212
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v5

    invoke-static {v5}, Lcom/reandroid/utils/HexUtil;->decodeHexChar(C)I

    move-result v5

    const/4 v6, -0x1

    if-eq v5, v6, :cond_3

    int-to-long v5, v5

    or-long/2addr v3, v5

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 214
    :cond_3
    new-instance v0, Ljava/lang/NumberFormatException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Invalid hex char for string \'"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "\'"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_4
    if-eqz v1, :cond_5

    neg-long v0, v3

    return-wide v0

    :cond_5
    return-wide v3
.end method

.method public static parseHexShort(Ljava/lang/String;)S
    .locals 6

    const/4 v0, 0x0

    .line 168
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v2, 0x2d

    const/4 v3, 0x1

    if-ne v1, v2, :cond_0

    .line 169
    invoke-virtual {p0, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    move v2, v3

    goto :goto_0

    :cond_0
    move-object v1, p0

    move v2, v0

    .line 172
    :goto_0
    invoke-virtual {v1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/16 v5, 0x2b

    if-ne v4, v5, :cond_1

    .line 173
    invoke-virtual {v1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    .line 175
    :cond_1
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    sub-int/2addr v4, v3

    .line 176
    invoke-virtual {v1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v5, 0x53

    if-eq v3, v5, :cond_2

    const/16 v5, 0x73

    if-ne v3, v5, :cond_3

    .line 178
    :cond_2
    invoke-virtual {v1, v0, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    .line 180
    :cond_3
    invoke-static {v1}, Lcom/reandroid/utils/HexUtil;->trim0x(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x10

    .line 181
    invoke-static {v0, v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v0

    const v1, 0xffff

    and-int/2addr v1, v0

    if-ne v1, v0, :cond_5

    if-eqz v2, :cond_4

    neg-int v0, v0

    :cond_4
    int-to-short p0, v0

    return p0

    .line 183
    :cond_5
    new-instance v0, Ljava/lang/NumberFormatException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Invalid short hex \'"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "\'"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static toHex(II)Ljava/lang/String;
    .locals 4

    const-wide v0, 0xffffffffL

    int-to-long v2, p0

    and-long/2addr v2, v0

    .line 53
    invoke-static {v2, v3, p1}, Lcom/reandroid/utils/HexUtil;->toHex(JI)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static toHex(JI)Ljava/lang/String;
    .locals 2

    .line 56
    invoke-static {p0, p1}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object p0

    .line 57
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "0x"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 60
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr p2, v0

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p2, :cond_0

    const/16 v1, 0x30

    .line 62
    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 64
    :cond_0
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 65
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static toHex(Ljava/lang/String;II)Ljava/lang/String;
    .locals 4

    const-wide v0, 0xffffffffL

    int-to-long v2, p1

    and-long/2addr v2, v0

    .line 74
    invoke-static {p0, v2, v3, p2}, Lcom/reandroid/utils/HexUtil;->toHex(Ljava/lang/String;JI)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static toHex(Ljava/lang/String;JI)Ljava/lang/String;
    .locals 1

    .line 77
    invoke-static {p1, p2}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object p1

    .line 78
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz p0, :cond_0

    .line 80
    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 82
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p0

    sub-int/2addr p3, p0

    const/4 p0, 0x0

    :goto_0
    if-ge p0, p3, :cond_1

    const/16 v0, 0x30

    .line 84
    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 p0, p0, 0x1

    goto :goto_0

    .line 86
    :cond_1
    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 87
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static toHex2(B)Ljava/lang/String;
    .locals 4

    int-to-long v0, p0

    const-wide/16 v2, 0xff

    and-long/2addr v0, v2

    const/4 p0, 0x2

    .line 38
    invoke-static {v0, v1, p0}, Lcom/reandroid/utils/HexUtil;->toHex(JI)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static toHex2(Ljava/lang/String;B)Ljava/lang/String;
    .locals 4

    int-to-long v0, p1

    const-wide/16 v2, 0xff

    and-long/2addr v0, v2

    const/4 p1, 0x2

    .line 41
    invoke-static {p0, v0, v1, p1}, Lcom/reandroid/utils/HexUtil;->toHex(Ljava/lang/String;JI)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static toHex4(S)Ljava/lang/String;
    .locals 4

    int-to-long v0, p0

    const-wide/32 v2, 0xffff

    and-long/2addr v0, v2

    const/4 p0, 0x4

    .line 44
    invoke-static {v0, v1, p0}, Lcom/reandroid/utils/HexUtil;->toHex(JI)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static toHex8(I)Ljava/lang/String;
    .locals 1

    const/16 v0, 0x8

    .line 47
    invoke-static {p0, v0}, Lcom/reandroid/utils/HexUtil;->toHex(II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static toHex8(J)Ljava/lang/String;
    .locals 1

    const/16 v0, 0x8

    .line 50
    invoke-static {p0, p1, v0}, Lcom/reandroid/utils/HexUtil;->toHex(JI)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static toHex8(Ljava/lang/String;I)Ljava/lang/String;
    .locals 4

    const-wide v0, 0xffffffffL

    int-to-long v2, p1

    and-long/2addr v2, v0

    const/16 p1, 0x8

    .line 71
    invoke-static {p0, v2, v3, p1}, Lcom/reandroid/utils/HexUtil;->toHex(Ljava/lang/String;JI)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static toHexChar(I)C
    .locals 1

    if-ltz p0, :cond_1

    const/16 v0, 0xa

    if-ge p0, v0, :cond_0

    add-int/lit8 p0, p0, 0x30

    :goto_0
    int-to-char p0, p0

    return p0

    :cond_0
    const/16 v0, 0x10

    if-gt p0, v0, :cond_1

    add-int/lit8 p0, p0, 0x57

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public static toHexCharUpper(I)C
    .locals 1

    if-ltz p0, :cond_1

    const/16 v0, 0xa

    if-ge p0, v0, :cond_0

    add-int/lit8 p0, p0, 0x30

    :goto_0
    int-to-char p0, p0

    return p0

    :cond_0
    const/16 v0, 0x10

    if-gt p0, v0, :cond_1

    add-int/lit8 p0, p0, 0x37

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public static toHexNoPrefix8(I)Ljava/lang/String;
    .locals 4

    const-wide v0, 0xffffffffL

    int-to-long v2, p0

    and-long/2addr v2, v0

    const/16 p0, 0x8

    const/4 v0, 0x0

    .line 68
    invoke-static {v0, v2, v3, p0}, Lcom/reandroid/utils/HexUtil;->toHex(Ljava/lang/String;JI)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static toHexString([B)Ljava/lang/String;
    .locals 2

    const/4 v0, 0x0

    .line 90
    array-length v1, p0

    invoke-static {p0, v0, v1}, Lcom/reandroid/utils/HexUtil;->toHexString([BII)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static toHexString([BI)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    .line 93
    invoke-static {p0, v0, p1}, Lcom/reandroid/utils/HexUtil;->toHexString([BII)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static toHexString([BII)Ljava/lang/String;
    .locals 3

    .line 96
    array-length v0, p0

    sub-int/2addr v0, p1

    invoke-static {p2, v0}, Lcom/reandroid/utils/NumbersUtil;->min(II)I

    move-result p2

    .line 97
    new-instance v0, Ljava/lang/StringBuilder;

    shl-int/lit8 v1, p2, 0x1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    add-int/2addr p2, p1

    :goto_0
    if-ge p1, p2, :cond_0

    .line 100
    aget-byte v1, p0, p1

    shr-int/lit8 v2, v1, 0x4

    and-int/lit8 v2, v2, 0xf

    .line 101
    invoke-static {v2}, Lcom/reandroid/utils/HexUtil;->toHexChar(I)C

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    and-int/lit8 v1, v1, 0xf

    .line 102
    invoke-static {v1}, Lcom/reandroid/utils/HexUtil;->toHexChar(I)C

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 104
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static toHexStringUpper([B)Ljava/lang/String;
    .locals 2

    const/4 v0, 0x0

    .line 108
    array-length v1, p0

    invoke-static {p0, v0, v1}, Lcom/reandroid/utils/HexUtil;->toHexStringUpper([BII)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static toHexStringUpper([BI)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    .line 111
    invoke-static {p0, v0, p1}, Lcom/reandroid/utils/HexUtil;->toHexStringUpper([BII)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static toHexStringUpper([BII)Ljava/lang/String;
    .locals 3

    .line 114
    array-length v0, p0

    sub-int/2addr v0, p1

    invoke-static {p2, v0}, Lcom/reandroid/utils/NumbersUtil;->min(II)I

    move-result p2

    .line 115
    new-instance v0, Ljava/lang/StringBuilder;

    shl-int/lit8 v1, p2, 0x1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    add-int/2addr p2, p1

    :goto_0
    if-ge p1, p2, :cond_0

    .line 118
    aget-byte v1, p0, p1

    shr-int/lit8 v2, v1, 0x4

    and-int/lit8 v2, v2, 0xf

    .line 119
    invoke-static {v2}, Lcom/reandroid/utils/HexUtil;->toHexCharUpper(I)C

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    and-int/lit8 v1, v1, 0xf

    .line 120
    invoke-static {v1}, Lcom/reandroid/utils/HexUtil;->toHexCharUpper(I)C

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 122
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static toSignedHex(I)Ljava/lang/String;
    .locals 2

    const/4 v0, 0x1

    if-gez p0, :cond_0

    move v1, v0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_1

    neg-int p0, p0

    .line 33
    const-string v1, "-0x"

    goto :goto_1

    .line 31
    :cond_1
    const-string v1, "0x"

    .line 35
    :goto_1
    invoke-static {v1, p0, v0}, Lcom/reandroid/utils/HexUtil;->toHex(Ljava/lang/String;II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static toSignedHex(J)Ljava/lang/String;
    .locals 2

    const-wide/16 v0, 0x0

    cmp-long v0, p0, v0

    const/4 v1, 0x1

    if-gez v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    neg-long p0, p0

    .line 24
    const-string v0, "-0x"

    goto :goto_1

    .line 22
    :cond_1
    const-string v0, "0x"

    .line 26
    :goto_1
    invoke-static {v0, p0, p1, v1}, Lcom/reandroid/utils/HexUtil;->toHex(Ljava/lang/String;JI)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static trim0x(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    if-eqz p0, :cond_0

    .line 306
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x3

    if-lt v0, v1, :cond_0

    const/4 v0, 0x0

    .line 309
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x30

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x78

    if-ne v0, v1, :cond_0

    const/4 v0, 0x2

    .line 310
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    :cond_0
    return-object p0
.end method
