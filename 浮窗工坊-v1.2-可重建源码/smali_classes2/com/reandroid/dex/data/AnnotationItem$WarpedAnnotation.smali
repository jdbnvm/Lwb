.class Lcom/reandroid/dex/data/AnnotationItem$WarpedAnnotation;
.super Ljava/lang/Object;
.source "AnnotationItem.java"

# interfaces
.implements Lcom/reandroid/dex/program/AnnotatedProgram;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/dex/data/AnnotationItem;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "WarpedAnnotation"
.end annotation


# instance fields
.field private final mItem:Lcom/reandroid/dex/data/AnnotationItem;


# direct methods
.method public constructor <init>(Lcom/reandroid/dex/data/AnnotationItem;)V
    .locals 0

    .line 379
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 380
    iput-object p1, p0, Lcom/reandroid/dex/data/AnnotationItem$WarpedAnnotation;->mItem:Lcom/reandroid/dex/data/AnnotationItem;

    return-void
.end method

.method private getItemKey()Lcom/reandroid/dex/key/AnnotationItemKey;
    .locals 1

    .line 383
    iget-object v0, p0, Lcom/reandroid/dex/data/AnnotationItem$WarpedAnnotation;->mItem:Lcom/reandroid/dex/data/AnnotationItem;

    invoke-virtual {v0}, Lcom/reandroid/dex/data/AnnotationItem;->isRemoved()Z

    move-result v0

    if-nez v0, :cond_0

    .line 384
    iget-object p0, p0, Lcom/reandroid/dex/data/AnnotationItem$WarpedAnnotation;->mItem:Lcom/reandroid/dex/data/AnnotationItem;

    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationItem;->getKey()Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public clearAnnotations()V
    .locals 0

    .line 411
    iget-object p0, p0, Lcom/reandroid/dex/data/AnnotationItem$WarpedAnnotation;->mItem:Lcom/reandroid/dex/data/AnnotationItem;

    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationItem;->removeSelf()V

    return-void
.end method

.method public getAnnotation(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/AnnotationItemKey;
    .locals 1

    .line 424
    invoke-direct {p0}, Lcom/reandroid/dex/data/AnnotationItem$WarpedAnnotation;->getItemKey()Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 425
    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationItemKey;->getType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getAnnotation()Lcom/reandroid/dex/key/AnnotationSetKey;
    .locals 2

    .line 390
    invoke-direct {p0}, Lcom/reandroid/dex/data/AnnotationItem$WarpedAnnotation;->getItemKey()Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 v0, 0x1

    .line 392
    new-array v0, v0, [Lcom/reandroid/dex/key/AnnotationItemKey;

    const/4 v1, 0x0

    aput-object p0, v0, v1

    invoke-static {v0}, Lcom/reandroid/dex/key/AnnotationSetKey;->of([Lcom/reandroid/dex/key/AnnotationItemKey;)Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object p0

    return-object p0

    .line 394
    :cond_0
    invoke-static {}, Lcom/reandroid/dex/key/AnnotationSetKey;->empty()Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object p0

    return-object p0
.end method

.method public hasAnnotation(Lcom/reandroid/dex/key/TypeKey;)Z
    .locals 0

    .line 419
    invoke-direct {p0}, Lcom/reandroid/dex/data/AnnotationItem$WarpedAnnotation;->getItemKey()Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 420
    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationItemKey;->getType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public hasAnnotations()Z
    .locals 0

    .line 415
    iget-object p0, p0, Lcom/reandroid/dex/data/AnnotationItem$WarpedAnnotation;->mItem:Lcom/reandroid/dex/data/AnnotationItem;

    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationItem;->isRemoved()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public removeAnnotation(Lcom/reandroid/dex/key/TypeKey;)Z
    .locals 1

    .line 432
    invoke-direct {p0}, Lcom/reandroid/dex/data/AnnotationItem$WarpedAnnotation;->getItemKey()Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 433
    invoke-virtual {v0}, Lcom/reandroid/dex/key/AnnotationItemKey;->getType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 434
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationItem$WarpedAnnotation;->clearAnnotations()V

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public removeAnnotationIf(Ljava/util/function/Predicate;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "-",
            "Lcom/reandroid/dex/key/AnnotationItemKey;",
            ">;)Z"
        }
    .end annotation

    .line 441
    invoke-direct {p0}, Lcom/reandroid/dex/data/AnnotationItem$WarpedAnnotation;->getItemKey()Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 442
    invoke-interface {p1, v0}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 443
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationItem$WarpedAnnotation;->clearAnnotations()V

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public setAnnotation(Lcom/reandroid/dex/key/AnnotationSetKey;)V
    .locals 2

    .line 398
    invoke-virtual {p1}, Lcom/reandroid/dex/key/AnnotationSetKey;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 401
    :cond_0
    iget-object v0, p0, Lcom/reandroid/dex/data/AnnotationItem$WarpedAnnotation;->mItem:Lcom/reandroid/dex/data/AnnotationItem;

    invoke-virtual {v0}, Lcom/reandroid/dex/data/AnnotationItem;->isRemoved()Z

    move-result v0

    if-nez v0, :cond_2

    .line 404
    invoke-virtual {p1}, Lcom/reandroid/dex/key/AnnotationSetKey;->size()I

    move-result v0

    const/4 v1, 0x1

    if-gt v0, v1, :cond_1

    .line 407
    iget-object p0, p0, Lcom/reandroid/dex/data/AnnotationItem$WarpedAnnotation;->mItem:Lcom/reandroid/dex/data/AnnotationItem;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/key/AnnotationSetKey;->get(I)Lcom/reandroid/dex/key/Key;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/AnnotationItem;->setKey(Lcom/reandroid/dex/key/Key;)V

    return-void

    .line 405
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Multiple AnnotationItem"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 402
    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "AnnotationItem was removed"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
