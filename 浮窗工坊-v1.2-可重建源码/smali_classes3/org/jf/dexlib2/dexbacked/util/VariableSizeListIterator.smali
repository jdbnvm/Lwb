.class public abstract Lorg/jf/dexlib2/dexbacked/util/VariableSizeListIterator;
.super Ljava/lang/Object;
.source "VariableSizeListIterator.java"

# interfaces
.implements Ljava/util/ListIterator;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/util/ListIterator<",
        "TT;>;"
    }
.end annotation


# instance fields
.field private index:I

.field private reader:Lorg/jf/dexlib2/dexbacked/DexReader;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/jf/dexlib2/dexbacked/DexReader<",
            "+",
            "Lorg/jf/dexlib2/dexbacked/DexBuffer;",
            ">;"
        }
    .end annotation
.end field

.field protected final size:I

.field private final startOffset:I


# direct methods
.method protected constructor <init>(Lorg/jf/dexlib2/dexbacked/DexBuffer;II)V
    .locals 0

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 50
    invoke-virtual {p1, p2}, Lorg/jf/dexlib2/dexbacked/DexBuffer;->readerAt(I)Lorg/jf/dexlib2/dexbacked/DexReader;

    move-result-object p1

    iput-object p1, p0, Lorg/jf/dexlib2/dexbacked/util/VariableSizeListIterator;->reader:Lorg/jf/dexlib2/dexbacked/DexReader;

    .line 51
    iput p2, p0, Lorg/jf/dexlib2/dexbacked/util/VariableSizeListIterator;->startOffset:I

    .line 52
    iput p3, p0, Lorg/jf/dexlib2/dexbacked/util/VariableSizeListIterator;->size:I

    return-void
.end method


# virtual methods
.method public add(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 112
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0
.end method

.method public getReaderOffset()I
    .locals 0

    .line 65
    iget-object p0, p0, Lorg/jf/dexlib2/dexbacked/util/VariableSizeListIterator;->reader:Lorg/jf/dexlib2/dexbacked/DexReader;

    invoke-virtual {p0}, Lorg/jf/dexlib2/dexbacked/DexReader;->getOffset()I

    move-result p0

    return p0
.end method

.method public hasNext()Z
    .locals 1

    .line 70
    iget v0, p0, Lorg/jf/dexlib2/dexbacked/util/VariableSizeListIterator;->index:I

    iget p0, p0, Lorg/jf/dexlib2/dexbacked/util/VariableSizeListIterator;->size:I

    if-ge v0, p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public hasPrevious()Z
    .locals 0

    .line 83
    iget p0, p0, Lorg/jf/dexlib2/dexbacked/util/VariableSizeListIterator;->index:I

    if-lez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public next()Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 75
    iget v0, p0, Lorg/jf/dexlib2/dexbacked/util/VariableSizeListIterator;->index:I

    iget v1, p0, Lorg/jf/dexlib2/dexbacked/util/VariableSizeListIterator;->size:I

    if-ge v0, v1, :cond_0

    .line 78
    iget-object v1, p0, Lorg/jf/dexlib2/dexbacked/util/VariableSizeListIterator;->reader:Lorg/jf/dexlib2/dexbacked/DexReader;

    add-int/lit8 v2, v0, 0x1

    iput v2, p0, Lorg/jf/dexlib2/dexbacked/util/VariableSizeListIterator;->index:I

    invoke-virtual {p0, v1, v0}, Lorg/jf/dexlib2/dexbacked/util/VariableSizeListIterator;->readNextItem(Lorg/jf/dexlib2/dexbacked/DexReader;I)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 76
    :cond_0
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0
.end method

.method public nextIndex()I
    .locals 0

    .line 99
    iget p0, p0, Lorg/jf/dexlib2/dexbacked/util/VariableSizeListIterator;->index:I

    return p0
.end method

.method public previous()Ljava/lang/Object;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 88
    iget v0, p0, Lorg/jf/dexlib2/dexbacked/util/VariableSizeListIterator;->index:I

    add-int/lit8 v0, v0, -0x1

    .line 89
    iget-object v1, p0, Lorg/jf/dexlib2/dexbacked/util/VariableSizeListIterator;->reader:Lorg/jf/dexlib2/dexbacked/DexReader;

    iget v2, p0, Lorg/jf/dexlib2/dexbacked/util/VariableSizeListIterator;->startOffset:I

    invoke-virtual {v1, v2}, Lorg/jf/dexlib2/dexbacked/DexReader;->setOffset(I)V

    const/4 v1, 0x0

    .line 90
    iput v1, p0, Lorg/jf/dexlib2/dexbacked/util/VariableSizeListIterator;->index:I

    .line 91
    :goto_0
    iget v1, p0, Lorg/jf/dexlib2/dexbacked/util/VariableSizeListIterator;->index:I

    .line 94
    iget-object v2, p0, Lorg/jf/dexlib2/dexbacked/util/VariableSizeListIterator;->reader:Lorg/jf/dexlib2/dexbacked/DexReader;

    if-ge v1, v0, :cond_0

    add-int/lit8 v3, v1, 0x1

    .line 92
    iput v3, p0, Lorg/jf/dexlib2/dexbacked/util/VariableSizeListIterator;->index:I

    invoke-virtual {p0, v2, v1}, Lorg/jf/dexlib2/dexbacked/util/VariableSizeListIterator;->readNextItem(Lorg/jf/dexlib2/dexbacked/DexReader;I)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    add-int/lit8 v0, v1, 0x1

    .line 94
    iput v0, p0, Lorg/jf/dexlib2/dexbacked/util/VariableSizeListIterator;->index:I

    invoke-virtual {p0, v2, v1}, Lorg/jf/dexlib2/dexbacked/util/VariableSizeListIterator;->readNextItem(Lorg/jf/dexlib2/dexbacked/DexReader;I)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public previousIndex()I
    .locals 0

    .line 104
    iget p0, p0, Lorg/jf/dexlib2/dexbacked/util/VariableSizeListIterator;->index:I

    add-int/lit8 p0, p0, -0x1

    return p0
.end method

.method protected abstract readNextItem(Lorg/jf/dexlib2/dexbacked/DexReader;I)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jf/dexlib2/dexbacked/DexReader<",
            "+",
            "Lorg/jf/dexlib2/dexbacked/DexBuffer;",
            ">;I)TT;"
        }
    .end annotation
.end method

.method public remove()V
    .locals 0

    .line 108
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0
.end method

.method public set(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 110
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0
.end method
