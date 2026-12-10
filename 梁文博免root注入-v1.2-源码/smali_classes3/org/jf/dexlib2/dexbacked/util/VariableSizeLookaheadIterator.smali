.class public abstract Lorg/jf/dexlib2/dexbacked/util/VariableSizeLookaheadIterator;
.super Lorg/jf/util/collection/AbstractIterator;

# interfaces
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Lorg/jf/util/collection/AbstractIterator<",
        "TT;>;",
        "Ljava/util/Iterator<",
        "TT;>;"
    }
.end annotation


# instance fields
.field private final reader:Lorg/jf/dexlib2/dexbacked/DexReader;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/jf/dexlib2/dexbacked/DexReader<",
            "*>;"
        }
    .end annotation
.end field


# direct methods
.method protected constructor <init>(Lorg/jf/dexlib2/dexbacked/DexBuffer;I)V
    .locals 0

    invoke-direct {p0}, Lorg/jf/util/collection/AbstractIterator;-><init>()V

    invoke-virtual {p1, p2}, Lorg/jf/dexlib2/dexbacked/DexBuffer;->readerAt(I)Lorg/jf/dexlib2/dexbacked/DexReader;

    move-result-object p1

    iput-object p1, p0, Lorg/jf/dexlib2/dexbacked/util/VariableSizeLookaheadIterator;->reader:Lorg/jf/dexlib2/dexbacked/DexReader;

    return-void
.end method


# virtual methods
.method public computeNext()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/util/VariableSizeLookaheadIterator;->reader:Lorg/jf/dexlib2/dexbacked/DexReader;

    invoke-virtual {p0, v0}, Lorg/jf/dexlib2/dexbacked/util/VariableSizeLookaheadIterator;->readNextItem(Lorg/jf/dexlib2/dexbacked/DexReader;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final getReaderOffset()I
    .locals 0

    iget-object p0, p0, Lorg/jf/dexlib2/dexbacked/util/VariableSizeLookaheadIterator;->reader:Lorg/jf/dexlib2/dexbacked/DexReader;

    invoke-virtual {p0}, Lorg/jf/dexlib2/dexbacked/DexReader;->getOffset()I

    move-result p0

    return p0
.end method

.method protected abstract readNextItem(Lorg/jf/dexlib2/dexbacked/DexReader;)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jf/dexlib2/dexbacked/DexReader<",
            "*>;)TT;"
        }
    .end annotation
.end method
