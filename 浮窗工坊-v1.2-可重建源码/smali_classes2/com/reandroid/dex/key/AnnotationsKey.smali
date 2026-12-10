.class public abstract Lcom/reandroid/dex/key/AnnotationsKey;
.super Lcom/reandroid/dex/key/KeyList;
.source "AnnotationsKey.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T::",
        "Lcom/reandroid/dex/key/Key;",
        ">",
        "Lcom/reandroid/dex/key/KeyList<",
        "TT;>;"
    }
.end annotation


# direct methods
.method protected constructor <init>([Lcom/reandroid/dex/key/Key;Z)V
    .locals 0

    .line 21
    invoke-direct {p0, p1, p2}, Lcom/reandroid/dex/key/KeyList;-><init>([Lcom/reandroid/dex/key/Key;Z)V

    return-void
.end method


# virtual methods
.method public compareTo(Ljava/lang/Object;)I
    .locals 2

    const/4 v0, 0x0

    if-ne p1, p0, :cond_0

    return v0

    .line 36
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    return v0

    .line 39
    :cond_1
    check-cast p1, Lcom/reandroid/dex/key/AnnotationsKey;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/AnnotationsKey;->compareElements(Lcom/reandroid/dex/key/KeyList;)I

    move-result p0

    return p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 1

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    return p0

    .line 46
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const/4 p0, 0x0

    return p0

    .line 49
    :cond_1
    check-cast p1, Lcom/reandroid/dex/key/AnnotationsKey;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/AnnotationsKey;->equalsElements(Lcom/reandroid/dex/key/KeyList;)Z

    move-result p0

    return p0
.end method

.method public hashCode()I
    .locals 0

    .line 53
    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationsKey;->getHashCode()I

    move-result p0

    return p0
.end method

.method public isBlank()Z
    .locals 0

    .line 25
    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationsKey;->isEmpty()Z

    move-result p0

    return p0
.end method

.method public abstract merge(ILcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/AnnotationsKey;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ITT;)",
            "Lcom/reandroid/dex/key/AnnotationsKey<",
            "TT;>;"
        }
    .end annotation
.end method

.method public abstract merge(Lcom/reandroid/dex/key/AnnotationsKey;)Lcom/reandroid/dex/key/AnnotationsKey;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/AnnotationsKey<",
            "+TT;>;)",
            "Lcom/reandroid/dex/key/AnnotationsKey<",
            "TT;>;"
        }
    .end annotation
.end method
