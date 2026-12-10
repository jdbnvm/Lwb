.class public Lorg/antlr/runtime/debug/DebugTreeParser;
.super Lorg/antlr/runtime/tree/TreeParser;
.source "DebugTreeParser.java"


# instance fields
.field protected dbg:Lorg/antlr/runtime/debug/DebugEventListener;

.field public isCyclicDecision:Z


# direct methods
.method public constructor <init>(Lorg/antlr/runtime/tree/TreeNodeStream;Lorg/antlr/runtime/RecognizerSharedState;)V
    .locals 2

    .line 54
    instance-of v0, p1, Lorg/antlr/runtime/debug/DebugTreeNodeStream;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    new-instance v0, Lorg/antlr/runtime/debug/DebugTreeNodeStream;

    invoke-direct {v0, p1, v1}, Lorg/antlr/runtime/debug/DebugTreeNodeStream;-><init>(Lorg/antlr/runtime/tree/TreeNodeStream;Lorg/antlr/runtime/debug/DebugEventListener;)V

    move-object p1, v0

    :cond_0
    invoke-direct {p0, p1, p2}, Lorg/antlr/runtime/tree/TreeParser;-><init>(Lorg/antlr/runtime/tree/TreeNodeStream;Lorg/antlr/runtime/RecognizerSharedState;)V

    .line 38
    iput-object v1, p0, Lorg/antlr/runtime/debug/DebugTreeParser;->dbg:Lorg/antlr/runtime/debug/DebugEventListener;

    const/4 p1, 0x0

    .line 43
    iput-boolean p1, p0, Lorg/antlr/runtime/debug/DebugTreeParser;->isCyclicDecision:Z

    return-void
.end method

.method public constructor <init>(Lorg/antlr/runtime/tree/TreeNodeStream;Lorg/antlr/runtime/debug/DebugEventListener;)V
    .locals 1

    .line 58
    instance-of v0, p1, Lorg/antlr/runtime/debug/DebugTreeNodeStream;

    if-nez v0, :cond_0

    new-instance v0, Lorg/antlr/runtime/debug/DebugTreeNodeStream;

    invoke-direct {v0, p1, p2}, Lorg/antlr/runtime/debug/DebugTreeNodeStream;-><init>(Lorg/antlr/runtime/tree/TreeNodeStream;Lorg/antlr/runtime/debug/DebugEventListener;)V

    move-object p1, v0

    :cond_0
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lorg/antlr/runtime/debug/DebugTreeParser;-><init>(Lorg/antlr/runtime/tree/TreeNodeStream;Lorg/antlr/runtime/debug/DebugEventListener;Lorg/antlr/runtime/RecognizerSharedState;)V

    return-void
.end method

.method public constructor <init>(Lorg/antlr/runtime/tree/TreeNodeStream;Lorg/antlr/runtime/debug/DebugEventListener;Lorg/antlr/runtime/RecognizerSharedState;)V
    .locals 1

    .line 49
    instance-of v0, p1, Lorg/antlr/runtime/debug/DebugTreeNodeStream;

    if-nez v0, :cond_0

    new-instance v0, Lorg/antlr/runtime/debug/DebugTreeNodeStream;

    invoke-direct {v0, p1, p2}, Lorg/antlr/runtime/debug/DebugTreeNodeStream;-><init>(Lorg/antlr/runtime/tree/TreeNodeStream;Lorg/antlr/runtime/debug/DebugEventListener;)V

    move-object p1, v0

    :cond_0
    invoke-direct {p0, p1, p3}, Lorg/antlr/runtime/tree/TreeParser;-><init>(Lorg/antlr/runtime/tree/TreeNodeStream;Lorg/antlr/runtime/RecognizerSharedState;)V

    const/4 p1, 0x0

    .line 38
    iput-object p1, p0, Lorg/antlr/runtime/debug/DebugTreeParser;->dbg:Lorg/antlr/runtime/debug/DebugEventListener;

    const/4 p1, 0x0

    .line 43
    iput-boolean p1, p0, Lorg/antlr/runtime/debug/DebugTreeParser;->isCyclicDecision:Z

    .line 50
    invoke-virtual {p0, p2}, Lorg/antlr/runtime/debug/DebugTreeParser;->setDebugListener(Lorg/antlr/runtime/debug/DebugEventListener;)V

    return-void
.end method


# virtual methods
.method public beginBacktrack(I)V
    .locals 0

    .line 107
    iget-object p0, p0, Lorg/antlr/runtime/debug/DebugTreeParser;->dbg:Lorg/antlr/runtime/debug/DebugEventListener;

    invoke-interface {p0, p1}, Lorg/antlr/runtime/debug/DebugEventListener;->beginBacktrack(I)V

    return-void
.end method

.method public beginResync()V
    .locals 0

    .line 98
    iget-object p0, p0, Lorg/antlr/runtime/debug/DebugTreeParser;->dbg:Lorg/antlr/runtime/debug/DebugEventListener;

    invoke-interface {p0}, Lorg/antlr/runtime/debug/DebugEventListener;->beginResync()V

    return-void
.end method

.method public endBacktrack(IZ)V
    .locals 0

    .line 111
    iget-object p0, p0, Lorg/antlr/runtime/debug/DebugTreeParser;->dbg:Lorg/antlr/runtime/debug/DebugEventListener;

    invoke-interface {p0, p1, p2}, Lorg/antlr/runtime/debug/DebugEventListener;->endBacktrack(IZ)V

    return-void
.end method

.method public endResync()V
    .locals 0

    .line 103
    iget-object p0, p0, Lorg/antlr/runtime/debug/DebugTreeParser;->dbg:Lorg/antlr/runtime/debug/DebugEventListener;

    invoke-interface {p0}, Lorg/antlr/runtime/debug/DebugEventListener;->endResync()V

    return-void
.end method

.method public getDebugListener()Lorg/antlr/runtime/debug/DebugEventListener;
    .locals 0

    .line 72
    iget-object p0, p0, Lorg/antlr/runtime/debug/DebugTreeParser;->dbg:Lorg/antlr/runtime/debug/DebugEventListener;

    return-object p0
.end method

.method protected getMissingSymbol(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;
    .locals 0

    .line 91
    invoke-super {p0, p1, p2, p3, p4}, Lorg/antlr/runtime/tree/TreeParser;->getMissingSymbol(Lorg/antlr/runtime/IntStream;Lorg/antlr/runtime/RecognitionException;ILorg/antlr/runtime/BitSet;)Ljava/lang/Object;

    move-result-object p1

    .line 92
    iget-object p0, p0, Lorg/antlr/runtime/debug/DebugTreeParser;->dbg:Lorg/antlr/runtime/debug/DebugEventListener;

    invoke-interface {p0, p1}, Lorg/antlr/runtime/debug/DebugEventListener;->consumeNode(Ljava/lang/Object;)V

    return-object p1
.end method

.method public reportError(Ljava/io/IOException;)V
    .locals 0

    .line 76
    sget-object p0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {p0, p1}, Ljava/io/PrintStream;->println(Ljava/lang/Object;)V

    .line 77
    sget-object p0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {p1, p0}, Ljava/io/IOException;->printStackTrace(Ljava/io/PrintStream;)V

    return-void
.end method

.method public reportError(Lorg/antlr/runtime/RecognitionException;)V
    .locals 0

    .line 82
    iget-object p0, p0, Lorg/antlr/runtime/debug/DebugTreeParser;->dbg:Lorg/antlr/runtime/debug/DebugEventListener;

    invoke-interface {p0, p1}, Lorg/antlr/runtime/debug/DebugEventListener;->recognitionException(Lorg/antlr/runtime/RecognitionException;)V

    return-void
.end method

.method public setDebugListener(Lorg/antlr/runtime/debug/DebugEventListener;)V
    .locals 1

    .line 65
    iget-object v0, p0, Lorg/antlr/runtime/debug/DebugTreeParser;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    instance-of v0, v0, Lorg/antlr/runtime/debug/DebugTreeNodeStream;

    if-eqz v0, :cond_0

    .line 66
    iget-object v0, p0, Lorg/antlr/runtime/debug/DebugTreeParser;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    check-cast v0, Lorg/antlr/runtime/debug/DebugTreeNodeStream;

    invoke-virtual {v0, p1}, Lorg/antlr/runtime/debug/DebugTreeNodeStream;->setDebugListener(Lorg/antlr/runtime/debug/DebugEventListener;)V

    .line 68
    :cond_0
    iput-object p1, p0, Lorg/antlr/runtime/debug/DebugTreeParser;->dbg:Lorg/antlr/runtime/debug/DebugEventListener;

    return-void
.end method
