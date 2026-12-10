.class final Lcom/reandroid/utils/ObjectsStore$ObjectsList;
.super Lcom/reandroid/utils/collection/ArrayCollection;
.source "ObjectsStore.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/utils/ObjectsStore;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "ObjectsList"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/utils/collection/ArrayCollection<",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation


# instance fields
.field private sorted:Z


# direct methods
.method constructor <init>()V
    .locals 1

    const/16 v0, 0xa

    .line 288
    invoke-direct {p0, v0}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>(I)V

    return-void
.end method

.method constructor <init>([Ljava/lang/Object;)V
    .locals 0

    .line 291
    invoke-direct {p0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>([Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public add(Ljava/lang/Object;)Z
    .locals 2

    .line 306
    invoke-virtual {p0, p1}, Lcom/reandroid/utils/ObjectsStore$ObjectsList;->containsExact(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    if-eqz p1, :cond_0

    .line 309
    iput-boolean v1, p0, Lcom/reandroid/utils/ObjectsStore$ObjectsList;->sorted:Z

    .line 310
    invoke-super {p0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->add(Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_0
    return v1
.end method

.method public addAll(Ljava/util/Iterator;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator<",
            "*>;)V"
        }
    .end annotation

    .line 315
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 316
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/utils/ObjectsStore$ObjectsList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-void
.end method

.method public addAll(Ljava/util/Collection;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "*>;)Z"
        }
    .end annotation

    .line 322
    invoke-virtual {p0}, Lcom/reandroid/utils/ObjectsStore$ObjectsList;->size()I

    move-result v0

    .line 323
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/utils/ObjectsStore$ObjectsList;->add(Ljava/lang/Object;)Z

    .line 324
    invoke-virtual {p0}, Lcom/reandroid/utils/ObjectsStore$ObjectsList;->size()I

    move-result p0

    if-eq v0, p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public remove(Ljava/lang/Object;)Z
    .locals 1

    .line 297
    invoke-super {p0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->remove(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 v0, 0x0

    .line 299
    iput-boolean v0, p0, Lcom/reandroid/utils/ObjectsStore$ObjectsList;->sorted:Z

    :cond_0
    return p1
.end method

.method public sort(Ljava/util/Comparator;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Comparator<",
            "-",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 329
    iget-boolean v0, p0, Lcom/reandroid/utils/ObjectsStore$ObjectsList;->sorted:Z

    if-nez v0, :cond_1

    .line 331
    invoke-virtual {p0}, Lcom/reandroid/utils/ObjectsStore$ObjectsList;->size()I

    move-result v1

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-ge v1, v2, :cond_0

    move v0, v3

    .line 334
    :cond_0
    iput-boolean v3, p0, Lcom/reandroid/utils/ObjectsStore$ObjectsList;->sorted:Z

    :cond_1
    if-nez v0, :cond_2

    .line 337
    invoke-super {p0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->sort(Ljava/util/Comparator;)V

    :cond_2
    return-void
.end method
