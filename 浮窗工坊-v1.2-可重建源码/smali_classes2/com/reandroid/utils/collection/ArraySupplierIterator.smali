.class public Lcom/reandroid/utils/collection/ArraySupplierIterator;
.super Ljava/lang/Object;
.source "ArraySupplierIterator.java"

# interfaces
.implements Ljava/util/Iterator;
.implements Lcom/reandroid/utils/collection/SizedIterator;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/util/Iterator<",
        "TT;>;",
        "Lcom/reandroid/utils/collection/SizedIterator;"
    }
.end annotation


# instance fields
.field private index:I

.field private final mLength:I

.field private final mStart:I

.field private final supplier:Lcom/reandroid/common/ArraySupplier;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/common/ArraySupplier<",
            "+TT;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/reandroid/common/ArraySupplier;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/common/ArraySupplier<",
            "+TT;>;)V"
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, -0x1

    .line 35
    invoke-direct {p0, p1, v0, v1}, Lcom/reandroid/utils/collection/ArraySupplierIterator;-><init>(Lcom/reandroid/common/ArraySupplier;II)V

    return-void
.end method

.method public constructor <init>(Lcom/reandroid/common/ArraySupplier;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/common/ArraySupplier<",
            "+TT;>;II)V"
        }
    .end annotation

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    iput-object p1, p0, Lcom/reandroid/utils/collection/ArraySupplierIterator;->supplier:Lcom/reandroid/common/ArraySupplier;

    .line 31
    iput p2, p0, Lcom/reandroid/utils/collection/ArraySupplierIterator;->mStart:I

    .line 32
    iput p3, p0, Lcom/reandroid/utils/collection/ArraySupplierIterator;->mLength:I

    return-void
.end method

.method private getLength()I
    .locals 1

    .line 56
    iget v0, p0, Lcom/reandroid/utils/collection/ArraySupplierIterator;->mLength:I

    if-gez v0, :cond_0

    .line 57
    iget-object p0, p0, Lcom/reandroid/utils/collection/ArraySupplierIterator;->supplier:Lcom/reandroid/common/ArraySupplier;

    invoke-interface {p0}, Lcom/reandroid/common/ArraySupplier;->getCount()I

    move-result p0

    return p0

    :cond_0
    return v0
.end method

.method public static of(Lcom/reandroid/common/ArraySupplier;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/reandroid/common/ArraySupplier<",
            "+TT1;>;)",
            "Ljava/util/Iterator<",
            "TT1;>;"
        }
    .end annotation

    if-eqz p0, :cond_0

    .line 63
    invoke-interface {p0}, Lcom/reandroid/common/ArraySupplier;->getCount()I

    move-result v0

    if-eqz v0, :cond_0

    .line 66
    new-instance v0, Lcom/reandroid/utils/collection/ArraySupplierIterator;

    invoke-direct {v0, p0}, Lcom/reandroid/utils/collection/ArraySupplierIterator;-><init>(Lcom/reandroid/common/ArraySupplier;)V

    return-object v0

    .line 64
    :cond_0
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0
.end method

.method public static of(Lcom/reandroid/common/ArraySupplier;II)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/reandroid/common/ArraySupplier<",
            "+TT1;>;II)",
            "Ljava/util/Iterator<",
            "TT1;>;"
        }
    .end annotation

    if-eqz p0, :cond_0

    if-lez p2, :cond_0

    .line 69
    invoke-interface {p0}, Lcom/reandroid/common/ArraySupplier;->getCount()I

    move-result v0

    if-eqz v0, :cond_0

    .line 72
    new-instance v0, Lcom/reandroid/utils/collection/ArraySupplierIterator;

    invoke-direct {v0, p0, p1, p2}, Lcom/reandroid/utils/collection/ArraySupplierIterator;-><init>(Lcom/reandroid/common/ArraySupplier;II)V

    return-object v0

    .line 70
    :cond_0
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public getRemainingSize()I
    .locals 1

    .line 40
    invoke-direct {p0}, Lcom/reandroid/utils/collection/ArraySupplierIterator;->getLength()I

    move-result v0

    iget p0, p0, Lcom/reandroid/utils/collection/ArraySupplierIterator;->index:I

    sub-int/2addr v0, p0

    return v0
.end method

.method public hasNext()Z
    .locals 1

    .line 45
    iget v0, p0, Lcom/reandroid/utils/collection/ArraySupplierIterator;->index:I

    invoke-direct {p0}, Lcom/reandroid/utils/collection/ArraySupplierIterator;->getLength()I

    move-result p0

    if-ge v0, p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public next()Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 49
    iget v0, p0, Lcom/reandroid/utils/collection/ArraySupplierIterator;->mStart:I

    iget v1, p0, Lcom/reandroid/utils/collection/ArraySupplierIterator;->index:I

    add-int/2addr v0, v1

    add-int/lit8 v1, v1, 0x1

    .line 50
    iput v1, p0, Lcom/reandroid/utils/collection/ArraySupplierIterator;->index:I

    .line 51
    iget-object p0, p0, Lcom/reandroid/utils/collection/ArraySupplierIterator;->supplier:Lcom/reandroid/common/ArraySupplier;

    invoke-interface {p0, v0}, Lcom/reandroid/common/ArraySupplier;->get(I)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
