.class public Lorg/antlr/runtime/debug/DebugParser;
.super Lorg/antlr/runtime/Parser;
.source "DebugParser.java"


# instance fields
.field protected dbg:Lorg/antlr/runtime/debug/DebugEventListener;

.field public isCyclicDecision:Z


# direct methods
.method public constructor <init>(Lorg/antlr/runtime/TokenStream;Lorg/antlr/runtime/RecognizerSharedState;)V
    .locals 2

    .line 52
    instance-of v0, p1, Lorg/antlr/runtime/debug/DebugTokenStream;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    new-instance v0, Lorg/antlr/runtime/debug/DebugTokenStream;

    invoke-direct {v0, p1, v1}, Lorg/antlr/runtime/debug/DebugTokenStream;-><init>(Lorg/antlr/runtime/TokenStream;Lorg/antlr/runtime/debug/DebugEventListener;)V

    move-object p1, v0

    :cond_0
    invoke-direct {p0, p1, p2}, Lorg/antlr/runtime/Parser;-><init>(Lorg/antlr/runtime/TokenStream;Lorg/antlr/runtime/RecognizerSharedState;)V

    .line 36
    iput-object v1, p0, Lorg/antlr/runtime/debug/DebugParser;->dbg:Lorg/antlr/runtime/debug/DebugEventListener;

    const/4 p1, 0x0

    .line 41
    iput-boolean p1, p0, Lorg/antlr/runtime/debug/DebugParser;->isCyclicDecision:Z

    return-void
.end method

.method public constructor <init>(Lorg/antlr/runtime/TokenStream;Lorg/antlr/runtime/debug/DebugEventListener;)V
    .locals 1

    .line 56
    instance-of v0, p1, Lorg/antlr/runtime/debug/DebugTokenStream;

    if-nez v0, :cond_0

    new-instance v0, Lorg/antlr/runtime/debug/DebugTokenStream;

    invoke-direct {v0, p1, p2}, Lorg/antlr/runtime/debug/DebugTokenStream;-><init>(Lorg/antlr/runtime/TokenStream;Lorg/antlr/runtime/debug/DebugEventListener;)V

    move-object p1, v0

    :cond_0
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lorg/antlr/runtime/debug/DebugParser;-><init>(Lorg/antlr/runtime/TokenStream;Lorg/antlr/runtime/debug/DebugEventListener;Lorg/antlr/runtime/RecognizerSharedState;)V

    return-void
.end method

.method public constructor <init>(Lorg/antlr/runtime/TokenStream;Lorg/antlr/runtime/debug/DebugEventListener;Lorg/antlr/runtime/RecognizerSharedState;)V
    .locals 1

    .line 47
    instance-of v0, p1, Lorg/antlr/runtime/debug/DebugTokenStream;

    if-nez v0, :cond_0

    new-instance v0, Lorg/antlr/runtime/debug/DebugTokenStream;

    invoke-direct {v0, p1, p2}, Lorg/antlr/runtime/debug/DebugTokenStream;-><init>(Lorg/antlr/runtime/TokenStream;Lorg/antlr/runtime/debug/DebugEventListener;)V

    move-object p1, v0

    :cond_0
    invoke-direct {p0, p1, p3}, Lorg/antlr/runtime/Parser;-><init>(Lorg/antlr/runtime/TokenStream;Lorg/antlr/runtime/RecognizerSharedState;)V

    const/4 p1, 0x0

    .line 36
    iput-object p1, p0, Lorg/antlr/runtime/debug/DebugParser;->dbg:Lorg/antlr/runtime/debug/DebugEventListener;

    const/4 p1, 0x0

    .line 41
    iput-boolean p1, p0, Lorg/antlr/runtime/debug/DebugParser;->isCyclicDecision:Z

    .line 48
    invoke-virtual {p0, p2}, Lorg/antlr/runtime/debug/DebugParser;->setDebugListener(Lorg/antlr/runtime/debug/DebugEventListener;)V

    return-void
.end method


# virtual methods
.method public beginBacktrack(I)V
    .locals 0

    .line 89
    iget-object p0, p0, Lorg/antlr/runtime/debug/DebugParser;->dbg:Lorg/antlr/runtime/debug/DebugEventListener;

    invoke-interface {p0, p1}, Lorg/antlr/runtime/debug/DebugEventListener;->beginBacktrack(I)V

    return-void
.end method

.method public beginResync()V
    .locals 0

    .line 80
    iget-object p0, p0, Lorg/antlr/runtime/debug/DebugParser;->dbg:Lorg/antlr/runtime/debug/DebugEventListener;

    invoke-interface {p0}, Lorg/antlr/runtime/debug/DebugEventListener;->beginResync()V

    return-void
.end method

.method public endBacktrack(IZ)V
    .locals 0

    .line 93
    iget-object p0, p0, Lorg/antlr/runtime/debug/DebugParser;->dbg:Lorg/antlr/runtime/debug/DebugEventListener;

    invoke-interface {p0, p1, p2}, Lorg/antlr/runtime/debug/DebugEventListener;->endBacktrack(IZ)V

    return-void
.end method

.method public endResync()V
    .locals 0

    .line 85
    iget-object p0, p0, Lorg/antlr/runtime/debug/DebugParser;->dbg:Lorg/antlr/runtime/debug/DebugEventListener;

    invoke-interface {p0}, Lorg/antlr/runtime/debug/DebugEventListener;->endResync()V

    return-void
.end method

.method public getDebugListener()Lorg/antlr/runtime/debug/DebugEventListener;
    .locals 0

    .line 70
    iget-object p0, p0, Lorg/antlr/runtime/debug/DebugParser;->dbg:Lorg/antlr/runtime/debug/DebugEventListener;

    return-object p0
.end method

.method public reportError(Ljava/io/IOException;)V
    .locals 0

    .line 74
    sget-object p0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {p0, p1}, Ljava/io/PrintStream;->println(Ljava/lang/Object;)V

    .line 75
    sget-object p0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {p1, p0}, Ljava/io/IOException;->printStackTrace(Ljava/io/PrintStream;)V

    return-void
.end method

.method public reportError(Lorg/antlr/runtime/RecognitionException;)V
    .locals 0

    .line 98
    invoke-super {p0, p1}, Lorg/antlr/runtime/Parser;->reportError(Lorg/antlr/runtime/RecognitionException;)V

    .line 99
    iget-object p0, p0, Lorg/antlr/runtime/debug/DebugParser;->dbg:Lorg/antlr/runtime/debug/DebugEventListener;

    invoke-interface {p0, p1}, Lorg/antlr/runtime/debug/DebugEventListener;->recognitionException(Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public setDebugListener(Lorg/antlr/runtime/debug/DebugEventListener;)V
    .locals 1

    .line 63
    iget-object v0, p0, Lorg/antlr/runtime/debug/DebugParser;->input:Lorg/antlr/runtime/TokenStream;

    instance-of v0, v0, Lorg/antlr/runtime/debug/DebugTokenStream;

    if-eqz v0, :cond_0

    .line 64
    iget-object v0, p0, Lorg/antlr/runtime/debug/DebugParser;->input:Lorg/antlr/runtime/TokenStream;

    check-cast v0, Lorg/antlr/runtime/debug/DebugTokenStream;

    invoke-virtual {v0, p1}, Lorg/antlr/runtime/debug/DebugTokenStream;->setDebugListener(Lorg/antlr/runtime/debug/DebugEventListener;)V

    .line 66
    :cond_0
    iput-object p1, p0, Lorg/antlr/runtime/debug/DebugParser;->dbg:Lorg/antlr/runtime/debug/DebugEventListener;

    return-void
.end method
