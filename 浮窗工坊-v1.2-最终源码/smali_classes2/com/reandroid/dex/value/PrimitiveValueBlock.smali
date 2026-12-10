.class public abstract Lcom/reandroid/dex/value/PrimitiveValueBlock;
.super Lcom/reandroid/dex/value/DexValueBlock;
.source "PrimitiveValueBlock.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/value/DexValueBlock<",
        "Lcom/reandroid/dex/value/NumberValue;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Lcom/reandroid/dex/value/DexValueType;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/value/DexValueType<",
            "*>;)V"
        }
    .end annotation

    .line 29
    new-instance v0, Lcom/reandroid/dex/value/NumberValue;

    invoke-direct {v0}, Lcom/reandroid/dex/value/NumberValue;-><init>()V

    invoke-direct {p0, v0, p1}, Lcom/reandroid/dex/value/DexValueBlock;-><init>(Lcom/reandroid/arsc/base/Block;Lcom/reandroid/dex/value/DexValueType;)V

    return-void
.end method


# virtual methods
.method public abstract append(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract getDataTypeKey()Lcom/reandroid/dex/key/TypeKey;
.end method

.method public bridge synthetic getKey()Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 26
    invoke-virtual {p0}, Lcom/reandroid/dex/value/PrimitiveValueBlock;->getKey()Lcom/reandroid/dex/key/PrimitiveKey;

    move-result-object p0

    return-object p0
.end method

.method public abstract getKey()Lcom/reandroid/dex/key/PrimitiveKey;
.end method

.method public getSignedValue()J
    .locals 2

    .line 33
    invoke-virtual {p0}, Lcom/reandroid/dex/value/PrimitiveValueBlock;->getValueContainer()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/value/NumberValue;

    invoke-virtual {p0}, Lcom/reandroid/dex/value/NumberValue;->getSignedNumber()J

    move-result-wide v0

    return-wide v0
.end method

.method public getUnsigned()J
    .locals 2

    .line 36
    invoke-virtual {p0}, Lcom/reandroid/dex/value/PrimitiveValueBlock;->getValueContainer()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/value/NumberValue;

    invoke-virtual {p0}, Lcom/reandroid/dex/value/NumberValue;->getUnsignedNumber()J

    move-result-wide v0

    return-wide v0
.end method

.method public merge(Lcom/reandroid/dex/value/DexValueBlock;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/value/DexValueBlock<",
            "*>;)V"
        }
    .end annotation

    .line 108
    invoke-super {p0, p1}, Lcom/reandroid/dex/value/DexValueBlock;->merge(Lcom/reandroid/dex/value/DexValueBlock;)V

    .line 109
    check-cast p1, Lcom/reandroid/dex/value/PrimitiveValueBlock;

    .line 110
    invoke-virtual {p0}, Lcom/reandroid/dex/value/PrimitiveValueBlock;->getValueContainer()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/value/NumberValue;

    invoke-virtual {p1}, Lcom/reandroid/dex/value/PrimitiveValueBlock;->getValueContainer()Lcom/reandroid/arsc/base/Block;

    move-result-object p1

    check-cast p1, Lcom/reandroid/dex/value/NumberValue;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/value/NumberValue;->merge(Lcom/reandroid/dex/value/NumberValue;)V

    return-void
.end method

.method public onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 100
    invoke-virtual {p0}, Lcom/reandroid/dex/value/PrimitiveValueBlock;->getValueTypeItem()Lcom/reandroid/arsc/item/ByteItem;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/item/ByteItem;->onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    .line 101
    invoke-virtual {p0}, Lcom/reandroid/dex/value/PrimitiveValueBlock;->getValueContainer()Lcom/reandroid/arsc/base/Block;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/value/NumberValue;

    .line 102
    invoke-virtual {p0}, Lcom/reandroid/dex/value/PrimitiveValueBlock;->getValueSize()I

    move-result p0

    add-int/lit8 p0, p0, 0x1

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/value/NumberValue;->setSize(I)V

    .line 103
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/value/NumberValue;->readBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    return-void
.end method

.method public abstract setKey(Lcom/reandroid/dex/key/Key;)V
.end method

.method setNumberValue(B)V
    .locals 1

    .line 40
    invoke-virtual {p0}, Lcom/reandroid/dex/value/PrimitiveValueBlock;->getValueContainer()Lcom/reandroid/arsc/base/Block;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/value/NumberValue;

    .line 41
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/value/NumberValue;->setNumberValue(B)V

    .line 42
    invoke-virtual {v0}, Lcom/reandroid/dex/value/NumberValue;->getSize()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/value/PrimitiveValueBlock;->setValueSize(I)V

    return-void
.end method

.method setNumberValue(I)V
    .locals 1

    if-gez p1, :cond_0

    int-to-short v0, p1

    if-ne v0, p1, :cond_0

    .line 60
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/value/PrimitiveValueBlock;->setNumberValue(S)V

    return-void

    .line 64
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/value/PrimitiveValueBlock;->getValueContainer()Lcom/reandroid/arsc/base/Block;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/value/NumberValue;

    .line 65
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/value/NumberValue;->setNumberValue(I)V

    .line 66
    invoke-virtual {v0}, Lcom/reandroid/dex/value/NumberValue;->getSize()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/value/PrimitiveValueBlock;->setValueSize(I)V

    return-void
.end method

.method setNumberValue(J)V
    .locals 3

    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-gez v0, :cond_0

    long-to-int v0, p1

    int-to-long v1, v0

    cmp-long v1, v1, p1

    if-nez v1, :cond_0

    .line 72
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/value/PrimitiveValueBlock;->setNumberValue(I)V

    return-void

    .line 76
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/value/PrimitiveValueBlock;->getValueContainer()Lcom/reandroid/arsc/base/Block;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/value/NumberValue;

    .line 77
    invoke-virtual {v0, p1, p2}, Lcom/reandroid/dex/value/NumberValue;->setNumberValue(J)V

    .line 78
    invoke-virtual {v0}, Lcom/reandroid/dex/value/NumberValue;->getSize()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/value/PrimitiveValueBlock;->setValueSize(I)V

    return-void
.end method

.method setNumberValue(S)V
    .locals 1

    if-gez p1, :cond_0

    int-to-byte v0, p1

    if-ne v0, p1, :cond_0

    .line 48
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/value/PrimitiveValueBlock;->setNumberValue(B)V

    return-void

    .line 52
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/value/PrimitiveValueBlock;->getValueContainer()Lcom/reandroid/arsc/base/Block;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/value/NumberValue;

    .line 53
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/value/NumberValue;->setNumberValue(S)V

    .line 54
    invoke-virtual {v0}, Lcom/reandroid/dex/value/NumberValue;->getSize()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/value/PrimitiveValueBlock;->setValueSize(I)V

    return-void
.end method

.method setUnsignedValue(J)V
    .locals 1

    .line 81
    invoke-virtual {p0}, Lcom/reandroid/dex/value/PrimitiveValueBlock;->getValueContainer()Lcom/reandroid/arsc/base/Block;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/value/NumberValue;

    .line 82
    invoke-virtual {v0, p1, p2}, Lcom/reandroid/dex/value/NumberValue;->setUnsignedNumber(J)V

    .line 83
    invoke-virtual {v0}, Lcom/reandroid/dex/value/NumberValue;->getSize()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/value/PrimitiveValueBlock;->setValueSize(I)V

    return-void
.end method

.method setValue(JI)V
    .locals 1

    .line 86
    invoke-virtual {p0}, Lcom/reandroid/dex/value/PrimitiveValueBlock;->getValueContainer()Lcom/reandroid/arsc/base/Block;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/value/NumberValue;

    .line 87
    invoke-virtual {v0, p1, p2, p3}, Lcom/reandroid/dex/value/NumberValue;->setNumber(JI)V

    .line 88
    invoke-virtual {v0}, Lcom/reandroid/dex/value/NumberValue;->getSize()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/value/PrimitiveValueBlock;->setValueSize(I)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 117
    invoke-static {p0}, Lcom/reandroid/dex/smali/SmaliWriter;->toStringSafe(Lcom/reandroid/dex/smali/SmaliFormat;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
