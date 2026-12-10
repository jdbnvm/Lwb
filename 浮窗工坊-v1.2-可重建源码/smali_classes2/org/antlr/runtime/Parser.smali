.class public Lorg/antlr/runtime/Parser;
.super Lorg/antlr/runtime/BaseRecognizer;
.source "Parser.java"


# instance fields
.field public input:Lorg/antlr/runtime/TokenStream;


# direct methods
.method public constructor <init>(Lorg/antlr/runtime/TokenStream;)V
    .locals 0

    .line 37
    invoke-direct {p0}, Lorg/antlr/runtime/BaseRecognizer;-><init>()V

    .line 38
    invoke-virtual {p0, p1}, Lorg/antlr/runtime/Parser;->setTokenStream(Lorg/antlr/runtime/TokenStream;)V

    return-void
.end method

.method public constructor <init>(Lorg/antlr/runtime/TokenStream;Lorg/antlr/runtime/RecognizerSharedState;)V
    .locals 0

    .line 42
    invoke-direct {p0, p2}, Lorg/antlr/runtime/BaseRecognizer;-><init>(Lorg/antlr/runtime/RecognizerSharedState;)V

    .line 43
    iput-object p1, p0, Lorg/antlr/runtime/Parser;->input:Lorg/antlr/runtime/TokenStream;

    return-void
.end method


# virtual methods
.method protected getCurrentInputSymbol(Lorg/antlr/runtime/IntStream;)Ljava/lang/Object;
    .locals 0

    .line 56
    check-cast p1, Lorg/antlr/runtime/TokenStream;

    const/4 p0, 0x1

    invoke-interface {p1, p0}, Lorg/antlr/runtime/TokenStream;->LT(I)Lorg/antlr/runtime/Token;

    move-result-object p0

    return-object p0
.end method

.method protected getMissingSymbol(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;
    .locals 1

    const/4 p2, -0x1

    if-ne p3, p2, :cond_0

    .line 66
    const-string p0, "<missing EOF>"

    goto :goto_0

    .line 67
    :cond_0
    new-instance p4, Ljava/lang/StringBuilder;

    const-string v0, "<missing "

    invoke-direct {p4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lorg/antlr/runtime/Parser;->getTokenNames()[Ljava/lang/String;

    move-result-object p0

    aget-object p0, p0, p3

    invoke-virtual {p4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p4, ">"

    invoke-virtual {p0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 68
    :goto_0
    new-instance p4, Lorg/antlr/runtime/CommonToken;

    invoke-direct {p4, p3, p0}, Lorg/antlr/runtime/CommonToken;-><init>(ILjava/lang/String;)V

    .line 69
    check-cast p1, Lorg/antlr/runtime/TokenStream;

    const/4 p0, 0x1

    invoke-interface {p1, p0}, Lorg/antlr/runtime/TokenStream;->LT(I)Lorg/antlr/runtime/Token;

    move-result-object p0

    .line 70
    invoke-interface {p0}, Lorg/antlr/runtime/Token;->getType()I

    move-result p3

    if-ne p3, p2, :cond_1

    .line 71
    invoke-interface {p1, p2}, Lorg/antlr/runtime/TokenStream;->LT(I)Lorg/antlr/runtime/Token;

    move-result-object p0

    .line 73
    :cond_1
    invoke-interface {p0}, Lorg/antlr/runtime/Token;->getLine()I

    move-result p1

    iput p1, p4, Lorg/antlr/runtime/CommonToken;->line:I

    .line 74
    invoke-interface {p0}, Lorg/antlr/runtime/Token;->getCharPositionInLine()I

    move-result p1

    iput p1, p4, Lorg/antlr/runtime/CommonToken;->charPositionInLine:I

    const/4 p1, 0x0

    .line 75
    iput p1, p4, Lorg/antlr/runtime/CommonToken;->channel:I

    .line 76
    invoke-interface {p0}, Lorg/antlr/runtime/Token;->getInputStream()Lorg/antlr/runtime/CharStream;

    move-result-object p0

    iput-object p0, p4, Lorg/antlr/runtime/CommonToken;->input:Lorg/antlr/runtime/CharStream;

    return-object p4
.end method

.method public getSourceName()Ljava/lang/String;
    .locals 0

    .line 93
    iget-object p0, p0, Lorg/antlr/runtime/Parser;->input:Lorg/antlr/runtime/TokenStream;

    invoke-interface {p0}, Lorg/antlr/runtime/TokenStream;->getSourceName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getTokenStream()Lorg/antlr/runtime/TokenStream;
    .locals 0

    .line 88
    iget-object p0, p0, Lorg/antlr/runtime/Parser;->input:Lorg/antlr/runtime/TokenStream;

    return-object p0
.end method

.method public reset()V
    .locals 1

    .line 48
    invoke-super {p0}, Lorg/antlr/runtime/BaseRecognizer;->reset()V

    .line 49
    iget-object p0, p0, Lorg/antlr/runtime/Parser;->input:Lorg/antlr/runtime/TokenStream;

    if-eqz p0, :cond_0

    const/4 v0, 0x0

    .line 50
    invoke-interface {p0, v0}, Lorg/antlr/runtime/TokenStream;->seek(I)V

    :cond_0
    return-void
.end method

.method public setTokenStream(Lorg/antlr/runtime/TokenStream;)V
    .locals 1

    const/4 v0, 0x0

    .line 82
    iput-object v0, p0, Lorg/antlr/runtime/Parser;->input:Lorg/antlr/runtime/TokenStream;

    .line 83
    invoke-virtual {p0}, Lorg/antlr/runtime/Parser;->reset()V

    .line 84
    iput-object p1, p0, Lorg/antlr/runtime/Parser;->input:Lorg/antlr/runtime/TokenStream;

    return-void
.end method

.method public traceIn(Ljava/lang/String;I)V
    .locals 2

    .line 97
    iget-object v0, p0, Lorg/antlr/runtime/Parser;->input:Lorg/antlr/runtime/TokenStream;

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Lorg/antlr/runtime/TokenStream;->LT(I)Lorg/antlr/runtime/Token;

    move-result-object v0

    invoke-super {p0, p1, p2, v0}, Lorg/antlr/runtime/BaseRecognizer;->traceIn(Ljava/lang/String;ILjava/lang/Object;)V

    return-void
.end method

.method public traceOut(Ljava/lang/String;I)V
    .locals 2

    .line 101
    iget-object v0, p0, Lorg/antlr/runtime/Parser;->input:Lorg/antlr/runtime/TokenStream;

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Lorg/antlr/runtime/TokenStream;->LT(I)Lorg/antlr/runtime/Token;

    move-result-object v0

    invoke-super {p0, p1, p2, v0}, Lorg/antlr/runtime/BaseRecognizer;->traceOut(Ljava/lang/String;ILjava/lang/Object;)V

    return-void
.end method
