.class public Lcom/reandroid/arsc/value/style/StyleBag;
.super Lcom/reandroid/arsc/value/bag/MapBag;
.source "StyleBag.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/arsc/value/bag/MapBag<",
        "Ljava/lang/Integer;",
        "Lcom/reandroid/arsc/value/style/StyleBagItem;",
        ">;"
    }
.end annotation


# direct methods
.method private constructor <init>(Lcom/reandroid/arsc/value/Entry;)V
    .locals 0

    .line 28
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/value/bag/MapBag;-><init>(Lcom/reandroid/arsc/value/Entry;)V

    return-void
.end method

.method public static create(Lcom/reandroid/arsc/value/Entry;)Lcom/reandroid/arsc/value/style/StyleBag;
    .locals 1

    if-eqz p0, :cond_0

    .line 141
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->isComplex()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 144
    new-instance v0, Lcom/reandroid/arsc/value/style/StyleBag;

    invoke-direct {v0, p0}, Lcom/reandroid/arsc/value/style/StyleBag;-><init>(Lcom/reandroid/arsc/value/Entry;)V

    return-object v0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static isStyle(Lcom/reandroid/arsc/value/Entry;)Z
    .locals 3

    .line 118
    invoke-static {p0}, Lcom/reandroid/arsc/value/style/StyleBag;->create(Lcom/reandroid/arsc/value/Entry;)Lcom/reandroid/arsc/value/style/StyleBag;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 123
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object p0

    if-nez p0, :cond_1

    return v1

    .line 127
    :cond_1
    invoke-virtual {v0}, Lcom/reandroid/arsc/value/style/StyleBag;->getMapArray()Lcom/reandroid/arsc/array/ResValueMapArray;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/array/ResValueMapArray;->getChildes()Ljava/util/List;

    move-result-object v0

    .line 128
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-nez v2, :cond_2

    return v1

    .line 132
    :cond_2
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/arsc/value/ResValueMap;

    if-eqz v2, :cond_4

    .line 133
    invoke-virtual {v2}, Lcom/reandroid/arsc/value/ResValueMap;->getNameId()I

    move-result v2

    invoke-virtual {p0, v2}, Lcom/reandroid/arsc/chunk/TableBlock;->getResource(I)Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object v2

    if-nez v2, :cond_3

    :cond_4
    return v1

    :cond_5
    const/4 p0, 0x1

    return p0
.end method

.method public static resolve(Lcom/reandroid/arsc/chunk/TableBlock;Ljava/lang/String;)I
    .locals 1

    .line 84
    invoke-static {p1}, Lcom/reandroid/xml/XMLUtil;->splitPrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1}, Lcom/reandroid/xml/XMLUtil;->splitName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/arsc/chunk/TableBlock;->getAttrResource(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceEntry;->getResourceId()I

    move-result p0

    return p0
.end method


# virtual methods
.method protected bridge synthetic createBagItem(Lcom/reandroid/arsc/value/ResValueMap;Z)Lcom/reandroid/arsc/value/bag/BagItem;
    .locals 0

    .line 26
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/value/style/StyleBag;->createBagItem(Lcom/reandroid/arsc/value/ResValueMap;Z)Lcom/reandroid/arsc/value/style/StyleBagItem;

    move-result-object p0

    return-object p0
.end method

.method protected createBagItem(Lcom/reandroid/arsc/value/ResValueMap;Z)Lcom/reandroid/arsc/value/style/StyleBagItem;
    .locals 0

    if-eqz p2, :cond_0

    .line 65
    invoke-static {p1}, Lcom/reandroid/arsc/value/style/StyleBagItem;->copyOf(Lcom/reandroid/arsc/value/ResValueMap;)Lcom/reandroid/arsc/value/style/StyleBagItem;

    move-result-object p0

    return-object p0

    .line 67
    :cond_0
    invoke-static {p1}, Lcom/reandroid/arsc/value/style/StyleBagItem;->create(Lcom/reandroid/arsc/value/ResValueMap;)Lcom/reandroid/arsc/value/style/StyleBagItem;

    move-result-object p0

    return-object p0
.end method

.method protected getKeyFor(Lcom/reandroid/arsc/value/ResValueMap;)Ljava/lang/Integer;
    .locals 0

    .line 80
    invoke-virtual {p1}, Lcom/reandroid/arsc/value/ResValueMap;->getNameId()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method protected bridge synthetic getKeyFor(Lcom/reandroid/arsc/value/ResValueMap;)Ljava/lang/Object;
    .locals 0

    .line 26
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/style/StyleBag;->getKeyFor(Lcom/reandroid/arsc/value/ResValueMap;)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public getParentId()I
    .locals 0

    .line 48
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/style/StyleBag;->getTableEntry()Lcom/reandroid/arsc/value/ResTableMapEntry;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResTableMapEntry;->getParentId()I

    move-result p0

    return p0
.end method

.method public getParentResourceName()Ljava/lang/String;
    .locals 2

    .line 32
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/style/StyleBag;->getParentId()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 36
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/style/StyleBag;->getEntry()Lcom/reandroid/arsc/value/Entry;

    move-result-object p0

    if-nez p0, :cond_1

    return-object v1

    .line 40
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->getResTableMapEntry()Lcom/reandroid/arsc/value/ResTableMapEntry;

    move-result-object p0

    if-eqz p0, :cond_2

    .line 42
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResTableMapEntry;->decodeParentId()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2
    return-object v1
.end method

.method public getResourceId()I
    .locals 0

    .line 55
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/style/StyleBag;->getEntry()Lcom/reandroid/arsc/value/Entry;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 59
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->getResourceId()I

    move-result p0

    return p0
.end method

.method protected newKey(Ljava/lang/Integer;)Lcom/reandroid/arsc/value/ResValueMap;
    .locals 1

    .line 72
    new-instance v0, Lcom/reandroid/arsc/value/ResValueMap;

    invoke-direct {v0}, Lcom/reandroid/arsc/value/ResValueMap;-><init>()V

    .line 73
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/style/StyleBag;->getMapArray()Lcom/reandroid/arsc/array/ResValueMapArray;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/value/ResValueMap;->setParent(Lcom/reandroid/arsc/base/Block;)V

    .line 74
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/value/ResValueMap;->setNameId(I)V

    return-object v0
.end method

.method protected bridge synthetic newKey(Ljava/lang/Object;)Lcom/reandroid/arsc/value/ResValueMap;
    .locals 0

    .line 26
    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/style/StyleBag;->newKey(Ljava/lang/Integer;)Lcom/reandroid/arsc/value/ResValueMap;

    move-result-object p0

    return-object p0
.end method

.method public setParentId(I)V
    .locals 0

    .line 51
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/style/StyleBag;->getTableEntry()Lcom/reandroid/arsc/value/ResTableMapEntry;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ResTableMapEntry;->setParentId(I)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 5

    .line 89
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "<"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 91
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/style/StyleBag;->getTypeName()Ljava/lang/String;

    move-result-object v1

    .line 92
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 93
    const-string v2, " name=\""

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 94
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/style/StyleBag;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 95
    const-string v2, "\""

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 96
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/style/StyleBag;->getParentResourceName()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_0

    .line 98
    const-string v4, " parent=\""

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 99
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 100
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 102
    :cond_0
    const-string v2, "\">"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 103
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/style/StyleBag;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/arsc/value/style/StyleBagItem;

    .line 104
    const-string v3, "\n    "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 105
    invoke-virtual {v2}, Lcom/reandroid/arsc/value/style/StyleBagItem;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 107
    :cond_1
    const-string p0, "\n</"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 108
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 109
    const-string p0, ">"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 110
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
