.class public abstract Lcom/reandroid/arsc/value/bag/MapBag;
.super Ljava/util/AbstractMap;
.source "MapBag.java"

# interfaces
.implements Lcom/reandroid/arsc/value/bag/Bag;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/reandroid/arsc/value/bag/MapBag$EntrySet;,
        Lcom/reandroid/arsc/value/bag/MapBag$MapEntry;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<K:",
        "Ljava/lang/Object;",
        "V:",
        "Lcom/reandroid/arsc/value/bag/BagItem;",
        ">",
        "Ljava/util/AbstractMap<",
        "TK;TV;>;",
        "Lcom/reandroid/arsc/value/bag/Bag;"
    }
.end annotation


# instance fields
.field protected final entry:Lcom/reandroid/arsc/value/Entry;

.field private modCount:I


# direct methods
.method protected constructor <init>(Lcom/reandroid/arsc/value/Entry;)V
    .locals 1

    .line 16
    invoke-direct {p0}, Ljava/util/AbstractMap;-><init>()V

    const/4 v0, 0x0

    .line 14
    iput v0, p0, Lcom/reandroid/arsc/value/bag/MapBag;->modCount:I

    .line 17
    iput-object p1, p0, Lcom/reandroid/arsc/value/bag/MapBag;->entry:Lcom/reandroid/arsc/value/Entry;

    return-void
.end method

.method static synthetic access$000(Lcom/reandroid/arsc/value/bag/MapBag;)I
    .locals 0

    .line 12
    iget p0, p0, Lcom/reandroid/arsc/value/bag/MapBag;->modCount:I

    return p0
.end method

.method private updateSize()V
    .locals 2

    .line 29
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/bag/MapBag;->getTableEntry()Lcom/reandroid/arsc/value/ResTableMapEntry;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/bag/MapBag;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/value/ResTableMapEntry;->setValuesCount(I)V

    .line 30
    iget v0, p0, Lcom/reandroid/arsc/value/bag/MapBag;->modCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/reandroid/arsc/value/bag/MapBag;->modCount:I

    return-void
.end method


# virtual methods
.method public clear()V
    .locals 1

    .line 136
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/bag/MapBag;->getMapArray()Lcom/reandroid/arsc/array/ResValueMapArray;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/array/ResValueMapArray;->clear()V

    .line 137
    invoke-direct {p0}, Lcom/reandroid/arsc/value/bag/MapBag;->updateSize()V

    return-void
.end method

.method protected abstract createBagItem(Lcom/reandroid/arsc/value/ResValueMap;Z)Lcom/reandroid/arsc/value/bag/BagItem;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/arsc/value/ResValueMap;",
            "Z)TV;"
        }
    .end annotation
.end method

.method public entrySet()Ljava/util/Set;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/util/Map$Entry<",
            "TK;TV;>;>;"
        }
    .end annotation

    .line 142
    new-instance v0, Lcom/reandroid/arsc/value/bag/MapBag$EntrySet;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/reandroid/arsc/value/bag/MapBag$EntrySet;-><init>(Lcom/reandroid/arsc/value/bag/MapBag;Lcom/reandroid/arsc/value/bag/MapBag$1;)V

    return-object v0
.end method

.method public getEntry()Lcom/reandroid/arsc/value/Entry;
    .locals 0

    .line 35
    iget-object p0, p0, Lcom/reandroid/arsc/value/bag/MapBag;->entry:Lcom/reandroid/arsc/value/Entry;

    return-object p0
.end method

.method protected abstract getKeyFor(Lcom/reandroid/arsc/value/ResValueMap;)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/arsc/value/ResValueMap;",
            ")TK;"
        }
    .end annotation
.end method

.method protected getMapArray()Lcom/reandroid/arsc/array/ResValueMapArray;
    .locals 0

    .line 25
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/bag/MapBag;->getTableEntry()Lcom/reandroid/arsc/value/ResTableMapEntry;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResTableMapEntry;->getValue()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/array/ResValueMapArray;

    return-object p0
.end method

.method protected getStringPool()Lcom/reandroid/arsc/pool/TableStringPool;
    .locals 1

    .line 45
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/bag/MapBag;->getEntry()Lcom/reandroid/arsc/value/Entry;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 49
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object p0

    if-nez p0, :cond_1

    return-object v0

    .line 53
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object p0

    if-nez p0, :cond_2

    return-object v0

    .line 57
    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->getTableStringPool()Lcom/reandroid/arsc/pool/TableStringPool;

    move-result-object p0

    return-object p0
.end method

.method protected getTableEntry()Lcom/reandroid/arsc/value/ResTableMapEntry;
    .locals 0

    .line 21
    iget-object p0, p0, Lcom/reandroid/arsc/value/bag/MapBag;->entry:Lcom/reandroid/arsc/value/Entry;

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->getTableEntry()Lcom/reandroid/arsc/value/TableEntry;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/value/ResTableMapEntry;

    return-object p0
.end method

.method protected abstract newKey(Ljava/lang/Object;)Lcom/reandroid/arsc/value/ResValueMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TK;)",
            "Lcom/reandroid/arsc/value/ResValueMap;"
        }
    .end annotation
.end method

.method public put(Ljava/lang/Object;Lcom/reandroid/arsc/value/bag/BagItem;)Lcom/reandroid/arsc/value/bag/BagItem;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TK;TV;)TV;"
        }
    .end annotation

    if-eqz p1, :cond_4

    if-eqz p2, :cond_3

    .line 153
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/bag/MapBag;->getMapArray()Lcom/reandroid/arsc/array/ResValueMapArray;

    move-result-object v0

    .line 155
    invoke-virtual {v0}, Lcom/reandroid/arsc/array/ResValueMapArray;->clonedIterator()Ljava/util/Iterator;

    move-result-object v1

    .line 156
    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 157
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/arsc/value/ResValueMap;

    .line 158
    invoke-virtual {p0, v2}, Lcom/reandroid/arsc/value/bag/MapBag;->getKeyFor(Lcom/reandroid/arsc/value/ResValueMap;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    :goto_0
    if-nez v2, :cond_2

    .line 165
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/bag/MapBag;->newKey(Ljava/lang/Object;)Lcom/reandroid/arsc/value/ResValueMap;

    move-result-object v2

    .line 166
    invoke-virtual {v0, v2}, Lcom/reandroid/arsc/array/ResValueMapArray;->add(Lcom/reandroid/arsc/base/Block;)Z

    .line 167
    invoke-direct {p0}, Lcom/reandroid/arsc/value/bag/MapBag;->updateSize()V

    .line 170
    :cond_2
    invoke-virtual {p2, v2}, Lcom/reandroid/arsc/value/bag/BagItem;->copyTo(Lcom/reandroid/arsc/value/ResValueMap;)V

    const/4 p1, 0x0

    .line 171
    invoke-virtual {p0, v2, p1}, Lcom/reandroid/arsc/value/bag/MapBag;->createBagItem(Lcom/reandroid/arsc/value/ResValueMap;Z)Lcom/reandroid/arsc/value/bag/BagItem;

    move-result-object p0

    return-object p0

    .line 151
    :cond_3
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "value is null"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 148
    :cond_4
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "key is null"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public bridge synthetic put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 12
    check-cast p2, Lcom/reandroid/arsc/value/bag/BagItem;

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/value/bag/MapBag;->put(Ljava/lang/Object;Lcom/reandroid/arsc/value/bag/BagItem;)Lcom/reandroid/arsc/value/bag/BagItem;

    move-result-object p0

    return-object p0
.end method

.method public putAll(Ljava/util/Map;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "+TK;+TV;>;)V"
        }
    .end annotation

    .line 176
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-interface {p1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/LinkedHashSet;-><init>(Ljava/util/Collection;)V

    .line 177
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/bag/MapBag;->getMapArray()Lcom/reandroid/arsc/array/ResValueMapArray;

    move-result-object v1

    .line 178
    invoke-virtual {v1}, Lcom/reandroid/arsc/array/ResValueMapArray;->clonedIterator()Ljava/util/Iterator;

    move-result-object v2

    .line 179
    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 180
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/reandroid/arsc/value/ResValueMap;

    .line 181
    invoke-virtual {p0, v3}, Lcom/reandroid/arsc/value/bag/MapBag;->getKeyFor(Lcom/reandroid/arsc/value/ResValueMap;)Ljava/lang/Object;

    move-result-object v4

    .line 183
    invoke-virtual {v0, v4}, Ljava/util/LinkedHashSet;->remove(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 184
    invoke-interface {p1, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/reandroid/arsc/value/bag/BagItem;

    .line 185
    invoke-virtual {v4, v3}, Lcom/reandroid/arsc/value/bag/BagItem;->copyTo(Lcom/reandroid/arsc/value/ResValueMap;)V

    goto :goto_0

    .line 189
    :cond_1
    invoke-virtual {v0}, Ljava/util/LinkedHashSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 193
    invoke-virtual {p0, v2}, Lcom/reandroid/arsc/value/bag/MapBag;->newKey(Ljava/lang/Object;)Lcom/reandroid/arsc/value/ResValueMap;

    move-result-object v3

    .line 194
    invoke-virtual {v1, v3}, Lcom/reandroid/arsc/array/ResValueMapArray;->add(Lcom/reandroid/arsc/base/Block;)Z

    .line 195
    invoke-interface {p1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/arsc/value/bag/BagItem;

    .line 196
    invoke-virtual {v2, v3}, Lcom/reandroid/arsc/value/bag/BagItem;->copyTo(Lcom/reandroid/arsc/value/ResValueMap;)V

    goto :goto_1

    .line 191
    :cond_2
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "Key is null"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 199
    :cond_3
    invoke-direct {p0}, Lcom/reandroid/arsc/value/bag/MapBag;->updateSize()V

    return-void
.end method

.method public remove(Ljava/lang/Object;)Lcom/reandroid/arsc/value/bag/BagItem;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            ")TV;"
        }
    .end annotation

    .line 119
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/bag/MapBag;->getMapArray()Lcom/reandroid/arsc/array/ResValueMapArray;

    move-result-object v0

    .line 120
    invoke-virtual {v0}, Lcom/reandroid/arsc/array/ResValueMapArray;->clonedIterator()Ljava/util/Iterator;

    move-result-object v1

    .line 121
    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 122
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/arsc/value/ResValueMap;

    .line 123
    invoke-virtual {p0, v2}, Lcom/reandroid/arsc/value/bag/MapBag;->getKeyFor(Lcom/reandroid/arsc/value/ResValueMap;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 124
    invoke-virtual {v0, v2}, Lcom/reandroid/arsc/array/ResValueMapArray;->remove(Lcom/reandroid/arsc/base/Block;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 127
    invoke-direct {p0}, Lcom/reandroid/arsc/value/bag/MapBag;->updateSize()V

    const/4 p1, 0x1

    .line 128
    invoke-virtual {p0, v2, p1}, Lcom/reandroid/arsc/value/bag/MapBag;->createBagItem(Lcom/reandroid/arsc/value/ResValueMap;Z)Lcom/reandroid/arsc/value/bag/BagItem;

    move-result-object p0

    return-object p0

    .line 125
    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Could not remove item"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    const/4 p0, 0x0

    return-object p0
.end method

.method public bridge synthetic remove(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 12
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/bag/MapBag;->remove(Ljava/lang/Object;)Lcom/reandroid/arsc/value/bag/BagItem;

    move-result-object p0

    return-object p0
.end method
