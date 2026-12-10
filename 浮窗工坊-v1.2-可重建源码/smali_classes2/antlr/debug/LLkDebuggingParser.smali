.class public Lantlr/debug/LLkDebuggingParser;
.super Lantlr/LLkParser;
.source "LLkDebuggingParser.java"

# interfaces
.implements Lantlr/debug/DebuggingParser;


# static fields
.field static synthetic class$antlr$TokenBuffer:Ljava/lang/Class;

.field static synthetic class$antlr$TokenStream:Ljava/lang/Class;

.field static synthetic class$antlr$debug$LLkDebuggingParser:Ljava/lang/Class;


# instance fields
.field private _notDebugMode:Z

.field protected parserEventSupport:Lantlr/debug/ParserEventSupport;

.field protected ruleNames:[Ljava/lang/String;

.field protected semPredNames:[Ljava/lang/String;


# direct methods
.method public constructor <init>(I)V
    .locals 0

    .line 21
    invoke-direct {p0, p1}, Lantlr/LLkParser;-><init>(I)V

    .line 13
    new-instance p1, Lantlr/debug/ParserEventSupport;

    invoke-direct {p1, p0}, Lantlr/debug/ParserEventSupport;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Lantlr/debug/LLkDebuggingParser;->parserEventSupport:Lantlr/debug/ParserEventSupport;

    const/4 p1, 0x0

    .line 15
    iput-boolean p1, p0, Lantlr/debug/LLkDebuggingParser;->_notDebugMode:Z

    return-void
.end method

.method public constructor <init>(Lantlr/ParserSharedInputState;I)V
    .locals 0

    .line 24
    invoke-direct {p0, p1, p2}, Lantlr/LLkParser;-><init>(Lantlr/ParserSharedInputState;I)V

    .line 13
    new-instance p1, Lantlr/debug/ParserEventSupport;

    invoke-direct {p1, p0}, Lantlr/debug/ParserEventSupport;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Lantlr/debug/LLkDebuggingParser;->parserEventSupport:Lantlr/debug/ParserEventSupport;

    const/4 p1, 0x0

    .line 15
    iput-boolean p1, p0, Lantlr/debug/LLkDebuggingParser;->_notDebugMode:Z

    return-void
.end method

.method public constructor <init>(Lantlr/TokenBuffer;I)V
    .locals 0

    .line 27
    invoke-direct {p0, p1, p2}, Lantlr/LLkParser;-><init>(Lantlr/TokenBuffer;I)V

    .line 13
    new-instance p1, Lantlr/debug/ParserEventSupport;

    invoke-direct {p1, p0}, Lantlr/debug/ParserEventSupport;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Lantlr/debug/LLkDebuggingParser;->parserEventSupport:Lantlr/debug/ParserEventSupport;

    const/4 p1, 0x0

    .line 15
    iput-boolean p1, p0, Lantlr/debug/LLkDebuggingParser;->_notDebugMode:Z

    return-void
.end method

.method public constructor <init>(Lantlr/TokenStream;I)V
    .locals 0

    .line 30
    invoke-direct {p0, p1, p2}, Lantlr/LLkParser;-><init>(Lantlr/TokenStream;I)V

    .line 13
    new-instance p1, Lantlr/debug/ParserEventSupport;

    invoke-direct {p1, p0}, Lantlr/debug/ParserEventSupport;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Lantlr/debug/LLkDebuggingParser;->parserEventSupport:Lantlr/debug/ParserEventSupport;

    const/4 p1, 0x0

    .line 15
    iput-boolean p1, p0, Lantlr/debug/LLkDebuggingParser;->_notDebugMode:Z

    return-void
.end method

.method static synthetic class$(Ljava/lang/String;)Ljava/lang/Class;
    .locals 1

    .line 216
    :try_start_0
    invoke-static {p0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    new-instance v0, Ljava/lang/NoClassDefFoundError;

    invoke-virtual {p0}, Ljava/lang/ClassNotFoundException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/NoClassDefFoundError;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public LA(I)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/TokenStreamException;
        }
    .end annotation

    .line 107
    invoke-super {p0, p1}, Lantlr/LLkParser;->LA(I)I

    move-result v0

    .line 108
    iget-object p0, p0, Lantlr/debug/LLkDebuggingParser;->parserEventSupport:Lantlr/debug/ParserEventSupport;

    invoke-virtual {p0, p1, v0}, Lantlr/debug/ParserEventSupport;->fireLA(II)V

    return v0
.end method

.method public addMessageListener(Lantlr/debug/MessageListener;)V
    .locals 0

    .line 33
    iget-object p0, p0, Lantlr/debug/LLkDebuggingParser;->parserEventSupport:Lantlr/debug/ParserEventSupport;

    invoke-virtual {p0, p1}, Lantlr/debug/ParserEventSupport;->addMessageListener(Lantlr/debug/MessageListener;)V

    return-void
.end method

.method public addParserListener(Lantlr/debug/ParserListener;)V
    .locals 0

    .line 36
    iget-object p0, p0, Lantlr/debug/LLkDebuggingParser;->parserEventSupport:Lantlr/debug/ParserEventSupport;

    invoke-virtual {p0, p1}, Lantlr/debug/ParserEventSupport;->addParserListener(Lantlr/debug/ParserListener;)V

    return-void
.end method

.method public addParserMatchListener(Lantlr/debug/ParserMatchListener;)V
    .locals 0

    .line 39
    iget-object p0, p0, Lantlr/debug/LLkDebuggingParser;->parserEventSupport:Lantlr/debug/ParserEventSupport;

    invoke-virtual {p0, p1}, Lantlr/debug/ParserEventSupport;->addParserMatchListener(Lantlr/debug/ParserMatchListener;)V

    return-void
.end method

.method public addParserTokenListener(Lantlr/debug/ParserTokenListener;)V
    .locals 0

    .line 42
    iget-object p0, p0, Lantlr/debug/LLkDebuggingParser;->parserEventSupport:Lantlr/debug/ParserEventSupport;

    invoke-virtual {p0, p1}, Lantlr/debug/ParserEventSupport;->addParserTokenListener(Lantlr/debug/ParserTokenListener;)V

    return-void
.end method

.method public addSemanticPredicateListener(Lantlr/debug/SemanticPredicateListener;)V
    .locals 0

    .line 45
    iget-object p0, p0, Lantlr/debug/LLkDebuggingParser;->parserEventSupport:Lantlr/debug/ParserEventSupport;

    invoke-virtual {p0, p1}, Lantlr/debug/ParserEventSupport;->addSemanticPredicateListener(Lantlr/debug/SemanticPredicateListener;)V

    return-void
.end method

.method public addSyntacticPredicateListener(Lantlr/debug/SyntacticPredicateListener;)V
    .locals 0

    .line 48
    iget-object p0, p0, Lantlr/debug/LLkDebuggingParser;->parserEventSupport:Lantlr/debug/ParserEventSupport;

    invoke-virtual {p0, p1}, Lantlr/debug/ParserEventSupport;->addSyntacticPredicateListener(Lantlr/debug/SyntacticPredicateListener;)V

    return-void
.end method

.method public addTraceListener(Lantlr/debug/TraceListener;)V
    .locals 0

    .line 51
    iget-object p0, p0, Lantlr/debug/LLkDebuggingParser;->parserEventSupport:Lantlr/debug/ParserEventSupport;

    invoke-virtual {p0, p1}, Lantlr/debug/ParserEventSupport;->addTraceListener(Lantlr/debug/TraceListener;)V

    return-void
.end method

.method public consume()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/TokenStreamException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 56
    invoke-virtual {p0, v0}, Lantlr/debug/LLkDebuggingParser;->LA(I)I

    move-result v0

    .line 57
    invoke-super {p0}, Lantlr/LLkParser;->consume()V

    .line 58
    iget-object p0, p0, Lantlr/debug/LLkDebuggingParser;->parserEventSupport:Lantlr/debug/ParserEventSupport;

    invoke-virtual {p0, v0}, Lantlr/debug/ParserEventSupport;->fireConsume(I)V

    return-void
.end method

.method protected fireEnterRule(II)V
    .locals 1

    .line 61
    invoke-virtual {p0}, Lantlr/debug/LLkDebuggingParser;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 62
    iget-object v0, p0, Lantlr/debug/LLkDebuggingParser;->parserEventSupport:Lantlr/debug/ParserEventSupport;

    iget-object p0, p0, Lantlr/debug/LLkDebuggingParser;->inputState:Lantlr/ParserSharedInputState;

    iget p0, p0, Lantlr/ParserSharedInputState;->guessing:I

    invoke-virtual {v0, p1, p0, p2}, Lantlr/debug/ParserEventSupport;->fireEnterRule(III)V

    :cond_0
    return-void
.end method

.method protected fireExitRule(II)V
    .locals 1

    .line 65
    invoke-virtual {p0}, Lantlr/debug/LLkDebuggingParser;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 66
    iget-object v0, p0, Lantlr/debug/LLkDebuggingParser;->parserEventSupport:Lantlr/debug/ParserEventSupport;

    iget-object p0, p0, Lantlr/debug/LLkDebuggingParser;->inputState:Lantlr/ParserSharedInputState;

    iget p0, p0, Lantlr/ParserSharedInputState;->guessing:I

    invoke-virtual {v0, p1, p0, p2}, Lantlr/debug/ParserEventSupport;->fireExitRule(III)V

    :cond_0
    return-void
.end method

.method protected fireSemanticPredicateEvaluated(IIZ)Z
    .locals 1

    .line 69
    invoke-virtual {p0}, Lantlr/debug/LLkDebuggingParser;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 70
    iget-object v0, p0, Lantlr/debug/LLkDebuggingParser;->parserEventSupport:Lantlr/debug/ParserEventSupport;

    iget-object p0, p0, Lantlr/debug/LLkDebuggingParser;->inputState:Lantlr/ParserSharedInputState;

    iget p0, p0, Lantlr/ParserSharedInputState;->guessing:I

    invoke-virtual {v0, p1, p2, p3, p0}, Lantlr/debug/ParserEventSupport;->fireSemanticPredicateEvaluated(IIZI)Z

    move-result p0

    return p0

    :cond_0
    return p3
.end method

.method protected fireSyntacticPredicateFailed()V
    .locals 1

    .line 75
    invoke-virtual {p0}, Lantlr/debug/LLkDebuggingParser;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 76
    iget-object v0, p0, Lantlr/debug/LLkDebuggingParser;->parserEventSupport:Lantlr/debug/ParserEventSupport;

    iget-object p0, p0, Lantlr/debug/LLkDebuggingParser;->inputState:Lantlr/ParserSharedInputState;

    iget p0, p0, Lantlr/ParserSharedInputState;->guessing:I

    invoke-virtual {v0, p0}, Lantlr/debug/ParserEventSupport;->fireSyntacticPredicateFailed(I)V

    :cond_0
    return-void
.end method

.method protected fireSyntacticPredicateStarted()V
    .locals 1

    .line 79
    invoke-virtual {p0}, Lantlr/debug/LLkDebuggingParser;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 80
    iget-object v0, p0, Lantlr/debug/LLkDebuggingParser;->parserEventSupport:Lantlr/debug/ParserEventSupport;

    iget-object p0, p0, Lantlr/debug/LLkDebuggingParser;->inputState:Lantlr/ParserSharedInputState;

    iget p0, p0, Lantlr/ParserSharedInputState;->guessing:I

    invoke-virtual {v0, p0}, Lantlr/debug/ParserEventSupport;->fireSyntacticPredicateStarted(I)V

    :cond_0
    return-void
.end method

.method protected fireSyntacticPredicateSucceeded()V
    .locals 1

    .line 83
    invoke-virtual {p0}, Lantlr/debug/LLkDebuggingParser;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 84
    iget-object v0, p0, Lantlr/debug/LLkDebuggingParser;->parserEventSupport:Lantlr/debug/ParserEventSupport;

    iget-object p0, p0, Lantlr/debug/LLkDebuggingParser;->inputState:Lantlr/ParserSharedInputState;

    iget p0, p0, Lantlr/ParserSharedInputState;->guessing:I

    invoke-virtual {v0, p0}, Lantlr/debug/ParserEventSupport;->fireSyntacticPredicateSucceeded(I)V

    :cond_0
    return-void
.end method

.method public getRuleName(I)Ljava/lang/String;
    .locals 0

    .line 87
    iget-object p0, p0, Lantlr/debug/LLkDebuggingParser;->ruleNames:[Ljava/lang/String;

    aget-object p0, p0, p1

    return-object p0
.end method

.method public getSemPredName(I)Ljava/lang/String;
    .locals 0

    .line 90
    iget-object p0, p0, Lantlr/debug/LLkDebuggingParser;->semPredNames:[Ljava/lang/String;

    aget-object p0, p0, p1

    return-object p0
.end method

.method public declared-synchronized goToSleep()V
    .locals 1

    monitor-enter p0

    .line 93
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->wait()V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :goto_0
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0

    :catchall_0
    move-exception v0

    goto :goto_0

    .line 95
    :catch_0
    :goto_1
    monitor-exit p0

    return-void
.end method

.method public isDebugMode()Z
    .locals 0

    .line 97
    iget-boolean p0, p0, Lantlr/debug/LLkDebuggingParser;->_notDebugMode:Z

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public isGuessing()Z
    .locals 0

    .line 100
    iget-object p0, p0, Lantlr/debug/LLkDebuggingParser;->inputState:Lantlr/ParserSharedInputState;

    iget p0, p0, Lantlr/ParserSharedInputState;->guessing:I

    if-lez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public match(I)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/MismatchedTokenException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 116
    invoke-virtual {p0, v0}, Lantlr/debug/LLkDebuggingParser;->LT(I)Lantlr/Token;

    move-result-object v1

    invoke-virtual {v1}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v1

    .line 117
    invoke-virtual {p0, v0}, Lantlr/debug/LLkDebuggingParser;->LA(I)I

    move-result v0

    .line 119
    :try_start_0
    invoke-super {p0, p1}, Lantlr/LLkParser;->match(I)V

    .line 120
    iget-object v2, p0, Lantlr/debug/LLkDebuggingParser;->parserEventSupport:Lantlr/debug/ParserEventSupport;

    iget-object v3, p0, Lantlr/debug/LLkDebuggingParser;->inputState:Lantlr/ParserSharedInputState;

    iget v3, v3, Lantlr/ParserSharedInputState;->guessing:I

    invoke-virtual {v2, p1, v1, v3}, Lantlr/debug/ParserEventSupport;->fireMatch(ILjava/lang/String;I)V
    :try_end_0
    .catch Lantlr/MismatchedTokenException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v2

    .line 123
    iget-object v3, p0, Lantlr/debug/LLkDebuggingParser;->inputState:Lantlr/ParserSharedInputState;

    iget v3, v3, Lantlr/ParserSharedInputState;->guessing:I

    if-nez v3, :cond_0

    .line 124
    iget-object v3, p0, Lantlr/debug/LLkDebuggingParser;->parserEventSupport:Lantlr/debug/ParserEventSupport;

    iget-object p0, p0, Lantlr/debug/LLkDebuggingParser;->inputState:Lantlr/ParserSharedInputState;

    iget p0, p0, Lantlr/ParserSharedInputState;->guessing:I

    invoke-virtual {v3, v0, p1, v1, p0}, Lantlr/debug/ParserEventSupport;->fireMismatch(IILjava/lang/String;I)V

    .line 125
    :cond_0
    throw v2
.end method

.method public match(Lantlr/collections/impl/BitSet;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/MismatchedTokenException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 133
    invoke-virtual {p0, v0}, Lantlr/debug/LLkDebuggingParser;->LT(I)Lantlr/Token;

    move-result-object v1

    invoke-virtual {v1}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v1

    .line 134
    invoke-virtual {p0, v0}, Lantlr/debug/LLkDebuggingParser;->LA(I)I

    move-result v0

    .line 136
    :try_start_0
    invoke-super {p0, p1}, Lantlr/LLkParser;->match(Lantlr/collections/impl/BitSet;)V

    .line 137
    iget-object v2, p0, Lantlr/debug/LLkDebuggingParser;->parserEventSupport:Lantlr/debug/ParserEventSupport;

    iget-object v3, p0, Lantlr/debug/LLkDebuggingParser;->inputState:Lantlr/ParserSharedInputState;

    iget v3, v3, Lantlr/ParserSharedInputState;->guessing:I

    invoke-virtual {v2, v0, p1, v1, v3}, Lantlr/debug/ParserEventSupport;->fireMatch(ILantlr/collections/impl/BitSet;Ljava/lang/String;I)V
    :try_end_0
    .catch Lantlr/MismatchedTokenException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v2

    .line 140
    iget-object v3, p0, Lantlr/debug/LLkDebuggingParser;->inputState:Lantlr/ParserSharedInputState;

    iget v3, v3, Lantlr/ParserSharedInputState;->guessing:I

    if-nez v3, :cond_0

    .line 141
    iget-object v3, p0, Lantlr/debug/LLkDebuggingParser;->parserEventSupport:Lantlr/debug/ParserEventSupport;

    iget-object p0, p0, Lantlr/debug/LLkDebuggingParser;->inputState:Lantlr/ParserSharedInputState;

    iget p0, p0, Lantlr/ParserSharedInputState;->guessing:I

    invoke-virtual {v3, v0, p1, v1, p0}, Lantlr/debug/ParserEventSupport;->fireMismatch(ILantlr/collections/impl/BitSet;Ljava/lang/String;I)V

    .line 142
    :cond_0
    throw v2
.end method

.method public matchNot(I)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/MismatchedTokenException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 146
    invoke-virtual {p0, v0}, Lantlr/debug/LLkDebuggingParser;->LT(I)Lantlr/Token;

    move-result-object v1

    invoke-virtual {v1}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v1

    .line 147
    invoke-virtual {p0, v0}, Lantlr/debug/LLkDebuggingParser;->LA(I)I

    move-result v0

    .line 149
    :try_start_0
    invoke-super {p0, p1}, Lantlr/LLkParser;->matchNot(I)V

    .line 150
    iget-object v2, p0, Lantlr/debug/LLkDebuggingParser;->parserEventSupport:Lantlr/debug/ParserEventSupport;

    iget-object v3, p0, Lantlr/debug/LLkDebuggingParser;->inputState:Lantlr/ParserSharedInputState;

    iget v3, v3, Lantlr/ParserSharedInputState;->guessing:I

    invoke-virtual {v2, v0, p1, v1, v3}, Lantlr/debug/ParserEventSupport;->fireMatchNot(IILjava/lang/String;I)V
    :try_end_0
    .catch Lantlr/MismatchedTokenException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v2

    .line 153
    iget-object v3, p0, Lantlr/debug/LLkDebuggingParser;->inputState:Lantlr/ParserSharedInputState;

    iget v3, v3, Lantlr/ParserSharedInputState;->guessing:I

    if-nez v3, :cond_0

    .line 154
    iget-object v3, p0, Lantlr/debug/LLkDebuggingParser;->parserEventSupport:Lantlr/debug/ParserEventSupport;

    iget-object p0, p0, Lantlr/debug/LLkDebuggingParser;->inputState:Lantlr/ParserSharedInputState;

    iget p0, p0, Lantlr/ParserSharedInputState;->guessing:I

    invoke-virtual {v3, v0, p1, v1, p0}, Lantlr/debug/ParserEventSupport;->fireMismatchNot(IILjava/lang/String;I)V

    .line 155
    :cond_0
    throw v2
.end method

.method public removeMessageListener(Lantlr/debug/MessageListener;)V
    .locals 0

    .line 159
    iget-object p0, p0, Lantlr/debug/LLkDebuggingParser;->parserEventSupport:Lantlr/debug/ParserEventSupport;

    invoke-virtual {p0, p1}, Lantlr/debug/ParserEventSupport;->removeMessageListener(Lantlr/debug/MessageListener;)V

    return-void
.end method

.method public removeParserListener(Lantlr/debug/ParserListener;)V
    .locals 0

    .line 162
    iget-object p0, p0, Lantlr/debug/LLkDebuggingParser;->parserEventSupport:Lantlr/debug/ParserEventSupport;

    invoke-virtual {p0, p1}, Lantlr/debug/ParserEventSupport;->removeParserListener(Lantlr/debug/ParserListener;)V

    return-void
.end method

.method public removeParserMatchListener(Lantlr/debug/ParserMatchListener;)V
    .locals 0

    .line 165
    iget-object p0, p0, Lantlr/debug/LLkDebuggingParser;->parserEventSupport:Lantlr/debug/ParserEventSupport;

    invoke-virtual {p0, p1}, Lantlr/debug/ParserEventSupport;->removeParserMatchListener(Lantlr/debug/ParserMatchListener;)V

    return-void
.end method

.method public removeParserTokenListener(Lantlr/debug/ParserTokenListener;)V
    .locals 0

    .line 168
    iget-object p0, p0, Lantlr/debug/LLkDebuggingParser;->parserEventSupport:Lantlr/debug/ParserEventSupport;

    invoke-virtual {p0, p1}, Lantlr/debug/ParserEventSupport;->removeParserTokenListener(Lantlr/debug/ParserTokenListener;)V

    return-void
.end method

.method public removeSemanticPredicateListener(Lantlr/debug/SemanticPredicateListener;)V
    .locals 0

    .line 171
    iget-object p0, p0, Lantlr/debug/LLkDebuggingParser;->parserEventSupport:Lantlr/debug/ParserEventSupport;

    invoke-virtual {p0, p1}, Lantlr/debug/ParserEventSupport;->removeSemanticPredicateListener(Lantlr/debug/SemanticPredicateListener;)V

    return-void
.end method

.method public removeSyntacticPredicateListener(Lantlr/debug/SyntacticPredicateListener;)V
    .locals 0

    .line 174
    iget-object p0, p0, Lantlr/debug/LLkDebuggingParser;->parserEventSupport:Lantlr/debug/ParserEventSupport;

    invoke-virtual {p0, p1}, Lantlr/debug/ParserEventSupport;->removeSyntacticPredicateListener(Lantlr/debug/SyntacticPredicateListener;)V

    return-void
.end method

.method public removeTraceListener(Lantlr/debug/TraceListener;)V
    .locals 0

    .line 177
    iget-object p0, p0, Lantlr/debug/LLkDebuggingParser;->parserEventSupport:Lantlr/debug/ParserEventSupport;

    invoke-virtual {p0, p1}, Lantlr/debug/ParserEventSupport;->removeTraceListener(Lantlr/debug/TraceListener;)V

    return-void
.end method

.method public reportError(Lantlr/RecognitionException;)V
    .locals 1

    .line 181
    iget-object v0, p0, Lantlr/debug/LLkDebuggingParser;->parserEventSupport:Lantlr/debug/ParserEventSupport;

    invoke-virtual {v0, p1}, Lantlr/debug/ParserEventSupport;->fireReportError(Ljava/lang/Exception;)V

    .line 182
    invoke-super {p0, p1}, Lantlr/LLkParser;->reportError(Lantlr/RecognitionException;)V

    return-void
.end method

.method public reportError(Ljava/lang/String;)V
    .locals 1

    .line 186
    iget-object v0, p0, Lantlr/debug/LLkDebuggingParser;->parserEventSupport:Lantlr/debug/ParserEventSupport;

    invoke-virtual {v0, p1}, Lantlr/debug/ParserEventSupport;->fireReportError(Ljava/lang/String;)V

    .line 187
    invoke-super {p0, p1}, Lantlr/LLkParser;->reportError(Ljava/lang/String;)V

    return-void
.end method

.method public reportWarning(Ljava/lang/String;)V
    .locals 1

    .line 191
    iget-object v0, p0, Lantlr/debug/LLkDebuggingParser;->parserEventSupport:Lantlr/debug/ParserEventSupport;

    invoke-virtual {v0, p1}, Lantlr/debug/ParserEventSupport;->fireReportWarning(Ljava/lang/String;)V

    .line 192
    invoke-super {p0, p1}, Lantlr/LLkParser;->reportWarning(Ljava/lang/String;)V

    return-void
.end method

.method public setDebugMode(Z)V
    .locals 0

    xor-int/lit8 p1, p1, 0x1

    .line 195
    iput-boolean p1, p0, Lantlr/debug/LLkDebuggingParser;->_notDebugMode:Z

    return-void
.end method

.method public setupDebugging(Lantlr/TokenBuffer;)V
    .locals 1

    const/4 v0, 0x0

    .line 198
    invoke-virtual {p0, v0, p1}, Lantlr/debug/LLkDebuggingParser;->setupDebugging(Lantlr/TokenStream;Lantlr/TokenBuffer;)V

    return-void
.end method

.method public setupDebugging(Lantlr/TokenStream;)V
    .locals 1

    const/4 v0, 0x0

    .line 201
    invoke-virtual {p0, p1, v0}, Lantlr/debug/LLkDebuggingParser;->setupDebugging(Lantlr/TokenStream;Lantlr/TokenBuffer;)V

    return-void
.end method

.method protected setupDebugging(Lantlr/TokenStream;Lantlr/TokenBuffer;)V
    .locals 5

    const/4 v0, 0x1

    .line 205
    invoke-virtual {p0, v0}, Lantlr/debug/LLkDebuggingParser;->setDebugMode(Z)V

    .line 209
    :try_start_0
    const-string v1, "javax.swing.JButton"

    invoke-static {v1}, Lantlr/Utils;->loadClass(Ljava/lang/String;)Ljava/lang/Class;
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    goto :goto_0

    .line 212
    :catch_0
    :try_start_1
    sget-object v1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v2, "Swing is required to use ParseView, but is not present in your CLASSPATH"

    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 213
    invoke-static {v0}, Ljava/lang/System;->exit(I)V

    .line 215
    :goto_0
    const-string v1, "antlr.parseview.ParseView"

    invoke-static {v1}, Lantlr/Utils;->loadClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const/4 v2, 0x3

    .line 216
    new-array v2, v2, [Ljava/lang/Class;

    sget-object v3, Lantlr/debug/LLkDebuggingParser;->class$antlr$debug$LLkDebuggingParser:Ljava/lang/Class;

    if-nez v3, :cond_0

    const-string v3, "antlr.debug.LLkDebuggingParser"

    invoke-static {v3}, Lantlr/debug/LLkDebuggingParser;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    sput-object v3, Lantlr/debug/LLkDebuggingParser;->class$antlr$debug$LLkDebuggingParser:Ljava/lang/Class;

    :cond_0
    const/4 v4, 0x0

    aput-object v3, v2, v4

    sget-object v3, Lantlr/debug/LLkDebuggingParser;->class$antlr$TokenStream:Ljava/lang/Class;

    if-nez v3, :cond_1

    const-string v3, "antlr.TokenStream"

    invoke-static {v3}, Lantlr/debug/LLkDebuggingParser;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    sput-object v3, Lantlr/debug/LLkDebuggingParser;->class$antlr$TokenStream:Ljava/lang/Class;

    :cond_1
    aput-object v3, v2, v0

    sget-object v3, Lantlr/debug/LLkDebuggingParser;->class$antlr$TokenBuffer:Ljava/lang/Class;

    if-nez v3, :cond_2

    const-string v3, "antlr.TokenBuffer"

    invoke-static {v3}, Lantlr/debug/LLkDebuggingParser;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    sput-object v3, Lantlr/debug/LLkDebuggingParser;->class$antlr$TokenBuffer:Ljava/lang/Class;

    :cond_2
    const/4 v4, 0x2

    aput-object v3, v2, v4

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    .line 217
    filled-new-array {p0, p1, p2}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception p0

    .line 220
    sget-object p1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance p2, Ljava/lang/StringBuffer;

    const-string v1, "Error initializing ParseView: "

    invoke-direct {p2, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 221
    sget-object p0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string p1, "Please report this to Scott Stanchfield, thetick@magelang.com"

    invoke-virtual {p0, p1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 222
    invoke-static {v0}, Ljava/lang/System;->exit(I)V

    :goto_1
    return-void
.end method

.method public declared-synchronized wakeUp()V
    .locals 1

    monitor-enter p0

    .line 226
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->notify()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 227
    monitor-exit p0

    return-void

    :goto_0
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0

    :catchall_0
    move-exception v0

    goto :goto_0
.end method
