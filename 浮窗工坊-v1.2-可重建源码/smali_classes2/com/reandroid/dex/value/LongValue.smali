.class public Lcom/reandroid/dex/value/LongValue;
.super Lcom/reandroid/dex/value/PrimitiveValueBlock;
.source "LongValue.java"


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 31
    sget-object v0, Lcom/reandroid/dex/value/DexValueType;->LONG:Lcom/reandroid/dex/value/DexValueType;

    invoke-direct {p0, v0}, Lcom/reandroid/dex/value/PrimitiveValueBlock;-><init>(Lcom/reandroid/dex/value/DexValueType;)V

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

    .line 67
    invoke-virtual {p0}, Lcom/reandroid/dex/value/LongValue;->get()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/reandroid/dex/smali/SmaliWriter;->appendHex(J)V

    return-void
.end method

.method public fromSmali(Lcom/reandroid/dex/smali/model/SmaliValue;)V
    .locals 2

    .line 61
    check-cast p1, Lcom/reandroid/dex/smali/model/SmaliValueLong;

    .line 62
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliValueLong;->getValue()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/dex/value/LongValue;->set(J)V

    return-void
.end method

.method public get()J
    .locals 2

    .line 35
    invoke-virtual {p0}, Lcom/reandroid/dex/value/LongValue;->getSignedValue()J

    move-result-wide v0

    return-wide v0
.end method

.method public getDataTypeKey()Lcom/reandroid/dex/key/TypeKey;
    .locals 0

    .line 56
    sget-object p0, Lcom/reandroid/dex/key/TypeKey;->TYPE_J:Lcom/reandroid/dex/key/TypeKey;

    return-object p0
.end method

.method public bridge synthetic getKey()Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 28
    invoke-virtual {p0}, Lcom/reandroid/dex/value/LongValue;->getKey()Lcom/reandroid/dex/key/PrimitiveKey;

    move-result-object p0

    return-object p0
.end method

.method public getKey()Lcom/reandroid/dex/key/PrimitiveKey;
    .locals 2

    .line 46
    invoke-virtual {p0}, Lcom/reandroid/dex/value/LongValue;->get()J

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/reandroid/dex/key/PrimitiveKey;->of(J)Lcom/reandroid/dex/key/PrimitiveKey;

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

    .line 42
    sget-object p0, Lcom/reandroid/dex/value/DexValueType;->LONG:Lcom/reandroid/dex/value/DexValueType;

    return-object p0
.end method

.method public set(J)V
    .locals 0

    .line 38
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/value/LongValue;->setNumberValue(J)V

    return-void
.end method

.method public setKey(Lcom/reandroid/dex/key/Key;)V
    .locals 2

    .line 51
    check-cast p1, Lcom/reandroid/dex/key/PrimitiveKey$LongKey;

    invoke-virtual {p1}, Lcom/reandroid/dex/key/PrimitiveKey$LongKey;->value()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/dex/value/LongValue;->set(J)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 71
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/dex/value/LongValue;->get()J

    move-result-wide v1

    invoke-static {v1, v2}, Lcom/reandroid/utils/HexUtil;->toSignedHex(J)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "L"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
