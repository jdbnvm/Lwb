.class public Lcom/reandroid/dex/value/IntValue;
.super Lcom/reandroid/dex/value/PrimitiveValueBlock;
.source "IntValue.java"

# interfaces
.implements Lcom/reandroid/arsc/item/IntegerReference;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 32
    sget-object v0, Lcom/reandroid/dex/value/DexValueType;->INT:Lcom/reandroid/dex/value/DexValueType;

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

    .line 64
    invoke-virtual {p0}, Lcom/reandroid/dex/value/IntValue;->get()I

    move-result p0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendHex(I)V

    return-void
.end method

.method public fromSmali(Lcom/reandroid/dex/smali/model/SmaliValue;)V
    .locals 0

    .line 68
    check-cast p1, Lcom/reandroid/dex/smali/model/SmaliValueInteger;

    .line 69
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliValueInteger;->getValue()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/value/IntValue;->set(I)V

    return-void
.end method

.method public get()I
    .locals 2

    .line 37
    invoke-virtual {p0}, Lcom/reandroid/dex/value/IntValue;->getSignedValue()J

    move-result-wide v0

    long-to-int p0, v0

    return p0
.end method

.method public getDataTypeKey()Lcom/reandroid/dex/key/TypeKey;
    .locals 0

    .line 59
    sget-object p0, Lcom/reandroid/dex/key/TypeKey;->TYPE_I:Lcom/reandroid/dex/key/TypeKey;

    return-object p0
.end method

.method public bridge synthetic getKey()Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 29
    invoke-virtual {p0}, Lcom/reandroid/dex/value/IntValue;->getKey()Lcom/reandroid/dex/key/PrimitiveKey;

    move-result-object p0

    return-object p0
.end method

.method public getKey()Lcom/reandroid/dex/key/PrimitiveKey;
    .locals 0

    .line 49
    invoke-virtual {p0}, Lcom/reandroid/dex/value/IntValue;->get()I

    move-result p0

    invoke-static {p0}, Lcom/reandroid/dex/key/PrimitiveKey;->of(I)Lcom/reandroid/dex/key/PrimitiveKey;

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

    .line 45
    sget-object p0, Lcom/reandroid/dex/value/DexValueType;->INT:Lcom/reandroid/dex/value/DexValueType;

    return-object p0
.end method

.method public set(I)V
    .locals 0

    .line 41
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/value/IntValue;->setNumberValue(I)V

    return-void
.end method

.method public setKey(Lcom/reandroid/dex/key/Key;)V
    .locals 0

    .line 54
    check-cast p1, Lcom/reandroid/dex/key/PrimitiveKey$IntegerKey;

    invoke-virtual {p1}, Lcom/reandroid/dex/key/PrimitiveKey$IntegerKey;->value()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/value/IntValue;->set(I)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 74
    invoke-virtual {p0}, Lcom/reandroid/dex/value/IntValue;->get()I

    move-result p0

    invoke-static {p0}, Lcom/reandroid/utils/HexUtil;->toSignedHex(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
