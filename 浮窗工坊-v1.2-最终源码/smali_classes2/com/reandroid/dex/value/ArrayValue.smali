.class public Lcom/reandroid/dex/value/ArrayValue;
.super Lcom/reandroid/dex/value/DexValueBlock;
.source "ArrayValue.java"

# interfaces
.implements Ljava/lang/Iterable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/value/DexValueBlock<",
        "Lcom/reandroid/dex/data/EncodedArray;",
        ">;",
        "Ljava/lang/Iterable<",
        "Lcom/reandroid/dex/value/DexValueBlock<",
        "*>;>;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 36
    new-instance v0, Lcom/reandroid/dex/data/EncodedArray;

    invoke-direct {v0}, Lcom/reandroid/dex/data/EncodedArray;-><init>()V

    sget-object v1, Lcom/reandroid/dex/value/DexValueType;->ARRAY:Lcom/reandroid/dex/value/DexValueType;

    invoke-direct {p0, v0, v1}, Lcom/reandroid/dex/value/DexValueBlock;-><init>(Lcom/reandroid/arsc/base/Block;Lcom/reandroid/dex/value/DexValueType;)V

    return-void
.end method


# virtual methods
.method public add(Lcom/reandroid/dex/value/DexValueBlock;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/value/DexValueBlock<",
            "*>;)V"
        }
    .end annotation

    .line 53
    invoke-virtual {p0}, Lcom/reandroid/dex/value/ArrayValue;->getValueContainer()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/data/EncodedArray;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/EncodedArray;->add(Lcom/reandroid/dex/value/DexValueBlock;)V

    return-void
.end method

.method public append(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x7b

    .line 144
    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(C)Lcom/reandroid/dex/smali/SmaliWriter;

    .line 145
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->indentPlus()V

    .line 146
    invoke-virtual {p0}, Lcom/reandroid/dex/value/ArrayValue;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    if-eqz v1, :cond_0

    const/16 v2, 0x2c

    .line 149
    invoke-virtual {p1, v2}, Lcom/reandroid/dex/smali/SmaliWriter;->append(C)Lcom/reandroid/dex/smali/SmaliWriter;

    .line 151
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->newLine()V

    .line 152
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/value/ArrayValue;->get(I)Lcom/reandroid/dex/value/DexValueBlock;

    move-result-object v2

    invoke-virtual {v2, p1}, Lcom/reandroid/dex/value/DexValueBlock;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 154
    :cond_1
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->indentMinus()V

    if-lez v0, :cond_2

    .line 156
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->newLine()V

    :cond_2
    const/16 p0, 0x7d

    .line 158
    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(C)Lcom/reandroid/dex/smali/SmaliWriter;

    return-void
.end method

.method public clear()V
    .locals 0

    .line 70
    invoke-virtual {p0}, Lcom/reandroid/dex/value/ArrayValue;->getValueContainer()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/data/EncodedArray;

    invoke-virtual {p0}, Lcom/reandroid/dex/data/EncodedArray;->clear()V

    return-void
.end method

.method public clonedIterator()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/value/DexValueBlock<",
            "*>;>;"
        }
    .end annotation

    .line 83
    invoke-virtual {p0}, Lcom/reandroid/dex/value/ArrayValue;->getValueContainer()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/data/EncodedArray;

    invoke-virtual {p0}, Lcom/reandroid/dex/data/EncodedArray;->clonedIterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public createNext(Lcom/reandroid/dex/value/DexValueType;)Lcom/reandroid/dex/value/DexValueBlock;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Lcom/reandroid/dex/value/DexValueBlock<",
            "*>;>(",
            "Lcom/reandroid/dex/value/DexValueType<",
            "TT1;>;)TT1;"
        }
    .end annotation

    .line 65
    invoke-virtual {p1}, Lcom/reandroid/dex/value/DexValueType;->newInstance()Lcom/reandroid/dex/value/DexValueBlock;

    move-result-object p1

    .line 66
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/value/ArrayValue;->add(Lcom/reandroid/dex/value/DexValueBlock;)V

    return-object p1
.end method

.method public fromSmali(Lcom/reandroid/dex/smali/model/SmaliValue;)V
    .locals 2

    .line 125
    check-cast p1, Lcom/reandroid/dex/smali/model/SmaliValueArray;

    .line 126
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliValueArray;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/smali/model/SmaliValue;

    .line 127
    invoke-virtual {v0}, Lcom/reandroid/dex/smali/model/SmaliValue;->getValueType()Lcom/reandroid/dex/value/DexValueType;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/value/ArrayValue;->createNext(Lcom/reandroid/dex/value/DexValueType;)Lcom/reandroid/dex/value/DexValueBlock;

    move-result-object v1

    .line 128
    invoke-virtual {v1, v0}, Lcom/reandroid/dex/value/DexValueBlock;->fromSmali(Lcom/reandroid/dex/smali/model/SmaliValue;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public get(I)Lcom/reandroid/dex/value/DexValueBlock;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Lcom/reandroid/dex/value/DexValueBlock<",
            "*>;"
        }
    .end annotation

    .line 47
    invoke-virtual {p0}, Lcom/reandroid/dex/value/ArrayValue;->getValueContainer()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/data/EncodedArray;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/EncodedArray;->get(I)Lcom/reandroid/dex/value/DexValueBlock;

    move-result-object p0

    return-object p0
.end method

.method public getDataTypeKey()Lcom/reandroid/dex/key/TypeKey;
    .locals 2

    const/4 v0, 0x0

    .line 134
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/value/ArrayValue;->get(I)Lcom/reandroid/dex/value/DexValueBlock;

    move-result-object p0

    const/4 v0, 0x1

    if-eqz p0, :cond_0

    .line 136
    invoke-virtual {p0}, Lcom/reandroid/dex/value/DexValueBlock;->getDataTypeKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    .line 137
    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->getArrayDimension()I

    move-result v1

    add-int/2addr v1, v0

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/key/TypeKey;->setArrayDimension(I)Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0

    .line 139
    :cond_0
    sget-object p0, Lcom/reandroid/dex/key/TypeKey;->OBJECT:Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/key/TypeKey;->setArrayDimension(I)Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0
.end method

.method public getKey()Lcom/reandroid/dex/key/ArrayValueKey;
    .locals 0

    .line 108
    invoke-virtual {p0}, Lcom/reandroid/dex/value/ArrayValue;->getValueContainer()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/data/EncodedArray;

    invoke-virtual {p0}, Lcom/reandroid/dex/data/EncodedArray;->getKey()Lcom/reandroid/dex/key/ArrayValueKey;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getKey()Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 32
    invoke-virtual {p0}, Lcom/reandroid/dex/value/ArrayValue;->getKey()Lcom/reandroid/dex/key/ArrayValueKey;

    move-result-object p0

    return-object p0
.end method

.method public getKey(I)Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 40
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/value/ArrayValue;->get(I)Lcom/reandroid/dex/value/DexValueBlock;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 42
    invoke-virtual {p0}, Lcom/reandroid/dex/value/DexValueBlock;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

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

    .line 87
    sget-object p0, Lcom/reandroid/dex/value/DexValueType;->ARRAY:Lcom/reandroid/dex/value/DexValueType;

    return-object p0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/value/DexValueBlock<",
            "*>;>;"
        }
    .end annotation

    .line 74
    invoke-virtual {p0}, Lcom/reandroid/dex/value/ArrayValue;->getValueContainer()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/data/EncodedArray;

    invoke-virtual {p0}, Lcom/reandroid/dex/data/EncodedArray;->iterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public iterator(Ljava/lang/Class;)Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Lcom/reandroid/dex/value/DexValueBlock<",
            "*>;>(",
            "Ljava/lang/Class<",
            "TT1;>;)",
            "Ljava/util/Iterator<",
            "TT1;>;"
        }
    .end annotation

    .line 77
    invoke-virtual {p0}, Lcom/reandroid/dex/value/ArrayValue;->getValueContainer()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/data/EncodedArray;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/EncodedArray;->iterator(Ljava/lang/Class;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public iterator(Ljava/lang/Class;Ljava/util/function/Predicate;)Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Lcom/reandroid/dex/value/DexValueBlock<",
            "*>;>(",
            "Ljava/lang/Class<",
            "TT1;>;",
            "Ljava/util/function/Predicate<",
            "-TT1;>;)",
            "Ljava/util/Iterator<",
            "TT1;>;"
        }
    .end annotation

    .line 80
    invoke-virtual {p0}, Lcom/reandroid/dex/value/ArrayValue;->getValueContainer()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/data/EncodedArray;

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/data/EncodedArray;->iterator(Ljava/lang/Class;Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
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

    .line 118
    invoke-super {p0, p1}, Lcom/reandroid/dex/value/DexValueBlock;->merge(Lcom/reandroid/dex/value/DexValueBlock;)V

    .line 119
    check-cast p1, Lcom/reandroid/dex/value/ArrayValue;

    .line 120
    invoke-virtual {p0}, Lcom/reandroid/dex/value/ArrayValue;->getValueContainer()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/data/EncodedArray;

    invoke-virtual {p1}, Lcom/reandroid/dex/value/ArrayValue;->getValueContainer()Lcom/reandroid/arsc/base/Block;

    move-result-object p1

    check-cast p1, Lcom/reandroid/dex/data/EncodedArray;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/EncodedArray;->merge(Lcom/reandroid/dex/data/EncodedArray;)V

    return-void
.end method

.method public remove(I)Z
    .locals 0

    .line 56
    invoke-virtual {p0}, Lcom/reandroid/dex/value/ArrayValue;->getValueContainer()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/data/EncodedArray;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/EncodedArray;->remove(I)Z

    move-result p0

    return p0
.end method

.method public remove(Lcom/reandroid/dex/value/DexValueBlock;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/value/DexValueBlock<",
            "*>;)Z"
        }
    .end annotation

    .line 59
    invoke-virtual {p0}, Lcom/reandroid/dex/value/ArrayValue;->getValueContainer()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/data/EncodedArray;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/EncodedArray;->remove(Lcom/reandroid/dex/value/DexValueBlock;)Z

    move-result p0

    return p0
.end method

.method public removeIf(Ljava/util/function/Predicate;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "-",
            "Lcom/reandroid/dex/value/DexValueBlock<",
            "*>;>;)Z"
        }
    .end annotation

    .line 62
    invoke-virtual {p0}, Lcom/reandroid/dex/value/ArrayValue;->getValueContainer()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/data/EncodedArray;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/EncodedArray;->removeIf(Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public replaceKeys(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)V
    .locals 1

    .line 101
    invoke-virtual {p0}, Lcom/reandroid/dex/value/ArrayValue;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/value/DexValueBlock;

    .line 102
    invoke-virtual {v0, p1, p2}, Lcom/reandroid/dex/value/DexValueBlock;->replaceKeys(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public setKey(Lcom/reandroid/dex/key/Key;)V
    .locals 0

    .line 113
    invoke-virtual {p0}, Lcom/reandroid/dex/value/ArrayValue;->getValueContainer()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/data/EncodedArray;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/EncodedArray;->setKey(Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method public size()I
    .locals 0

    .line 50
    invoke-virtual {p0}, Lcom/reandroid/dex/value/ArrayValue;->getValueContainer()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/data/EncodedArray;

    invoke-virtual {p0}, Lcom/reandroid/dex/data/EncodedArray;->size()I

    move-result p0

    return p0
.end method

.method public usedIds()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/id/IdItem;",
            ">;"
        }
    .end annotation

    .line 92
    new-instance v0, Lcom/reandroid/dex/value/ArrayValue$1;

    invoke-virtual {p0}, Lcom/reandroid/dex/value/ArrayValue;->iterator()Ljava/util/Iterator;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/reandroid/dex/value/ArrayValue$1;-><init>(Lcom/reandroid/dex/value/ArrayValue;Ljava/util/Iterator;)V

    return-object v0
.end method
