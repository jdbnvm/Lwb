.class public Lcom/reandroid/identifiers/TypeIdentifier;
.super Lcom/reandroid/identifiers/IdentifierMap;
.source "TypeIdentifier.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/identifiers/IdentifierMap<",
        "Lcom/reandroid/identifiers/ResourceIdentifier;",
        ">;"
    }
.end annotation


# instance fields
.field private final tagMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Object;",
            "Lcom/reandroid/identifiers/ResourceIdentifier;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 33
    invoke-direct {p0, v0, v1}, Lcom/reandroid/identifiers/TypeIdentifier;-><init>(ILjava/lang/String;)V

    return-void
.end method

.method public constructor <init>(ILjava/lang/String;)V
    .locals 0

    .line 29
    invoke-direct {p0, p1, p2}, Lcom/reandroid/identifiers/IdentifierMap;-><init>(ILjava/lang/String;)V

    .line 30
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/reandroid/identifiers/TypeIdentifier;->tagMap:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method addTag(Ljava/lang/Object;Lcom/reandroid/identifiers/ResourceIdentifier;)V
    .locals 0

    if-eqz p1, :cond_0

    .line 137
    iget-object p0, p0, Lcom/reandroid/identifiers/TypeIdentifier;->tagMap:Ljava/util/Map;

    invoke-interface {p0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method public clear()V
    .locals 1

    .line 126
    iget-object v0, p0, Lcom/reandroid/identifiers/TypeIdentifier;->tagMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 127
    invoke-super {p0}, Lcom/reandroid/identifiers/IdentifierMap;->clear()V

    return-void
.end method

.method public ensureUniqueResourceNames()Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/reandroid/identifiers/ResourceIdentifier;",
            ">;"
        }
    .end annotation

    .line 38
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 39
    invoke-virtual {p0}, Lcom/reandroid/identifiers/TypeIdentifier;->listDuplicates()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/identifiers/ResourceIdentifier;

    .line 40
    invoke-virtual {v2}, Lcom/reandroid/identifiers/ResourceIdentifier;->generateUniqueName()Ljava/lang/String;

    move-result-object v3

    .line 41
    invoke-virtual {v2, v3}, Lcom/reandroid/identifiers/ResourceIdentifier;->setName(Ljava/lang/String;)V

    .line 42
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 44
    :cond_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_1

    .line 45
    invoke-virtual {p0}, Lcom/reandroid/identifiers/TypeIdentifier;->reloadNameMap()V

    :cond_1
    return-object v0
.end method

.method public bridge synthetic getByTag(Ljava/lang/Object;)Lcom/reandroid/identifiers/Identifier;
    .locals 0

    .line 26
    invoke-virtual {p0, p1}, Lcom/reandroid/identifiers/TypeIdentifier;->getByTag(Ljava/lang/Object;)Lcom/reandroid/identifiers/ResourceIdentifier;

    move-result-object p0

    return-object p0
.end method

.method public getByTag(Ljava/lang/Object;)Lcom/reandroid/identifiers/ResourceIdentifier;
    .locals 1

    .line 118
    iget-object v0, p0, Lcom/reandroid/identifiers/TypeIdentifier;->tagMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/identifiers/ResourceIdentifier;

    if-eqz v0, :cond_0

    return-object v0

    .line 122
    :cond_0
    invoke-super {p0, p1}, Lcom/reandroid/identifiers/IdentifierMap;->getByTag(Ljava/lang/Object;)Lcom/reandroid/identifiers/Identifier;

    move-result-object p0

    check-cast p0, Lcom/reandroid/identifiers/ResourceIdentifier;

    return-object p0
.end method

.method public bridge synthetic getItems()Ljava/util/Collection;
    .locals 0

    .line 26
    invoke-super {p0}, Lcom/reandroid/identifiers/IdentifierMap;->getItems()Ljava/util/Collection;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getMaxId()I
    .locals 0

    .line 26
    invoke-super {p0}, Lcom/reandroid/identifiers/IdentifierMap;->getMaxId()I

    move-result p0

    return p0
.end method

.method public getPackageId()I
    .locals 0

    .line 69
    invoke-virtual {p0}, Lcom/reandroid/identifiers/TypeIdentifier;->getPackageIdentifier()Lcom/reandroid/identifiers/PackageIdentifier;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 71
    invoke-virtual {p0}, Lcom/reandroid/identifiers/PackageIdentifier;->getId()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public getPackageIdentifier()Lcom/reandroid/identifiers/PackageIdentifier;
    .locals 0

    .line 56
    invoke-virtual {p0}, Lcom/reandroid/identifiers/TypeIdentifier;->getParent()Lcom/reandroid/identifiers/Identifier;

    move-result-object p0

    check-cast p0, Lcom/reandroid/identifiers/PackageIdentifier;

    return-object p0
.end method

.method public getPackageName()Ljava/lang/String;
    .locals 0

    .line 62
    invoke-virtual {p0}, Lcom/reandroid/identifiers/TypeIdentifier;->getPackageIdentifier()Lcom/reandroid/identifiers/PackageIdentifier;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 64
    invoke-virtual {p0}, Lcom/reandroid/identifiers/PackageIdentifier;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method getUniqueId()J
    .locals 2

    .line 131
    invoke-virtual {p0}, Lcom/reandroid/identifiers/TypeIdentifier;->getPackageId()I

    move-result v0

    shl-int/lit8 v0, v0, 0x8

    .line 132
    invoke-virtual {p0}, Lcom/reandroid/identifiers/TypeIdentifier;->getId()I

    move-result p0

    or-int/2addr v0, p0

    int-to-long v0, v0

    return-wide v0
.end method

.method public bridge synthetic hasDuplicates()Z
    .locals 0

    .line 26
    invoke-super {p0}, Lcom/reandroid/identifiers/IdentifierMap;->hasDuplicates()Z

    move-result p0

    return p0
.end method

.method public bridge synthetic list()Ljava/util/List;
    .locals 0

    .line 26
    invoke-super {p0}, Lcom/reandroid/identifiers/IdentifierMap;->list()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic listDuplicates()Ljava/util/List;
    .locals 0

    .line 26
    invoke-super {p0}, Lcom/reandroid/identifiers/IdentifierMap;->listDuplicates()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic listNames()Ljava/util/List;
    .locals 0

    .line 26
    invoke-super {p0}, Lcom/reandroid/identifiers/IdentifierMap;->listNames()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic reloadNameMap()V
    .locals 0

    .line 26
    invoke-super {p0}, Lcom/reandroid/identifiers/IdentifierMap;->reloadNameMap()V

    return-void
.end method

.method removeTag(Ljava/lang/Object;)V
    .locals 0

    .line 141
    iget-object p0, p0, Lcom/reandroid/identifiers/TypeIdentifier;->tagMap:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public renameBadSpecs()I
    .locals 3

    .line 104
    invoke-virtual {p0}, Lcom/reandroid/identifiers/TypeIdentifier;->getItems()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/identifiers/ResourceIdentifier;

    .line 105
    invoke-virtual {v2}, Lcom/reandroid/identifiers/ResourceIdentifier;->renameBadSpec()Z

    move-result v2

    if-eqz v2, :cond_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    if-eqz v1, :cond_2

    .line 111
    invoke-virtual {p0}, Lcom/reandroid/identifiers/TypeIdentifier;->reloadNameMap()V

    :cond_2
    return v1
.end method

.method public renameDuplicateSpecs()I
    .locals 3

    .line 91
    invoke-virtual {p0}, Lcom/reandroid/identifiers/TypeIdentifier;->listDuplicates()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/identifiers/ResourceIdentifier;

    .line 92
    invoke-virtual {v2}, Lcom/reandroid/identifiers/ResourceIdentifier;->renameSpecGenerated()Z

    move-result v2

    if-eqz v2, :cond_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    if-eqz v1, :cond_2

    .line 98
    invoke-virtual {p0}, Lcom/reandroid/identifiers/TypeIdentifier;->reloadNameMap()V

    :cond_2
    return v1
.end method

.method public renameSpecs()I
    .locals 3

    .line 78
    invoke-virtual {p0}, Lcom/reandroid/identifiers/TypeIdentifier;->getItems()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/identifiers/ResourceIdentifier;

    .line 79
    invoke-virtual {v2}, Lcom/reandroid/identifiers/ResourceIdentifier;->renameSpec()Z

    move-result v2

    if-eqz v2, :cond_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    if-eqz v1, :cond_2

    .line 85
    invoke-virtual {p0}, Lcom/reandroid/identifiers/TypeIdentifier;->reloadNameMap()V

    :cond_2
    return v1
.end method

.method public setPackageIdentifier(Lcom/reandroid/identifiers/PackageIdentifier;)V
    .locals 0

    .line 59
    invoke-virtual {p0, p1}, Lcom/reandroid/identifiers/TypeIdentifier;->setParent(Lcom/reandroid/identifiers/Identifier;)V

    return-void
.end method

.method public bridge synthetic size()I
    .locals 0

    .line 26
    invoke-super {p0}, Lcom/reandroid/identifiers/IdentifierMap;->size()I

    move-result p0

    return p0
.end method

.method public bridge synthetic toString()Ljava/lang/String;
    .locals 0

    .line 26
    invoke-super {p0}, Lcom/reandroid/identifiers/IdentifierMap;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public write(Lorg/xmlpull/v1/XmlSerializer;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 51
    invoke-virtual {p0}, Lcom/reandroid/identifiers/TypeIdentifier;->list()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/identifiers/ResourceIdentifier;

    .line 52
    invoke-virtual {v0, p1}, Lcom/reandroid/identifiers/ResourceIdentifier;->write(Lorg/xmlpull/v1/XmlSerializer;)V

    goto :goto_0

    :cond_0
    return-void
.end method
