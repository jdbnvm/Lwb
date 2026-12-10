.class public abstract Lorg/jf/dexlib2/dexbacked/util/VariableSizeIterator;
.super Ljava/lang/Object;
.source "VariableSizeIterator.java"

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
.field private index:I

.field private final reader:Lorg/jf/dexlib2/dexbacked/DexReader;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/jf/dexlib2/dexbacked/DexReader<",
            "*>;"
        }
    .end annotation
.end field

.field protected final size:I


# direct methods
.method protected constructor <init>(Lorg/jf/dexlib2/dexbacked/DexBuffer;II)V
    .locals 0

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    invoke-virtual {p1, p2}, Lorg/jf/dexlib2/dexbacked/DexBuffer;->readerAt(I)Lorg/jf/dexlib2/dexbacked/DexReader;

    move-result-object p1

    iput-object p1, p0, Lorg/jf/dexlib2/dexbacked/util/VariableSizeIterator;->reader:Lorg/jf/dexlib2/dexbacked/DexReader;

    .line 50
    iput p3, p0, Lorg/jf/dexlib2/dexbacked/util/VariableSizeIterator;->size:I

    return-void
.end method

.method protected constructor <init>(Lorg/jf/dexlib2/dexbacked/DexReader;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jf/dexlib2/dexbacked/DexReader<",
            "*>;I)V"
        }
    .end annotation

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 54
    iput-object p1, p0, Lorg/jf/dexlib2/dexbacked/util/VariableSizeIterator;->reader:Lorg/jf/dexlib2/dexbacked/DexReader;

    .line 55
    iput p2, p0, Lorg/jf/dexlib2/dexbacked/util/VariableSizeIterator;->size:I

    return-void
.end method


# virtual methods
.method public getReaderOffset()I
    .locals 0

    .line 68
    iget-object p0, p0, Lorg/jf/dexlib2/dexbacked/util/VariableSizeIterator;->reader:Lorg/jf/dexlib2/dexbacked/DexReader;

    invoke-virtual {p0}, Lorg/jf/dexlib2/dexbacked/DexReader;->getOffset()I

    move-result p0

    return p0
.end method

.method public hasNext()Z
    .locals 1

    .line 73
    iget v0, p0, Lorg/jf/dexlib2/dexbacked/util/VariableSizeIterator;->index:I

    iget p0, p0, Lorg/jf/dexlib2/dexbacked/util/VariableSizeIterator;->size:I

    if-ge v0, p0, :cond_0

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

    .line 78
    iget v0, p0, Lorg/jf/dexlib2/dexbacked/util/VariableSizeIterator;->index:I

    iget v1, p0, Lorg/jf/dexlib2/dexbacked/util/VariableSizeIterator;->size:I

    if-ge v0, v1, :cond_0

    .line 81
    iget-object v1, p0, Lorg/jf/dexlib2/dexbacked/util/VariableSizeIterator;->reader:Lorg/jf/dexlib2/dexbacked/DexReader;

    add-int/lit8 v2, v0, 0x1

    iput v2, p0, Lorg/jf/dexlib2/dexbacked/util/VariableSizeIterator;->index:I

    invoke-virtual {p0, v1, v0}, Lorg/jf/dexlib2/dexbacked/util/VariableSizeIterator;->readNextItem(Lorg/jf/dexlib2/dexbacked/DexReader;I)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 79
    :cond_0
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0
.end method

.method protected abstract readNextItem(Lorg/jf/dexlib2/dexbacked/DexReader;I)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jf/dexlib2/dexbacked/DexReader<",
            "*>;I)TT;"
        }
    .end annotation
.end method

.method public remove()V
    .locals 0

    .line 85
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0
.end method
