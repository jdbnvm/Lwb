.class public Lcom/reandroid/dex/data/EncodedArray;
.super Lcom/reandroid/dex/data/DataItem;
.source "EncodedArray.java"

# interfaces
.implements Lcom/reandroid/dex/key/KeyReference;
.implements Ljava/lang/Iterable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/data/DataItem;",
        "Lcom/reandroid/dex/key/KeyReference;",
        "Ljava/lang/Iterable<",
        "Lcom/reandroid/dex/value/DexValueBlock<",
        "*>;>;"
    }
.end annotation


# static fields
.field private static final CREATOR:Lcom/reandroid/arsc/base/Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/arsc/base/Creator<",
            "Lcom/reandroid/dex/value/DexValueBlock<",
            "*>;>;"
        }
    .end annotation
.end field


# instance fields
.field private final valueList:Lcom/reandroid/arsc/container/BlockList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/arsc/container/BlockList<",
            "Lcom/reandroid/dex/value/DexValueBlock<",
            "*>;>;"
        }
    .end annotation
.end field

.field private final valuesCountReference:Lcom/reandroid/dex/base/Ule128Item;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 269
    new-instance v0, Lcom/reandroid/dex/data/EncodedArray$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/reandroid/dex/data/EncodedArray$$ExternalSyntheticLambda0;-><init>()V

    sput-object v0, Lcom/reandroid/dex/data/EncodedArray;->CREATOR:Lcom/reandroid/arsc/base/Creator;

    return-void
.end method

.method public constructor <init>()V
    .locals 3

    const/4 v0, 0x2

    .line 46
    invoke-direct {p0, v0}, Lcom/reandroid/dex/data/DataItem;-><init>(I)V

    .line 47
    new-instance v0, Lcom/reandroid/dex/base/Ule128Item;

    invoke-direct {v0}, Lcom/reandroid/dex/base/Ule128Item;-><init>()V

    iput-object v0, p0, Lcom/reandroid/dex/data/EncodedArray;->valuesCountReference:Lcom/reandroid/dex/base/Ule128Item;

    .line 48
    new-instance v1, Lcom/reandroid/arsc/container/BlockList;

    invoke-direct {v1}, Lcom/reandroid/arsc/container/BlockList;-><init>()V

    iput-object v1, p0, Lcom/reandroid/dex/data/EncodedArray;->valueList:Lcom/reandroid/arsc/container/BlockList;

    .line 49
    sget-object v2, Lcom/reandroid/dex/data/EncodedArray;->CREATOR:Lcom/reandroid/arsc/base/Creator;

    invoke-virtual {v1, v2}, Lcom/reandroid/arsc/container/BlockList;->setCreator(Lcom/reandroid/arsc/base/Creator;)V

    const/4 v2, 0x0

    .line 50
    invoke-virtual {p0, v2, v0}, Lcom/reandroid/dex/data/EncodedArray;->addChildBlock(ILcom/reandroid/arsc/base/Block;)V

    const/4 v0, 0x1

    .line 51
    invoke-virtual {p0, v0, v1}, Lcom/reandroid/dex/data/EncodedArray;->addChildBlock(ILcom/reandroid/arsc/base/Block;)V

    return-void
.end method

.method private getValueList()Lcom/reandroid/arsc/container/BlockList;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/arsc/container/BlockList<",
            "Lcom/reandroid/dex/value/DexValueBlock<",
            "*>;>;"
        }
    .end annotation

    .line 178
    iget-object p0, p0, Lcom/reandroid/dex/data/EncodedArray;->valueList:Lcom/reandroid/arsc/container/BlockList;

    return-object p0
.end method

.method static synthetic lambda$static$0()Lcom/reandroid/dex/value/DexValueBlock;
    .locals 1

    .line 269
    sget-object v0, Lcom/reandroid/dex/value/NullValue;->PLACE_HOLDER:Lcom/reandroid/dex/value/NullValue;

    return-object v0
.end method


# virtual methods
.method public add(Lcom/reandroid/dex/key/Key;)V
    .locals 1

    .line 107
    invoke-static {p1}, Lcom/reandroid/dex/value/DexValueType;->forKey(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/value/DexValueType;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/value/DexValueType;->newInstance()Lcom/reandroid/dex/value/DexValueBlock;

    move-result-object v0

    .line 108
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/EncodedArray;->add(Lcom/reandroid/dex/value/DexValueBlock;)V

    .line 109
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/value/DexValueBlock;->setKey(Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method public add(Lcom/reandroid/dex/value/DexValueBlock;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/value/DexValueBlock<",
            "*>;)V"
        }
    .end annotation

    .line 112
    invoke-direct {p0}, Lcom/reandroid/dex/data/EncodedArray;->getValueList()Lcom/reandroid/arsc/container/BlockList;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/container/BlockList;->add(Lcom/reandroid/arsc/base/Block;)Z

    return-void
.end method

.method public clear()V
    .locals 0

    .line 128
    invoke-direct {p0}, Lcom/reandroid/dex/data/EncodedArray;->getValueList()Lcom/reandroid/arsc/container/BlockList;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->clearChildes()V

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

    .line 174
    invoke-direct {p0}, Lcom/reandroid/dex/data/EncodedArray;->getValueList()Lcom/reandroid/arsc/container/BlockList;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->clonedIterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public copyFrom(Lcom/reandroid/dex/data/DataItem;)V
    .locals 0

    .line 211
    check-cast p1, Lcom/reandroid/dex/data/EncodedArray;

    .line 212
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/EncodedArray;->merge(Lcom/reandroid/dex/data/EncodedArray;)V

    return-void
.end method

.method public ensureSize(I)V
    .locals 1

    .line 132
    invoke-virtual {p0}, Lcom/reandroid/dex/data/EncodedArray;->size()I

    move-result v0

    if-le p1, v0, :cond_0

    .line 133
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/EncodedArray;->setSize(I)V

    :cond_0
    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_4

    .line 238
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-ne v2, v3, :cond_4

    .line 241
    check-cast p1, Lcom/reandroid/dex/data/EncodedArray;

    .line 242
    invoke-virtual {p0}, Lcom/reandroid/dex/data/EncodedArray;->size()I

    move-result v2

    .line 243
    invoke-virtual {p1}, Lcom/reandroid/dex/data/EncodedArray;->size()I

    move-result v3

    if-eq v2, v3, :cond_1

    return v1

    :cond_1
    move v3, v1

    :goto_0
    if-ge v3, v2, :cond_3

    .line 247
    invoke-virtual {p0, v3}, Lcom/reandroid/dex/data/EncodedArray;->get(I)Lcom/reandroid/dex/value/DexValueBlock;

    move-result-object v4

    invoke-virtual {p1, v3}, Lcom/reandroid/dex/data/EncodedArray;->get(I)Lcom/reandroid/dex/value/DexValueBlock;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2

    return v1

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    return v0

    :cond_4
    return v1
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

    .line 79
    invoke-direct {p0}, Lcom/reandroid/dex/data/EncodedArray;->getValueList()Lcom/reandroid/arsc/container/BlockList;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/container/BlockList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/value/DexValueBlock;

    return-object p0
.end method

.method public getKey()Lcom/reandroid/dex/key/ArrayValueKey;
    .locals 4

    .line 56
    invoke-virtual {p0}, Lcom/reandroid/dex/data/EncodedArray;->size()I

    move-result v0

    .line 57
    new-array v1, v0, [Lcom/reandroid/dex/key/Key;

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    .line 59
    invoke-virtual {p0, v2}, Lcom/reandroid/dex/data/EncodedArray;->get(I)Lcom/reandroid/dex/value/DexValueBlock;

    move-result-object v3

    invoke-virtual {v3}, Lcom/reandroid/dex/value/DexValueBlock;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object v3

    aput-object v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 61
    :cond_0
    invoke-static {v1}, Lcom/reandroid/dex/key/ArrayValueKey;->of([Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ArrayValueKey;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/EncodedArray;->checkKey(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/Key;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/ArrayValueKey;

    return-object p0
.end method

.method public bridge synthetic getKey()Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 40
    invoke-virtual {p0}, Lcom/reandroid/dex/data/EncodedArray;->getKey()Lcom/reandroid/dex/key/ArrayValueKey;

    move-result-object p0

    return-object p0
.end method

.method public getOrCreate(Lcom/reandroid/dex/value/DexValueType;I)Lcom/reandroid/dex/value/DexValueBlock;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Lcom/reandroid/dex/value/DexValueBlock<",
            "*>;>(",
            "Lcom/reandroid/dex/value/DexValueType<",
            "TT1;>;I)TT1;"
        }
    .end annotation

    .line 93
    invoke-direct {p0}, Lcom/reandroid/dex/data/EncodedArray;->getValueList()Lcom/reandroid/arsc/container/BlockList;

    move-result-object p0

    add-int/lit8 v0, p2, 0x1

    .line 94
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/container/BlockList;->ensureSize(I)V

    .line 95
    invoke-virtual {p0, p2}, Lcom/reandroid/arsc/container/BlockList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/value/DexValueBlock;

    if-eqz v0, :cond_0

    .line 96
    sget-object v1, Lcom/reandroid/dex/value/NullValue;->PLACE_HOLDER:Lcom/reandroid/dex/value/NullValue;

    if-eq v0, v1, :cond_0

    invoke-virtual {v0}, Lcom/reandroid/dex/value/DexValueBlock;->getValueType()Lcom/reandroid/dex/value/DexValueType;

    move-result-object v1

    if-ne v1, p1, :cond_0

    return-object v0

    .line 97
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/dex/value/DexValueType;->newInstance()Lcom/reandroid/dex/value/DexValueBlock;

    move-result-object p1

    .line 98
    invoke-virtual {p0, p2, p1}, Lcom/reandroid/arsc/container/BlockList;->set(ILcom/reandroid/arsc/base/Block;)V

    return-object p1
.end method

.method public getOrCreate(Lcom/reandroid/dex/sections/SectionType;I)Lcom/reandroid/dex/value/SectionValue;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Lcom/reandroid/dex/id/IdItem;",
            ">(",
            "Lcom/reandroid/dex/sections/SectionType<",
            "TT1;>;I)",
            "Lcom/reandroid/dex/value/SectionValue<",
            "TT1;>;"
        }
    .end annotation

    .line 89
    invoke-static {p1}, Lcom/reandroid/dex/value/DexValueType;->get(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/value/DexValueType;

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/data/EncodedArray;->getOrCreate(Lcom/reandroid/dex/value/DexValueType;I)Lcom/reandroid/dex/value/DexValueBlock;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/value/SectionValue;

    return-object p0
.end method

.method public getSectionType()Lcom/reandroid/dex/sections/SectionType;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/sections/SectionType<",
            "Lcom/reandroid/dex/data/EncodedArray;",
            ">;"
        }
    .end annotation

    .line 75
    sget-object p0, Lcom/reandroid/dex/sections/SectionType;->ENCODED_ARRAY:Lcom/reandroid/dex/sections/SectionType;

    return-object p0
.end method

.method public getValueKey(I)Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 82
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/EncodedArray;->get(I)Lcom/reandroid/dex/value/DexValueBlock;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 84
    invoke-virtual {p0}, Lcom/reandroid/dex/value/DexValueBlock;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public hashCode()I
    .locals 4

    .line 227
    invoke-virtual {p0}, Lcom/reandroid/dex/data/EncodedArray;->size()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    mul-int/lit8 v1, v1, 0x1f

    .line 229
    invoke-virtual {p0, v2}, Lcom/reandroid/dex/data/EncodedArray;->get(I)Lcom/reandroid/dex/value/DexValueBlock;

    move-result-object v3

    invoke-virtual {v3}, Lcom/reandroid/dex/value/DexValueBlock;->hashCode()I

    move-result v3

    add-int/2addr v1, v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return v1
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

    .line 162
    invoke-direct {p0}, Lcom/reandroid/dex/data/EncodedArray;->getValueList()Lcom/reandroid/arsc/container/BlockList;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public iterator(II)Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/value/DexValueBlock<",
            "*>;>;"
        }
    .end annotation

    .line 171
    invoke-direct {p0}, Lcom/reandroid/dex/data/EncodedArray;->getValueList()Lcom/reandroid/arsc/container/BlockList;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/container/BlockList;->iterator(II)Ljava/util/Iterator;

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

    .line 165
    invoke-virtual {p0}, Lcom/reandroid/dex/data/EncodedArray;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/reandroid/utils/collection/InstanceIterator;->of(Ljava/util/Iterator;Ljava/lang/Class;)Ljava/util/Iterator;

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

    .line 168
    invoke-virtual {p0}, Lcom/reandroid/dex/data/EncodedArray;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0, p1, p2}, Lcom/reandroid/utils/collection/InstanceIterator;->of(Ljava/util/Iterator;Ljava/lang/Class;Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public merge(Lcom/reandroid/dex/data/EncodedArray;)V
    .locals 4

    .line 216
    invoke-virtual {p1}, Lcom/reandroid/dex/data/EncodedArray;->size()I

    move-result v0

    .line 217
    invoke-direct {p0}, Lcom/reandroid/dex/data/EncodedArray;->getValueList()Lcom/reandroid/arsc/container/BlockList;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/reandroid/arsc/container/BlockList;->ensureCapacity(I)V

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 219
    invoke-virtual {p1, v1}, Lcom/reandroid/dex/data/EncodedArray;->get(I)Lcom/reandroid/dex/value/DexValueBlock;

    move-result-object v2

    .line 220
    invoke-virtual {v2}, Lcom/reandroid/dex/value/DexValueBlock;->getValueType()Lcom/reandroid/dex/value/DexValueType;

    move-result-object v3

    invoke-virtual {p0, v3, v1}, Lcom/reandroid/dex/data/EncodedArray;->getOrCreate(Lcom/reandroid/dex/value/DexValueType;I)Lcom/reandroid/dex/value/DexValueBlock;

    move-result-object v3

    .line 221
    invoke-virtual {v3, v2}, Lcom/reandroid/dex/value/DexValueBlock;->merge(Lcom/reandroid/dex/value/DexValueBlock;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 183
    iget-object v0, p0, Lcom/reandroid/dex/data/EncodedArray;->valuesCountReference:Lcom/reandroid/dex/base/Ule128Item;

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/base/Ule128Item;->onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    .line 184
    invoke-direct {p0}, Lcom/reandroid/dex/data/EncodedArray;->getValueList()Lcom/reandroid/arsc/container/BlockList;

    move-result-object v0

    .line 185
    iget-object p0, p0, Lcom/reandroid/dex/data/EncodedArray;->valuesCountReference:Lcom/reandroid/dex/base/Ule128Item;

    invoke-virtual {p0}, Lcom/reandroid/dex/base/Ule128Item;->get()I

    move-result p0

    .line 186
    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/container/BlockList;->ensureCapacity(I)V

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p0, :cond_0

    .line 188
    invoke-static {p1}, Lcom/reandroid/dex/value/DexValueType;->create(Lcom/reandroid/arsc/io/BlockReader;)Lcom/reandroid/dex/value/DexValueBlock;

    move-result-object v2

    .line 189
    invoke-virtual {v0, v2}, Lcom/reandroid/arsc/container/BlockList;->add(Lcom/reandroid/arsc/base/Block;)Z

    .line 190
    invoke-virtual {v2, p1}, Lcom/reandroid/dex/value/DexValueBlock;->onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method protected onRefreshed()V
    .locals 1

    .line 196
    invoke-super {p0}, Lcom/reandroid/dex/data/DataItem;->onRefreshed()V

    .line 197
    iget-object v0, p0, Lcom/reandroid/dex/data/EncodedArray;->valuesCountReference:Lcom/reandroid/dex/base/Ule128Item;

    invoke-virtual {p0}, Lcom/reandroid/dex/data/EncodedArray;->size()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/base/Ule128Item;->set(I)V

    return-void
.end method

.method public remove(I)Z
    .locals 0

    .line 115
    invoke-direct {p0}, Lcom/reandroid/dex/data/EncodedArray;->getValueList()Lcom/reandroid/arsc/container/BlockList;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/container/BlockList;->remove(I)Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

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

    .line 118
    invoke-direct {p0}, Lcom/reandroid/dex/data/EncodedArray;->getValueList()Lcom/reandroid/arsc/container/BlockList;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/container/BlockList;->remove(Lcom/reandroid/arsc/base/Block;)Z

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

    .line 121
    invoke-direct {p0}, Lcom/reandroid/dex/data/EncodedArray;->getValueList()Lcom/reandroid/arsc/container/BlockList;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/container/BlockList;->removeIf(Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public set(ILcom/reandroid/dex/value/DexValueBlock;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Lcom/reandroid/dex/value/DexValueBlock<",
            "*>;)V"
        }
    .end annotation

    add-int/lit8 v0, p1, 0x1

    .line 124
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/EncodedArray;->ensureSize(I)V

    .line 125
    invoke-direct {p0}, Lcom/reandroid/dex/data/EncodedArray;->getValueList()Lcom/reandroid/arsc/container/BlockList;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/container/BlockList;->set(ILcom/reandroid/arsc/base/Block;)V

    return-void
.end method

.method public setKey(Lcom/reandroid/dex/key/Key;)V
    .locals 3

    .line 65
    check-cast p1, Lcom/reandroid/dex/key/ArrayKey;

    .line 66
    invoke-virtual {p0}, Lcom/reandroid/dex/data/EncodedArray;->clear()V

    .line 67
    invoke-virtual {p1}, Lcom/reandroid/dex/key/ArrayKey;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 69
    invoke-virtual {p1, v1}, Lcom/reandroid/dex/key/ArrayKey;->get(I)Lcom/reandroid/dex/key/Key;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/reandroid/dex/data/EncodedArray;->add(Lcom/reandroid/dex/key/Key;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public setSize(I)V
    .locals 3

    if-ltz p1, :cond_3

    .line 140
    iget-object v0, p0, Lcom/reandroid/dex/data/EncodedArray;->valuesCountReference:Lcom/reandroid/dex/base/Ule128Item;

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/base/Ule128Item;->set(I)V

    .line 141
    invoke-direct {p0}, Lcom/reandroid/dex/data/EncodedArray;->getValueList()Lcom/reandroid/arsc/container/BlockList;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 143
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/container/BlockList;->setSize(I)V

    return-void

    .line 146
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->size()I

    move-result v1

    if-gt p1, v1, :cond_1

    if-ge p1, v1, :cond_2

    .line 149
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/container/BlockList;->setSize(I)V

    return-void

    .line 153
    :cond_1
    sget-object v2, Lcom/reandroid/dex/value/NullValue;->PLACE_HOLDER:Lcom/reandroid/dex/value/NullValue;

    sub-int/2addr p1, v1

    .line 155
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/container/BlockList;->ensureCapacity(I)V

    :goto_0
    if-ge v0, p1, :cond_2

    .line 157
    invoke-virtual {p0, v2}, Lcom/reandroid/arsc/container/BlockList;->add(Lcom/reandroid/arsc/base/Block;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    return-void

    .line 138
    :cond_3
    new-instance p0, Ljava/lang/IndexOutOfBoundsException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid size: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public size()I
    .locals 0

    .line 103
    invoke-direct {p0}, Lcom/reandroid/dex/data/EncodedArray;->getValueList()Lcom/reandroid/arsc/container/BlockList;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->getCount()I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 255
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 257
    invoke-virtual {p0}, Lcom/reandroid/dex/data/EncodedArray;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v1, 0x0

    .line 259
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    if-eqz v1, :cond_0

    .line 261
    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 263
    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    const/16 p0, 0x5d

    .line 266
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 267
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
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

    .line 201
    new-instance v0, Lcom/reandroid/dex/data/EncodedArray$1;

    invoke-virtual {p0}, Lcom/reandroid/dex/data/EncodedArray;->iterator()Ljava/util/Iterator;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/reandroid/dex/data/EncodedArray$1;-><init>(Lcom/reandroid/dex/data/EncodedArray;Ljava/util/Iterator;)V

    return-object v0
.end method
