.class public Lorg/antlr/runtime/tree/CommonTree;
.super Lorg/antlr/runtime/tree/BaseTree;
.source "CommonTree.java"


# instance fields
.field public childIndex:I

.field public parent:Lorg/antlr/runtime/tree/CommonTree;

.field protected startIndex:I

.field protected stopIndex:I

.field public token:Lorg/antlr/runtime/Token;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 53
    invoke-direct {p0}, Lorg/antlr/runtime/tree/BaseTree;-><init>()V

    const/4 v0, -0x1

    .line 45
    iput v0, p0, Lorg/antlr/runtime/tree/CommonTree;->startIndex:I

    iput v0, p0, Lorg/antlr/runtime/tree/CommonTree;->stopIndex:I

    .line 51
    iput v0, p0, Lorg/antlr/runtime/tree/CommonTree;->childIndex:I

    return-void
.end method

.method public constructor <init>(Lorg/antlr/runtime/Token;)V
    .locals 1

    .line 62
    invoke-direct {p0}, Lorg/antlr/runtime/tree/BaseTree;-><init>()V

    const/4 v0, -0x1

    .line 45
    iput v0, p0, Lorg/antlr/runtime/tree/CommonTree;->startIndex:I

    iput v0, p0, Lorg/antlr/runtime/tree/CommonTree;->stopIndex:I

    .line 51
    iput v0, p0, Lorg/antlr/runtime/tree/CommonTree;->childIndex:I

    .line 63
    iput-object p1, p0, Lorg/antlr/runtime/tree/CommonTree;->token:Lorg/antlr/runtime/Token;

    return-void
.end method

.method public constructor <init>(Lorg/antlr/runtime/tree/CommonTree;)V
    .locals 1

    .line 56
    invoke-direct {p0, p1}, Lorg/antlr/runtime/tree/BaseTree;-><init>(Lorg/antlr/runtime/tree/Tree;)V

    const/4 v0, -0x1

    .line 45
    iput v0, p0, Lorg/antlr/runtime/tree/CommonTree;->startIndex:I

    iput v0, p0, Lorg/antlr/runtime/tree/CommonTree;->stopIndex:I

    .line 51
    iput v0, p0, Lorg/antlr/runtime/tree/CommonTree;->childIndex:I

    .line 57
    iget-object v0, p1, Lorg/antlr/runtime/tree/CommonTree;->token:Lorg/antlr/runtime/Token;

    iput-object v0, p0, Lorg/antlr/runtime/tree/CommonTree;->token:Lorg/antlr/runtime/Token;

    .line 58
    iget v0, p1, Lorg/antlr/runtime/tree/CommonTree;->startIndex:I

    iput v0, p0, Lorg/antlr/runtime/tree/CommonTree;->startIndex:I

    .line 59
    iget p1, p1, Lorg/antlr/runtime/tree/CommonTree;->stopIndex:I

    iput p1, p0, Lorg/antlr/runtime/tree/CommonTree;->stopIndex:I

    return-void
.end method


# virtual methods
.method public dupNode()Lorg/antlr/runtime/tree/Tree;
    .locals 1

    .line 72
    new-instance v0, Lorg/antlr/runtime/tree/CommonTree;

    invoke-direct {v0, p0}, Lorg/antlr/runtime/tree/CommonTree;-><init>(Lorg/antlr/runtime/tree/CommonTree;)V

    return-object v0
.end method

.method public getCharPositionInLine()I
    .locals 2

    .line 109
    iget-object v0, p0, Lorg/antlr/runtime/tree/CommonTree;->token:Lorg/antlr/runtime/Token;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lorg/antlr/runtime/Token;->getCharPositionInLine()I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    .line 115
    iget-object p0, p0, Lorg/antlr/runtime/tree/CommonTree;->token:Lorg/antlr/runtime/Token;

    invoke-interface {p0}, Lorg/antlr/runtime/Token;->getCharPositionInLine()I

    move-result p0

    return p0

    .line 110
    :cond_0
    invoke-virtual {p0}, Lorg/antlr/runtime/tree/CommonTree;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    if-lez v0, :cond_1

    .line 111
    invoke-virtual {p0, v1}, Lorg/antlr/runtime/tree/CommonTree;->getChild(I)Lorg/antlr/runtime/tree/Tree;

    move-result-object p0

    invoke-interface {p0}, Lorg/antlr/runtime/tree/Tree;->getCharPositionInLine()I

    move-result p0

    return p0

    :cond_1
    return v1
.end method

.method public getChildIndex()I
    .locals 0

    .line 169
    iget p0, p0, Lorg/antlr/runtime/tree/CommonTree;->childIndex:I

    return p0
.end method

.method public getLine()I
    .locals 2

    .line 98
    iget-object v0, p0, Lorg/antlr/runtime/tree/CommonTree;->token:Lorg/antlr/runtime/Token;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lorg/antlr/runtime/Token;->getLine()I

    move-result v0

    if-eqz v0, :cond_0

    .line 104
    iget-object p0, p0, Lorg/antlr/runtime/tree/CommonTree;->token:Lorg/antlr/runtime/Token;

    invoke-interface {p0}, Lorg/antlr/runtime/Token;->getLine()I

    move-result p0

    return p0

    .line 99
    :cond_0
    invoke-virtual {p0}, Lorg/antlr/runtime/tree/CommonTree;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    if-lez v0, :cond_1

    .line 100
    invoke-virtual {p0, v1}, Lorg/antlr/runtime/tree/CommonTree;->getChild(I)Lorg/antlr/runtime/tree/Tree;

    move-result-object p0

    invoke-interface {p0}, Lorg/antlr/runtime/tree/Tree;->getLine()I

    move-result p0

    return p0

    :cond_1
    return v1
.end method

.method public getParent()Lorg/antlr/runtime/tree/Tree;
    .locals 0

    .line 174
    iget-object p0, p0, Lorg/antlr/runtime/tree/CommonTree;->parent:Lorg/antlr/runtime/tree/CommonTree;

    return-object p0
.end method

.method public getText()Ljava/lang/String;
    .locals 0

    .line 90
    iget-object p0, p0, Lorg/antlr/runtime/tree/CommonTree;->token:Lorg/antlr/runtime/Token;

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 93
    :cond_0
    invoke-interface {p0}, Lorg/antlr/runtime/Token;->getText()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getToken()Lorg/antlr/runtime/Token;
    .locals 0

    .line 67
    iget-object p0, p0, Lorg/antlr/runtime/tree/CommonTree;->token:Lorg/antlr/runtime/Token;

    return-object p0
.end method

.method public getTokenStartIndex()I
    .locals 2

    .line 120
    iget v0, p0, Lorg/antlr/runtime/tree/CommonTree;->startIndex:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    iget-object p0, p0, Lorg/antlr/runtime/tree/CommonTree;->token:Lorg/antlr/runtime/Token;

    if-eqz p0, :cond_0

    .line 121
    invoke-interface {p0}, Lorg/antlr/runtime/Token;->getTokenIndex()I

    move-result p0

    return p0

    :cond_0
    return v0
.end method

.method public getTokenStopIndex()I
    .locals 2

    .line 133
    iget v0, p0, Lorg/antlr/runtime/tree/CommonTree;->stopIndex:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    iget-object p0, p0, Lorg/antlr/runtime/tree/CommonTree;->token:Lorg/antlr/runtime/Token;

    if-eqz p0, :cond_0

    .line 134
    invoke-interface {p0}, Lorg/antlr/runtime/Token;->getTokenIndex()I

    move-result p0

    return p0

    :cond_0
    return v0
.end method

.method public getType()I
    .locals 0

    .line 82
    iget-object p0, p0, Lorg/antlr/runtime/tree/CommonTree;->token:Lorg/antlr/runtime/Token;

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 85
    :cond_0
    invoke-interface {p0}, Lorg/antlr/runtime/Token;->getType()I

    move-result p0

    return p0
.end method

.method public isNil()Z
    .locals 0

    .line 77
    iget-object p0, p0, Lorg/antlr/runtime/tree/CommonTree;->token:Lorg/antlr/runtime/Token;

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public setChildIndex(I)V
    .locals 0

    .line 184
    iput p1, p0, Lorg/antlr/runtime/tree/CommonTree;->childIndex:I

    return-void
.end method

.method public setParent(Lorg/antlr/runtime/tree/Tree;)V
    .locals 0

    .line 179
    check-cast p1, Lorg/antlr/runtime/tree/CommonTree;

    iput-object p1, p0, Lorg/antlr/runtime/tree/CommonTree;->parent:Lorg/antlr/runtime/tree/CommonTree;

    return-void
.end method

.method public setTokenStartIndex(I)V
    .locals 0

    .line 128
    iput p1, p0, Lorg/antlr/runtime/tree/CommonTree;->startIndex:I

    return-void
.end method

.method public setTokenStopIndex(I)V
    .locals 0

    .line 141
    iput p1, p0, Lorg/antlr/runtime/tree/CommonTree;->stopIndex:I

    return-void
.end method

.method public setUnknownTokenBoundaries()V
    .locals 3

    .line 149
    iget-object v0, p0, Lorg/antlr/runtime/tree/CommonTree;->children:Ljava/util/List;

    if-nez v0, :cond_1

    .line 150
    iget v0, p0, Lorg/antlr/runtime/tree/CommonTree;->startIndex:I

    if-ltz v0, :cond_0

    iget v0, p0, Lorg/antlr/runtime/tree/CommonTree;->stopIndex:I

    if-gez v0, :cond_4

    .line 151
    :cond_0
    iget-object v0, p0, Lorg/antlr/runtime/tree/CommonTree;->token:Lorg/antlr/runtime/Token;

    invoke-interface {v0}, Lorg/antlr/runtime/Token;->getTokenIndex()I

    move-result v0

    iput v0, p0, Lorg/antlr/runtime/tree/CommonTree;->stopIndex:I

    iput v0, p0, Lorg/antlr/runtime/tree/CommonTree;->startIndex:I

    return-void

    :cond_1
    const/4 v0, 0x0

    move v1, v0

    .line 155
    :goto_0
    iget-object v2, p0, Lorg/antlr/runtime/tree/CommonTree;->children:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 156
    iget-object v2, p0, Lorg/antlr/runtime/tree/CommonTree;->children:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/antlr/runtime/tree/CommonTree;

    invoke-virtual {v2}, Lorg/antlr/runtime/tree/CommonTree;->setUnknownTokenBoundaries()V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 158
    :cond_2
    iget v1, p0, Lorg/antlr/runtime/tree/CommonTree;->startIndex:I

    if-ltz v1, :cond_3

    iget v1, p0, Lorg/antlr/runtime/tree/CommonTree;->stopIndex:I

    if-gez v1, :cond_4

    .line 159
    :cond_3
    iget-object v1, p0, Lorg/antlr/runtime/tree/CommonTree;->children:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_4

    .line 160
    iget-object v1, p0, Lorg/antlr/runtime/tree/CommonTree;->children:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/antlr/runtime/tree/CommonTree;

    .line 161
    iget-object v1, p0, Lorg/antlr/runtime/tree/CommonTree;->children:Ljava/util/List;

    iget-object v2, p0, Lorg/antlr/runtime/tree/CommonTree;->children:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/tree/CommonTree;

    .line 162
    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->getTokenStartIndex()I

    move-result v0

    iput v0, p0, Lorg/antlr/runtime/tree/CommonTree;->startIndex:I

    .line 163
    invoke-virtual {v1}, Lorg/antlr/runtime/tree/CommonTree;->getTokenStopIndex()I

    move-result v0

    iput v0, p0, Lorg/antlr/runtime/tree/CommonTree;->stopIndex:I

    :cond_4
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 189
    invoke-virtual {p0}, Lorg/antlr/runtime/tree/CommonTree;->isNil()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 190
    const-string p0, "nil"

    return-object p0

    .line 192
    :cond_0
    invoke-virtual {p0}, Lorg/antlr/runtime/tree/CommonTree;->getType()I

    move-result v0

    if-nez v0, :cond_1

    .line 193
    const-string p0, "<errornode>"

    return-object p0

    .line 195
    :cond_1
    iget-object p0, p0, Lorg/antlr/runtime/tree/CommonTree;->token:Lorg/antlr/runtime/Token;

    if-nez p0, :cond_2

    const/4 p0, 0x0

    return-object p0

    .line 198
    :cond_2
    invoke-interface {p0}, Lorg/antlr/runtime/Token;->getText()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
