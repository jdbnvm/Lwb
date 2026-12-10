.class Lorg/jf/dexlib2/dexbacked/util/EncodedArrayItemIterator$EncodedArrayItemIteratorImpl;
.super Lorg/jf/dexlib2/dexbacked/util/EncodedArrayItemIterator;
.source "EncodedArrayItemIterator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jf/dexlib2/dexbacked/util/EncodedArrayItemIterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "EncodedArrayItemIteratorImpl"
.end annotation


# instance fields
.field private final dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

.field private index:I

.field private final reader:Lorg/jf/dexlib2/dexbacked/DexReader;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/jf/dexlib2/dexbacked/DexReader<",
            "*>;"
        }
    .end annotation
.end field

.field private final size:I


# direct methods
.method public constructor <init>(Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;I)V
    .locals 1

    .line 75
    invoke-direct {p0}, Lorg/jf/dexlib2/dexbacked/util/EncodedArrayItemIterator;-><init>()V

    const/4 v0, 0x0

    .line 73
    iput v0, p0, Lorg/jf/dexlib2/dexbacked/util/EncodedArrayItemIterator$EncodedArrayItemIteratorImpl;->index:I

    .line 76
    iput-object p1, p0, Lorg/jf/dexlib2/dexbacked/util/EncodedArrayItemIterator$EncodedArrayItemIteratorImpl;->dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    .line 77
    invoke-virtual {p1}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->getDataBuffer()Lorg/jf/dexlib2/dexbacked/DexBuffer;

    move-result-object p1

    invoke-virtual {p1, p2}, Lorg/jf/dexlib2/dexbacked/DexBuffer;->readerAt(I)Lorg/jf/dexlib2/dexbacked/DexReader;

    move-result-object p1

    iput-object p1, p0, Lorg/jf/dexlib2/dexbacked/util/EncodedArrayItemIterator$EncodedArrayItemIteratorImpl;->reader:Lorg/jf/dexlib2/dexbacked/DexReader;

    .line 78
    invoke-virtual {p1}, Lorg/jf/dexlib2/dexbacked/DexReader;->readSmallUleb128()I

    move-result p1

    iput p1, p0, Lorg/jf/dexlib2/dexbacked/util/EncodedArrayItemIterator$EncodedArrayItemIteratorImpl;->size:I

    return-void
.end method


# virtual methods
.method public getItemCount()I
    .locals 0

    .line 105
    iget p0, p0, Lorg/jf/dexlib2/dexbacked/util/EncodedArrayItemIterator$EncodedArrayItemIteratorImpl;->size:I

    return p0
.end method

.method public getNextOrNull()Lorg/jf/dexlib2/iface/value/EncodedValue;
    .locals 2

    .line 83
    iget v0, p0, Lorg/jf/dexlib2/dexbacked/util/EncodedArrayItemIterator$EncodedArrayItemIteratorImpl;->index:I

    iget v1, p0, Lorg/jf/dexlib2/dexbacked/util/EncodedArrayItemIterator$EncodedArrayItemIteratorImpl;->size:I

    if-ge v0, v1, :cond_0

    add-int/lit8 v0, v0, 0x1

    .line 84
    iput v0, p0, Lorg/jf/dexlib2/dexbacked/util/EncodedArrayItemIterator$EncodedArrayItemIteratorImpl;->index:I

    .line 85
    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/util/EncodedArrayItemIterator$EncodedArrayItemIteratorImpl;->dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    iget-object p0, p0, Lorg/jf/dexlib2/dexbacked/util/EncodedArrayItemIterator$EncodedArrayItemIteratorImpl;->reader:Lorg/jf/dexlib2/dexbacked/DexReader;

    invoke-static {v0, p0}, Lorg/jf/dexlib2/dexbacked/value/DexBackedEncodedValue;->readFrom(Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;Lorg/jf/dexlib2/dexbacked/DexReader;)Lorg/jf/dexlib2/iface/value/EncodedValue;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getReaderOffset()I
    .locals 0

    .line 100
    iget-object p0, p0, Lorg/jf/dexlib2/dexbacked/util/EncodedArrayItemIterator$EncodedArrayItemIteratorImpl;->reader:Lorg/jf/dexlib2/dexbacked/DexReader;

    invoke-virtual {p0}, Lorg/jf/dexlib2/dexbacked/DexReader;->getOffset()I

    move-result p0

    return p0
.end method

.method public skipNext()V
    .locals 2

    .line 92
    iget v0, p0, Lorg/jf/dexlib2/dexbacked/util/EncodedArrayItemIterator$EncodedArrayItemIteratorImpl;->index:I

    iget v1, p0, Lorg/jf/dexlib2/dexbacked/util/EncodedArrayItemIterator$EncodedArrayItemIteratorImpl;->size:I

    if-ge v0, v1, :cond_0

    add-int/lit8 v0, v0, 0x1

    .line 93
    iput v0, p0, Lorg/jf/dexlib2/dexbacked/util/EncodedArrayItemIterator$EncodedArrayItemIteratorImpl;->index:I

    .line 94
    iget-object p0, p0, Lorg/jf/dexlib2/dexbacked/util/EncodedArrayItemIterator$EncodedArrayItemIteratorImpl;->reader:Lorg/jf/dexlib2/dexbacked/DexReader;

    invoke-static {p0}, Lorg/jf/dexlib2/dexbacked/value/DexBackedEncodedValue;->skipFrom(Lorg/jf/dexlib2/dexbacked/DexReader;)V

    :cond_0
    return-void
.end method
