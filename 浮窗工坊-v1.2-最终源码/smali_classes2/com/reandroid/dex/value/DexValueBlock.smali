.class public Lcom/reandroid/dex/value/DexValueBlock;
.super Lcom/reandroid/arsc/container/FixedBlockContainer;
.source "DexValueBlock.java"

# interfaces
.implements Lcom/reandroid/dex/key/KeyReference;
.implements Lcom/reandroid/dex/smali/SmaliFormat;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lcom/reandroid/arsc/base/Block;",
        ">",
        "Lcom/reandroid/arsc/container/FixedBlockContainer;",
        "Lcom/reandroid/dex/key/KeyReference;",
        "Lcom/reandroid/dex/smali/SmaliFormat;"
    }
.end annotation


# instance fields
.field private final valueContainer:Lcom/reandroid/arsc/base/Block;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field

.field private final valueTypeItem:Lcom/reandroid/arsc/item/ByteItem;


# direct methods
.method constructor <init>(Lcom/reandroid/arsc/base/Block;Lcom/reandroid/dex/value/DexValueType;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;",
            "Lcom/reandroid/dex/value/DexValueType<",
            "*>;)V"
        }
    .end annotation

    const/4 v0, 0x2

    .line 41
    invoke-direct {p0, v0}, Lcom/reandroid/arsc/container/FixedBlockContainer;-><init>(I)V

    .line 42
    new-instance v0, Lcom/reandroid/arsc/item/ByteItem;

    invoke-direct {v0}, Lcom/reandroid/arsc/item/ByteItem;-><init>()V

    iput-object v0, p0, Lcom/reandroid/dex/value/DexValueBlock;->valueTypeItem:Lcom/reandroid/arsc/item/ByteItem;

    .line 43
    iput-object p1, p0, Lcom/reandroid/dex/value/DexValueBlock;->valueContainer:Lcom/reandroid/arsc/base/Block;

    const/4 v1, 0x0

    .line 44
    invoke-virtual {p0, v1, v0}, Lcom/reandroid/dex/value/DexValueBlock;->addChild(ILcom/reandroid/arsc/base/Block;)V

    const/4 v2, 0x1

    .line 45
    invoke-virtual {p0, v2, p1}, Lcom/reandroid/dex/value/DexValueBlock;->addChild(ILcom/reandroid/arsc/base/Block;)V

    .line 46
    invoke-virtual {p2, v1}, Lcom/reandroid/dex/value/DexValueType;->getFlag(I)I

    move-result p0

    int-to-byte p0, p0

    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/item/ByteItem;->set(B)V

    return-void
.end method

.method constructor <init>(Lcom/reandroid/dex/value/DexValueType;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/value/DexValueType<",
            "*>;)V"
        }
    .end annotation

    const/4 v0, 0x0

    .line 49
    invoke-direct {p0, v0, p1}, Lcom/reandroid/dex/value/DexValueBlock;-><init>(Lcom/reandroid/arsc/base/Block;Lcom/reandroid/dex/value/DexValueType;)V

    return-void
.end method

.method private getValueTypeReal()Lcom/reandroid/dex/value/DexValueType;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/value/DexValueType<",
            "*>;"
        }
    .end annotation

    .line 62
    iget-object p0, p0, Lcom/reandroid/dex/value/DexValueBlock;->valueTypeItem:Lcom/reandroid/arsc/item/ByteItem;

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ByteItem;->get()I

    move-result p0

    invoke-static {p0}, Lcom/reandroid/dex/value/DexValueType;->fromFlag(I)Lcom/reandroid/dex/value/DexValueType;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public append(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 93
    invoke-virtual {p0}, Lcom/reandroid/dex/value/DexValueBlock;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/reandroid/dex/key/Key;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 2

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    if-eqz p1, :cond_1

    .line 115
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    if-ne v0, v1, :cond_1

    .line 118
    check-cast p1, Lcom/reandroid/dex/value/DexValueBlock;

    .line 119
    invoke-virtual {p0}, Lcom/reandroid/dex/value/DexValueBlock;->getValueContainer()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/value/DexValueBlock;->getValueContainer()Lcom/reandroid/arsc/base/Block;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public fromSmali(Lcom/reandroid/dex/smali/model/SmaliValue;)V
    .locals 2

    .line 89
    new-instance p1, Ljava/lang/RuntimeException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Method not implemented: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public getDataTypeKey()Lcom/reandroid/dex/key/TypeKey;
    .locals 0

    .line 100
    sget-object p0, Lcom/reandroid/dex/key/TypeKey;->OBJECT:Lcom/reandroid/dex/key/TypeKey;

    return-object p0
.end method

.method public getKey()Lcom/reandroid/dex/key/Key;
    .locals 3

    .line 74
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Method not implemented: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method getValueContainer()Lcom/reandroid/arsc/base/Block;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 53
    iget-object p0, p0, Lcom/reandroid/dex/value/DexValueBlock;->valueContainer:Lcom/reandroid/arsc/base/Block;

    return-object p0
.end method

.method getValueSize()I
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/reandroid/dex/value/DexValueBlock;->valueTypeItem:Lcom/reandroid/arsc/item/ByteItem;

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ByteItem;->get()I

    move-result p0

    invoke-static {p0}, Lcom/reandroid/dex/value/DexValueType;->decodeSize(I)I

    move-result p0

    return p0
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

    .line 59
    invoke-direct {p0}, Lcom/reandroid/dex/value/DexValueBlock;->getValueTypeReal()Lcom/reandroid/dex/value/DexValueType;

    move-result-object p0

    return-object p0
.end method

.method getValueTypeItem()Lcom/reandroid/arsc/item/ByteItem;
    .locals 0

    .line 56
    iget-object p0, p0, Lcom/reandroid/dex/value/DexValueBlock;->valueTypeItem:Lcom/reandroid/arsc/item/ByteItem;

    return-object p0
.end method

.method public hashCode()I
    .locals 2

    .line 106
    invoke-virtual {p0}, Lcom/reandroid/dex/value/DexValueBlock;->getValueType()Lcom/reandroid/dex/value/DexValueType;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/value/DexValueType;->getType()I

    move-result v0

    const/16 v1, 0x1f

    add-int/2addr v0, v1

    mul-int/2addr v0, v1

    .line 107
    invoke-virtual {p0}, Lcom/reandroid/dex/value/DexValueBlock;->getValueContainer()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public is(Lcom/reandroid/dex/value/DexValueType;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/value/DexValueType<",
            "*>;)Z"
        }
    .end annotation

    .line 97
    invoke-virtual {p0}, Lcom/reandroid/dex/value/DexValueBlock;->getValueType()Lcom/reandroid/dex/value/DexValueType;

    move-result-object p0

    if-ne p1, p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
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

    .line 86
    iget-object p0, p0, Lcom/reandroid/dex/value/DexValueBlock;->valueTypeItem:Lcom/reandroid/arsc/item/ByteItem;

    iget-object p1, p1, Lcom/reandroid/dex/value/DexValueBlock;->valueTypeItem:Lcom/reandroid/arsc/item/ByteItem;

    invoke-virtual {p1}, Lcom/reandroid/arsc/item/ByteItem;->getByte()B

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/ByteItem;->set(B)V

    return-void
.end method

.method public replaceKeys(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)V
    .locals 0

    return-void
.end method

.method public setKey(Lcom/reandroid/dex/key/Key;)V
    .locals 2

    .line 78
    new-instance p1, Ljava/lang/RuntimeException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Method not implemented: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method setValueSize(I)V
    .locals 1

    .line 68
    invoke-virtual {p0}, Lcom/reandroid/dex/value/DexValueBlock;->getValueType()Lcom/reandroid/dex/value/DexValueType;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/value/DexValueType;->getFlag(I)I

    move-result p1

    .line 69
    iget-object p0, p0, Lcom/reandroid/dex/value/DexValueBlock;->valueTypeItem:Lcom/reandroid/arsc/item/ByteItem;

    int-to-byte p1, p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/ByteItem;->set(B)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 125
    invoke-virtual {p0}, Lcom/reandroid/dex/value/DexValueBlock;->getValueContainer()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public usedIds()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/id/IdItem;",
            ">;"
        }
    .end annotation

    .line 83
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0
.end method
