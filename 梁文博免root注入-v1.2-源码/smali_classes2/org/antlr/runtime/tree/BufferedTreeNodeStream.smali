.class public Lorg/antlr/runtime/tree/BufferedTreeNodeStream;
.super Ljava/lang/Object;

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

    new-instance v0, Lorg/antlr/runtime/tree/CommonTreeAdaptor;

    invoke-direct {v0}, Lorg/antlr/runtime/tree/CommonTreeAdaptor;-><init>()V

    invoke-direct {p0, v0, p1}, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;-><init>(Lorg/antlr/runtime/tree/TreeAdaptor;Ljava/lang/Object;)V

    return-void
.end method

.method public constructor <init>(Lorg/antlr/runtime/tree/TreeAdaptor;Ljava/lang/Object;)V
    .locals 1

    const/16 v0, 0x64

    invoke-direct {p0, p1, p2, v0}, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;-><init>(Lorg/antlr/runtime/tree/TreeAdaptor;Ljava/lang/Object;I)V

    return-void
.end method

.method public constructor <init>(Lorg/antlr/runtime/tree/TreeAdaptor;Ljava/lang/Object;I)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->uniqueNavigationNodes:Z

    const/4 v0, -0x1

    iput v0, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->p:I

    iput-object p2, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->root:Ljava/lang/Object;

    iput-object p1, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2, p3}, Ljava/util/ArrayList;-><init>(I)V

    iput-object p2, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->nodes:Ljava/util/List;

    const/4 p2, 0x2

    const-string p3, "DOWN"

    invoke-interface {p1, p2, p3}, Lorg/antlr/runtime/tree/TreeAdaptor;->create(ILjava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    iput-object p2, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->down:Ljava/lang/Object;

    const/4 p2, 0x3

    const-string p3, "UP"

    invoke-interface {p1, p2, p3}, Lorg/antlr/runtime/tree/TreeAdaptor;->create(ILjava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    iput-object p2, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->up:Ljava/lang/Object;

    const-string p2, "EOF"

    invoke-interface {p1, v0, p2}, Lorg/antlr/runtime/tree/TreeAdaptor;->create(ILjava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->eof:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public LA(I)I
    .locals 1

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

    :cond_0
    iget v1, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->p:I

    sub-int v2, v1, p1

    if-gez v2, :cond_1

    return-object v0

    :cond_1
    iget-object p0, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->nodes:Ljava/util/List;

    sub-int/2addr v1, p1

    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public LT(I)Ljava/lang/Object;
    .locals 2

    iget v0, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->p:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    invoke-virtual {p0}, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->fillBuffer()V

    :cond_0
    if-nez p1, :cond_1

    const/4 p0, 0x0

    return-object p0

    :cond_1
    if-gez p1, :cond_2

    neg-int p1, p1

    invoke-virtual {p0, p1}, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->LB(I)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_2
    iget v0, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->p:I

    add-int/2addr v0, p1

    add-int/lit8 v0, v0, -0x1

    iget-object v1, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->nodes:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lt v0, v1, :cond_3

    iget-object p0, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->eof:Ljava/lang/Object;

    return-object p0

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

    invoke-virtual {p0}, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->hasUniqueNavigationNodes()Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    const-string v1, "DOWN"

    invoke-interface {p1, v0, v1}, Lorg/antlr/runtime/tree/TreeAdaptor;->create(ILjava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->down:Ljava/lang/Object;

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->hasUniqueNavigationNodes()Z

    move-result p1

    if-eqz p1, :cond_2

    iget-object p1, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    const/4 v0, 0x3

    const-string v1, "UP"

    invoke-interface {p1, v0, v1}, Lorg/antlr/runtime/tree/TreeAdaptor;->create(ILjava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    goto :goto_0

    :cond_2
    iget-object p1, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->up:Ljava/lang/Object;

    :goto_0
    iget-object p0, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->nodes:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public consume()V
    .locals 2

    iget v0, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->p:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    invoke-virtual {p0}, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->fillBuffer()V

    :cond_0
    iget v0, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->p:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->p:I

    return-void
.end method

.method protected fillBuffer()V
    .locals 1

    iget-object v0, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->root:Ljava/lang/Object;

    invoke-virtual {p0, v0}, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->fillBuffer(Ljava/lang/Object;)V

    const/4 v0, 0x0

    iput v0, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->p:I

    return-void
.end method

.method public fillBuffer(Ljava/lang/Object;)V
    .locals 4

    iget-object v0, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    invoke-interface {v0, p1}, Lorg/antlr/runtime/tree/TreeAdaptor;->isNil(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v1, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->nodes:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    iget-object v1, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    invoke-interface {v1, p1}, Lorg/antlr/runtime/tree/TreeAdaptor;->getChildCount(Ljava/lang/Object;)I

    move-result v1

    if-nez v0, :cond_1

    if-lez v1, :cond_1

    const/4 v2, 0x2

    invoke-virtual {p0, v2}, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->addNavigationNode(I)V

    :cond_1
    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    iget-object v3, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    invoke-interface {v3, p1, v2}, Lorg/antlr/runtime/tree/TreeAdaptor;->getChild(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {p0, v3}, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->fillBuffer(Ljava/lang/Object;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    if-nez v0, :cond_3

    if-lez v1, :cond_3

    const/4 p1, 0x3

    invoke-virtual {p0, p1}, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->addNavigationNode(I)V

    :cond_3
    return-void
.end method

.method public get(I)Ljava/lang/Object;
    .locals 2

    iget v0, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->p:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    invoke-virtual {p0}, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->fillBuffer()V

    :cond_0
    iget-object p0, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->nodes:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public getCurrentSymbol()Ljava/lang/Object;
    .locals 1

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->LT(I)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method protected getNodeIndex(Ljava/lang/Object;)I
    .locals 3

    iget v0, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->p:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    invoke-virtual {p0}, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->fillBuffer()V

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iget-object v2, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->nodes:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v0, v2, :cond_2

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

    invoke-virtual {p0}, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->getTokenStream()Lorg/antlr/runtime/TokenStream;

    move-result-object p0

    invoke-interface {p0}, Lorg/antlr/runtime/TokenStream;->getSourceName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getTokenStream()Lorg/antlr/runtime/TokenStream;
    .locals 0

    iget-object p0, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->tokens:Lorg/antlr/runtime/TokenStream;

    return-object p0
.end method

.method public getTreeAdaptor()Lorg/antlr/runtime/tree/TreeAdaptor;
    .locals 0

    iget-object p0, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    return-object p0
.end method

.method public getTreeSource()Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->root:Ljava/lang/Object;

    return-object p0
.end method

.method public hasUniqueNavigationNodes()Z
    .locals 0

    iget-boolean p0, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->uniqueNavigationNodes:Z

    return p0
.end method

.method public index()I
    .locals 0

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

    iget v0, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->p:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    invoke-virtual {p0}, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->fillBuffer()V

    :cond_0
    new-instance v0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream$StreamIterator;

    invoke-direct {v0, p0}, Lorg/antlr/runtime/tree/BufferedTreeNodeStream$StreamIterator;-><init>(Lorg/antlr/runtime/tree/BufferedTreeNodeStream;)V

    return-object v0
.end method

.method public mark()I
    .locals 2

    iget v0, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->p:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    invoke-virtual {p0}, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->fillBuffer()V

    :cond_0
    invoke-virtual {p0}, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->index()I

    move-result v0

    iput v0, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->lastMarker:I

    return v0
.end method

.method public pop()I
    .locals 1

    iget-object v0, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->calls:Lorg/antlr/runtime/misc/IntArray;

    invoke-virtual {v0}, Lorg/antlr/runtime/misc/IntArray;->pop()I

    move-result v0

    invoke-virtual {p0, v0}, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->seek(I)V

    return v0
.end method

.method public push(I)V
    .locals 2

    iget-object v0, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->calls:Lorg/antlr/runtime/misc/IntArray;

    if-nez v0, :cond_0

    new-instance v0, Lorg/antlr/runtime/misc/IntArray;

    invoke-direct {v0}, Lorg/antlr/runtime/misc/IntArray;-><init>()V

    iput-object v0, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->calls:Lorg/antlr/runtime/misc/IntArray;

    :cond_0
    iget v1, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->p:I

    invoke-virtual {v0, v1}, Lorg/antlr/runtime/misc/IntArray;->push(I)V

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

    iget-object p0, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    invoke-interface {p0, p1, p2, p3, p4}, Lorg/antlr/runtime/tree/TreeAdaptor;->replaceChildren(Ljava/lang/Object;IILjava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public reset()V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->p:I

    iput v0, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->lastMarker:I

    iget-object p0, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->calls:Lorg/antlr/runtime/misc/IntArray;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lorg/antlr/runtime/misc/IntArray;->clear()V

    :cond_0
    return-void
.end method

.method public rewind()V
    .locals 1

    iget v0, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->lastMarker:I

    invoke-virtual {p0, v0}, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->seek(I)V

    return-void
.end method

.method public rewind(I)V
    .locals 0

    invoke-virtual {p0, p1}, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->seek(I)V

    return-void
.end method

.method public seek(I)V
    .locals 2

    iget v0, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->p:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    invoke-virtual {p0}, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->fillBuffer()V

    :cond_0
    iput p1, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->p:I

    return-void
.end method

.method public setTokenStream(Lorg/antlr/runtime/TokenStream;)V
    .locals 0

    iput-object p1, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->tokens:Lorg/antlr/runtime/TokenStream;

    return-void
.end method

.method public setTreeAdaptor(Lorg/antlr/runtime/tree/TreeAdaptor;)V
    .locals 0

    iput-object p1, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    return-void
.end method

.method public setUniqueNavigationNodes(Z)V
    .locals 0

    iput-boolean p1, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->uniqueNavigationNodes:Z

    return-void
.end method

.method public size()I
    .locals 2

    iget v0, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->p:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    invoke-virtual {p0}, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->fillBuffer()V

    :cond_0
    iget-object p0, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->nodes:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    return p0
.end method

.method public toString(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;
    .locals 6

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "toString"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    if-eqz p1, :cond_a

    if-eqz p2, :cond_a

    iget v0, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->p:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    invoke-virtual {p0}, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->fillBuffer()V

    :cond_0
    instance-of v0, p1, Lorg/antlr/runtime/tree/CommonTree;

    if-eqz v0, :cond_1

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

    :cond_1
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v0, p1}, Ljava/io/PrintStream;->println(Ljava/lang/Object;)V

    :goto_0
    instance-of v0, p2, Lorg/antlr/runtime/tree/CommonTree;

    if-eqz v0, :cond_2

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    move-object v2, p2

    check-cast v2, Lorg/antlr/runtime/tree/CommonTree;

    invoke-virtual {v2}, Lorg/antlr/runtime/tree/CommonTree;->getToken()Lorg/antlr/runtime/Token;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/io/PrintStream;->println(Ljava/lang/Object;)V

    goto :goto_1

    :cond_2
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v0, p2}, Ljava/io/PrintStream;->println(Ljava/lang/Object;)V

    :goto_1
    iget-object v0, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->tokens:Lorg/antlr/runtime/TokenStream;

    if-eqz v0, :cond_5

    iget-object v0, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    invoke-interface {v0, p1}, Lorg/antlr/runtime/tree/TreeAdaptor;->getTokenStartIndex(Ljava/lang/Object;)I

    move-result v0

    iget-object v2, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    invoke-interface {v2, p2}, Lorg/antlr/runtime/tree/TreeAdaptor;->getTokenStopIndex(Ljava/lang/Object;)I

    move-result v2

    iget-object v3, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    invoke-interface {v3, p2}, Lorg/antlr/runtime/tree/TreeAdaptor;->getType(Ljava/lang/Object;)I

    move-result v3

    iget-object v4, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    const/4 v5, 0x3

    if-ne v3, v5, :cond_3

    invoke-interface {v4, p1}, Lorg/antlr/runtime/tree/TreeAdaptor;->getTokenStopIndex(Ljava/lang/Object;)I

    move-result v2

    goto :goto_2

    :cond_3
    invoke-interface {v4, p2}, Lorg/antlr/runtime/tree/TreeAdaptor;->getType(Ljava/lang/Object;)I

    move-result p1

    if-ne p1, v1, :cond_4

    invoke-virtual {p0}, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->size()I

    move-result p1

    add-int/lit8 v2, p1, -0x2

    :cond_4
    :goto_2
    iget-object p0, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->tokens:Lorg/antlr/runtime/TokenStream;

    invoke-interface {p0, v0, v2}, Lorg/antlr/runtime/TokenStream;->toString(II)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_5
    const/4 v0, 0x0

    :goto_3
    iget-object v1, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->nodes:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_6

    iget-object v1, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->nodes:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    if-eq v1, p1, :cond_6

    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    :cond_6
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->nodes:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    :goto_4
    iget-object v2, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    const-string v3, " "

    if-eq v1, p2, :cond_8

    invoke-interface {v2, v1}, Lorg/antlr/runtime/tree/TreeAdaptor;->getText(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_7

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

    :cond_7
    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v0, v0, 0x1

    iget-object v1, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->nodes:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    goto :goto_4

    :cond_8
    invoke-interface {v2, p2}, Lorg/antlr/runtime/tree/TreeAdaptor;->getText(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_9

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

    :cond_9
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_a
    const/4 p0, 0x0

    return-object p0
.end method

.method public toTokenString(II)Ljava/lang/String;
    .locals 3

    iget v0, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->p:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    invoke-virtual {p0}, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->fillBuffer()V

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    :goto_0
    iget-object v1, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->nodes:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge p1, v1, :cond_1

    if-gt p1, p2, :cond_1

    iget-object v1, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->nodes:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    invoke-interface {v2, v1}, Lorg/antlr/runtime/tree/TreeAdaptor;->getToken(Ljava/lang/Object;)Lorg/antlr/runtime/Token;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public toTokenTypeString()Ljava/lang/String;
    .locals 4

    iget v0, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->p:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    invoke-virtual {p0}, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->fillBuffer()V

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    :goto_0
    iget-object v2, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->nodes:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    iget-object v2, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->nodes:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    const-string v3, " "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    invoke-interface {v3, v2}, Lorg/antlr/runtime/tree/TreeAdaptor;->getType(Ljava/lang/Object;)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
