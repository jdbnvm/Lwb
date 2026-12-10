.class public interface abstract Lcom/reandroid/xml/base/NodeTree;
.super Ljava/lang/Object;
.source "NodeTree.java"

# interfaces
.implements Lcom/reandroid/xml/base/Node;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T::",
        "Lcom/reandroid/xml/base/Node;",
        ">",
        "Ljava/lang/Object;",
        "Lcom/reandroid/xml/base/Node;"
    }
.end annotation


# virtual methods
.method public abstract add(ILcom/reandroid/xml/base/Node;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ITT;)V"
        }
    .end annotation
.end method

.method public abstract add(Lcom/reandroid/xml/base/Node;)Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)Z"
        }
    .end annotation
.end method

.method public abstract clear()V
.end method

.method public containsNodeWithType(Ljava/lang/Class;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1::",
            "Lcom/reandroid/xml/base/Node;",
            ">(",
            "Ljava/lang/Class<",
            "TT1;>;)Z"
        }
    .end annotation

    .line 39
    invoke-interface {p0, p1}, Lcom/reandroid/xml/base/NodeTree;->iterator(Ljava/lang/Class;)Ljava/util/Iterator;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p0

    return p0
.end method

.method public countNodeWithType(Ljava/lang/Class;)I
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1::",
            "Lcom/reandroid/xml/base/Node;",
            ">(",
            "Ljava/lang/Class<",
            "TT1;>;)I"
        }
    .end annotation

    .line 42
    invoke-interface {p0, p1}, Lcom/reandroid/xml/base/NodeTree;->iterator(Ljava/lang/Class;)Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/collection/CollectionUtil;->count(Ljava/util/Iterator;)I

    move-result p0

    return p0
.end method

.method public abstract get(I)Lcom/reandroid/xml/base/Node;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TT;"
        }
    .end annotation
.end method

.method public abstract iterator()Ljava/util/Iterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "+TT;>;"
        }
    .end annotation
.end method

.method public iterator(Ljava/lang/Class;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1::",
            "Lcom/reandroid/xml/base/Node;",
            ">(",
            "Ljava/lang/Class<",
            "TT1;>;)",
            "Ljava/util/Iterator<",
            "TT1;>;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 45
    invoke-interface {p0, p1, v0}, Lcom/reandroid/xml/base/NodeTree;->iterator(Ljava/lang/Class;Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public iterator(Ljava/lang/Class;Ljava/util/function/Predicate;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1::",
            "Lcom/reandroid/xml/base/Node;",
            ">(",
            "Ljava/lang/Class<",
            "TT1;>;",
            "Ljava/util/function/Predicate<",
            "-TT1;>;)",
            "Ljava/util/Iterator<",
            "TT1;>;"
        }
    .end annotation

    .line 48
    new-instance v0, Lcom/reandroid/utils/collection/InstanceIterator;

    invoke-interface {p0}, Lcom/reandroid/xml/base/NodeTree;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-direct {v0, p0, p1, p2}, Lcom/reandroid/utils/collection/InstanceIterator;-><init>(Ljava/util/Iterator;Ljava/lang/Class;Ljava/util/function/Predicate;)V

    return-object v0
.end method

.method public abstract remove(I)Lcom/reandroid/xml/base/Node;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TT;"
        }
    .end annotation
.end method

.method public abstract remove(Lcom/reandroid/xml/base/Node;)Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)Z"
        }
    .end annotation
.end method

.method public abstract removeIf(Ljava/util/function/Predicate;)Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "-TT;>;)Z"
        }
    .end annotation
.end method

.method public abstract size()I
.end method

.method public abstract sort(Ljava/util/Comparator;)Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Comparator<",
            "-TT;>;)Z"
        }
    .end annotation
.end method
