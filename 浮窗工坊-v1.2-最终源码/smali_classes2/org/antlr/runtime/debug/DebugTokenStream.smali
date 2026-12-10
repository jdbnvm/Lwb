.class public Lorg/antlr/runtime/debug/DebugTokenStream;
.super Ljava/lang/Object;
.source "DebugTokenStream.java"

# interfaces
.implements Lorg/antlr/runtime/TokenStream;


# instance fields
.field protected dbg:Lorg/antlr/runtime/debug/DebugEventListener;

.field protected initialStreamState:Z

.field public input:Lorg/antlr/runtime/TokenStream;

.field protected lastMarker:I


# direct methods
.method public constructor <init>(Lorg/antlr/runtime/TokenStream;Lorg/antlr/runtime/debug/DebugEventListener;)V
    .locals 1

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 35
    iput-boolean v0, p0, Lorg/antlr/runtime/debug/DebugTokenStream;->initialStreamState:Z

    .line 41
    iput-object p1, p0, Lorg/antlr/runtime/debug/DebugTokenStream;->input:Lorg/antlr/runtime/TokenStream;

    .line 42
    invoke-virtual {p0, p2}, Lorg/antlr/runtime/debug/DebugTokenStream;->setDebugListener(Lorg/antlr/runtime/debug/DebugEventListener;)V

    .line 45
    invoke-interface {p1, v0}, Lorg/antlr/runtime/TokenStream;->LT(I)Lorg/antlr/runtime/Token;

    return-void
.end method


# virtual methods
.method public LA(I)I
    .locals 2

    .line 90
    iget-boolean v0, p0, Lorg/antlr/runtime/debug/DebugTokenStream;->initialStreamState:Z

    if-eqz v0, :cond_0

    .line 91
    invoke-virtual {p0}, Lorg/antlr/runtime/debug/DebugTokenStream;->consumeInitialHiddenTokens()V

    .line 93
    :cond_0
    iget-object v0, p0, Lorg/antlr/runtime/debug/DebugTokenStream;->dbg:Lorg/antlr/runtime/debug/DebugEventListener;

    iget-object v1, p0, Lorg/antlr/runtime/debug/DebugTokenStream;->input:Lorg/antlr/runtime/TokenStream;

    invoke-interface {v1, p1}, Lorg/antlr/runtime/TokenStream;->LT(I)Lorg/antlr/runtime/Token;

    move-result-object v1

    invoke-interface {v0, p1, v1}, Lorg/antlr/runtime/debug/DebugEventListener;->LT(ILorg/antlr/runtime/Token;)V

    .line 94
    iget-object p0, p0, Lorg/antlr/runtime/debug/DebugTokenStream;->input:Lorg/antlr/runtime/TokenStream;

    invoke-interface {p0, p1}, Lorg/antlr/runtime/TokenStream;->LA(I)I

    move-result p0

    return p0
.end method

.method public LT(I)Lorg/antlr/runtime/Token;
    .locals 2

    .line 81
    iget-boolean v0, p0, Lorg/antlr/runtime/debug/DebugTokenStream;->initialStreamState:Z

    if-eqz v0, :cond_0

    .line 82
    invoke-virtual {p0}, Lorg/antlr/runtime/debug/DebugTokenStream;->consumeInitialHiddenTokens()V

    .line 84
    :cond_0
    iget-object v0, p0, Lorg/antlr/runtime/debug/DebugTokenStream;->dbg:Lorg/antlr/runtime/debug/DebugEventListener;

    iget-object v1, p0, Lorg/antlr/runtime/debug/DebugTokenStream;->input:Lorg/antlr/runtime/TokenStream;

    invoke-interface {v1, p1}, Lorg/antlr/runtime/TokenStream;->LT(I)Lorg/antlr/runtime/Token;

    move-result-object v1

    invoke-interface {v0, p1, v1}, Lorg/antlr/runtime/debug/DebugEventListener;->LT(ILorg/antlr/runtime/Token;)V

    .line 85
    iget-object p0, p0, Lorg/antlr/runtime/debug/DebugTokenStream;->input:Lorg/antlr/runtime/TokenStream;

    invoke-interface {p0, p1}, Lorg/antlr/runtime/TokenStream;->LT(I)Lorg/antlr/runtime/Token;

    move-result-object p0

    return-object p0
.end method

.method public consume()V
    .locals 5

    .line 54
    iget-boolean v0, p0, Lorg/antlr/runtime/debug/DebugTokenStream;->initialStreamState:Z

    if-eqz v0, :cond_0

    .line 55
    invoke-virtual {p0}, Lorg/antlr/runtime/debug/DebugTokenStream;->consumeInitialHiddenTokens()V

    .line 57
    :cond_0
    iget-object v0, p0, Lorg/antlr/runtime/debug/DebugTokenStream;->input:Lorg/antlr/runtime/TokenStream;

    invoke-interface {v0}, Lorg/antlr/runtime/TokenStream;->index()I

    move-result v0

    .line 58
    iget-object v1, p0, Lorg/antlr/runtime/debug/DebugTokenStream;->input:Lorg/antlr/runtime/TokenStream;

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Lorg/antlr/runtime/TokenStream;->LT(I)Lorg/antlr/runtime/Token;

    move-result-object v1

    .line 59
    iget-object v3, p0, Lorg/antlr/runtime/debug/DebugTokenStream;->input:Lorg/antlr/runtime/TokenStream;

    invoke-interface {v3}, Lorg/antlr/runtime/TokenStream;->consume()V

    .line 60
    iget-object v3, p0, Lorg/antlr/runtime/debug/DebugTokenStream;->input:Lorg/antlr/runtime/TokenStream;

    invoke-interface {v3}, Lorg/antlr/runtime/TokenStream;->index()I

    move-result v3

    .line 61
    iget-object v4, p0, Lorg/antlr/runtime/debug/DebugTokenStream;->dbg:Lorg/antlr/runtime/debug/DebugEventListener;

    invoke-interface {v4, v1}, Lorg/antlr/runtime/debug/DebugEventListener;->consumeToken(Lorg/antlr/runtime/Token;)V

    add-int/2addr v0, v2

    if-le v3, v0, :cond_1

    :goto_0
    if-ge v0, v3, :cond_1

    .line 65
    iget-object v1, p0, Lorg/antlr/runtime/debug/DebugTokenStream;->dbg:Lorg/antlr/runtime/debug/DebugEventListener;

    iget-object v2, p0, Lorg/antlr/runtime/debug/DebugTokenStream;->input:Lorg/antlr/runtime/TokenStream;

    invoke-interface {v2, v0}, Lorg/antlr/runtime/TokenStream;->get(I)Lorg/antlr/runtime/Token;

    move-result-object v2

    invoke-interface {v1, v2}, Lorg/antlr/runtime/debug/DebugEventListener;->consumeHiddenToken(Lorg/antlr/runtime/Token;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method protected consumeInitialHiddenTokens()V
    .locals 5

    .line 72
    iget-object v0, p0, Lorg/antlr/runtime/debug/DebugTokenStream;->input:Lorg/antlr/runtime/TokenStream;

    invoke-interface {v0}, Lorg/antlr/runtime/TokenStream;->index()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_0

    .line 74
    iget-object v3, p0, Lorg/antlr/runtime/debug/DebugTokenStream;->dbg:Lorg/antlr/runtime/debug/DebugEventListener;

    iget-object v4, p0, Lorg/antlr/runtime/debug/DebugTokenStream;->input:Lorg/antlr/runtime/TokenStream;

    invoke-interface {v4, v2}, Lorg/antlr/runtime/TokenStream;->get(I)Lorg/antlr/runtime/Token;

    move-result-object v4

    invoke-interface {v3, v4}, Lorg/antlr/runtime/debug/DebugEventListener;->consumeHiddenToken(Lorg/antlr/runtime/Token;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 76
    :cond_0
    iput-boolean v1, p0, Lorg/antlr/runtime/debug/DebugTokenStream;->initialStreamState:Z

    return-void
.end method

.method public get(I)Lorg/antlr/runtime/Token;
    .locals 0

    .line 99
    iget-object p0, p0, Lorg/antlr/runtime/debug/DebugTokenStream;->input:Lorg/antlr/runtime/TokenStream;

    invoke-interface {p0, p1}, Lorg/antlr/runtime/TokenStream;->get(I)Lorg/antlr/runtime/Token;

    move-result-object p0

    return-object p0
.end method

.method public getSourceName()Ljava/lang/String;
    .locals 0

    .line 154
    invoke-virtual {p0}, Lorg/antlr/runtime/debug/DebugTokenStream;->getTokenSource()Lorg/antlr/runtime/TokenSource;

    move-result-object p0

    invoke-interface {p0}, Lorg/antlr/runtime/TokenSource;->getSourceName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getTokenSource()Lorg/antlr/runtime/TokenSource;
    .locals 0

    .line 149
    iget-object p0, p0, Lorg/antlr/runtime/debug/DebugTokenStream;->input:Lorg/antlr/runtime/TokenStream;

    invoke-interface {p0}, Lorg/antlr/runtime/TokenStream;->getTokenSource()Lorg/antlr/runtime/TokenSource;

    move-result-object p0

    return-object p0
.end method

.method public index()I
    .locals 0

    .line 111
    iget-object p0, p0, Lorg/antlr/runtime/debug/DebugTokenStream;->input:Lorg/antlr/runtime/TokenStream;

    invoke-interface {p0}, Lorg/antlr/runtime/TokenStream;->index()I

    move-result p0

    return p0
.end method

.method public mark()I
    .locals 2

    .line 104
    iget-object v0, p0, Lorg/antlr/runtime/debug/DebugTokenStream;->input:Lorg/antlr/runtime/TokenStream;

    invoke-interface {v0}, Lorg/antlr/runtime/TokenStream;->mark()I

    move-result v0

    iput v0, p0, Lorg/antlr/runtime/debug/DebugTokenStream;->lastMarker:I

    .line 105
    iget-object v1, p0, Lorg/antlr/runtime/debug/DebugTokenStream;->dbg:Lorg/antlr/runtime/debug/DebugEventListener;

    invoke-interface {v1, v0}, Lorg/antlr/runtime/debug/DebugEventListener;->mark(I)V

    .line 106
    iget p0, p0, Lorg/antlr/runtime/debug/DebugTokenStream;->lastMarker:I

    return p0
.end method

.method public range()I
    .locals 0

    .line 116
    iget-object p0, p0, Lorg/antlr/runtime/debug/DebugTokenStream;->input:Lorg/antlr/runtime/TokenStream;

    invoke-interface {p0}, Lorg/antlr/runtime/TokenStream;->range()I

    move-result p0

    return p0
.end method

.method public release(I)V
    .locals 0

    return-void
.end method

.method public rewind()V
    .locals 1

    .line 127
    iget-object v0, p0, Lorg/antlr/runtime/debug/DebugTokenStream;->dbg:Lorg/antlr/runtime/debug/DebugEventListener;

    invoke-interface {v0}, Lorg/antlr/runtime/debug/DebugEventListener;->rewind()V

    .line 128
    iget-object v0, p0, Lorg/antlr/runtime/debug/DebugTokenStream;->input:Lorg/antlr/runtime/TokenStream;

    iget p0, p0, Lorg/antlr/runtime/debug/DebugTokenStream;->lastMarker:I

    invoke-interface {v0, p0}, Lorg/antlr/runtime/TokenStream;->rewind(I)V

    return-void
.end method

.method public rewind(I)V
    .locals 1

    .line 121
    iget-object v0, p0, Lorg/antlr/runtime/debug/DebugTokenStream;->dbg:Lorg/antlr/runtime/debug/DebugEventListener;

    invoke-interface {v0, p1}, Lorg/antlr/runtime/debug/DebugEventListener;->rewind(I)V

    .line 122
    iget-object p0, p0, Lorg/antlr/runtime/debug/DebugTokenStream;->input:Lorg/antlr/runtime/TokenStream;

    invoke-interface {p0, p1}, Lorg/antlr/runtime/TokenStream;->rewind(I)V

    return-void
.end method

.method public seek(I)V
    .locals 0

    .line 139
    iget-object p0, p0, Lorg/antlr/runtime/debug/DebugTokenStream;->input:Lorg/antlr/runtime/TokenStream;

    invoke-interface {p0, p1}, Lorg/antlr/runtime/TokenStream;->seek(I)V

    return-void
.end method

.method public setDebugListener(Lorg/antlr/runtime/debug/DebugEventListener;)V
    .locals 0

    .line 49
    iput-object p1, p0, Lorg/antlr/runtime/debug/DebugTokenStream;->dbg:Lorg/antlr/runtime/debug/DebugEventListener;

    return-void
.end method

.method public size()I
    .locals 0

    .line 144
    iget-object p0, p0, Lorg/antlr/runtime/debug/DebugTokenStream;->input:Lorg/antlr/runtime/TokenStream;

    invoke-interface {p0}, Lorg/antlr/runtime/TokenStream;->size()I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 159
    iget-object p0, p0, Lorg/antlr/runtime/debug/DebugTokenStream;->input:Lorg/antlr/runtime/TokenStream;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public toString(II)Ljava/lang/String;
    .locals 0

    .line 164
    iget-object p0, p0, Lorg/antlr/runtime/debug/DebugTokenStream;->input:Lorg/antlr/runtime/TokenStream;

    invoke-interface {p0, p1, p2}, Lorg/antlr/runtime/TokenStream;->toString(II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public toString(Lorg/antlr/runtime/Token;Lorg/antlr/runtime/Token;)Ljava/lang/String;
    .locals 0

    .line 169
    iget-object p0, p0, Lorg/antlr/runtime/debug/DebugTokenStream;->input:Lorg/antlr/runtime/TokenStream;

    invoke-interface {p0, p1, p2}, Lorg/antlr/runtime/TokenStream;->toString(Lorg/antlr/runtime/Token;Lorg/antlr/runtime/Token;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
