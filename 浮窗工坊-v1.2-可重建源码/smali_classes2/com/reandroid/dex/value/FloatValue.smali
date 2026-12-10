.class public Lcom/reandroid/dex/value/FloatValue;
.super Lcom/reandroid/dex/value/PrimitiveValueBlock;
.source "FloatValue.java"


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 30
    sget-object v0, Lcom/reandroid/dex/value/DexValueType;->FLOAT:Lcom/reandroid/dex/value/DexValueType;

    invoke-direct {p0, v0}, Lcom/reandroid/dex/value/PrimitiveValueBlock;-><init>(Lcom/reandroid/dex/value/DexValueType;)V

    return-void
.end method

.method private getFloatBits()I
    .locals 3

    .line 40
    invoke-virtual {p0}, Lcom/reandroid/dex/value/FloatValue;->getValueSize()I

    move-result v0

    rsub-int/lit8 v0, v0, 0x3

    shl-int/lit8 v0, v0, 0x3

    .line 41
    invoke-virtual {p0}, Lcom/reandroid/dex/value/FloatValue;->getUnsigned()J

    move-result-wide v1

    shl-long/2addr v1, v0

    long-to-int p0, v1

    return p0
.end method

.method private setFloatBits(I)V
    .locals 5

    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x3

    if-ge v0, v1, :cond_0

    and-int/lit16 v1, p1, 0xff

    if-nez v1, :cond_0

    ushr-int/lit8 p1, p1, 0x8

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    int-to-long v1, p1

    const-wide v3, 0xffffffffL

    and-long/2addr v1, v3

    rsub-int/lit8 p1, v0, 0x4

    .line 49
    invoke-virtual {p0, v1, v2, p1}, Lcom/reandroid/dex/value/FloatValue;->setValue(JI)V

    return-void
.end method


# virtual methods
.method public append(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 78
    invoke-virtual {p0}, Lcom/reandroid/dex/value/FloatValue;->get()F

    move-result p0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(F)V

    return-void
.end method

.method public fromSmali(Lcom/reandroid/dex/smali/model/SmaliValue;)V
    .locals 0

    .line 72
    check-cast p1, Lcom/reandroid/dex/smali/model/SmaliValueFloat;

    .line 73
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliValueFloat;->getValue()F

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/value/FloatValue;->set(F)V

    return-void
.end method

.method public get()F
    .locals 0

    .line 34
    invoke-direct {p0}, Lcom/reandroid/dex/value/FloatValue;->getFloatBits()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p0

    return p0
.end method

.method public getDataTypeKey()Lcom/reandroid/dex/key/TypeKey;
    .locals 0

    .line 67
    sget-object p0, Lcom/reandroid/dex/key/TypeKey;->TYPE_F:Lcom/reandroid/dex/key/TypeKey;

    return-object p0
.end method

.method public bridge synthetic getKey()Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 27
    invoke-virtual {p0}, Lcom/reandroid/dex/value/FloatValue;->getKey()Lcom/reandroid/dex/key/PrimitiveKey;

    move-result-object p0

    return-object p0
.end method

.method public getKey()Lcom/reandroid/dex/key/PrimitiveKey;
    .locals 0

    .line 57
    invoke-virtual {p0}, Lcom/reandroid/dex/value/FloatValue;->get()F

    move-result p0

    invoke-static {p0}, Lcom/reandroid/dex/key/PrimitiveKey;->of(F)Lcom/reandroid/dex/key/PrimitiveKey;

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
    sget-object p0, Lcom/reandroid/dex/value/DexValueType;->FLOAT:Lcom/reandroid/dex/value/DexValueType;

    return-object p0
.end method

.method public set(F)V
    .locals 0

    .line 37
    invoke-static {p1}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result p1

    invoke-direct {p0, p1}, Lcom/reandroid/dex/value/FloatValue;->setFloatBits(I)V

    return-void
.end method

.method public setKey(Lcom/reandroid/dex/key/Key;)V
    .locals 0

    .line 62
    check-cast p1, Lcom/reandroid/dex/key/PrimitiveKey$FloatKey;

    invoke-virtual {p1}, Lcom/reandroid/dex/key/PrimitiveKey$FloatKey;->value()F

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/value/FloatValue;->set(F)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 82
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/dex/value/FloatValue;->get()F

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "f"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
