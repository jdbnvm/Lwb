.class public Lorg/antlr/runtime/debug/DebugEventHub;
.super Ljava/lang/Object;
.source "DebugEventHub.java"

# interfaces
.implements Lorg/antlr/runtime/debug/DebugEventListener;


# instance fields
.field protected listeners:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/antlr/runtime/debug/DebugEventListener;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lorg/antlr/runtime/debug/DebugEventListener;)V
    .locals 1

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/antlr/runtime/debug/DebugEventHub;->listeners:Ljava/util/List;

    .line 46
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public constructor <init>(Lorg/antlr/runtime/debug/DebugEventListener;Lorg/antlr/runtime/debug/DebugEventListener;)V
    .locals 1

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/antlr/runtime/debug/DebugEventHub;->listeners:Ljava/util/List;

    .line 50
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 51
    iget-object p0, p0, Lorg/antlr/runtime/debug/DebugEventHub;->listeners:Ljava/util/List;

    invoke-interface {p0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method


# virtual methods
.method public LT(ILjava/lang/Object;)V
    .locals 2

    const/4 v0, 0x0

    .line 259
    :goto_0
    iget-object v1, p0, Lorg/antlr/runtime/debug/DebugEventHub;->listeners:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 260
    iget-object v1, p0, Lorg/antlr/runtime/debug/DebugEventHub;->listeners:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/debug/DebugEventListener;

    .line 261
    invoke-interface {v1, p1, p2}, Lorg/antlr/runtime/debug/DebugEventListener;->LT(ILjava/lang/Object;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public LT(ILorg/antlr/runtime/Token;)V
    .locals 2

    const/4 v0, 0x0

    .line 152
    :goto_0
    iget-object v1, p0, Lorg/antlr/runtime/debug/DebugEventHub;->listeners:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 153
    iget-object v1, p0, Lorg/antlr/runtime/debug/DebugEventHub;->listeners:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/debug/DebugEventListener;

    .line 154
    invoke-interface {v1, p1, p2}, Lorg/antlr/runtime/debug/DebugEventListener;->LT(ILorg/antlr/runtime/Token;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public addChild(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 2

    const/4 v0, 0x0

    .line 310
    :goto_0
    iget-object v1, p0, Lorg/antlr/runtime/debug/DebugEventHub;->listeners:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 311
    iget-object v1, p0, Lorg/antlr/runtime/debug/DebugEventHub;->listeners:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/debug/DebugEventListener;

    .line 312
    invoke-interface {v1, p1, p2}, Lorg/antlr/runtime/debug/DebugEventListener;->addChild(Ljava/lang/Object;Ljava/lang/Object;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public addListener(Lorg/antlr/runtime/debug/DebugEventListener;)V
    .locals 0

    .line 58
    iget-object p0, p0, Lorg/antlr/runtime/debug/DebugEventHub;->listeners:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public becomeRoot(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 2

    const/4 v0, 0x0

    .line 302
    :goto_0
    iget-object v1, p0, Lorg/antlr/runtime/debug/DebugEventHub;->listeners:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 303
    iget-object v1, p0, Lorg/antlr/runtime/debug/DebugEventHub;->listeners:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/debug/DebugEventListener;

    .line 304
    invoke-interface {v1, p1, p2}, Lorg/antlr/runtime/debug/DebugEventListener;->becomeRoot(Ljava/lang/Object;Ljava/lang/Object;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public beginBacktrack(I)V
    .locals 2

    const/4 v0, 0x0

    .line 184
    :goto_0
    iget-object v1, p0, Lorg/antlr/runtime/debug/DebugEventHub;->listeners:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 185
    iget-object v1, p0, Lorg/antlr/runtime/debug/DebugEventHub;->listeners:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/debug/DebugEventListener;

    .line 186
    invoke-interface {v1, p1}, Lorg/antlr/runtime/debug/DebugEventListener;->beginBacktrack(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public beginResync()V
    .locals 2

    const/4 v0, 0x0

    .line 208
    :goto_0
    iget-object v1, p0, Lorg/antlr/runtime/debug/DebugEventHub;->listeners:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 209
    iget-object v1, p0, Lorg/antlr/runtime/debug/DebugEventHub;->listeners:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/debug/DebugEventListener;

    .line 210
    invoke-interface {v1}, Lorg/antlr/runtime/debug/DebugEventListener;->beginResync()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public commence()V
    .locals 2

    const/4 v0, 0x0

    .line 232
    :goto_0
    iget-object v1, p0, Lorg/antlr/runtime/debug/DebugEventHub;->listeners:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 233
    iget-object v1, p0, Lorg/antlr/runtime/debug/DebugEventHub;->listeners:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/debug/DebugEventListener;

    .line 234
    invoke-interface {v1}, Lorg/antlr/runtime/debug/DebugEventListener;->commence()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public consumeHiddenToken(Lorg/antlr/runtime/Token;)V
    .locals 2

    const/4 v0, 0x0

    .line 144
    :goto_0
    iget-object v1, p0, Lorg/antlr/runtime/debug/DebugEventHub;->listeners:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 145
    iget-object v1, p0, Lorg/antlr/runtime/debug/DebugEventHub;->listeners:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/debug/DebugEventListener;

    .line 146
    invoke-interface {v1, p1}, Lorg/antlr/runtime/debug/DebugEventListener;->consumeHiddenToken(Lorg/antlr/runtime/Token;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public consumeNode(Ljava/lang/Object;)V
    .locals 2

    const/4 v0, 0x0

    .line 251
    :goto_0
    iget-object v1, p0, Lorg/antlr/runtime/debug/DebugEventHub;->listeners:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 252
    iget-object v1, p0, Lorg/antlr/runtime/debug/DebugEventHub;->listeners:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/debug/DebugEventListener;

    .line 253
    invoke-interface {v1, p1}, Lorg/antlr/runtime/debug/DebugEventListener;->consumeNode(Ljava/lang/Object;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public consumeToken(Lorg/antlr/runtime/Token;)V
    .locals 2

    const/4 v0, 0x0

    .line 136
    :goto_0
    iget-object v1, p0, Lorg/antlr/runtime/debug/DebugEventHub;->listeners:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 137
    iget-object v1, p0, Lorg/antlr/runtime/debug/DebugEventHub;->listeners:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/debug/DebugEventListener;

    .line 138
    invoke-interface {v1, p1}, Lorg/antlr/runtime/debug/DebugEventListener;->consumeToken(Lorg/antlr/runtime/Token;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public createNode(Ljava/lang/Object;)V
    .locals 2

    const/4 v0, 0x0

    .line 286
    :goto_0
    iget-object v1, p0, Lorg/antlr/runtime/debug/DebugEventHub;->listeners:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 287
    iget-object v1, p0, Lorg/antlr/runtime/debug/DebugEventHub;->listeners:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/debug/DebugEventListener;

    .line 288
    invoke-interface {v1, p1}, Lorg/antlr/runtime/debug/DebugEventListener;->createNode(Ljava/lang/Object;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public createNode(Ljava/lang/Object;Lorg/antlr/runtime/Token;)V
    .locals 2

    const/4 v0, 0x0

    .line 294
    :goto_0
    iget-object v1, p0, Lorg/antlr/runtime/debug/DebugEventHub;->listeners:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 295
    iget-object v1, p0, Lorg/antlr/runtime/debug/DebugEventHub;->listeners:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/debug/DebugEventListener;

    .line 296
    invoke-interface {v1, p1, p2}, Lorg/antlr/runtime/debug/DebugEventListener;->createNode(Ljava/lang/Object;Lorg/antlr/runtime/Token;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public endBacktrack(IZ)V
    .locals 2

    const/4 v0, 0x0

    .line 192
    :goto_0
    iget-object v1, p0, Lorg/antlr/runtime/debug/DebugEventHub;->listeners:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 193
    iget-object v1, p0, Lorg/antlr/runtime/debug/DebugEventHub;->listeners:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/debug/DebugEventListener;

    .line 194
    invoke-interface {v1, p1, p2}, Lorg/antlr/runtime/debug/DebugEventListener;->endBacktrack(IZ)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public endResync()V
    .locals 2

    const/4 v0, 0x0

    .line 216
    :goto_0
    iget-object v1, p0, Lorg/antlr/runtime/debug/DebugEventHub;->listeners:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 217
    iget-object v1, p0, Lorg/antlr/runtime/debug/DebugEventHub;->listeners:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/debug/DebugEventListener;

    .line 218
    invoke-interface {v1}, Lorg/antlr/runtime/debug/DebugEventListener;->endResync()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public enterAlt(I)V
    .locals 2

    const/4 v0, 0x0

    .line 88
    :goto_0
    iget-object v1, p0, Lorg/antlr/runtime/debug/DebugEventHub;->listeners:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 89
    iget-object v1, p0, Lorg/antlr/runtime/debug/DebugEventHub;->listeners:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/debug/DebugEventListener;

    .line 90
    invoke-interface {v1, p1}, Lorg/antlr/runtime/debug/DebugEventListener;->enterAlt(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public enterDecision(IZ)V
    .locals 2

    const/4 v0, 0x0

    .line 112
    :goto_0
    iget-object v1, p0, Lorg/antlr/runtime/debug/DebugEventHub;->listeners:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 113
    iget-object v1, p0, Lorg/antlr/runtime/debug/DebugEventHub;->listeners:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/debug/DebugEventListener;

    .line 114
    invoke-interface {v1, p1, p2}, Lorg/antlr/runtime/debug/DebugEventListener;->enterDecision(IZ)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public enterRule(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    const/4 v0, 0x0

    .line 72
    :goto_0
    iget-object v1, p0, Lorg/antlr/runtime/debug/DebugEventHub;->listeners:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 73
    iget-object v1, p0, Lorg/antlr/runtime/debug/DebugEventHub;->listeners:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/debug/DebugEventListener;

    .line 74
    invoke-interface {v1, p1, p2}, Lorg/antlr/runtime/debug/DebugEventListener;->enterRule(Ljava/lang/String;Ljava/lang/String;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public enterSubRule(I)V
    .locals 2

    const/4 v0, 0x0

    .line 96
    :goto_0
    iget-object v1, p0, Lorg/antlr/runtime/debug/DebugEventHub;->listeners:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 97
    iget-object v1, p0, Lorg/antlr/runtime/debug/DebugEventHub;->listeners:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/debug/DebugEventListener;

    .line 98
    invoke-interface {v1, p1}, Lorg/antlr/runtime/debug/DebugEventListener;->enterSubRule(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public errorNode(Ljava/lang/Object;)V
    .locals 2

    const/4 v0, 0x0

    .line 278
    :goto_0
    iget-object v1, p0, Lorg/antlr/runtime/debug/DebugEventHub;->listeners:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 279
    iget-object v1, p0, Lorg/antlr/runtime/debug/DebugEventHub;->listeners:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/debug/DebugEventListener;

    .line 280
    invoke-interface {v1, p1}, Lorg/antlr/runtime/debug/DebugEventListener;->errorNode(Ljava/lang/Object;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public exitDecision(I)V
    .locals 2

    const/4 v0, 0x0

    .line 120
    :goto_0
    iget-object v1, p0, Lorg/antlr/runtime/debug/DebugEventHub;->listeners:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 121
    iget-object v1, p0, Lorg/antlr/runtime/debug/DebugEventHub;->listeners:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/debug/DebugEventListener;

    .line 122
    invoke-interface {v1, p1}, Lorg/antlr/runtime/debug/DebugEventListener;->exitDecision(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public exitRule(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    const/4 v0, 0x0

    .line 80
    :goto_0
    iget-object v1, p0, Lorg/antlr/runtime/debug/DebugEventHub;->listeners:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 81
    iget-object v1, p0, Lorg/antlr/runtime/debug/DebugEventHub;->listeners:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/debug/DebugEventListener;

    .line 82
    invoke-interface {v1, p1, p2}, Lorg/antlr/runtime/debug/DebugEventListener;->exitRule(Ljava/lang/String;Ljava/lang/String;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public exitSubRule(I)V
    .locals 2

    const/4 v0, 0x0

    .line 104
    :goto_0
    iget-object v1, p0, Lorg/antlr/runtime/debug/DebugEventHub;->listeners:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 105
    iget-object v1, p0, Lorg/antlr/runtime/debug/DebugEventHub;->listeners:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/debug/DebugEventListener;

    .line 106
    invoke-interface {v1, p1}, Lorg/antlr/runtime/debug/DebugEventListener;->exitSubRule(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public location(II)V
    .locals 2

    const/4 v0, 0x0

    .line 128
    :goto_0
    iget-object v1, p0, Lorg/antlr/runtime/debug/DebugEventHub;->listeners:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 129
    iget-object v1, p0, Lorg/antlr/runtime/debug/DebugEventHub;->listeners:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/debug/DebugEventListener;

    .line 130
    invoke-interface {v1, p1, p2}, Lorg/antlr/runtime/debug/DebugEventListener;->location(II)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public mark(I)V
    .locals 2

    const/4 v0, 0x0

    .line 160
    :goto_0
    iget-object v1, p0, Lorg/antlr/runtime/debug/DebugEventHub;->listeners:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 161
    iget-object v1, p0, Lorg/antlr/runtime/debug/DebugEventHub;->listeners:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/debug/DebugEventListener;

    .line 162
    invoke-interface {v1, p1}, Lorg/antlr/runtime/debug/DebugEventListener;->mark(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public nilNode(Ljava/lang/Object;)V
    .locals 2

    const/4 v0, 0x0

    .line 270
    :goto_0
    iget-object v1, p0, Lorg/antlr/runtime/debug/DebugEventHub;->listeners:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 271
    iget-object v1, p0, Lorg/antlr/runtime/debug/DebugEventHub;->listeners:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/debug/DebugEventListener;

    .line 272
    invoke-interface {v1, p1}, Lorg/antlr/runtime/debug/DebugEventListener;->nilNode(Ljava/lang/Object;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public recognitionException(Lorg/antlr/runtime/RecognitionException;)V
    .locals 2

    const/4 v0, 0x0

    .line 200
    :goto_0
    iget-object v1, p0, Lorg/antlr/runtime/debug/DebugEventHub;->listeners:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 201
    iget-object v1, p0, Lorg/antlr/runtime/debug/DebugEventHub;->listeners:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/debug/DebugEventListener;

    .line 202
    invoke-interface {v1, p1}, Lorg/antlr/runtime/debug/DebugEventListener;->recognitionException(Lorg/antlr/runtime/RecognitionException;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public rewind()V
    .locals 2

    const/4 v0, 0x0

    .line 176
    :goto_0
    iget-object v1, p0, Lorg/antlr/runtime/debug/DebugEventHub;->listeners:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 177
    iget-object v1, p0, Lorg/antlr/runtime/debug/DebugEventHub;->listeners:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/debug/DebugEventListener;

    .line 178
    invoke-interface {v1}, Lorg/antlr/runtime/debug/DebugEventListener;->rewind()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public rewind(I)V
    .locals 2

    const/4 v0, 0x0

    .line 168
    :goto_0
    iget-object v1, p0, Lorg/antlr/runtime/debug/DebugEventHub;->listeners:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 169
    iget-object v1, p0, Lorg/antlr/runtime/debug/DebugEventHub;->listeners:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/debug/DebugEventListener;

    .line 170
    invoke-interface {v1, p1}, Lorg/antlr/runtime/debug/DebugEventListener;->rewind(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public semanticPredicate(ZLjava/lang/String;)V
    .locals 2

    const/4 v0, 0x0

    .line 224
    :goto_0
    iget-object v1, p0, Lorg/antlr/runtime/debug/DebugEventHub;->listeners:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 225
    iget-object v1, p0, Lorg/antlr/runtime/debug/DebugEventHub;->listeners:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/debug/DebugEventListener;

    .line 226
    invoke-interface {v1, p1, p2}, Lorg/antlr/runtime/debug/DebugEventListener;->semanticPredicate(ZLjava/lang/String;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public setTokenBoundaries(Ljava/lang/Object;II)V
    .locals 2

    const/4 v0, 0x0

    .line 318
    :goto_0
    iget-object v1, p0, Lorg/antlr/runtime/debug/DebugEventHub;->listeners:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 319
    iget-object v1, p0, Lorg/antlr/runtime/debug/DebugEventHub;->listeners:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/debug/DebugEventListener;

    .line 320
    invoke-interface {v1, p1, p2, p3}, Lorg/antlr/runtime/debug/DebugEventListener;->setTokenBoundaries(Ljava/lang/Object;II)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public terminate()V
    .locals 2

    const/4 v0, 0x0

    .line 240
    :goto_0
    iget-object v1, p0, Lorg/antlr/runtime/debug/DebugEventHub;->listeners:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 241
    iget-object v1, p0, Lorg/antlr/runtime/debug/DebugEventHub;->listeners:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/debug/DebugEventListener;

    .line 242
    invoke-interface {v1}, Lorg/antlr/runtime/debug/DebugEventListener;->terminate()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method
