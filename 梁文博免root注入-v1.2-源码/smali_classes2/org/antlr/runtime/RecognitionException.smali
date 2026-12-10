.class public Lorg/antlr/runtime/RecognitionException;
.super Ljava/lang/Exception;


# instance fields
.field public approximateLineInfo:Z

.field public c:I

.field public charPositionInLine:I

.field public index:I

.field public transient input:Lorg/antlr/runtime/IntStream;

.field public line:I

.field public node:Ljava/lang/Object;

.field public token:Lorg/antlr/runtime/Token;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Exception;-><init>()V

    return-void
.end method

.method public constructor <init>(Lorg/antlr/runtime/IntStream;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Exception;-><init>()V

    iput-object p1, p0, Lorg/antlr/runtime/RecognitionException;->input:Lorg/antlr/runtime/IntStream;

    invoke-interface {p1}, Lorg/antlr/runtime/IntStream;->index()I

    move-result v0

    iput v0, p0, Lorg/antlr/runtime/RecognitionException;->index:I

    instance-of v0, p1, Lorg/antlr/runtime/TokenStream;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Lorg/antlr/runtime/TokenStream;

    invoke-interface {v0, v1}, Lorg/antlr/runtime/TokenStream;->LT(I)Lorg/antlr/runtime/Token;

    move-result-object v0

    iput-object v0, p0, Lorg/antlr/runtime/RecognitionException;->token:Lorg/antlr/runtime/Token;

    invoke-interface {v0}, Lorg/antlr/runtime/Token;->getLine()I

    move-result v0

    iput v0, p0, Lorg/antlr/runtime/RecognitionException;->line:I

    iget-object v0, p0, Lorg/antlr/runtime/RecognitionException;->token:Lorg/antlr/runtime/Token;

    invoke-interface {v0}, Lorg/antlr/runtime/Token;->getCharPositionInLine()I

    move-result v0

    iput v0, p0, Lorg/antlr/runtime/RecognitionException;->charPositionInLine:I

    :cond_0
    instance-of v0, p1, Lorg/antlr/runtime/tree/TreeNodeStream;

    if-eqz v0, :cond_1

    invoke-virtual {p0, p1}, Lorg/antlr/runtime/RecognitionException;->extractInformationFromTreeNodeStream(Lorg/antlr/runtime/IntStream;)V

    return-void

    :cond_1
    instance-of v0, p1, Lorg/antlr/runtime/CharStream;

    if-eqz v0, :cond_2

    invoke-interface {p1, v1}, Lorg/antlr/runtime/IntStream;->LA(I)I

    move-result v0

    iput v0, p0, Lorg/antlr/runtime/RecognitionException;->c:I

    check-cast p1, Lorg/antlr/runtime/CharStream;

    invoke-interface {p1}, Lorg/antlr/runtime/CharStream;->getLine()I

    move-result v0

    iput v0, p0, Lorg/antlr/runtime/RecognitionException;->line:I

    invoke-interface {p1}, Lorg/antlr/runtime/CharStream;->getCharPositionInLine()I

    move-result p1

    iput p1, p0, Lorg/antlr/runtime/RecognitionException;->charPositionInLine:I

    return-void

    :cond_2
    invoke-interface {p1, v1}, Lorg/antlr/runtime/IntStream;->LA(I)I

    move-result p1

    iput p1, p0, Lorg/antlr/runtime/RecognitionException;->c:I

    return-void
.end method


# virtual methods
.method protected extractInformationFromTreeNodeStream(Lorg/antlr/runtime/IntStream;)V
    .locals 7

    check-cast p1, Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v0, 0x1

    invoke-interface {p1, v0}, Lorg/antlr/runtime/tree/TreeNodeStream;->LT(I)Ljava/lang/Object;

    move-result-object v1

    iput-object v1, p0, Lorg/antlr/runtime/RecognitionException;->node:Ljava/lang/Object;

    instance-of v1, p1, Lorg/antlr/runtime/tree/PositionTrackingStream;

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    move-object v1, p1

    check-cast v1, Lorg/antlr/runtime/tree/PositionTrackingStream;

    const/4 v3, 0x0

    invoke-interface {v1, v3}, Lorg/antlr/runtime/tree/PositionTrackingStream;->getKnownPositionElement(Z)Ljava/lang/Object;

    move-result-object v4

    if-nez v4, :cond_2

    invoke-interface {v1, v0}, Lorg/antlr/runtime/tree/PositionTrackingStream;->getKnownPositionElement(Z)Ljava/lang/Object;

    move-result-object v4

    if-eqz v4, :cond_0

    move v3, v0

    :cond_0
    iput-boolean v3, p0, Lorg/antlr/runtime/RecognitionException;->approximateLineInfo:Z

    goto :goto_0

    :cond_1
    move-object v4, v2

    :cond_2
    :goto_0
    invoke-interface {p1}, Lorg/antlr/runtime/tree/TreeNodeStream;->getTreeAdaptor()Lorg/antlr/runtime/tree/TreeAdaptor;

    move-result-object v1

    if-nez v4, :cond_3

    iget-object v4, p0, Lorg/antlr/runtime/RecognitionException;->node:Ljava/lang/Object;

    :cond_3
    invoke-interface {v1, v4}, Lorg/antlr/runtime/tree/TreeAdaptor;->getToken(Ljava/lang/Object;)Lorg/antlr/runtime/Token;

    move-result-object v3

    if-eqz v3, :cond_6

    iput-object v3, p0, Lorg/antlr/runtime/RecognitionException;->token:Lorg/antlr/runtime/Token;

    invoke-interface {v3}, Lorg/antlr/runtime/Token;->getLine()I

    move-result v4

    if-gtz v4, :cond_5

    const/4 v3, -0x1

    invoke-interface {p1, v3}, Lorg/antlr/runtime/tree/TreeNodeStream;->LT(I)Ljava/lang/Object;

    move-result-object v4

    move v5, v3

    :goto_1
    if-eqz v4, :cond_7

    invoke-interface {v1, v4}, Lorg/antlr/runtime/tree/TreeAdaptor;->getToken(Ljava/lang/Object;)Lorg/antlr/runtime/Token;

    move-result-object v4

    if-eqz v4, :cond_4

    invoke-interface {v4}, Lorg/antlr/runtime/Token;->getLine()I

    move-result v6

    if-lez v6, :cond_4

    invoke-interface {v4}, Lorg/antlr/runtime/Token;->getLine()I

    move-result p1

    iput p1, p0, Lorg/antlr/runtime/RecognitionException;->line:I

    invoke-interface {v4}, Lorg/antlr/runtime/Token;->getCharPositionInLine()I

    move-result p1

    iput p1, p0, Lorg/antlr/runtime/RecognitionException;->charPositionInLine:I

    iput-boolean v0, p0, Lorg/antlr/runtime/RecognitionException;->approximateLineInfo:Z

    goto :goto_2

    :cond_4
    add-int/2addr v5, v3

    :try_start_0
    invoke-interface {p1, v5}, Lorg/antlr/runtime/tree/TreeNodeStream;->LT(I)Ljava/lang/Object;

    move-result-object v4
    :try_end_0
    .catch Ljava/lang/UnsupportedOperationException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-object v4, v2

    goto :goto_1

    :cond_5
    invoke-interface {v3}, Lorg/antlr/runtime/Token;->getLine()I

    move-result p1

    iput p1, p0, Lorg/antlr/runtime/RecognitionException;->line:I

    invoke-interface {v3}, Lorg/antlr/runtime/Token;->getCharPositionInLine()I

    move-result p1

    iput p1, p0, Lorg/antlr/runtime/RecognitionException;->charPositionInLine:I

    return-void

    :cond_6
    iget-object p1, p0, Lorg/antlr/runtime/RecognitionException;->node:Ljava/lang/Object;

    instance-of v0, p1, Lorg/antlr/runtime/tree/Tree;

    if-eqz v0, :cond_8

    check-cast p1, Lorg/antlr/runtime/tree/Tree;

    invoke-interface {p1}, Lorg/antlr/runtime/tree/Tree;->getLine()I

    move-result p1

    iput p1, p0, Lorg/antlr/runtime/RecognitionException;->line:I

    iget-object p1, p0, Lorg/antlr/runtime/RecognitionException;->node:Ljava/lang/Object;

    check-cast p1, Lorg/antlr/runtime/tree/Tree;

    invoke-interface {p1}, Lorg/antlr/runtime/tree/Tree;->getCharPositionInLine()I

    move-result p1

    iput p1, p0, Lorg/antlr/runtime/RecognitionException;->charPositionInLine:I

    iget-object p1, p0, Lorg/antlr/runtime/RecognitionException;->node:Ljava/lang/Object;

    instance-of v0, p1, Lorg/antlr/runtime/tree/CommonTree;

    if-eqz v0, :cond_7

    check-cast p1, Lorg/antlr/runtime/tree/CommonTree;

    iget-object p1, p1, Lorg/antlr/runtime/tree/CommonTree;->token:Lorg/antlr/runtime/Token;

    iput-object p1, p0, Lorg/antlr/runtime/RecognitionException;->token:Lorg/antlr/runtime/Token;

    :cond_7
    :goto_2
    return-void

    :cond_8
    invoke-interface {v1, p1}, Lorg/antlr/runtime/tree/TreeAdaptor;->getType(Ljava/lang/Object;)I

    move-result p1

    iget-object v0, p0, Lorg/antlr/runtime/RecognitionException;->node:Ljava/lang/Object;

    invoke-interface {v1, v0}, Lorg/antlr/runtime/tree/TreeAdaptor;->getText(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lorg/antlr/runtime/CommonToken;

    invoke-direct {v1, p1, v0}, Lorg/antlr/runtime/CommonToken;-><init>(ILjava/lang/String;)V

    iput-object v1, p0, Lorg/antlr/runtime/RecognitionException;->token:Lorg/antlr/runtime/Token;

    return-void
.end method

.method public getUnexpectedType()I
    .locals 2

    iget-object v0, p0, Lorg/antlr/runtime/RecognitionException;->input:Lorg/antlr/runtime/IntStream;

    instance-of v1, v0, Lorg/antlr/runtime/TokenStream;

    if-eqz v1, :cond_0

    iget-object p0, p0, Lorg/antlr/runtime/RecognitionException;->token:Lorg/antlr/runtime/Token;

    invoke-interface {p0}, Lorg/antlr/runtime/Token;->getType()I

    move-result p0

    return p0

    :cond_0
    instance-of v1, v0, Lorg/antlr/runtime/tree/TreeNodeStream;

    if-eqz v1, :cond_1

    check-cast v0, Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v0}, Lorg/antlr/runtime/tree/TreeNodeStream;->getTreeAdaptor()Lorg/antlr/runtime/tree/TreeAdaptor;

    move-result-object v0

    iget-object p0, p0, Lorg/antlr/runtime/RecognitionException;->node:Ljava/lang/Object;

    invoke-interface {v0, p0}, Lorg/antlr/runtime/tree/TreeAdaptor;->getType(Ljava/lang/Object;)I

    move-result p0

    return p0

    :cond_1
    iget p0, p0, Lorg/antlr/runtime/RecognitionException;->c:I

    return p0
.end method
