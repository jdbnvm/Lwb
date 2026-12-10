.class public Lorg/antlr/runtime/debug/DebugTreeNodeStream;
.super Ljava/lang/Object;
.source "DebugTreeNodeStream.java"

# interfaces
.implements Lorg/antlr/runtime/tree/TreeNodeStream;


# instance fields
.field protected adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

.field protected dbg:Lorg/antlr/runtime/debug/DebugEventListener;

.field protected initialStreamState:Z

.field protected input:Lorg/antlr/runtime/tree/TreeNodeStream;

.field protected lastMarker:I


# direct methods
.method public constructor <init>(Lorg/antlr/runtime/tree/TreeNodeStream;Lorg/antlr/runtime/debug/DebugEventListener;)V
    .locals 1

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 42
    iput-boolean v0, p0, Lorg/antlr/runtime/debug/DebugTreeNodeStream;->initialStreamState:Z

    .line 50
    iput-object p1, p0, Lorg/antlr/runtime/debug/DebugTreeNodeStream;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    .line 51
    invoke-interface {p1}, Lorg/antlr/runtime/tree/TreeNodeStream;->getTreeAdaptor()Lorg/antlr/runtime/tree/TreeAdaptor;

    move-result-object p1

    iput-object p1, p0, Lorg/antlr/runtime/debug/DebugTreeNodeStream;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    .line 52
    iget-object p1, p0, Lorg/antlr/runtime/debug/DebugTreeNodeStream;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {p1, v0}, Lorg/antlr/runtime/tree/TreeNodeStream;->setUniqueNavigationNodes(Z)V

    .line 53
    invoke-virtual {p0, p2}, Lorg/antlr/runtime/debug/DebugTreeNodeStream;->setDebugListener(Lorg/antlr/runtime/debug/DebugEventListener;)V

    return-void
.end method


# virtual methods
.method public LA(I)I
    .locals 2

    .line 89
    iget-object v0, p0, Lorg/antlr/runtime/debug/DebugTreeNodeStream;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v0, p1}, Lorg/antlr/runtime/tree/TreeNodeStream;->LT(I)Ljava/lang/Object;

    move-result-object v0

    .line 90
    iget-object v1, p0, Lorg/antlr/runtime/debug/DebugTreeNodeStream;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    invoke-interface {v1, v0}, Lorg/antlr/runtime/tree/TreeAdaptor;->getUniqueID(Ljava/lang/Object;)I

    .line 91
    iget-object v1, p0, Lorg/antlr/runtime/debug/DebugTreeNodeStream;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    invoke-interface {v1, v0}, Lorg/antlr/runtime/tree/TreeAdaptor;->getText(Ljava/lang/Object;)Ljava/lang/String;

    .line 92
    iget-object v1, p0, Lorg/antlr/runtime/debug/DebugTreeNodeStream;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    invoke-interface {v1, v0}, Lorg/antlr/runtime/tree/TreeAdaptor;->getType(Ljava/lang/Object;)I

    move-result v1

    .line 93
    iget-object p0, p0, Lorg/antlr/runtime/debug/DebugTreeNodeStream;->dbg:Lorg/antlr/runtime/debug/DebugEventListener;

    invoke-interface {p0, p1, v0}, Lorg/antlr/runtime/debug/DebugEventListener;->LT(ILjava/lang/Object;)V

    return v1
.end method

.method public LT(I)Ljava/lang/Object;
    .locals 2

    .line 79
    iget-object v0, p0, Lorg/antlr/runtime/debug/DebugTreeNodeStream;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v0, p1}, Lorg/antlr/runtime/tree/TreeNodeStream;->LT(I)Ljava/lang/Object;

    move-result-object v0

    .line 80
    iget-object v1, p0, Lorg/antlr/runtime/debug/DebugTreeNodeStream;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    invoke-interface {v1, v0}, Lorg/antlr/runtime/tree/TreeAdaptor;->getUniqueID(Ljava/lang/Object;)I

    .line 81
    iget-object v1, p0, Lorg/antlr/runtime/debug/DebugTreeNodeStream;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    invoke-interface {v1, v0}, Lorg/antlr/runtime/tree/TreeAdaptor;->getText(Ljava/lang/Object;)Ljava/lang/String;

    .line 82
    iget-object v1, p0, Lorg/antlr/runtime/debug/DebugTreeNodeStream;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    invoke-interface {v1, v0}, Lorg/antlr/runtime/tree/TreeAdaptor;->getType(Ljava/lang/Object;)I

    .line 83
    iget-object p0, p0, Lorg/antlr/runtime/debug/DebugTreeNodeStream;->dbg:Lorg/antlr/runtime/debug/DebugEventListener;

    invoke-interface {p0, p1, v0}, Lorg/antlr/runtime/debug/DebugEventListener;->LT(ILjava/lang/Object;)V

    return-object v0
.end method

.method public consume()V
    .locals 2

    .line 67
    iget-object v0, p0, Lorg/antlr/runtime/debug/DebugTreeNodeStream;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->LT(I)Ljava/lang/Object;

    move-result-object v0

    .line 68
    iget-object v1, p0, Lorg/antlr/runtime/debug/DebugTreeNodeStream;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v1}, Lorg/antlr/runtime/tree/TreeNodeStream;->consume()V

    .line 69
    iget-object p0, p0, Lorg/antlr/runtime/debug/DebugTreeNodeStream;->dbg:Lorg/antlr/runtime/debug/DebugEventListener;

    invoke-interface {p0, v0}, Lorg/antlr/runtime/debug/DebugEventListener;->consumeNode(Ljava/lang/Object;)V

    return-void
.end method

.method public get(I)Ljava/lang/Object;
    .locals 0

    .line 74
    iget-object p0, p0, Lorg/antlr/runtime/debug/DebugTreeNodeStream;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {p0, p1}, Lorg/antlr/runtime/tree/TreeNodeStream;->get(I)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public getSourceName()Ljava/lang/String;
    .locals 0

    .line 147
    invoke-virtual {p0}, Lorg/antlr/runtime/debug/DebugTreeNodeStream;->getTokenStream()Lorg/antlr/runtime/TokenStream;

    move-result-object p0

    invoke-interface {p0}, Lorg/antlr/runtime/TokenStream;->getSourceName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getTokenStream()Lorg/antlr/runtime/TokenStream;
    .locals 0

    .line 152
    iget-object p0, p0, Lorg/antlr/runtime/debug/DebugTreeNodeStream;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {p0}, Lorg/antlr/runtime/tree/TreeNodeStream;->getTokenStream()Lorg/antlr/runtime/TokenStream;

    move-result-object p0

    return-object p0
.end method

.method public getTreeAdaptor()Lorg/antlr/runtime/tree/TreeAdaptor;
    .locals 0

    .line 62
    iget-object p0, p0, Lorg/antlr/runtime/debug/DebugTreeNodeStream;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    return-object p0
.end method

.method public getTreeSource()Ljava/lang/Object;
    .locals 0

    .line 142
    iget-object p0, p0, Lorg/antlr/runtime/debug/DebugTreeNodeStream;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    return-object p0
.end method

.method public index()I
    .locals 0

    .line 106
    iget-object p0, p0, Lorg/antlr/runtime/debug/DebugTreeNodeStream;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {p0}, Lorg/antlr/runtime/tree/TreeNodeStream;->index()I

    move-result p0

    return p0
.end method

.method public mark()I
    .locals 2

    .line 99
    iget-object v0, p0, Lorg/antlr/runtime/debug/DebugTreeNodeStream;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {v0}, Lorg/antlr/runtime/tree/TreeNodeStream;->mark()I

    move-result v0

    iput v0, p0, Lorg/antlr/runtime/debug/DebugTreeNodeStream;->lastMarker:I

    .line 100
    iget-object v1, p0, Lorg/antlr/runtime/debug/DebugTreeNodeStream;->dbg:Lorg/antlr/runtime/debug/DebugEventListener;

    invoke-interface {v1, v0}, Lorg/antlr/runtime/debug/DebugEventListener;->mark(I)V

    .line 101
    iget p0, p0, Lorg/antlr/runtime/debug/DebugTreeNodeStream;->lastMarker:I

    return p0
.end method

.method public release(I)V
    .locals 0

    return-void
.end method

.method public replaceChildren(Ljava/lang/Object;IILjava/lang/Object;)V
    .locals 0

    .line 167
    iget-object p0, p0, Lorg/antlr/runtime/debug/DebugTreeNodeStream;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {p0, p1, p2, p3, p4}, Lorg/antlr/runtime/tree/TreeNodeStream;->replaceChildren(Ljava/lang/Object;IILjava/lang/Object;)V

    return-void
.end method

.method public reset()V
    .locals 0

    return-void
.end method

.method public rewind()V
    .locals 1

    .line 117
    iget-object v0, p0, Lorg/antlr/runtime/debug/DebugTreeNodeStream;->dbg:Lorg/antlr/runtime/debug/DebugEventListener;

    invoke-interface {v0}, Lorg/antlr/runtime/debug/DebugEventListener;->rewind()V

    .line 118
    iget-object v0, p0, Lorg/antlr/runtime/debug/DebugTreeNodeStream;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    iget p0, p0, Lorg/antlr/runtime/debug/DebugTreeNodeStream;->lastMarker:I

    invoke-interface {v0, p0}, Lorg/antlr/runtime/tree/TreeNodeStream;->rewind(I)V

    return-void
.end method

.method public rewind(I)V
    .locals 1

    .line 111
    iget-object v0, p0, Lorg/antlr/runtime/debug/DebugTreeNodeStream;->dbg:Lorg/antlr/runtime/debug/DebugEventListener;

    invoke-interface {v0, p1}, Lorg/antlr/runtime/debug/DebugEventListener;->rewind(I)V

    .line 112
    iget-object p0, p0, Lorg/antlr/runtime/debug/DebugTreeNodeStream;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {p0, p1}, Lorg/antlr/runtime/tree/TreeNodeStream;->rewind(I)V

    return-void
.end method

.method public seek(I)V
    .locals 0

    .line 129
    iget-object p0, p0, Lorg/antlr/runtime/debug/DebugTreeNodeStream;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {p0, p1}, Lorg/antlr/runtime/tree/TreeNodeStream;->seek(I)V

    return-void
.end method

.method public setDebugListener(Lorg/antlr/runtime/debug/DebugEventListener;)V
    .locals 0

    .line 57
    iput-object p1, p0, Lorg/antlr/runtime/debug/DebugTreeNodeStream;->dbg:Lorg/antlr/runtime/debug/DebugEventListener;

    return-void
.end method

.method public setUniqueNavigationNodes(Z)V
    .locals 0

    .line 162
    iget-object p0, p0, Lorg/antlr/runtime/debug/DebugTreeNodeStream;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {p0, p1}, Lorg/antlr/runtime/tree/TreeNodeStream;->setUniqueNavigationNodes(Z)V

    return-void
.end method

.method public size()I
    .locals 0

    .line 134
    iget-object p0, p0, Lorg/antlr/runtime/debug/DebugTreeNodeStream;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {p0}, Lorg/antlr/runtime/tree/TreeNodeStream;->size()I

    move-result p0

    return p0
.end method

.method public toString(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;
    .locals 0

    .line 172
    iget-object p0, p0, Lorg/antlr/runtime/debug/DebugTreeNodeStream;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    invoke-interface {p0, p1, p2}, Lorg/antlr/runtime/tree/TreeNodeStream;->toString(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
