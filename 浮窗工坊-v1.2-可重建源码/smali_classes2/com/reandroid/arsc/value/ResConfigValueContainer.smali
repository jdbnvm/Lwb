.class Lcom/reandroid/arsc/value/ResConfigValueContainer;
.super Lcom/reandroid/arsc/item/ByteArray;
.source "ResConfigValueContainer.java"


# instance fields
.field private final configSize:Lcom/reandroid/arsc/item/IntegerItem;


# direct methods
.method constructor <init>(ILcom/reandroid/arsc/item/IntegerItem;)V
    .locals 0

    .line 25
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/item/ByteArray;-><init>(I)V

    .line 26
    iput-object p2, p0, Lcom/reandroid/arsc/value/ResConfigValueContainer;->configSize:Lcom/reandroid/arsc/item/IntegerItem;

    return-void
.end method

.method private static ensureArrayLength([BI)[B
    .locals 2

    if-eqz p0, :cond_2

    if-eqz p1, :cond_2

    .line 164
    array-length v0, p0

    if-ne v0, p1, :cond_0

    return-object p0

    .line 167
    :cond_0
    new-array v0, p1, [B

    .line 169
    array-length v1, p0

    if-ge v1, p1, :cond_1

    .line 170
    array-length p1, p0

    :cond_1
    const/4 v1, 0x0

    .line 172
    invoke-static {p0, v1, v0, v1, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v0

    .line 162
    :cond_2
    new-array p0, p1, [B

    return-object p0
.end method

.method private static getNearestValueSize(I)I
    .locals 0

    add-int/lit8 p0, p0, 0x4

    .line 158
    invoke-static {p0}, Lcom/reandroid/arsc/value/ResConfigBase;->nearestSize(I)I

    move-result p0

    add-int/lit8 p0, p0, -0x4

    return p0
.end method

.method private getValue(II)I
    .locals 2

    .line 69
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->size()I

    move-result v0

    add-int v1, p1, p2

    if-ge v0, v1, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 v0, 0x1

    if-ne p2, v0, :cond_1

    .line 74
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->getByteUnsigned(I)I

    move-result p0

    return p0

    :cond_1
    const/4 v0, 0x2

    if-ne p2, v0, :cond_2

    .line 77
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->getShortUnsigned(I)I

    move-result p0

    const p1, 0xffff

    and-int/2addr p0, p1

    return p0

    :cond_2
    const/4 v0, 0x4

    if-ne p2, v0, :cond_3

    .line 80
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->getInteger(I)I

    move-result p0

    return p0

    .line 82
    :cond_3
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Invalid data size "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static isNullBytes([B)Z
    .locals 4

    const/4 v0, 0x1

    if-nez p0, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    move v2, v1

    .line 179
    :goto_0
    array-length v3, p0

    if-ge v2, v3, :cond_2

    .line 180
    aget-byte v3, p0, v2

    if-eqz v3, :cond_1

    return v1

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return v0
.end method

.method private putByteValue(IB)Z
    .locals 1

    .line 131
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->get(I)B

    move-result v0

    if-ne v0, p2, :cond_0

    const/4 p0, 0x0

    return p0

    .line 134
    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->put(IB)V

    const/4 p0, 0x1

    return p0
.end method

.method private putIntegerValue(II)Z
    .locals 1

    .line 145
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->getInteger(I)I

    move-result v0

    if-ne v0, p2, :cond_0

    const/4 p0, 0x0

    return p0

    .line 148
    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->putInteger(II)V

    const/4 p0, 0x1

    return p0
.end method

.method private putShortValue(II)Z
    .locals 1

    .line 138
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->getShortUnsigned(I)I

    move-result v0

    if-ne v0, p2, :cond_0

    const/4 p0, 0x0

    return p0

    .line 141
    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->putShort(II)V

    const/4 p0, 0x1

    return p0
.end method

.method private setValue(III)V
    .locals 4

    .line 102
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->size()I

    move-result v0

    add-int v1, p1, p2

    const/4 v2, 0x4

    const/4 v3, 0x1

    if-ge v0, v1, :cond_0

    if-eqz p3, :cond_4

    .line 109
    invoke-static {v1}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->getNearestValueSize(I)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->ensureArraySize(I)V

    .line 110
    iget-object v0, p0, Lcom/reandroid/arsc/value/ResConfigValueContainer;->configSize:Lcom/reandroid/arsc/item/IntegerItem;

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->size()I

    move-result v1

    add-int/2addr v1, v2

    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/item/IntegerItem;->set(I)V

    move v0, v3

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-ne p2, v3, :cond_1

    int-to-byte p2, p3

    .line 115
    invoke-direct {p0, p1, p2}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->putByteValue(IB)Z

    move-result p1

    goto :goto_1

    :cond_1
    const/4 v1, 0x2

    if-ne p2, v1, :cond_2

    .line 117
    invoke-direct {p0, p1, p3}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->putShortValue(II)Z

    move-result p1

    goto :goto_1

    :cond_2
    if-ne p2, v2, :cond_5

    .line 119
    invoke-direct {p0, p1, p3}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->putIntegerValue(II)Z

    move-result p1

    :goto_1
    if-eqz v0, :cond_3

    .line 124
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->onSizeChanged()V

    :cond_3
    if-eqz p1, :cond_4

    .line 127
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->onValueChanged()V

    :cond_4
    return-void

    .line 121
    :cond_5
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "Invalid data size "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private setValue(I[B)V
    .locals 2

    .line 85
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->size()I

    move-result v0

    .line 86
    array-length v1, p2

    add-int/2addr v1, p1

    if-ge v0, v1, :cond_0

    .line 89
    invoke-static {p2}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->isNullBytes([B)Z

    move-result v0

    if-nez v0, :cond_1

    .line 92
    invoke-static {v1}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->getNearestValueSize(I)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->ensureArraySize(I)V

    .line 93
    iget-object v0, p0, Lcom/reandroid/arsc/value/ResConfigValueContainer;->configSize:Lcom/reandroid/arsc/item/IntegerItem;

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->size()I

    move-result v1

    add-int/lit8 v1, v1, 0x4

    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/item/IntegerItem;->set(I)V

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 96
    :goto_0
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->putByteArray(I[B)V

    if-eqz v0, :cond_1

    .line 98
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->onSizeChanged()V

    :cond_1
    return-void
.end method


# virtual methods
.method getByteArrayValue(II)[B
    .locals 1

    .line 60
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->size()I

    move-result v0

    sub-int/2addr v0, p1

    if-lt v0, p2, :cond_0

    if-lez v0, :cond_0

    .line 65
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->getByteArray(II)[B

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method getByteValue(I)I
    .locals 1

    const/4 v0, 0x1

    .line 30
    invoke-direct {p0, p1, v0}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->getValue(II)I

    move-result p0

    return p0
.end method

.method getIntValue(I)I
    .locals 1

    const/4 v0, 0x4

    .line 42
    invoke-direct {p0, p1, v0}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->getValue(II)I

    move-result p0

    return p0
.end method

.method getLongValue(I)J
    .locals 0

    .line 45
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->getBytesInternal()[B

    move-result-object p0

    invoke-static {p0, p1}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->getLong([BI)J

    move-result-wide p0

    return-wide p0
.end method

.method getShortValue(I)I
    .locals 1

    const/4 v0, 0x2

    .line 36
    invoke-direct {p0, p1, v0}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->getValue(II)I

    move-result p0

    return p0
.end method

.method onSizeChanged()V
    .locals 0

    return-void
.end method

.method onValueChanged()V
    .locals 0

    return-void
.end method

.method setByteArrayValue(I[BI)V
    .locals 1

    if-eqz p2, :cond_0

    .line 51
    array-length v0, p2

    if-nez v0, :cond_1

    .line 52
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->size()I

    move-result v0

    sub-int/2addr v0, p1

    if-ge v0, p3, :cond_1

    return-void

    .line 56
    :cond_1
    invoke-static {p2, p3}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->ensureArrayLength([BI)[B

    move-result-object p2

    .line 57
    invoke-direct {p0, p1, p2}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->setValue(I[B)V

    return-void
.end method

.method setByteValue(II)V
    .locals 1

    const/4 v0, 0x1

    .line 33
    invoke-direct {p0, p1, v0, p2}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->setValue(III)V

    return-void
.end method

.method setIntValue(II)V
    .locals 1

    const/4 v0, 0x4

    .line 48
    invoke-direct {p0, p1, v0, p2}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->setValue(III)V

    return-void
.end method

.method setShortValue(II)V
    .locals 1

    const/4 v0, 0x2

    .line 39
    invoke-direct {p0, p1, v0, p2}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->setValue(III)V

    return-void
.end method
