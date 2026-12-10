.class public Lcom/reandroid/apkeditor/utils/CyclicIterator;
.super Ljava/lang/Object;
.source "CyclicIterator.java"

# interfaces
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/util/Iterator<",
        "TT;>;"
    }
.end annotation


# instance fields
.field private count:I

.field private cycleCount:I

.field private final elements:[Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[TT;"
        }
    .end annotation
.end field

.field private mIndex:I


# direct methods
.method public constructor <init>([Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([TT;)V"
        }
    .end annotation

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_0

    .line 28
    array-length v0, p1

    if-eqz v0, :cond_0

    .line 31
    iput-object p1, p0, Lcom/reandroid/apkeditor/utils/CyclicIterator;->elements:[Ljava/lang/Object;

    return-void

    .line 29
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Elements can not be empty"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public getCycleCount()I
    .locals 0

    .line 64
    iget p0, p0, Lcom/reandroid/apkeditor/utils/CyclicIterator;->cycleCount:I

    return p0
.end method

.method public getIndex()I
    .locals 0

    .line 60
    iget p0, p0, Lcom/reandroid/apkeditor/utils/CyclicIterator;->mIndex:I

    return p0
.end method

.method public hasNext()Z
    .locals 0

    .line 35
    iget-object p0, p0, Lcom/reandroid/apkeditor/utils/CyclicIterator;->elements:[Ljava/lang/Object;

    array-length p0, p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public length()I
    .locals 0

    .line 56
    iget-object p0, p0, Lcom/reandroid/apkeditor/utils/CyclicIterator;->elements:[Ljava/lang/Object;

    array-length p0, p0

    return p0
.end method

.method public next()Ljava/lang/Object;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 40
    iget v0, p0, Lcom/reandroid/apkeditor/utils/CyclicIterator;->mIndex:I

    .line 41
    iget-object v1, p0, Lcom/reandroid/apkeditor/utils/CyclicIterator;->elements:[Ljava/lang/Object;

    aget-object v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    .line 43
    array-length v1, v1

    const/4 v3, 0x0

    if-lt v0, v1, :cond_0

    move v0, v3

    .line 47
    :cond_0
    iput v0, p0, Lcom/reandroid/apkeditor/utils/CyclicIterator;->mIndex:I

    .line 48
    iget v0, p0, Lcom/reandroid/apkeditor/utils/CyclicIterator;->count:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/reandroid/apkeditor/utils/CyclicIterator;->count:I

    if-lt v0, v1, :cond_1

    .line 50
    iput v3, p0, Lcom/reandroid/apkeditor/utils/CyclicIterator;->count:I

    .line 51
    iget v0, p0, Lcom/reandroid/apkeditor/utils/CyclicIterator;->cycleCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/reandroid/apkeditor/utils/CyclicIterator;->cycleCount:I

    :cond_1
    return-object v2
.end method

.method public resetCycleCount()V
    .locals 1

    const/4 v0, 0x0

    .line 67
    iput v0, p0, Lcom/reandroid/apkeditor/utils/CyclicIterator;->cycleCount:I

    .line 68
    iput v0, p0, Lcom/reandroid/apkeditor/utils/CyclicIterator;->count:I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 73
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "[cycle = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/apkeditor/utils/CyclicIterator;->getCycleCount()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ": "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/apkeditor/utils/CyclicIterator;->getIndex()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 74
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/utils/CyclicIterator;->length()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "] "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/reandroid/apkeditor/utils/CyclicIterator;->elements:[Ljava/lang/Object;

    iget p0, p0, Lcom/reandroid/apkeditor/utils/CyclicIterator;->mIndex:I

    aget-object p0, v1, p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
