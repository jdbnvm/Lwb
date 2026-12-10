.class public Lorg/antlr/runtime/tree/BufferedTreeNodeStream;
.super Ljava/lang/Object;
.source "BufferedTreeNodeStream.java"

# interfaces
.implements Lorg/antlr/runtime/tree/TreeNodeStream;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/antlr/runtime/tree/BufferedTreeNodeStream$StreamIterator;
    }
.end annotation


# static fields
.field public static final DEFAULT_INITIAL_BUFFER_SIZE:I = 0x64

.field public static final INITIAL_CALL_STACK_SIZE:I = 0xa


# instance fields
.field adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

.field protected calls:Lorg/antlr/runtime/misc/IntArray;

.field protected down:Ljava/lang/Object;

.field protected eof:Ljava/lang/Object;

.field protected lastMarker:I

.field protected nodes:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field protected p:I

.field protected root:Ljava/lang/Object;

.field protected tokens:Lorg/antlr/runtime/TokenStream;

.field protected uniqueNavigationNodes:Z

.field protected up:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Ljava/lang/Object;)V
    .locals 1

    .line 126
    new-instance v0, Lorg/antlr/runtime/tree/CommonTreeAdaptor;

    invoke-direct {v0}, Lorg/antlr/runtime/tree/CommonTreeAdaptor;-><init>()V

    invoke-direct {p0, v0, p1}, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;-><init>(Lorg/antlr/runtime/tree/TreeAdaptor;Ljava/lang/Object;)V

    return-void
.end method

.method public constructor <init>(Lorg/antlr/runtime/tree/TreeAdaptor;Ljava/lang/Object;)V
    .locals 1

    const/16 v0, 0x64

    .line 130
    invoke-direct {p0, p1, p2, v0}, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;-><init>(Lorg/antlr/runtime/tree/TreeAdaptor;Ljava/lang/Object;I)V

    return-void
.end method

.method public constructor <init>(Lorg/antlr/runtime/tree/TreeAdaptor;Ljava/lang/Object;I)V
    .locals 1

    .line 133
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 112
    iput-boolean v0, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->uniqueNavigationNodes:Z

    const/4 v0, -0x1

    .line 117
    iput v0, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->p:I

    .line 134
    iput-object p2, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->root:Ljava/lang/Object;

    .line 135
    iput-object p1, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    .line 136
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2, p3}, Ljava/util/ArrayList;-><init>(I)V

    iput-object p2, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->nodes:Ljava/util/List;

    const/4 p2, 0x2

    .line 137
    const-string p3, "DOWN"

    invoke-interface {p1, p2, p3}, Lorg/antlr/runtime/tree/TreeAdaptor;->create(ILjava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    iput-object p2, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->down:Ljava/lang/Object;

    const/4 p2, 0x3

    .line 138
    const-string p3, "UP"

    invoke-interface {p1, p2, p3}, Lorg/antlr/runtime/tree/TreeAdaptor;->create(ILjava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    iput-object p2, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->up:Ljava/lang/Object;

    .line 139
    const-string p2, "EOF"

    invoke-interface {p1, v0, p2}, Lorg/antlr/runtime/tree/TreeAdaptor;->create(ILjava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->eof:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public LA(I)I
    .locals 1

    .line 318
    iget-object v0, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    invoke-virtual {p0, p1}, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->LT(I)Ljava/lang/Object;

    move-result-object p0

    invoke-interface {v0, p0}, Lorg/antlr/runtime/tree/TreeAdaptor;->getType(Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method protected LB(I)Ljava/lang/Object;
    .locals 3

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 265
    :cond_0
    iget v1, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->p:I

    sub-int v2, v1, p1

    if-gez v2, :cond_1

    return-object v0

    .line 268
    :cond_1
    iget-object p0, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->nodes:Ljava/util/List;

    sub-int/2addr v1, p1

    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public LT(I)Ljava/lang/Object;
    .locals 2

    .line 223
    iget v0, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->p:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    .line 224
    invoke-virtual {p0}, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->fillBuffer()V

    :cond_0
    if-nez p1, :cond_1

    const/4 p0, 0x0

    return-object p0

    :cond_1
    if-gez p1, :cond_2

    neg-int p1, p1

    .line 230
    invoke-virtual {p0, p1}, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->LB(I)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 233
    :cond_2
    iget v0, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->p:I

    add-int/2addr v0, p1

    add-int/lit8 v0, v0, -0x1

    iget-object v1, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->nodes:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lt v0, v1, :cond_3

    .line 234
    iget-object p0, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->eof:Ljava/lang/Object;

    return-object p0

    .line 236
    :cond_3
    iget-object v0, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->nodes:Ljava/util/List;

    iget p0, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->p:I

    add-int/2addr p0, p1

    add-int/lit8 p0, p0, -0x1

    invoke-interface {v0, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method protected addNavigationNode(I)V
    .locals 2

    const/4 v0, 0x2

    if-ne p1, v0, :cond_1

    .line 195
    invoke-virtual {p0}, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->hasUniqueNavigationNodes()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 196
    iget-object p1, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    const-string v1, "DOWN"

    invoke-interface {p1, v0, v1}, Lorg/antlr/runtime/tree/TreeAdaptor;->create(ILjava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    goto :goto_0

    .line 199
    :cond_0
    iget-object p1, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->down:Ljava/lang/Object;

    goto :goto_0

    .line 203
    :cond_1
    invoke-virtual {p0}, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->hasUniqueNavigationNodes()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 204
    iget-object p1, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    const/4 v0, 0x3

    const-string v1, "UP"

    invoke-interface {p1, v0, v1}, Lorg/antlr/runtime/tree/TreeAdaptor;->create(ILjava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    goto :goto_0

    .line 207
    :cond_2
    iget-object p1, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->up:Ljava/lang/Object;

    .line 210
    :goto_0
    iget-object p0, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->nodes:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public consume()V
    .locals 2

    .line 310
    iget v0, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->p:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    .line 311
    invoke-virtual {p0}, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->fillBuffer()V

    .line 313
    :cond_0
    iget v0, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->p:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->p:I

    return-void
.end method

.method protected fillBuffer()V
    .locals 1

    .line 146
    iget-object v0, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->root:Ljava/lang/Object;

    invoke-virtual {p0, v0}, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->fillBuffer(Ljava/lang/Object;)V

    const/4 v0, 0x0

    .line 148
    iput v0, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->p:I

    return-void
.end method

.method public fillBuffer(Ljava/lang/Object;)V
    .locals 4

    .line 152
    iget-object v0, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    invoke-interface {v0, p1}, Lorg/antlr/runtime/tree/TreeAdaptor;->isNil(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 154
    iget-object v1, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->nodes:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 157
    :cond_0
    iget-object v1, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    invoke-interface {v1, p1}, Lorg/antlr/runtime/tree/TreeAdaptor;->getChildCount(Ljava/lang/Object;)I

    move-result v1

    if-nez v0, :cond_1

    if-lez v1, :cond_1

    const/4 v2, 0x2

    .line 159
    invoke-virtual {p0, v2}, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->addNavigationNode(I)V

    :cond_1
    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    .line 163
    iget-object v3, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    invoke-interface {v3, p1, v2}, Lorg/antlr/runtime/tree/TreeAdaptor;->getChild(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v3

    .line 164
    invoke-virtual {p0, v3}, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->fillBuffer(Ljava/lang/Object;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    if-nez v0, :cond_3

    if-lez v1, :cond_3

    const/4 p1, 0x3

    .line 168
    invoke-virtual {p0, p1}, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->addNavigationNode(I)V

    :cond_3
    return-void
.end method

.method public get(I)Ljava/lang/Object;
    .locals 2

    .line 215
    iget v0, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->p:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    .line 216
    invoke-virtual {p0}, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->fillBuffer()V

    .line 218
    :cond_0
    iget-object p0, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->nodes:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public getCurrentSymbol()Ljava/lang/Object;
    .locals 1

    const/4 v0, 0x1

    .line 239
    invoke-virtual {p0, v0}, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->LT(I)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method protected getNodeIndex(Ljava/lang/Object;)I
    .locals 3

    .line 176
    iget v0, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->p:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    .line 177
    invoke-virtual {p0}, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->fillBuffer()V

    :cond_0
    const/4 v0, 0x0

    .line 179
    :goto_0
    iget-object v2, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->nodes:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v0, v2, :cond_2

    .line 180
    iget-object v2, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->nodes:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, p1, :cond_1

    return v0

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    return v1
.end method

.method public getSourceName()Ljava/lang/String;
    .locals 0

    .line 278
    invoke-virtual {p0}, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->getTokenStream()Lorg/antlr/runtime/TokenStream;

    move-result-object p0

    invoke-interface {p0}, Lorg/antlr/runtime/TokenStream;->getSourceName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getTokenStream()Lorg/antlr/runtime/TokenStream;
    .locals 0

    .line 283
    iget-object p0, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->tokens:Lorg/antlr/runtime/TokenStream;

    return-object p0
.end method

.method public getTreeAdaptor()Lorg/antlr/runtime/tree/TreeAdaptor;
    .locals 0

    .line 292
    iget-object p0, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    return-object p0
.end method

.method public getTreeSource()Ljava/lang/Object;
    .locals 0

    .line 273
    iget-object p0, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->root:Ljava/lang/Object;

    return-object p0
.end method

.method public hasUniqueNavigationNodes()Z
    .locals 0

    .line 300
    iget-boolean p0, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->uniqueNavigationNodes:Z

    return p0
.end method

.method public index()I
    .locals 0

    .line 337
    iget p0, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->p:I

    return p0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 396
    iget v0, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->p:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    .line 397
    invoke-virtual {p0}, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->fillBuffer()V

    .line 399
    :cond_0
    new-instance v0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream$StreamIterator;

    invoke-direct {v0, p0}, Lorg/antlr/runtime/tree/BufferedTreeNodeStream$StreamIterator;-><init>(Lorg/antlr/runtime/tree/BufferedTreeNodeStream;)V

    return-object v0
.end method

.method public mark()I
    .locals 2

    .line 323
    iget v0, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->p:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    .line 324
    invoke-virtual {p0}, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->fillBuffer()V

    .line 326
    :cond_0
    invoke-virtual {p0}, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->index()I

    move-result v0

    iput v0, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->lastMarker:I

    return v0
.end method

.method public pop()I
    .locals 1

    .line 373
    iget-object v0, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->calls:Lorg/antlr/runtime/misc/IntArray;

    invoke-virtual {v0}, Lorg/antlr/runtime/misc/IntArray;->pop()I

    move-result v0

    .line 374
    invoke-virtual {p0, v0}, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->seek(I)V

    return v0
.end method

.method public push(I)V
    .locals 2

    .line 362
    iget-object v0, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->calls:Lorg/antlr/runtime/misc/IntArray;

    if-nez v0, :cond_0

    .line 363
    new-instance v0, Lorg/antlr/runtime/misc/IntArray;

    invoke-direct {v0}, Lorg/antlr/runtime/misc/IntArray;-><init>()V

    iput-object v0, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->calls:Lorg/antlr/runtime/misc/IntArray;

    .line 365
    :cond_0
    iget v1, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->p:I

    invoke-virtual {v0, v1}, Lorg/antlr/runtime/misc/IntArray;->push(I)V

    .line 366
    invoke-virtual {p0, p1}, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->seek(I)V

    return-void
.end method

.method public release(I)V
    .locals 0

    return-void
.end method

.method public replaceChildren(Ljava/lang/Object;IILjava/lang/Object;)V
    .locals 0

    if-eqz p1, :cond_0

    .line 407
    iget-object p0, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    invoke-interface {p0, p1, p2, p3, p4}, Lorg/antlr/runtime/tree/TreeAdaptor;->replaceChildren(Ljava/lang/Object;IILjava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public reset()V
    .locals 1

    const/4 v0, 0x0

    .line 380
    iput v0, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->p:I

    .line 381
    iput v0, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->lastMarker:I

    .line 382
    iget-object p0, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->calls:Lorg/antlr/runtime/misc/IntArray;

    if-eqz p0, :cond_0

    .line 383
    invoke-virtual {p0}, Lorg/antlr/runtime/misc/IntArray;->clear()V

    :cond_0
    return-void
.end method

.method public rewind()V
    .locals 1

    .line 347
    iget v0, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->lastMarker:I

    invoke-virtual {p0, v0}, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->seek(I)V

    return-void
.end method

.method public rewind(I)V
    .locals 0

    .line 342
    invoke-virtual {p0, p1}, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->seek(I)V

    return-void
.end method

.method public seek(I)V
    .locals 2

    .line 352
    iget v0, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->p:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    .line 353
    invoke-virtual {p0}, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->fillBuffer()V

    .line 355
    :cond_0
    iput p1, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->p:I

    return-void
.end method

.method public setTokenStream(Lorg/antlr/runtime/TokenStream;)V
    .locals 0

    .line 287
    iput-object p1, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->tokens:Lorg/antlr/runtime/TokenStream;

    return-void
.end method

.method public setTreeAdaptor(Lorg/antlr/runtime/tree/TreeAdaptor;)V
    .locals 0

    .line 296
    iput-object p1, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    return-void
.end method

.method public setUniqueNavigationNodes(Z)V
    .locals 0

    .line 305
    iput-boolean p1, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->uniqueNavigationNodes:Z

    return-void
.end method

.method public size()I
    .locals 2

    .line 389
    iget v0, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->p:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    .line 390
    invoke-virtual {p0}, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->fillBuffer()V

    .line 392
    :cond_0
    iget-object p0, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->nodes:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    return p0
.end method

.method public toString(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;
    .locals 6

    .line 441
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "toString"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    if-eqz p1, :cond_a

    if-eqz p2, :cond_a

    .line 445
    iget v0, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->p:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    .line 446
    invoke-virtual {p0}, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->fillBuffer()V

    .line 449
    :cond_0
    instance-of v0, p1, Lorg/antlr/runtime/tree/CommonTree;

    if-eqz v0, :cond_1

    .line 450
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "toString: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object v3, p1

    check-cast v3, Lorg/antlr/runtime/tree/CommonTree;

    invoke-virtual {v3}, Lorg/antlr/runtime/tree/CommonTree;->getToken()Lorg/antlr/runtime/Token;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    goto :goto_0

    .line 452
    :cond_1
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v0, p1}, Ljava/io/PrintStream;->println(Ljava/lang/Object;)V

    .line 453
    :goto_0
    instance-of v0, p2, Lorg/antlr/runtime/tree/CommonTree;

    if-eqz v0, :cond_2

    .line 454
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    move-object v2, p2

    check-cast v2, Lorg/antlr/runtime/tree/CommonTree;

    invoke-virtual {v2}, Lorg/antlr/runtime/tree/CommonTree;->getToken()Lorg/antlr/runtime/Token;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/io/PrintStream;->println(Ljava/lang/Object;)V

    goto :goto_1

    .line 456
    :cond_2
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v0, p2}, Ljava/io/PrintStream;->println(Ljava/lang/Object;)V

    .line 458
    :goto_1
    iget-object v0, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->tokens:Lorg/antlr/runtime/TokenStream;

    if-eqz v0, :cond_5

    .line 459
    iget-object v0, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    invoke-interface {v0, p1}, Lorg/antlr/runtime/tree/TreeAdaptor;->getTokenStartIndex(Ljava/lang/Object;)I

    move-result v0

    .line 460
    iget-object v2, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    invoke-interface {v2, p2}, Lorg/antlr/runtime/tree/TreeAdaptor;->getTokenStopIndex(Ljava/lang/Object;)I

    move-result v2

    .line 463
    iget-object v3, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    invoke-interface {v3, p2}, Lorg/antlr/runtime/tree/TreeAdaptor;->getType(Ljava/lang/Object;)I

    move-result v3

    .line 466
    iget-object v4, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    const/4 v5, 0x3

    if-ne v3, v5, :cond_3

    .line 464
    invoke-interface {v4, p1}, Lorg/antlr/runtime/tree/TreeAdaptor;->getTokenStopIndex(Ljava/lang/Object;)I

    move-result v2

    goto :goto_2

    .line 466
    :cond_3
    invoke-interface {v4, p2}, Lorg/antlr/runtime/tree/TreeAdaptor;->getType(Ljava/lang/Object;)I

    move-result p1

    if-ne p1, v1, :cond_4

    .line 467
    invoke-virtual {p0}, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->size()I

    move-result p1

    add-int/lit8 v2, p1, -0x2

    .line 469
    :cond_4
    :goto_2
    iget-object p0, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->tokens:Lorg/antlr/runtime/TokenStream;

    invoke-interface {p0, v0, v2}, Lorg/antlr/runtime/TokenStream;->toString(II)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_5
    const/4 v0, 0x0

    .line 474
    :goto_3
    iget-object v1, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->nodes:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_6

    .line 475
    iget-object v1, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->nodes:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    if-eq v1, p1, :cond_6

    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    .line 481
    :cond_6
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    .line 482
    iget-object v1, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->nodes:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    .line 493
    :goto_4
    iget-object v2, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    .line 483
    const-string v3, " "

    if-eq v1, p2, :cond_8

    .line 484
    invoke-interface {v2, v1}, Lorg/antlr/runtime/tree/TreeAdaptor;->getText(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_7

    .line 486
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    invoke-interface {v3, v1}, Lorg/antlr/runtime/tree/TreeAdaptor;->getType(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 488
    :cond_7
    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v0, v0, 0x1

    .line 490
    iget-object v1, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->nodes:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    goto :goto_4

    .line 493
    :cond_8
    invoke-interface {v2, p2}, Lorg/antlr/runtime/tree/TreeAdaptor;->getText(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_9

    .line 495
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    invoke-interface {p0, p2}, Lorg/antlr/runtime/tree/TreeAdaptor;->getType(Ljava/lang/Object;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 497
    :cond_9
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 498
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_a
    const/4 p0, 0x0

    return-object p0
.end method

.method public toTokenString(II)Ljava/lang/String;
    .locals 3

    .line 427
    iget v0, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->p:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    .line 428
    invoke-virtual {p0}, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->fillBuffer()V

    .line 430
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 431
    :goto_0
    iget-object v1, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->nodes:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge p1, v1, :cond_1

    if-gt p1, p2, :cond_1

    .line 432
    iget-object v1, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->nodes:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    .line 433
    const-string v2, " "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 434
    iget-object v2, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    invoke-interface {v2, v1}, Lorg/antlr/runtime/tree/TreeAdaptor;->getToken(Ljava/lang/Object;)Lorg/antlr/runtime/Token;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 436
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public toTokenTypeString()Ljava/lang/String;
    .locals 4

    .line 413
    iget v0, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->p:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    .line 414
    invoke-virtual {p0}, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->fillBuffer()V

    .line 416
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    .line 417
    :goto_0
    iget-object v2, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->nodes:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 418
    iget-object v2, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->nodes:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    .line 419
    const-string v3, " "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 420
    iget-object v3, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    invoke-interface {v3, v2}, Lorg/antlr/runtime/tree/TreeAdaptor;->getType(Ljava/lang/Object;)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 422
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
