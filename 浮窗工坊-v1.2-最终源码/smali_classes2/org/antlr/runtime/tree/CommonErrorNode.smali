.class public Lorg/antlr/runtime/tree/CommonErrorNode;
.super Lorg/antlr/runtime/tree/CommonTree;
.source "CommonErrorNode.java"


# instance fields
.field public input:Lorg/antlr/runtime/IntStream;

.field public start:Lorg/antlr/runtime/Token;

.field public stop:Lorg/antlr/runtime/Token;

.field public trappedException:Lorg/antlr/runtime/RecognitionException;


# direct methods
.method public constructor <init>(Lorg/antlr/runtime/TokenStream;Lorg/antlr/runtime/Token;Lorg/antlr/runtime/Token;Lorg/antlr/runtime/RecognitionException;)V
    .locals 2

    .line 41
    invoke-direct {p0}, Lorg/antlr/runtime/tree/CommonTree;-><init>()V

    if-eqz p3, :cond_0

    .line 43
    invoke-interface {p3}, Lorg/antlr/runtime/Token;->getTokenIndex()I

    move-result v0

    invoke-interface {p2}, Lorg/antlr/runtime/Token;->getTokenIndex()I

    move-result v1

    if-ge v0, v1, :cond_1

    invoke-interface {p3}, Lorg/antlr/runtime/Token;->getType()I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_1

    :cond_0
    move-object p3, p2

    .line 53
    :cond_1
    iput-object p1, p0, Lorg/antlr/runtime/tree/CommonErrorNode;->input:Lorg/antlr/runtime/IntStream;

    .line 54
    iput-object p2, p0, Lorg/antlr/runtime/tree/CommonErrorNode;->start:Lorg/antlr/runtime/Token;

    .line 55
    iput-object p3, p0, Lorg/antlr/runtime/tree/CommonErrorNode;->stop:Lorg/antlr/runtime/Token;

    .line 56
    iput-object p4, p0, Lorg/antlr/runtime/tree/CommonErrorNode;->trappedException:Lorg/antlr/runtime/RecognitionException;

    return-void
.end method


# virtual methods
.method public getText()Ljava/lang/String;
    .locals 4

    .line 72
    iget-object v0, p0, Lorg/antlr/runtime/tree/CommonErrorNode;->start:Lorg/antlr/runtime/Token;

    instance-of v1, v0, Lorg/antlr/runtime/Token;

    if-eqz v1, :cond_1

    .line 73
    invoke-interface {v0}, Lorg/antlr/runtime/Token;->getTokenIndex()I

    move-result v0

    .line 74
    iget-object v1, p0, Lorg/antlr/runtime/tree/CommonErrorNode;->stop:Lorg/antlr/runtime/Token;

    invoke-interface {v1}, Lorg/antlr/runtime/Token;->getTokenIndex()I

    move-result v1

    .line 75
    iget-object v2, p0, Lorg/antlr/runtime/tree/CommonErrorNode;->stop:Lorg/antlr/runtime/Token;

    invoke-interface {v2}, Lorg/antlr/runtime/Token;->getType()I

    move-result v2

    const/4 v3, -0x1

    if-ne v2, v3, :cond_0

    .line 76
    iget-object v1, p0, Lorg/antlr/runtime/tree/CommonErrorNode;->input:Lorg/antlr/runtime/IntStream;

    check-cast v1, Lorg/antlr/runtime/TokenStream;

    invoke-interface {v1}, Lorg/antlr/runtime/TokenStream;->size()I

    move-result v1

    .line 78
    :cond_0
    iget-object p0, p0, Lorg/antlr/runtime/tree/CommonErrorNode;->input:Lorg/antlr/runtime/IntStream;

    check-cast p0, Lorg/antlr/runtime/TokenStream;

    invoke-interface {p0, v0, v1}, Lorg/antlr/runtime/TokenStream;->toString(II)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 80
    :cond_1
    instance-of v1, v0, Lorg/antlr/runtime/tree/Tree;

    if-eqz v1, :cond_2

    .line 81
    iget-object v1, p0, Lorg/antlr/runtime/tree/CommonErrorNode;->input:Lorg/antlr/runtime/IntStream;

    check-cast v1, Lorg/antlr/runtime/tree/TreeNodeStream;

    iget-object p0, p0, Lorg/antlr/runtime/tree/CommonErrorNode;->stop:Lorg/antlr/runtime/Token;

    invoke-interface {v1, v0, p0}, Lorg/antlr/runtime/tree/TreeNodeStream;->toString(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 86
    :cond_2
    const-string p0, "<unknown>"

    return-object p0
.end method

.method public getType()I
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public isNil()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    .line 93
    iget-object v0, p0, Lorg/antlr/runtime/tree/CommonErrorNode;->trappedException:Lorg/antlr/runtime/RecognitionException;

    instance-of v1, v0, Lorg/antlr/runtime/MissingTokenException;

    const-string v2, ">"

    if-eqz v1, :cond_0

    .line 94
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "<missing type: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lorg/antlr/runtime/tree/CommonErrorNode;->trappedException:Lorg/antlr/runtime/RecognitionException;

    check-cast p0, Lorg/antlr/runtime/MissingTokenException;

    invoke-virtual {p0}, Lorg/antlr/runtime/MissingTokenException;->getMissingType()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 98
    :cond_0
    instance-of v1, v0, Lorg/antlr/runtime/UnwantedTokenException;

    const-string v3, ", resync="

    if-eqz v1, :cond_1

    .line 99
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "<extraneous: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lorg/antlr/runtime/tree/CommonErrorNode;->trappedException:Lorg/antlr/runtime/RecognitionException;

    check-cast v1, Lorg/antlr/runtime/UnwantedTokenException;

    invoke-virtual {v1}, Lorg/antlr/runtime/UnwantedTokenException;->getUnexpectedToken()Lorg/antlr/runtime/Token;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lorg/antlr/runtime/tree/CommonErrorNode;->getText()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 103
    :cond_1
    instance-of v1, v0, Lorg/antlr/runtime/MismatchedTokenException;

    if-eqz v1, :cond_2

    .line 104
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "<mismatched token: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lorg/antlr/runtime/tree/CommonErrorNode;->trappedException:Lorg/antlr/runtime/RecognitionException;

    iget-object v1, v1, Lorg/antlr/runtime/RecognitionException;->token:Lorg/antlr/runtime/Token;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lorg/antlr/runtime/tree/CommonErrorNode;->getText()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 106
    :cond_2
    instance-of v0, v0, Lorg/antlr/runtime/NoViableAltException;

    if-eqz v0, :cond_3

    .line 107
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "<unexpected: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lorg/antlr/runtime/tree/CommonErrorNode;->trappedException:Lorg/antlr/runtime/RecognitionException;

    iget-object v1, v1, Lorg/antlr/runtime/RecognitionException;->token:Lorg/antlr/runtime/Token;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lorg/antlr/runtime/tree/CommonErrorNode;->getText()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 110
    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "<error: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lorg/antlr/runtime/tree/CommonErrorNode;->getText()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
