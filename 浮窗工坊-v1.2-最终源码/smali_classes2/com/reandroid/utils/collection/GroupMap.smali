.class public Lcom/reandroid/utils/collection/GroupMap;
.super Ljava/lang/Object;
.source "GroupMap.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/reandroid/utils/collection/GroupMap$Groups;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<K:",
        "Ljava/lang/Object;",
        "V:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field private final initialSize:I

.field private itemsMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "TK;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    .line 40
    invoke-direct {p0, v0}, Lcom/reandroid/utils/collection/GroupMap;-><init>(I)V

    return-void
.end method

.method public constructor <init>(I)V
    .locals 1

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    iput p1, p0, Lcom/reandroid/utils/collection/GroupMap;->initialSize:I

    if-lez p1, :cond_0

    .line 33
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0, p1}, Ljava/util/HashMap;-><init>(I)V

    goto :goto_0

    .line 35
    :cond_0
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 37
    :goto_0
    iput-object v0, p0, Lcom/reandroid/utils/collection/GroupMap;->itemsMap:Ljava/util/Map;

    return-void
.end method

.method private initializeEmpty(I)V
    .locals 1

    .line 57
    iget-object v0, p0, Lcom/reandroid/utils/collection/GroupMap;->itemsMap:Ljava/util/Map;

    .line 58
    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 61
    :cond_0
    iget v0, p0, Lcom/reandroid/utils/collection/GroupMap;->initialSize:I

    if-ge p1, v0, :cond_1

    move p1, v0

    :cond_1
    if-lez p1, :cond_2

    .line 65
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0, p1}, Ljava/util/HashMap;-><init>(I)V

    goto :goto_0

    .line 67
    :cond_2
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 69
    :goto_0
    iput-object v0, p0, Lcom/reandroid/utils/collection/GroupMap;->itemsMap:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public clear()V
    .locals 2

    .line 44
    iget-object v0, p0, Lcom/reandroid/utils/collection/GroupMap;->itemsMap:Ljava/util/Map;

    .line 45
    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v1

    if-nez v1, :cond_0

    return-void

    .line 48
    :cond_0
    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 49
    iget v0, p0, Lcom/reandroid/utils/collection/GroupMap;->initialSize:I

    if-lez v0, :cond_1

    .line 50
    new-instance v0, Ljava/util/HashMap;

    iget v1, p0, Lcom/reandroid/utils/collection/GroupMap;->initialSize:I

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    goto :goto_0

    .line 52
    :cond_1
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 54
    :goto_0
    iput-object v0, p0, Lcom/reandroid/utils/collection/GroupMap;->itemsMap:Ljava/util/Map;

    return-void
.end method

.method public contains(Ljava/lang/Object;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TK;)Z"
        }
    .end annotation

    .line 75
    iget-object p0, p0, Lcom/reandroid/utils/collection/GroupMap;->itemsMap:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public get(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TK;)TV;"
        }
    .end annotation

    .line 91
    iget-object p0, p0, Lcom/reandroid/utils/collection/GroupMap;->itemsMap:Ljava/util/Map;

    .line 92
    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 96
    :cond_0
    instance-of p1, p0, Lcom/reandroid/utils/collection/GroupMap$Groups;

    if-eqz p1, :cond_1

    .line 97
    check-cast p0, Lcom/reandroid/utils/collection/GroupMap$Groups;

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/GroupMap$Groups;->getFirst()Ljava/lang/Object;

    move-result-object p0

    :cond_1
    return-object p0
.end method

.method public getAll(Ljava/lang/Object;)Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TK;)",
            "Ljava/util/Iterator<",
            "TV;>;"
        }
    .end annotation

    .line 79
    iget-object p0, p0, Lcom/reandroid/utils/collection/GroupMap;->itemsMap:Ljava/util/Map;

    .line 80
    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-nez p0, :cond_0

    .line 82
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0

    .line 84
    :cond_0
    instance-of p1, p0, Lcom/reandroid/utils/collection/GroupMap$Groups;

    if-eqz p1, :cond_1

    .line 85
    check-cast p0, Lcom/reandroid/utils/collection/GroupMap$Groups;

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/GroupMap$Groups;->iterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0

    .line 87
    :cond_1
    invoke-static {p0}, Lcom/reandroid/utils/collection/SingleIterator;->of(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public put(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TK;TV;)V"
        }
    .end annotation

    if-eqz p1, :cond_2

    if-eqz p2, :cond_2

    .line 116
    iget-object p0, p0, Lcom/reandroid/utils/collection/GroupMap;->itemsMap:Ljava/util/Map;

    .line 117
    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_0

    .line 119
    invoke-interface {p0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 123
    :cond_0
    instance-of v1, v0, Lcom/reandroid/utils/collection/GroupMap$Groups;

    if-eqz v1, :cond_1

    .line 124
    check-cast v0, Lcom/reandroid/utils/collection/GroupMap$Groups;

    goto :goto_0

    .line 126
    :cond_1
    new-instance v1, Lcom/reandroid/utils/collection/GroupMap$Groups;

    invoke-direct {v1}, Lcom/reandroid/utils/collection/GroupMap$Groups;-><init>()V

    .line 127
    invoke-virtual {v1, v0}, Lcom/reandroid/utils/collection/GroupMap$Groups;->add(Ljava/lang/Object;)Z

    .line 128
    invoke-interface {p0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-object v0, v1

    .line 130
    :goto_0
    invoke-virtual {v0, p2}, Lcom/reandroid/utils/collection/GroupMap$Groups;->addIfAbsent(Ljava/lang/Object;)V

    :cond_2
    return-void
.end method

.method public putAll(Ljava/util/Collection;Ljava/util/function/Function;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "+TV;>;",
            "Ljava/util/function/Function<",
            "-TV;TK;>;)V"
        }
    .end annotation

    .line 103
    invoke-interface {p1}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 106
    invoke-interface {p1}, Ljava/util/Collection;->size()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/reandroid/utils/collection/GroupMap;->initializeEmpty(I)V

    .line 107
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 108
    invoke-interface {p2, v0}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p0, v1, v0}, Lcom/reandroid/utils/collection/GroupMap;->put(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public size()I
    .locals 0

    .line 72
    iget-object p0, p0, Lcom/reandroid/utils/collection/GroupMap;->itemsMap:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->size()I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 145
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "size = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/GroupMap;->size()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public updateKey(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TK;TK;)V"
        }
    .end annotation

    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    if-eq p1, p2, :cond_0

    .line 136
    iget-object p0, p0, Lcom/reandroid/utils/collection/GroupMap;->itemsMap:Ljava/util/Map;

    .line 137
    invoke-interface {p0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 139
    invoke-interface {p0, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method
