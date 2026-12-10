.class public Lorg/antlr/runtime/tree/CommonTreeNodeStream;
.super Lorg/antlr/runtime/misc/LookaheadStream;
.source "CommonTreeNodeStream.java"

# interfaces
.implements Lorg/antlr/runtime/tree/TreeNodeStream;
.implements Lorg/antlr/runtime/tree/PositionTrackingStream;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/antlr/runtime/misc/LookaheadStream<",
        "Ljava/lang/Object;",
        ">;",
        "Lorg/antlr/runtime/tree/TreeNodeStream;",
        "Lorg/antlr/runtime/tree/PositionTrackingStream<",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation


# static fields
.field public static final DEFAULT_INITIAL_BUFFER_SIZE:I = 0x64

.field public static final INITIAL_CALL_STACK_SIZE:I = 0xa


# instance fields
.field adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

.field protected calls:Lorg/antlr/runtime/misc/IntArray;

.field protected hasNilRoot:Z

.field protected it:Lorg/antlr/runtime/tree/TreeIterator;

.field protected level:I

.field protected previousLocationElement:Ljava/lang/Object;

.field protected root:Ljava/lang/Object;

.field protected tokens:Lorg/antlr/runtime/TokenStream;


# direct methods
.method public constructor <init>(Ljava/lang/Object;)V
    .locals 1

    .line 73
    new-instance v0, Lorg/antlr/runtime/tree/CommonTreeAdaptor;

    invoke-direct {v0}, Lorg/antlr/runtime/tree/CommonTreeAdaptor;-><init>()V

    invoke-direct {p0, v0, p1}, Lorg/antlr/runtime/tree/CommonTreeNodeStream;-><init>(Lorg/antlr/runtime/tree/TreeAdaptor;Ljava/lang/Object;)V

    return-void
.end method

.method public constructor <init>(Lorg/antlr/runtime/tree/TreeAdaptor;Ljava/lang/Object;)V
    .locals 1

    .line 76
    invoke-direct {p0}, Lorg/antlr/runtime/misc/LookaheadStream;-><init>()V

    const/4 v0, 0x0

    .line 56
    iput-boolean v0, p0, Lorg/antlr/runtime/tree/CommonTreeNodeStream;->hasNilRoot:Z

    .line 59
    iput v0, p0, Lorg/antlr/runtime/tree/CommonTreeNodeStream;->level:I

    .line 77
    iput-object p2, p0, Lorg/antlr/runtime/tree/CommonTreeNodeStream;->root:Ljava/lang/Object;

    .line 78
    iput-object p1, p0, Lorg/antlr/runtime/tree/CommonTreeNodeStream;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    .line 79
    new-instance p2, Lorg/antlr/runtime/tree/TreeIterator;

    iget-object v0, p0, Lorg/antlr/runtime/tree/CommonTreeNodeStream;->root:Ljava/lang/Object;

    invoke-direct {p2, p1, v0}, Lorg/antlr/runtime/tree/TreeIterator;-><init>(Lorg/antlr/runtime/tree/TreeAdaptor;Ljava/lang/Object;)V

    iput-object p2, p0, Lorg/antlr/runtime/tree/CommonTreeNodeStream;->it:Lorg/antlr/runtime/tree/TreeIterator;

    return-void
.end method


# virtual methods
.method public LA(I)I
    .locals 1

    .line 151
    iget-object v0, p0, Lorg/antlr/runtime/tree/CommonTreeNodeStream;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    invoke-virtual {p0, p1}, Lorg/antlr/runtime/tree/CommonTreeNodeStream;->LT(I)Ljava/lang/Object;

    move-result-object p0

    invoke-interface {v0, p0}, Lorg/antlr/runtime/tree/TreeAdaptor;->getType(Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public get(I)Ljava/lang/Object;
    .locals 0

    .line 147
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string p1, "Absolute node indexes are meaningless in an unbuffered stream"

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public getKnownPositionElement(Z)Ljava/lang/Object;
    .locals 2

    .line 182
    iget-object v0, p0, Lorg/antlr/runtime/tree/CommonTreeNodeStream;->data:Ljava/util/List;

    iget v1, p0, Lorg/antlr/runtime/tree/CommonTreeNodeStream;->p:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    .line 183
    invoke-virtual {p0, v0}, Lorg/antlr/runtime/tree/CommonTreeNodeStream;->hasPositionInformation(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-object v0

    :cond_0
    if-nez p1, :cond_1

    const/4 p0, 0x0

    return-object p0

    .line 191
    :cond_1
    iget p1, p0, Lorg/antlr/runtime/tree/CommonTreeNodeStream;->p:I

    add-int/lit8 p1, p1, -0x1

    :goto_0
    if-ltz p1, :cond_3

    .line 192
    iget-object v0, p0, Lorg/antlr/runtime/tree/CommonTreeNodeStream;->data:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    .line 193
    invoke-virtual {p0, v0}, Lorg/antlr/runtime/tree/CommonTreeNodeStream;->hasPositionInformation(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    return-object v0

    :cond_2
    add-int/lit8 p1, p1, -0x1

    goto :goto_0

    .line 198
    :cond_3
    iget-object p0, p0, Lorg/antlr/runtime/tree/CommonTreeNodeStream;->previousLocationElement:Ljava/lang/Object;

    return-object p0
.end method

.method public getSourceName()Ljava/lang/String;
    .locals 0

    .line 133
    invoke-virtual {p0}, Lorg/antlr/runtime/tree/CommonTreeNodeStream;->getTokenStream()Lorg/antlr/runtime/TokenStream;

    move-result-object p0

    invoke-interface {p0}, Lorg/antlr/runtime/TokenStream;->getSourceName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getTokenStream()Lorg/antlr/runtime/TokenStream;
    .locals 0

    .line 136
    iget-object p0, p0, Lorg/antlr/runtime/tree/CommonTreeNodeStream;->tokens:Lorg/antlr/runtime/TokenStream;

    return-object p0
.end method

.method public getTreeAdaptor()Lorg/antlr/runtime/tree/TreeAdaptor;
    .locals 0

    .line 141
    iget-object p0, p0, Lorg/antlr/runtime/tree/CommonTreeNodeStream;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    return-object p0
.end method

.method public getTreeSource()Ljava/lang/Object;
    .locals 0

    .line 130
    iget-object p0, p0, Lorg/antlr/runtime/tree/CommonTreeNodeStream;->root:Ljava/lang/Object;

    return-object p0
.end method

.method public hasPositionInformation(Ljava/lang/Object;)Z
    .locals 0

    .line 203
    iget-object p0, p0, Lorg/antlr/runtime/tree/CommonTreeNodeStream;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    invoke-interface {p0, p1}, Lorg/antlr/runtime/tree/TreeAdaptor;->getToken(Ljava/lang/Object;)Lorg/antlr/runtime/Token;

    move-result-object p0

    const/4 p1, 0x0

    if-nez p0, :cond_0

    return p1

    .line 208
    :cond_0
    invoke-interface {p0}, Lorg/antlr/runtime/Token;->getLine()I

    move-result p0

    if-gtz p0, :cond_1

    return p1

    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method public isEOF(Ljava/lang/Object;)Z
    .locals 0

    .line 124
    iget-object p0, p0, Lorg/antlr/runtime/tree/CommonTreeNodeStream;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    invoke-interface {p0, p1}, Lorg/antlr/runtime/tree/TreeAdaptor;->getType(Ljava/lang/Object;)I

    move-result p0

    const/4 p1, -0x1

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public nextElement()Ljava/lang/Object;
    .locals 3

    .line 97
    iget-object v0, p0, Lorg/antlr/runtime/tree/CommonTreeNodeStream;->it:Lorg/antlr/runtime/tree/TreeIterator;

    invoke-virtual {v0}, Lorg/antlr/runtime/tree/TreeIterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 99
    iget-object v1, p0, Lorg/antlr/runtime/tree/CommonTreeNodeStream;->it:Lorg/antlr/runtime/tree/TreeIterator;

    iget-object v1, v1, Lorg/antlr/runtime/tree/TreeIterator;->up:Ljava/lang/Object;

    const/4 v2, 0x1

    if-ne v0, v1, :cond_0

    .line 100
    iget v1, p0, Lorg/antlr/runtime/tree/CommonTreeNodeStream;->level:I

    sub-int/2addr v1, v2

    iput v1, p0, Lorg/antlr/runtime/tree/CommonTreeNodeStream;->level:I

    if-nez v1, :cond_1

    .line 101
    iget-boolean v1, p0, Lorg/antlr/runtime/tree/CommonTreeNodeStream;->hasNilRoot:Z

    if-eqz v1, :cond_1

    iget-object p0, p0, Lorg/antlr/runtime/tree/CommonTreeNodeStream;->it:Lorg/antlr/runtime/tree/TreeIterator;

    invoke-virtual {p0}, Lorg/antlr/runtime/tree/TreeIterator;->next()Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 103
    :cond_0
    iget-object v1, p0, Lorg/antlr/runtime/tree/CommonTreeNodeStream;->it:Lorg/antlr/runtime/tree/TreeIterator;

    iget-object v1, v1, Lorg/antlr/runtime/tree/TreeIterator;->down:Ljava/lang/Object;

    if-ne v0, v1, :cond_1

    iget v1, p0, Lorg/antlr/runtime/tree/CommonTreeNodeStream;->level:I

    add-int/2addr v1, v2

    iput v1, p0, Lorg/antlr/runtime/tree/CommonTreeNodeStream;->level:I

    .line 104
    :cond_1
    iget v1, p0, Lorg/antlr/runtime/tree/CommonTreeNodeStream;->level:I

    if-nez v1, :cond_2

    iget-object v1, p0, Lorg/antlr/runtime/tree/CommonTreeNodeStream;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    invoke-interface {v1, v0}, Lorg/antlr/runtime/tree/TreeAdaptor;->isNil(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 105
    iput-boolean v2, p0, Lorg/antlr/runtime/tree/CommonTreeNodeStream;->hasNilRoot:Z

    .line 106
    iget-object v0, p0, Lorg/antlr/runtime/tree/CommonTreeNodeStream;->it:Lorg/antlr/runtime/tree/TreeIterator;

    invoke-virtual {v0}, Lorg/antlr/runtime/tree/TreeIterator;->next()Ljava/lang/Object;

    .line 107
    iget v0, p0, Lorg/antlr/runtime/tree/CommonTreeNodeStream;->level:I

    add-int/2addr v0, v2

    iput v0, p0, Lorg/antlr/runtime/tree/CommonTreeNodeStream;->level:I

    .line 108
    iget-object p0, p0, Lorg/antlr/runtime/tree/CommonTreeNodeStream;->it:Lorg/antlr/runtime/tree/TreeIterator;

    invoke-virtual {p0}, Lorg/antlr/runtime/tree/TreeIterator;->next()Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_2
    return-object v0
.end method

.method public pop()I
    .locals 1

    .line 168
    iget-object v0, p0, Lorg/antlr/runtime/tree/CommonTreeNodeStream;->calls:Lorg/antlr/runtime/misc/IntArray;

    invoke-virtual {v0}, Lorg/antlr/runtime/misc/IntArray;->pop()I

    move-result v0

    .line 169
    invoke-virtual {p0, v0}, Lorg/antlr/runtime/tree/CommonTreeNodeStream;->seek(I)V

    return v0
.end method

.method public push(I)V
    .locals 2

    .line 157
    iget-object v0, p0, Lorg/antlr/runtime/tree/CommonTreeNodeStream;->calls:Lorg/antlr/runtime/misc/IntArray;

    if-nez v0, :cond_0

    .line 158
    new-instance v0, Lorg/antlr/runtime/misc/IntArray;

    invoke-direct {v0}, Lorg/antlr/runtime/misc/IntArray;-><init>()V

    iput-object v0, p0, Lorg/antlr/runtime/tree/CommonTreeNodeStream;->calls:Lorg/antlr/runtime/misc/IntArray;

    .line 160
    :cond_0
    iget v1, p0, Lorg/antlr/runtime/tree/CommonTreeNodeStream;->p:I

    invoke-virtual {v0, v1}, Lorg/antlr/runtime/misc/IntArray;->push(I)V

    .line 161
    invoke-virtual {p0, p1}, Lorg/antlr/runtime/tree/CommonTreeNodeStream;->seek(I)V

    return-void
.end method

.method public remove()Ljava/lang/Object;
    .locals 2

    .line 115
    invoke-super {p0}, Lorg/antlr/runtime/misc/LookaheadStream;->remove()Ljava/lang/Object;

    move-result-object v0

    .line 116
    iget v1, p0, Lorg/antlr/runtime/tree/CommonTreeNodeStream;->p:I

    if-nez v1, :cond_0

    iget-object v1, p0, Lorg/antlr/runtime/tree/CommonTreeNodeStream;->prevElement:Ljava/lang/Object;

    invoke-virtual {p0, v1}, Lorg/antlr/runtime/tree/CommonTreeNodeStream;->hasPositionInformation(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 117
    iget-object v1, p0, Lorg/antlr/runtime/tree/CommonTreeNodeStream;->prevElement:Ljava/lang/Object;

    iput-object v1, p0, Lorg/antlr/runtime/tree/CommonTreeNodeStream;->previousLocationElement:Ljava/lang/Object;

    :cond_0
    return-object v0
.end method

.method public replaceChildren(Ljava/lang/Object;IILjava/lang/Object;)V
    .locals 0

    if-eqz p1, :cond_0

    .line 220
    iget-object p0, p0, Lorg/antlr/runtime/tree/CommonTreeNodeStream;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    invoke-interface {p0, p1, p2, p3, p4}, Lorg/antlr/runtime/tree/TreeAdaptor;->replaceChildren(Ljava/lang/Object;IILjava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public reset()V
    .locals 1

    .line 84
    invoke-super {p0}, Lorg/antlr/runtime/misc/LookaheadStream;->reset()V

    .line 85
    iget-object v0, p0, Lorg/antlr/runtime/tree/CommonTreeNodeStream;->it:Lorg/antlr/runtime/tree/TreeIterator;

    invoke-virtual {v0}, Lorg/antlr/runtime/tree/TreeIterator;->reset()V

    const/4 v0, 0x0

    .line 86
    iput-boolean v0, p0, Lorg/antlr/runtime/tree/CommonTreeNodeStream;->hasNilRoot:Z

    .line 87
    iput v0, p0, Lorg/antlr/runtime/tree/CommonTreeNodeStream;->level:I

    const/4 v0, 0x0

    .line 88
    iput-object v0, p0, Lorg/antlr/runtime/tree/CommonTreeNodeStream;->previousLocationElement:Ljava/lang/Object;

    .line 89
    iget-object p0, p0, Lorg/antlr/runtime/tree/CommonTreeNodeStream;->calls:Lorg/antlr/runtime/misc/IntArray;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lorg/antlr/runtime/misc/IntArray;->clear()V

    :cond_0
    return-void
.end method

.method public setTokenStream(Lorg/antlr/runtime/TokenStream;)V
    .locals 0

    .line 138
    iput-object p1, p0, Lorg/antlr/runtime/tree/CommonTreeNodeStream;->tokens:Lorg/antlr/runtime/TokenStream;

    return-void
.end method

.method public setTreeAdaptor(Lorg/antlr/runtime/tree/TreeAdaptor;)V
    .locals 0

    .line 143
    iput-object p1, p0, Lorg/antlr/runtime/tree/CommonTreeNodeStream;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    return-void
.end method

.method public setUniqueNavigationNodes(Z)V
    .locals 0

    return-void
.end method

.method public toString(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;
    .locals 0

    .line 228
    const-string p0, "n/a"

    return-object p0
.end method

.method public toTokenTypeString()Ljava/lang/String;
    .locals 4

    .line 233
    invoke-virtual {p0}, Lorg/antlr/runtime/tree/CommonTreeNodeStream;->reset()V

    .line 234
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x1

    .line 235
    invoke-virtual {p0, v1}, Lorg/antlr/runtime/tree/CommonTreeNodeStream;->LT(I)Ljava/lang/Object;

    move-result-object v2

    .line 236
    iget-object v3, p0, Lorg/antlr/runtime/tree/CommonTreeNodeStream;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    invoke-interface {v3, v2}, Lorg/antlr/runtime/tree/TreeAdaptor;->getType(Ljava/lang/Object;)I

    move-result v2

    :goto_0
    const/4 v3, -0x1

    if-eq v2, v3, :cond_0

    .line 238
    const-string v3, " "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 239
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 240
    invoke-virtual {p0}, Lorg/antlr/runtime/tree/CommonTreeNodeStream;->consume()V

    .line 241
    invoke-virtual {p0, v1}, Lorg/antlr/runtime/tree/CommonTreeNodeStream;->LT(I)Ljava/lang/Object;

    move-result-object v2

    .line 242
    iget-object v3, p0, Lorg/antlr/runtime/tree/CommonTreeNodeStream;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    invoke-interface {v3, v2}, Lorg/antlr/runtime/tree/TreeAdaptor;->getType(Ljava/lang/Object;)I

    move-result v2

    goto :goto_0

    .line 244
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
