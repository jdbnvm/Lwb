.class Lcom/reandroid/identifiers/IdentifierMap;
.super Lcom/reandroid/identifiers/Identifier;
.source "IdentifierMap.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<CHI",
        "LD:Lcom/reandroid/identifiers/Identifier;",
        ">",
        "Lcom/reandroid/identifiers/Identifier;",
        "Ljava/util/Comparator<",
        "TCHI",
        "LD;",
        ">;"
    }
.end annotation


# instance fields
.field private final idMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "TCHI",
            "LD;",
            ">;"
        }
    .end annotation
.end field

.field private mCaseInsensitive:Z

.field private final mLock:Ljava/lang/Object;

.field private maxId:I

.field private final nameMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "TCHI",
            "LD;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(ILjava/lang/String;)V
    .locals 0

    .line 29
    invoke-direct {p0, p1, p2}, Lcom/reandroid/identifiers/Identifier;-><init>(ILjava/lang/String;)V

    .line 22
    new-instance p1, Ljava/lang/Object;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/reandroid/identifiers/IdentifierMap;->mLock:Ljava/lang/Object;

    .line 30
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/reandroid/identifiers/IdentifierMap;->idMap:Ljava/util/Map;

    .line 31
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/reandroid/identifiers/IdentifierMap;->nameMap:Ljava/util/Map;

    .line 32
    sget-boolean p1, Lcom/reandroid/identifiers/IdentifierMap;->CASE_INSENSITIVE_FS:Z

    iput-boolean p1, p0, Lcom/reandroid/identifiers/IdentifierMap;->mCaseInsensitive:Z

    return-void
.end method

.method private addNameMap(Lcom/reandroid/identifiers/Identifier;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TCHI",
            "LD;",
            ")V"
        }
    .end annotation

    .line 155
    invoke-virtual {p1}, Lcom/reandroid/identifiers/Identifier;->getName()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 159
    iget-object v1, p0, Lcom/reandroid/identifiers/IdentifierMap;->nameMap:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/identifiers/Identifier;

    if-eqz v1, :cond_1

    :cond_0
    return-void

    .line 163
    :cond_1
    iget-object p0, p0, Lcom/reandroid/identifiers/IdentifierMap;->nameMap:Ljava/util/Map;

    invoke-interface {p0, v0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private isCaseInsensitive()Z
    .locals 0

    .line 166
    iget-boolean p0, p0, Lcom/reandroid/identifiers/IdentifierMap;->mCaseInsensitive:Z

    return p0
.end method


# virtual methods
.method public add(Lcom/reandroid/identifiers/Identifier;)Lcom/reandroid/identifiers/Identifier;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TCHI",
            "LD;",
            ")TCHI",
            "LD;"
        }
    .end annotation

    .line 124
    iget-object v0, p0, Lcom/reandroid/identifiers/IdentifierMap;->mLock:Ljava/lang/Object;

    monitor-enter v0

    if-nez p1, :cond_0

    const/4 p0, 0x0

    .line 126
    :try_start_0
    monitor-exit v0

    return-object p0

    .line 128
    :cond_0
    invoke-virtual {p1, p0}, Lcom/reandroid/identifiers/Identifier;->setParent(Lcom/reandroid/identifiers/Identifier;)V

    .line 129
    invoke-virtual {p1}, Lcom/reandroid/identifiers/Identifier;->getId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 130
    iget-object v2, p0, Lcom/reandroid/identifiers/IdentifierMap;->idMap:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/identifiers/Identifier;

    if-eqz v2, :cond_2

    .line 132
    invoke-virtual {v2}, Lcom/reandroid/identifiers/Identifier;->getName()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_1

    .line 133
    invoke-virtual {p1}, Lcom/reandroid/identifiers/Identifier;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Lcom/reandroid/identifiers/Identifier;->setName(Ljava/lang/String;)V

    .line 134
    invoke-direct {p0, v2}, Lcom/reandroid/identifiers/IdentifierMap;->addNameMap(Lcom/reandroid/identifiers/Identifier;)V

    .line 136
    :cond_1
    monitor-exit v0

    return-object v2

    .line 138
    :cond_2
    iget-object v2, p0, Lcom/reandroid/identifiers/IdentifierMap;->idMap:Ljava/util/Map;

    invoke-interface {v2, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 139
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    iget v3, p0, Lcom/reandroid/identifiers/IdentifierMap;->maxId:I

    if-le v2, v3, :cond_3

    .line 140
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iput v1, p0, Lcom/reandroid/identifiers/IdentifierMap;->maxId:I

    .line 142
    :cond_3
    invoke-direct {p0, p1}, Lcom/reandroid/identifiers/IdentifierMap;->addNameMap(Lcom/reandroid/identifiers/Identifier;)V

    .line 143
    monitor-exit v0

    return-object p1

    .line 144
    :goto_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :catchall_0
    move-exception p0

    goto :goto_0
.end method

.method public clear()V
    .locals 2

    .line 86
    iget-object v0, p0, Lcom/reandroid/identifiers/IdentifierMap;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 87
    :try_start_0
    iget-object v1, p0, Lcom/reandroid/identifiers/IdentifierMap;->idMap:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    .line 88
    iget-object p0, p0, Lcom/reandroid/identifiers/IdentifierMap;->nameMap:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->clear()V

    .line 89
    monitor-exit v0

    return-void

    :goto_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :catchall_0
    move-exception p0

    goto :goto_0
.end method

.method public compare(Lcom/reandroid/identifiers/Identifier;Lcom/reandroid/identifiers/Identifier;)I
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TCHI",
            "LD;",
            "TCHI",
            "LD;",
            ")I"
        }
    .end annotation

    .line 173
    invoke-virtual {p1, p2}, Lcom/reandroid/identifiers/Identifier;->compareTo(Lcom/reandroid/identifiers/Identifier;)I

    move-result p0

    return p0
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 20
    check-cast p1, Lcom/reandroid/identifiers/Identifier;

    check-cast p2, Lcom/reandroid/identifiers/Identifier;

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/identifiers/IdentifierMap;->compare(Lcom/reandroid/identifiers/Identifier;Lcom/reandroid/identifiers/Identifier;)I

    move-result p0

    return p0
.end method

.method public get(I)Lcom/reandroid/identifiers/Identifier;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TCHI",
            "LD;"
        }
    .end annotation

    .line 110
    iget-object v0, p0, Lcom/reandroid/identifiers/IdentifierMap;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 111
    :try_start_0
    iget-object p0, p0, Lcom/reandroid/identifiers/IdentifierMap;->idMap:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/identifiers/Identifier;

    monitor-exit v0

    return-object p0

    .line 112
    :goto_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :catchall_0
    move-exception p0

    goto :goto_0
.end method

.method public get(Ljava/lang/String;)Lcom/reandroid/identifiers/Identifier;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")TCHI",
            "LD;"
        }
    .end annotation

    .line 105
    iget-object v0, p0, Lcom/reandroid/identifiers/IdentifierMap;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 106
    :try_start_0
    iget-object p0, p0, Lcom/reandroid/identifiers/IdentifierMap;->nameMap:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/identifiers/Identifier;

    monitor-exit v0

    return-object p0

    .line 107
    :goto_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :catchall_0
    move-exception p0

    goto :goto_0
.end method

.method public getByTag(Ljava/lang/Object;)Lcom/reandroid/identifiers/Identifier;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            ")TCHI",
            "LD;"
        }
    .end annotation

    .line 92
    invoke-virtual {p0}, Lcom/reandroid/identifiers/IdentifierMap;->getItems()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/identifiers/Identifier;

    .line 93
    invoke-virtual {v0}, Lcom/reandroid/identifiers/Identifier;->getTag()Ljava/lang/Object;

    move-result-object v1

    invoke-static {p1, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-object v0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public getItems()Ljava/util/Collection;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "TCHI",
            "LD;",
            ">;"
        }
    .end annotation

    .line 81
    iget-object v0, p0, Lcom/reandroid/identifiers/IdentifierMap;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 82
    :try_start_0
    iget-object p0, p0, Lcom/reandroid/identifiers/IdentifierMap;->idMap:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p0

    monitor-exit v0

    return-object p0

    .line 83
    :goto_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :catchall_0
    move-exception p0

    goto :goto_0
.end method

.method public getMaxId()I
    .locals 0

    .line 36
    iget p0, p0, Lcom/reandroid/identifiers/IdentifierMap;->maxId:I

    return p0
.end method

.method public hasDuplicates()Z
    .locals 3

    .line 57
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 58
    invoke-virtual {p0}, Lcom/reandroid/identifiers/IdentifierMap;->getItems()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/identifiers/Identifier;

    .line 59
    invoke-virtual {v1}, Lcom/reandroid/identifiers/Identifier;->getName()Ljava/lang/String;

    move-result-object v1

    .line 60
    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 p0, 0x1

    return p0

    .line 63
    :cond_0
    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public list()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "TCHI",
            "LD;",
            ">;"
        }
    .end annotation

    .line 76
    new-instance v0, Ljava/util/ArrayList;

    invoke-virtual {p0}, Lcom/reandroid/identifiers/IdentifierMap;->getItems()Ljava/util/Collection;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 77
    invoke-interface {v0, p0}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    return-object v0
.end method

.method public listDuplicates()Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "TCHI",
            "LD;",
            ">;"
        }
    .end annotation

    .line 39
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 40
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 41
    invoke-virtual {p0}, Lcom/reandroid/identifiers/IdentifierMap;->getItems()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/reandroid/identifiers/Identifier;

    .line 42
    invoke-virtual {v3}, Lcom/reandroid/identifiers/Identifier;->getName()Ljava/lang/String;

    move-result-object v4

    .line 43
    invoke-direct {p0}, Lcom/reandroid/identifiers/IdentifierMap;->isCaseInsensitive()Z

    move-result v5

    if-eqz v5, :cond_0

    .line 44
    invoke-virtual {v4}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v4

    .line 46
    :cond_0
    invoke-interface {v1, v4}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 47
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 48
    invoke-interface {v1, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 50
    :cond_1
    invoke-interface {v1, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 53
    :cond_2
    invoke-interface {v0, p0}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    return-object v0
.end method

.method public listNames()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 69
    new-instance v0, Ljava/util/ArrayList;

    invoke-virtual {p0}, Lcom/reandroid/identifiers/IdentifierMap;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 70
    invoke-virtual {p0}, Lcom/reandroid/identifiers/IdentifierMap;->list()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/identifiers/Identifier;

    .line 71
    invoke-virtual {v1}, Lcom/reandroid/identifiers/Identifier;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public reloadNameMap()V
    .locals 3

    .line 147
    iget-object v0, p0, Lcom/reandroid/identifiers/IdentifierMap;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 148
    :try_start_0
    iget-object v1, p0, Lcom/reandroid/identifiers/IdentifierMap;->nameMap:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    .line 149
    iget-object v1, p0, Lcom/reandroid/identifiers/IdentifierMap;->idMap:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/identifiers/Identifier;

    .line 150
    invoke-direct {p0, v2}, Lcom/reandroid/identifiers/IdentifierMap;->addNameMap(Lcom/reandroid/identifiers/Identifier;)V

    goto :goto_0

    .line 152
    :cond_0
    monitor-exit v0

    return-void

    :goto_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :catchall_0
    move-exception p0

    goto :goto_1
.end method

.method public remove(Lcom/reandroid/identifiers/Identifier;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TCHI",
            "LD;",
            ")V"
        }
    .end annotation

    .line 115
    iget-object v0, p0, Lcom/reandroid/identifiers/IdentifierMap;->mLock:Ljava/lang/Object;

    monitor-enter v0

    if-nez p1, :cond_0

    .line 117
    :try_start_0
    monitor-exit v0

    return-void

    .line 119
    :cond_0
    iget-object v1, p0, Lcom/reandroid/identifiers/IdentifierMap;->idMap:Ljava/util/Map;

    invoke-virtual {p1}, Lcom/reandroid/identifiers/Identifier;->getId()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 120
    iget-object p0, p0, Lcom/reandroid/identifiers/IdentifierMap;->nameMap:Ljava/util/Map;

    invoke-virtual {p1}, Lcom/reandroid/identifiers/Identifier;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 121
    monitor-exit v0

    return-void

    :goto_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :catchall_0
    move-exception p0

    goto :goto_0
.end method

.method setCaseInsensitive(Z)V
    .locals 0

    .line 169
    iput-boolean p1, p0, Lcom/reandroid/identifiers/IdentifierMap;->mCaseInsensitive:Z

    return-void
.end method

.method public size()I
    .locals 1

    .line 100
    iget-object v0, p0, Lcom/reandroid/identifiers/IdentifierMap;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 101
    :try_start_0
    iget-object p0, p0, Lcom/reandroid/identifiers/IdentifierMap;->idMap:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->size()I

    move-result p0

    monitor-exit v0

    return p0

    .line 102
    :goto_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :catchall_0
    move-exception p0

    goto :goto_0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 177
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-super {p0}, Lcom/reandroid/identifiers/Identifier;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " entries = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/identifiers/IdentifierMap;->size()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
