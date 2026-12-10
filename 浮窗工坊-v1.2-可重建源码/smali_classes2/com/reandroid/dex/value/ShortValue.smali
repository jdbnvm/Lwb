.class public Lcom/reandroid/dex/value/ShortValue;
.super Lcom/reandroid/dex/value/PrimitiveValueBlock;
.source "ShortValue.java"


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 31
    sget-object v0, Lcom/reandroid/dex/value/DexValueType;->SHORT:Lcom/reandroid/dex/value/DexValueType;

    invoke-direct {p0, v0}, Lcom/reandroid/dex/value/PrimitiveValueBlock;-><init>(Lcom/reandroid/dex/value/DexValueType;)V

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

    .line 61
    invoke-virtual {p0}, Lcom/reandroid/dex/value/ShortValue;->get()S

    move-result p0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendHex(S)V

    return-void
.end method

.method public fromSmali(Lcom/reandroid/dex/smali/model/SmaliValue;)V
    .locals 0

    .line 66
    check-cast p1, Lcom/reandroid/dex/smali/model/SmaliValueShort;

    .line 67
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliValueShort;->getValue()S

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/value/ShortValue;->set(S)V

    return-void
.end method

.method public get()S
    .locals 2

    .line 35
    invoke-virtual {p0}, Lcom/reandroid/dex/value/ShortValue;->getSignedValue()J

    move-result-wide v0

    long-to-int p0, v0

    int-to-short p0, p0

    return p0
.end method

.method public getDataTypeKey()Lcom/reandroid/dex/key/TypeKey;
    .locals 0

    .line 56
    sget-object p0, Lcom/reandroid/dex/key/TypeKey;->TYPE_S:Lcom/reandroid/dex/key/TypeKey;

    return-object p0
.end method

.method public bridge synthetic getKey()Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 28
    invoke-virtual {p0}, Lcom/reandroid/dex/value/ShortValue;->getKey()Lcom/reandroid/dex/key/PrimitiveKey;

    move-result-object p0

    return-object p0
.end method

.method public getKey()Lcom/reandroid/dex/key/PrimitiveKey;
    .locals 0

    .line 46
    invoke-virtual {p0}, Lcom/reandroid/dex/value/ShortValue;->get()S

    move-result p0

    invoke-static {p0}, Lcom/reandroid/dex/key/PrimitiveKey;->of(S)Lcom/reandroid/dex/key/PrimitiveKey;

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
    sget-object p0, Lcom/reandroid/dex/value/DexValueType;->SHORT:Lcom/reandroid/dex/value/DexValueType;

    return-object p0
.end method

.method public set(S)V
    .locals 0

    .line 38
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/value/ShortValue;->setNumberValue(S)V

    return-void
.end method

.method public setKey(Lcom/reandroid/dex/key/Key;)V
    .locals 0

    .line 51
    check-cast p1, Lcom/reandroid/dex/key/PrimitiveKey$ShortKey;

    invoke-virtual {p1}, Lcom/reandroid/dex/key/PrimitiveKey$ShortKey;->value()S

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/value/ShortValue;->set(S)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 72
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/dex/value/ShortValue;->get()S

    move-result p0

    invoke-static {p0}, Lcom/reandroid/utils/HexUtil;->toSignedHex(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "S"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
