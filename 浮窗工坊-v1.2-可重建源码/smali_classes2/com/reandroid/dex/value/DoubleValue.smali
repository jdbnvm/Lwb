.class public Lcom/reandroid/dex/value/DoubleValue;
.super Lcom/reandroid/dex/value/PrimitiveValueBlock;
.source "DoubleValue.java"


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 30
    sget-object v0, Lcom/reandroid/dex/value/DexValueType;->DOUBLE:Lcom/reandroid/dex/value/DexValueType;

    invoke-direct {p0, v0}, Lcom/reandroid/dex/value/PrimitiveValueBlock;-><init>(Lcom/reandroid/dex/value/DexValueType;)V

    return-void
.end method

.method private getLongBits()J
    .locals 3

    .line 40
    invoke-virtual {p0}, Lcom/reandroid/dex/value/DoubleValue;->getValueSize()I

    move-result v0

    rsub-int/lit8 v0, v0, 0x7

    shl-int/lit8 v0, v0, 0x3

    .line 41
    invoke-virtual {p0}, Lcom/reandroid/dex/value/DoubleValue;->getUnsigned()J

    move-result-wide v1

    shl-long/2addr v1, v0

    return-wide v1
.end method

.method private setLongBits(J)V
    .locals 7

    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x7

    const/16 v2, 0x8

    if-ge v0, v1, :cond_0

    const-wide/16 v3, 0xff

    and-long/2addr v3, p1

    const-wide/16 v5, 0x0

    cmp-long v1, v3, v5

    if-nez v1, :cond_0

    ushr-long/2addr p1, v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    sub-int/2addr v2, v0

    .line 49
    invoke-virtual {p0, p1, p2, v2}, Lcom/reandroid/dex/value/DoubleValue;->setValue(JI)V

    return-void
.end method


# virtual methods
.method public append(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 79
    invoke-virtual {p0}, Lcom/reandroid/dex/value/DoubleValue;->get()D

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/reandroid/dex/smali/SmaliWriter;->append(D)V

    return-void
.end method

.method public fromSmali(Lcom/reandroid/dex/smali/model/SmaliValue;)V
    .locals 2

    .line 72
    check-cast p1, Lcom/reandroid/dex/smali/model/SmaliValueDouble;

    .line 73
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliValueDouble;->getValue()D

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/dex/value/DoubleValue;->set(D)V

    return-void
.end method

.method public get()D
    .locals 2

    .line 34
    invoke-direct {p0}, Lcom/reandroid/dex/value/DoubleValue;->getLongBits()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide v0

    return-wide v0
.end method

.method public getDataTypeKey()Lcom/reandroid/dex/key/TypeKey;
    .locals 0

    .line 67
    sget-object p0, Lcom/reandroid/dex/key/TypeKey;->TYPE_D:Lcom/reandroid/dex/key/TypeKey;

    return-object p0
.end method

.method public bridge synthetic getKey()Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 27
    invoke-virtual {p0}, Lcom/reandroid/dex/value/DoubleValue;->getKey()Lcom/reandroid/dex/key/PrimitiveKey;

    move-result-object p0

    return-object p0
.end method

.method public getKey()Lcom/reandroid/dex/key/PrimitiveKey;
    .locals 2

    .line 57
    invoke-virtual {p0}, Lcom/reandroid/dex/value/DoubleValue;->get()D

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/reandroid/dex/key/PrimitiveKey;->of(D)Lcom/reandroid/dex/key/PrimitiveKey;

    move-result-object p0

    return-object p0
.end method

.method public getValueType()Lcom/reandroid/dex/value/DexValueType;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/value/DexValueType<",
            "*>;"
        }
    .end annotation

    .line 53
    sget-object p0, Lcom/reandroid/dex/value/DexValueType;->DOUBLE:Lcom/reandroid/dex/value/DexValueType;

    return-object p0
.end method

.method public set(D)V
    .locals 0

    .line 37
    invoke-static {p1, p2}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide p1

    invoke-direct {p0, p1, p2}, Lcom/reandroid/dex/value/DoubleValue;->setLongBits(J)V

    return-void
.end method

.method public setKey(Lcom/reandroid/dex/key/Key;)V
    .locals 2

    .line 62
    check-cast p1, Lcom/reandroid/dex/key/PrimitiveKey$DoubleKey;

    invoke-virtual {p1}, Lcom/reandroid/dex/key/PrimitiveKey$DoubleKey;->value()D

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/dex/value/DoubleValue;->set(D)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 83
    invoke-virtual {p0}, Lcom/reandroid/dex/value/DoubleValue;->get()D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->toString(D)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
