.class public Lcom/reandroid/arsc/item/FixedLengthString;
.super Lcom/reandroid/arsc/item/StringItem;
.source "FixedLengthString.java"


# instance fields
.field private final bytesLength:I


# direct methods
.method public constructor <init>(I)V
    .locals 1

    const/4 v0, 0x1

    .line 27
    invoke-direct {p0, v0}, Lcom/reandroid/arsc/item/StringItem;-><init>(Z)V

    .line 28
    iput p1, p0, Lcom/reandroid/arsc/item/FixedLengthString;->bytesLength:I

    .line 29
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/FixedLengthString;->setBytesLength(I)V

    return-void
.end method

.method private static decodeUtf16Bytes([B)Ljava/lang/String;
    .locals 4

    .line 83
    invoke-static {p0}, Lcom/reandroid/arsc/item/FixedLengthString;->isNullBytes([B)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 86
    :cond_0
    invoke-static {p0}, Lcom/reandroid/arsc/item/FixedLengthString;->getEndNullPosition([B)I

    move-result v0

    .line 87
    new-instance v1, Ljava/lang/String;

    const/4 v2, 0x0

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_16LE:Ljava/nio/charset/Charset;

    invoke-direct {v1, p0, v2, v0, v3}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    return-object v1
.end method

.method private static getEndNullPosition([B)I
    .locals 9

    .line 90
    array-length v0, p0

    const/4 v1, 0x0

    const/4 v2, 0x1

    move v4, v1

    move v5, v4

    move v3, v2

    :goto_0
    if-ge v3, v0, :cond_3

    add-int/lit8 v6, v3, -0x1

    .line 94
    aget-byte v7, p0, v6

    .line 95
    aget-byte v8, p0, v3

    if-nez v7, :cond_1

    if-nez v8, :cond_1

    if-nez v4, :cond_0

    move v4, v2

    move v5, v3

    goto :goto_1

    :cond_0
    if-ge v5, v6, :cond_2

    goto :goto_2

    :cond_1
    move v4, v1

    :cond_2
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    if-nez v4, :cond_4

    return v0

    :cond_4
    :goto_2
    return v5
.end method


# virtual methods
.method calculateReadLength(Lcom/reandroid/arsc/io/BlockReader;)I
    .locals 0

    .line 64
    iget p0, p0, Lcom/reandroid/arsc/item/FixedLengthString;->bytesLength:I

    return p0
.end method

.method public compareTo(Lcom/reandroid/arsc/item/StringItem;)I
    .locals 0

    if-nez p1, :cond_0

    const/4 p0, -0x1

    return p0

    .line 76
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/FixedLengthString;->get()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/arsc/item/StringItem;->get()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/CompareUtil;->compare(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p0

    return p0
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 24
    check-cast p1, Lcom/reandroid/arsc/item/StringItem;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/FixedLengthString;->compareTo(Lcom/reandroid/arsc/item/StringItem;)I

    move-result p0

    return p0
.end method

.method protected decodeString([B)Ljava/lang/String;
    .locals 0

    .line 56
    invoke-static {p1}, Lcom/reandroid/arsc/item/FixedLengthString;->decodeUtf16Bytes([B)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method protected encodeString(Ljava/lang/String;)[B
    .locals 2

    if-nez p1, :cond_0

    .line 43
    iget p0, p0, Lcom/reandroid/arsc/item/FixedLengthString;->bytesLength:I

    new-array p0, p0, [B

    return-object p0

    .line 45
    :cond_0
    invoke-static {p1}, Lcom/reandroid/arsc/item/FixedLengthString;->getUtf16Bytes(Ljava/lang/String;)[B

    move-result-object p1

    .line 46
    iget p0, p0, Lcom/reandroid/arsc/item/FixedLengthString;->bytesLength:I

    new-array v0, p0, [B

    .line 47
    array-length v1, p1

    if-gt v1, p0, :cond_1

    move p0, v1

    :cond_1
    const/4 v1, 0x0

    .line 51
    invoke-static {p1, v1, v0, v1, p0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v0
.end method

.method public getOrCreateStyle()Lcom/reandroid/arsc/item/StyleItem;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method protected onStringChanged(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public set(Ljava/lang/String;)V
    .locals 0

    if-nez p1, :cond_0

    .line 35
    sget-object p1, Lcom/reandroid/utils/StringsUtil;->EMPTY:Ljava/lang/String;

    .line 37
    :cond_0
    invoke-super {p0, p1}, Lcom/reandroid/arsc/item/StringItem;->set(Ljava/lang/String;)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 80
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "FIXED-"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/reandroid/arsc/item/FixedLengthString;->bytesLength:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " {"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/FixedLengthString;->get()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "}"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
