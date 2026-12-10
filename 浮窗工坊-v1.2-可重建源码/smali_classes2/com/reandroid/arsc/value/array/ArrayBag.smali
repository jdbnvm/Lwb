.class public Lcom/reandroid/arsc/value/array/ArrayBag;
.super Ljava/util/AbstractList;
.source "ArrayBag.java"

# interfaces
.implements Lcom/reandroid/arsc/value/bag/Bag;
.implements Ljava/util/RandomAccess;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/AbstractList<",
        "Lcom/reandroid/arsc/value/array/ArrayBagItem;",
        ">;",
        "Lcom/reandroid/arsc/value/bag/Bag;",
        "Ljava/util/RandomAccess;"
    }
.end annotation


# instance fields
.field private final entry:Lcom/reandroid/arsc/value/Entry;


# direct methods
.method private constructor <init>(Lcom/reandroid/arsc/value/Entry;)V
    .locals 0

    .line 31
    invoke-direct {p0}, Ljava/util/AbstractList;-><init>()V

    .line 32
    iput-object p1, p0, Lcom/reandroid/arsc/value/array/ArrayBag;->entry:Lcom/reandroid/arsc/value/Entry;

    return-void
.end method

.method public static create(Lcom/reandroid/arsc/value/Entry;)Lcom/reandroid/arsc/value/array/ArrayBag;
    .locals 1

    if-eqz p0, :cond_0

    .line 173
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->isComplex()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 176
    new-instance v0, Lcom/reandroid/arsc/value/array/ArrayBag;

    invoke-direct {v0, p0}, Lcom/reandroid/arsc/value/array/ArrayBag;-><init>(Lcom/reandroid/arsc/value/Entry;)V

    return-object v0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private getMapArray()Lcom/reandroid/arsc/array/ResValueMapArray;
    .locals 0

    .line 40
    invoke-direct {p0}, Lcom/reandroid/arsc/value/array/ArrayBag;->getTableEntry()Lcom/reandroid/arsc/value/ResTableMapEntry;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResTableMapEntry;->getValue()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/array/ResValueMapArray;

    return-object p0
.end method

.method private getTableEntry()Lcom/reandroid/arsc/value/ResTableMapEntry;
    .locals 0

    .line 36
    iget-object p0, p0, Lcom/reandroid/arsc/value/array/ArrayBag;->entry:Lcom/reandroid/arsc/value/Entry;

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->getTableEntry()Lcom/reandroid/arsc/value/TableEntry;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/value/ResTableMapEntry;

    return-object p0
.end method

.method public static isArray(Lcom/reandroid/arsc/value/Entry;)Z
    .locals 7

    .line 142
    invoke-static {p0}, Lcom/reandroid/arsc/value/array/ArrayBag;->create(Lcom/reandroid/arsc/value/Entry;)Lcom/reandroid/arsc/value/array/ArrayBag;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 146
    :cond_0
    invoke-direct {p0}, Lcom/reandroid/arsc/value/array/ArrayBag;->getTableEntry()Lcom/reandroid/arsc/value/ResTableMapEntry;

    move-result-object p0

    .line 147
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResTableMapEntry;->getParentId()I

    move-result v1

    if-eqz v1, :cond_1

    return v0

    .line 150
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResTableMapEntry;->iterator()Ljava/util/Iterator;

    move-result-object p0

    .line 151
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_2

    return v0

    :cond_2
    move v1, v0

    .line 156
    :cond_3
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_5

    .line 157
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/arsc/value/ResValueMap;

    .line 158
    invoke-virtual {v2}, Lcom/reandroid/arsc/value/ResValueMap;->getNameId()I

    move-result v2

    shr-int/lit8 v4, v2, 0x10

    const v5, 0xffff

    and-int/2addr v4, v5

    const/16 v6, 0x100

    if-eq v4, v6, :cond_4

    return v0

    :cond_4
    and-int/2addr v2, v5

    add-int/2addr v1, v3

    if-eq v2, v1, :cond_3

    return v0

    :cond_5
    return v3
.end method

.method private setIndex(Lcom/reandroid/arsc/value/ResValueMap;I)V
    .locals 0

    const p0, 0x1000001

    add-int/2addr p2, p0

    .line 83
    invoke-virtual {p1, p2}, Lcom/reandroid/arsc/value/ResValueMap;->setNameId(I)V

    return-void
.end method

.method private updateStructure(I)V
    .locals 2

    .line 44
    invoke-direct {p0}, Lcom/reandroid/arsc/value/array/ArrayBag;->getTableEntry()Lcom/reandroid/arsc/value/ResTableMapEntry;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/array/ArrayBag;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/value/ResTableMapEntry;->setValuesCount(I)V

    .line 45
    iget v0, p0, Lcom/reandroid/arsc/value/array/ArrayBag;->modCount:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/reandroid/arsc/value/array/ArrayBag;->modCount:I

    if-lt p1, v1, :cond_0

    .line 50
    invoke-direct {p0}, Lcom/reandroid/arsc/value/array/ArrayBag;->getMapArray()Lcom/reandroid/arsc/array/ResValueMapArray;

    move-result-object v0

    .line 51
    :goto_0
    invoke-virtual {v0}, Lcom/reandroid/arsc/array/ResValueMapArray;->size()I

    move-result v1

    if-ge p1, v1, :cond_0

    .line 52
    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/array/ResValueMapArray;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/value/ResValueMap;

    invoke-direct {p0, v1, p1}, Lcom/reandroid/arsc/value/array/ArrayBag;->setIndex(Lcom/reandroid/arsc/value/ResValueMap;I)V

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method public add(ILcom/reandroid/arsc/value/array/ArrayBagItem;)V
    .locals 2

    if-ltz p1, :cond_1

    .line 88
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/array/ArrayBag;->size()I

    move-result v0

    if-gt p1, v0, :cond_1

    if-eqz p2, :cond_0

    .line 95
    new-instance v0, Lcom/reandroid/arsc/value/ResValueMap;

    invoke-direct {v0}, Lcom/reandroid/arsc/value/ResValueMap;-><init>()V

    .line 96
    invoke-direct {p0, v0, p1}, Lcom/reandroid/arsc/value/array/ArrayBag;->setIndex(Lcom/reandroid/arsc/value/ResValueMap;I)V

    .line 97
    invoke-direct {p0}, Lcom/reandroid/arsc/value/array/ArrayBag;->getMapArray()Lcom/reandroid/arsc/array/ResValueMapArray;

    move-result-object v1

    invoke-virtual {v1, p1, v0}, Lcom/reandroid/arsc/array/ResValueMapArray;->add(ILcom/reandroid/arsc/base/Block;)V

    .line 98
    invoke-virtual {p2, v0}, Lcom/reandroid/arsc/value/array/ArrayBagItem;->copyTo(Lcom/reandroid/arsc/value/ResValueMap;)V

    .line 99
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/value/array/ArrayBag;->updateStructure(I)V

    return-void

    .line 92
    :cond_0
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "value is null"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 89
    :cond_1
    new-instance p0, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {p0}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw p0
.end method

.method public bridge synthetic add(ILjava/lang/Object;)V
    .locals 0

    .line 28
    check-cast p2, Lcom/reandroid/arsc/value/array/ArrayBagItem;

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/value/array/ArrayBag;->add(ILcom/reandroid/arsc/value/array/ArrayBagItem;)V

    return-void
.end method

.method public clear()V
    .locals 1

    .line 113
    invoke-direct {p0}, Lcom/reandroid/arsc/value/array/ArrayBag;->getMapArray()Lcom/reandroid/arsc/array/ResValueMapArray;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/array/ResValueMapArray;->clear()V

    const/4 v0, -0x1

    .line 114
    invoke-direct {p0, v0}, Lcom/reandroid/arsc/value/array/ArrayBag;->updateStructure(I)V

    return-void
.end method

.method public get(I)Lcom/reandroid/arsc/value/array/ArrayBagItem;
    .locals 0

    .line 72
    invoke-direct {p0}, Lcom/reandroid/arsc/value/array/ArrayBag;->getMapArray()Lcom/reandroid/arsc/array/ResValueMapArray;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/array/ResValueMapArray;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/value/ResValueMap;

    invoke-static {p0}, Lcom/reandroid/arsc/value/array/ArrayBagItem;->create(Lcom/reandroid/arsc/value/ResValueMap;)Lcom/reandroid/arsc/value/array/ArrayBagItem;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic get(I)Ljava/lang/Object;
    .locals 0

    .line 28
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/array/ArrayBag;->get(I)Lcom/reandroid/arsc/value/array/ArrayBagItem;

    move-result-object p0

    return-object p0
.end method

.method public getBagItems()[Lcom/reandroid/arsc/value/array/ArrayBagItem;
    .locals 1

    const/4 v0, 0x0

    .line 62
    new-array v0, v0, [Lcom/reandroid/arsc/value/array/ArrayBagItem;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/array/ArrayBag;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Lcom/reandroid/arsc/value/array/ArrayBagItem;

    return-object p0
.end method

.method public getEntry()Lcom/reandroid/arsc/value/Entry;
    .locals 0

    .line 58
    iget-object p0, p0, Lcom/reandroid/arsc/value/array/ArrayBag;->entry:Lcom/reandroid/arsc/value/Entry;

    return-object p0
.end method

.method public remove(I)Lcom/reandroid/arsc/value/array/ArrayBagItem;
    .locals 2

    .line 104
    invoke-direct {p0}, Lcom/reandroid/arsc/value/array/ArrayBag;->getMapArray()Lcom/reandroid/arsc/array/ResValueMapArray;

    move-result-object v0

    .line 105
    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/array/ResValueMapArray;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/value/ResValueMap;

    .line 106
    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/array/ResValueMapArray;->remove(Lcom/reandroid/arsc/base/Block;)Z

    .line 107
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/value/array/ArrayBag;->updateStructure(I)V

    .line 108
    invoke-static {v1}, Lcom/reandroid/arsc/value/array/ArrayBagItem;->copyOf(Lcom/reandroid/arsc/value/ResValueMap;)Lcom/reandroid/arsc/value/array/ArrayBagItem;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic remove(I)Ljava/lang/Object;
    .locals 0

    .line 28
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/array/ArrayBag;->remove(I)Lcom/reandroid/arsc/value/array/ArrayBagItem;

    move-result-object p0

    return-object p0
.end method

.method public set(ILcom/reandroid/arsc/value/array/ArrayBagItem;)Lcom/reandroid/arsc/value/array/ArrayBagItem;
    .locals 0

    .line 77
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/array/ArrayBag;->get(I)Lcom/reandroid/arsc/value/array/ArrayBagItem;

    move-result-object p0

    .line 78
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/array/ArrayBagItem;->getBagItem()Lcom/reandroid/arsc/value/ResValueMap;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/reandroid/arsc/value/array/ArrayBagItem;->copyTo(Lcom/reandroid/arsc/value/ResValueMap;)V

    return-object p0
.end method

.method public bridge synthetic set(ILjava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 28
    check-cast p2, Lcom/reandroid/arsc/value/array/ArrayBagItem;

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/value/array/ArrayBag;->set(ILcom/reandroid/arsc/value/array/ArrayBagItem;)Lcom/reandroid/arsc/value/array/ArrayBagItem;

    move-result-object p0

    return-object p0
.end method

.method public size()I
    .locals 0

    .line 67
    invoke-direct {p0}, Lcom/reandroid/arsc/value/array/ArrayBag;->getMapArray()Lcom/reandroid/arsc/array/ResValueMapArray;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/array/ResValueMapArray;->size()I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 6

    .line 119
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "<"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 121
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/array/ArrayBag;->getTypeName()Ljava/lang/String;

    move-result-object v1

    .line 122
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 123
    const-string v2, " name=\""

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 124
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/array/ArrayBag;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 125
    const-string v2, "\">"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 126
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/array/ArrayBag;->getBagItems()[Lcom/reandroid/arsc/value/array/ArrayBagItem;

    move-result-object p0

    .line 127
    array-length v2, p0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_0

    aget-object v4, p0, v3

    .line 128
    const-string v5, "\n    "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 129
    invoke-virtual {v4}, Lcom/reandroid/arsc/value/array/ArrayBagItem;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 131
    :cond_0
    const-string p0, "\n</"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 132
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 133
    const-string p0, ">"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 134
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
