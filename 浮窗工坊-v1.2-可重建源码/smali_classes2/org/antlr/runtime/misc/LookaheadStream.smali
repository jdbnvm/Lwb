.class public abstract Lorg/antlr/runtime/misc/LookaheadStream;
.super Lorg/antlr/runtime/misc/FastQueue;
.source "LookaheadStream.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Lorg/antlr/runtime/misc/FastQueue<",
        "TT;>;"
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z = false

.field public static final UNINITIALIZED_EOF_ELEMENT_INDEX:I = 0x7fffffff


# instance fields
.field protected currentElementIndex:I

.field public eof:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field

.field protected lastMarker:I

.field protected markDepth:I

.field protected prevElement:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 36
    invoke-direct {p0}, Lorg/antlr/runtime/misc/FastQueue;-><init>()V

    const/4 v0, 0x0

    .line 42
    iput v0, p0, Lorg/antlr/runtime/misc/LookaheadStream;->currentElementIndex:I

    const/4 v1, 0x0

    .line 52
    iput-object v1, p0, Lorg/antlr/runtime/misc/LookaheadStream;->eof:Ljava/lang/Object;

    .line 58
    iput v0, p0, Lorg/antlr/runtime/misc/LookaheadStream;->markDepth:I

    return-void
.end method


# virtual methods
.method protected LB(I)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TT;"
        }
    .end annotation

    .line 191
    iget v0, p0, Lorg/antlr/runtime/misc/LookaheadStream;->p:I

    sub-int/2addr v0, p1

    const/4 p1, -0x1

    if-ne v0, p1, :cond_0

    .line 193
    iget-object p0, p0, Lorg/antlr/runtime/misc/LookaheadStream;->prevElement:Ljava/lang/Object;

    return-object p0

    :cond_0
    if-ltz v0, :cond_1

    .line 199
    iget-object p0, p0, Lorg/antlr/runtime/misc/LookaheadStream;->data:Ljava/util/List;

    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_1
    if-ge v0, p1, :cond_2

    .line 203
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string p1, "can\'t look more than one token before the beginning of this stream\'s buffer"

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 206
    :cond_2
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string p1, "can\'t look past the end of this stream\'s buffer using LB(int)"

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public LT(I)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TT;"
        }
    .end annotation

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    if-gez p1, :cond_1

    neg-int p1, p1

    .line 127
    invoke-virtual {p0, p1}, Lorg/antlr/runtime/misc/LookaheadStream;->LB(I)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 129
    :cond_1
    invoke-virtual {p0, p1}, Lorg/antlr/runtime/misc/LookaheadStream;->syncAhead(I)V

    .line 130
    iget v0, p0, Lorg/antlr/runtime/misc/LookaheadStream;->p:I

    add-int/2addr v0, p1

    add-int/lit8 v0, v0, -0x1

    iget-object v1, p0, Lorg/antlr/runtime/misc/LookaheadStream;->data:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-le v0, v1, :cond_2

    iget-object p0, p0, Lorg/antlr/runtime/misc/LookaheadStream;->eof:Ljava/lang/Object;

    return-object p0

    :cond_2
    add-int/lit8 p1, p1, -0x1

    .line 131
    invoke-virtual {p0, p1}, Lorg/antlr/runtime/misc/LookaheadStream;->elementAt(I)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public consume()V
    .locals 2

    const/4 v0, 0x1

    .line 96
    invoke-virtual {p0, v0}, Lorg/antlr/runtime/misc/LookaheadStream;->syncAhead(I)V

    .line 97
    invoke-virtual {p0}, Lorg/antlr/runtime/misc/LookaheadStream;->remove()Ljava/lang/Object;

    .line 98
    iget v1, p0, Lorg/antlr/runtime/misc/LookaheadStream;->currentElementIndex:I

    add-int/2addr v1, v0

    iput v1, p0, Lorg/antlr/runtime/misc/LookaheadStream;->currentElementIndex:I

    return-void
.end method

.method public fill(I)V
    .locals 3

    const/4 v0, 0x1

    :goto_0
    if-gt v0, p1, :cond_1

    .line 113
    invoke-virtual {p0}, Lorg/antlr/runtime/misc/LookaheadStream;->nextElement()Ljava/lang/Object;

    move-result-object v1

    .line 114
    invoke-virtual {p0, v1}, Lorg/antlr/runtime/misc/LookaheadStream;->isEOF(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    iput-object v1, p0, Lorg/antlr/runtime/misc/LookaheadStream;->eof:Ljava/lang/Object;

    .line 115
    :cond_0
    iget-object v2, p0, Lorg/antlr/runtime/misc/LookaheadStream;->data:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public index()I
    .locals 0

    .line 134
    iget p0, p0, Lorg/antlr/runtime/misc/LookaheadStream;->currentElementIndex:I

    return p0
.end method

.method public abstract isEOF(Ljava/lang/Object;)Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)Z"
        }
    .end annotation
.end method

.method public mark()I
    .locals 1

    .line 137
    iget v0, p0, Lorg/antlr/runtime/misc/LookaheadStream;->markDepth:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/antlr/runtime/misc/LookaheadStream;->markDepth:I

    .line 138
    iget v0, p0, Lorg/antlr/runtime/misc/LookaheadStream;->p:I

    iput v0, p0, Lorg/antlr/runtime/misc/LookaheadStream;->lastMarker:I

    return v0
.end method

.method public abstract nextElement()Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation
.end method

.method public release(I)V
    .locals 0

    return-void
.end method

.method public remove()Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 83
    invoke-virtual {p0, v0}, Lorg/antlr/runtime/misc/LookaheadStream;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    .line 84
    iget v1, p0, Lorg/antlr/runtime/misc/LookaheadStream;->p:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lorg/antlr/runtime/misc/LookaheadStream;->p:I

    .line 86
    iget v1, p0, Lorg/antlr/runtime/misc/LookaheadStream;->p:I

    iget-object v2, p0, Lorg/antlr/runtime/misc/LookaheadStream;->data:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ne v1, v2, :cond_0

    iget v1, p0, Lorg/antlr/runtime/misc/LookaheadStream;->markDepth:I

    if-nez v1, :cond_0

    .line 87
    iput-object v0, p0, Lorg/antlr/runtime/misc/LookaheadStream;->prevElement:Ljava/lang/Object;

    .line 89
    invoke-virtual {p0}, Lorg/antlr/runtime/misc/LookaheadStream;->clear()V

    :cond_0
    return-object v0
.end method

.method public reset()V
    .locals 1

    .line 62
    invoke-super {p0}, Lorg/antlr/runtime/misc/FastQueue;->reset()V

    const/4 v0, 0x0

    .line 63
    iput v0, p0, Lorg/antlr/runtime/misc/LookaheadStream;->currentElementIndex:I

    .line 64
    iput v0, p0, Lorg/antlr/runtime/misc/LookaheadStream;->p:I

    const/4 v0, 0x0

    .line 65
    iput-object v0, p0, Lorg/antlr/runtime/misc/LookaheadStream;->prevElement:Ljava/lang/Object;

    return-void
.end method

.method public rewind()V
    .locals 3

    .line 155
    iget v0, p0, Lorg/antlr/runtime/misc/LookaheadStream;->p:I

    iget v1, p0, Lorg/antlr/runtime/misc/LookaheadStream;->lastMarker:I

    sub-int/2addr v0, v1

    .line 156
    iget v2, p0, Lorg/antlr/runtime/misc/LookaheadStream;->currentElementIndex:I

    sub-int/2addr v2, v0

    iput v2, p0, Lorg/antlr/runtime/misc/LookaheadStream;->currentElementIndex:I

    .line 157
    iput v1, p0, Lorg/antlr/runtime/misc/LookaheadStream;->p:I

    return-void
.end method

.method public rewind(I)V
    .locals 2

    .line 147
    iget v0, p0, Lorg/antlr/runtime/misc/LookaheadStream;->markDepth:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lorg/antlr/runtime/misc/LookaheadStream;->markDepth:I

    .line 148
    iget v0, p0, Lorg/antlr/runtime/misc/LookaheadStream;->p:I

    sub-int/2addr v0, p1

    .line 149
    iget v1, p0, Lorg/antlr/runtime/misc/LookaheadStream;->currentElementIndex:I

    sub-int/2addr v1, v0

    iput v1, p0, Lorg/antlr/runtime/misc/LookaheadStream;->currentElementIndex:I

    .line 150
    iput p1, p0, Lorg/antlr/runtime/misc/LookaheadStream;->p:I

    return-void
.end method

.method public seek(I)V
    .locals 2

    if-ltz p1, :cond_1

    .line 179
    iget v0, p0, Lorg/antlr/runtime/misc/LookaheadStream;->currentElementIndex:I

    sub-int/2addr v0, p1

    .line 180
    iget v1, p0, Lorg/antlr/runtime/misc/LookaheadStream;->p:I

    sub-int/2addr v1, v0

    if-ltz v1, :cond_0

    .line 184
    iget v1, p0, Lorg/antlr/runtime/misc/LookaheadStream;->p:I

    sub-int/2addr v1, v0

    iput v1, p0, Lorg/antlr/runtime/misc/LookaheadStream;->p:I

    .line 185
    iput p1, p0, Lorg/antlr/runtime/misc/LookaheadStream;->currentElementIndex:I

    return-void

    .line 181
    :cond_0
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string p1, "can\'t seek before the beginning of this stream\'s buffer"

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 176
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "can\'t seek before the beginning of the input"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public size()I
    .locals 1

    .line 121
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string v0, "streams are of unknown size"

    invoke-direct {p0, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method protected syncAhead(I)V
    .locals 1

    .line 106
    iget v0, p0, Lorg/antlr/runtime/misc/LookaheadStream;->p:I

    add-int/2addr v0, p1

    add-int/lit8 v0, v0, -0x1

    iget-object p1, p0, Lorg/antlr/runtime/misc/LookaheadStream;->data:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    sub-int/2addr v0, p1

    add-int/lit8 v0, v0, 0x1

    if-lez v0, :cond_0

    .line 107
    invoke-virtual {p0, v0}, Lorg/antlr/runtime/misc/LookaheadStream;->fill(I)V

    :cond_0
    return-void
.end method
