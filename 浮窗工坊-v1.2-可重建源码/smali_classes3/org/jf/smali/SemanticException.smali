.class public Lorg/jf/smali/SemanticException;
.super Lorg/antlr/runtime/RecognitionException;
.source "SemanticException.java"


# instance fields
.field private errorMessage:Ljava/lang/String;


# direct methods
.method constructor <init>(Lorg/antlr/runtime/IntStream;Ljava/lang/Exception;)V
    .locals 0

    .line 47
    invoke-direct {p0, p1}, Lorg/antlr/runtime/RecognitionException;-><init>(Lorg/antlr/runtime/IntStream;)V

    .line 48
    invoke-virtual {p2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/jf/smali/SemanticException;->errorMessage:Ljava/lang/String;

    return-void
.end method

.method varargs constructor <init>(Lorg/antlr/runtime/IntStream;Ljava/lang/String;[Ljava/lang/Object;)V
    .locals 0

    .line 42
    invoke-direct {p0, p1}, Lorg/antlr/runtime/RecognitionException;-><init>(Lorg/antlr/runtime/IntStream;)V

    .line 43
    invoke-static {p2, p3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/jf/smali/SemanticException;->errorMessage:Ljava/lang/String;

    return-void
.end method

.method varargs constructor <init>(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/Token;Ljava/lang/String;[Ljava/lang/Object;)V
    .locals 0

    .line 62
    invoke-direct {p0}, Lorg/antlr/runtime/RecognitionException;-><init>()V

    .line 63
    iput-object p1, p0, Lorg/jf/smali/SemanticException;->input:Lorg/antlr/runtime/IntStream;

    .line 64
    iput-object p2, p0, Lorg/jf/smali/SemanticException;->token:Lorg/antlr/runtime/Token;

    .line 65
    move-object p1, p2

    check-cast p1, Lorg/antlr/runtime/CommonToken;

    invoke-virtual {p1}, Lorg/antlr/runtime/CommonToken;->getStartIndex()I

    move-result p1

    iput p1, p0, Lorg/jf/smali/SemanticException;->index:I

    .line 66
    invoke-interface {p2}, Lorg/antlr/runtime/Token;->getLine()I

    move-result p1

    iput p1, p0, Lorg/jf/smali/SemanticException;->line:I

    .line 67
    invoke-interface {p2}, Lorg/antlr/runtime/Token;->getCharPositionInLine()I

    move-result p1

    iput p1, p0, Lorg/jf/smali/SemanticException;->charPositionInLine:I

    .line 68
    invoke-static {p3, p4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/jf/smali/SemanticException;->errorMessage:Ljava/lang/String;

    return-void
.end method

.method varargs constructor <init>(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/tree/CommonTree;Ljava/lang/String;[Ljava/lang/Object;)V
    .locals 0

    .line 52
    invoke-direct {p0}, Lorg/antlr/runtime/RecognitionException;-><init>()V

    .line 53
    iput-object p1, p0, Lorg/jf/smali/SemanticException;->input:Lorg/antlr/runtime/IntStream;

    .line 54
    invoke-virtual {p2}, Lorg/antlr/runtime/tree/CommonTree;->getToken()Lorg/antlr/runtime/Token;

    move-result-object p1

    iput-object p1, p0, Lorg/jf/smali/SemanticException;->token:Lorg/antlr/runtime/Token;

    .line 55
    invoke-virtual {p2}, Lorg/antlr/runtime/tree/CommonTree;->getTokenStartIndex()I

    move-result p1

    iput p1, p0, Lorg/jf/smali/SemanticException;->index:I

    .line 56
    iget-object p1, p0, Lorg/jf/smali/SemanticException;->token:Lorg/antlr/runtime/Token;

    invoke-interface {p1}, Lorg/antlr/runtime/Token;->getLine()I

    move-result p1

    iput p1, p0, Lorg/jf/smali/SemanticException;->line:I

    .line 57
    iget-object p1, p0, Lorg/jf/smali/SemanticException;->token:Lorg/antlr/runtime/Token;

    invoke-interface {p1}, Lorg/antlr/runtime/Token;->getCharPositionInLine()I

    move-result p1

    iput p1, p0, Lorg/jf/smali/SemanticException;->charPositionInLine:I

    .line 58
    invoke-static {p3, p4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/jf/smali/SemanticException;->errorMessage:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getMessage()Ljava/lang/String;
    .locals 0

    .line 72
    iget-object p0, p0, Lorg/jf/smali/SemanticException;->errorMessage:Ljava/lang/String;

    return-object p0
.end method
