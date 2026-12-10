.class public Lorg/antlr/runtime/UnbufferedTokenStream;
.super Lorg/antlr/runtime/misc/LookaheadStream;
.source "UnbufferedTokenStream.java"

# interfaces
.implements Lorg/antlr/runtime/TokenStream;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/antlr/runtime/misc/LookaheadStream<",
        "Lorg/antlr/runtime/Token;",
        ">;",
        "Lorg/antlr/runtime/TokenStream;"
    }
.end annotation


# instance fields
.field protected channel:I

.field protected tokenIndex:I

.field protected tokenSource:Lorg/antlr/runtime/TokenSource;


# direct methods
.method public constructor <init>(Lorg/antlr/runtime/TokenSource;)V
    .locals 1

    .line 54
    invoke-direct {p0}, Lorg/antlr/runtime/misc/LookaheadStream;-><init>()V

    const/4 v0, 0x0

    .line 49
    iput v0, p0, Lorg/antlr/runtime/UnbufferedTokenStream;->tokenIndex:I

    .line 52
    iput v0, p0, Lorg/antlr/runtime/UnbufferedTokenStream;->channel:I

    .line 55
    iput-object p1, p0, Lorg/antlr/runtime/UnbufferedTokenStream;->tokenSource:Lorg/antlr/runtime/TokenSource;

    return-void
.end method


# virtual methods
.method public LA(I)I
    .locals 0

    .line 78
    invoke-virtual {p0, p1}, Lorg/antlr/runtime/UnbufferedTokenStream;->LT(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/antlr/runtime/Token;

    invoke-interface {p0}, Lorg/antlr/runtime/Token;->getType()I

    move-result p0

    return p0
.end method

.method public bridge synthetic LT(I)Lorg/antlr/runtime/Token;
    .locals 0

    .line 47
    invoke-super {p0, p1}, Lorg/antlr/runtime/misc/LookaheadStream;->LT(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/antlr/runtime/Token;

    return-object p0
.end method

.method public get(I)Lorg/antlr/runtime/Token;
    .locals 0

    .line 82
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string p1, "Absolute token indexes are meaningless in an unbuffered stream"

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public getSourceName()Ljava/lang/String;
    .locals 0

    .line 86
    iget-object p0, p0, Lorg/antlr/runtime/UnbufferedTokenStream;->tokenSource:Lorg/antlr/runtime/TokenSource;

    invoke-interface {p0}, Lorg/antlr/runtime/TokenSource;->getSourceName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getTokenSource()Lorg/antlr/runtime/TokenSource;
    .locals 0

    .line 69
    iget-object p0, p0, Lorg/antlr/runtime/UnbufferedTokenStream;->tokenSource:Lorg/antlr/runtime/TokenSource;

    return-object p0
.end method

.method public bridge synthetic isEOF(Ljava/lang/Object;)Z
    .locals 0

    .line 47
    check-cast p1, Lorg/antlr/runtime/Token;

    invoke-virtual {p0, p1}, Lorg/antlr/runtime/UnbufferedTokenStream;->isEOF(Lorg/antlr/runtime/Token;)Z

    move-result p0

    return p0
.end method

.method public isEOF(Lorg/antlr/runtime/Token;)Z
    .locals 0

    .line 66
    invoke-interface {p1}, Lorg/antlr/runtime/Token;->getType()I

    move-result p0

    const/4 p1, -0x1

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public bridge synthetic nextElement()Ljava/lang/Object;
    .locals 0

    .line 47
    invoke-virtual {p0}, Lorg/antlr/runtime/UnbufferedTokenStream;->nextElement()Lorg/antlr/runtime/Token;

    move-result-object p0

    return-object p0
.end method

.method public nextElement()Lorg/antlr/runtime/Token;
    .locals 3

    .line 60
    iget-object v0, p0, Lorg/antlr/runtime/UnbufferedTokenStream;->tokenSource:Lorg/antlr/runtime/TokenSource;

    invoke-interface {v0}, Lorg/antlr/runtime/TokenSource;->nextToken()Lorg/antlr/runtime/Token;

    move-result-object v0

    .line 61
    iget v1, p0, Lorg/antlr/runtime/UnbufferedTokenStream;->tokenIndex:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lorg/antlr/runtime/UnbufferedTokenStream;->tokenIndex:I

    invoke-interface {v0, v1}, Lorg/antlr/runtime/Token;->setTokenIndex(I)V

    return-object v0
.end method

.method public toString(II)Ljava/lang/String;
    .locals 0

    .line 72
    const-string p0, "n/a"

    return-object p0
.end method

.method public toString(Lorg/antlr/runtime/Token;Lorg/antlr/runtime/Token;)Ljava/lang/String;
    .locals 0

    .line 75
    const-string p0, "n/a"

    return-object p0
.end method
