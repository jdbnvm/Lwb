.class public Lorg/antlr/runtime/tree/CommonTreeAdaptor;
.super Lorg/antlr/runtime/tree/BaseTreeAdaptor;
.source "CommonTreeAdaptor.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 43
    invoke-direct {p0}, Lorg/antlr/runtime/tree/BaseTreeAdaptor;-><init>()V

    return-void
.end method


# virtual methods
.method public create(Lorg/antlr/runtime/Token;)Ljava/lang/Object;
    .locals 0

    .line 58
    new-instance p0, Lorg/antlr/runtime/tree/CommonTree;

    invoke-direct {p0, p1}, Lorg/antlr/runtime/tree/CommonTree;-><init>(Lorg/antlr/runtime/Token;)V

    return-object p0
.end method

.method public createToken(ILjava/lang/String;)Lorg/antlr/runtime/Token;
    .locals 0

    .line 71
    new-instance p0, Lorg/antlr/runtime/CommonToken;

    invoke-direct {p0, p1, p2}, Lorg/antlr/runtime/CommonToken;-><init>(ILjava/lang/String;)V

    return-object p0
.end method

.method public createToken(Lorg/antlr/runtime/Token;)Lorg/antlr/runtime/Token;
    .locals 0

    .line 90
    new-instance p0, Lorg/antlr/runtime/CommonToken;

    invoke-direct {p0, p1}, Lorg/antlr/runtime/CommonToken;-><init>(Lorg/antlr/runtime/Token;)V

    return-object p0
.end method

.method public dupNode(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 53
    :cond_0
    check-cast p1, Lorg/antlr/runtime/tree/Tree;

    invoke-interface {p1}, Lorg/antlr/runtime/tree/Tree;->dupNode()Lorg/antlr/runtime/tree/Tree;

    move-result-object p0

    return-object p0
.end method

.method public getChild(Ljava/lang/Object;I)Ljava/lang/Object;
    .locals 0

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 148
    :cond_0
    check-cast p1, Lorg/antlr/runtime/tree/Tree;

    invoke-interface {p1, p2}, Lorg/antlr/runtime/tree/Tree;->getChild(I)Lorg/antlr/runtime/tree/Tree;

    move-result-object p0

    return-object p0
.end method

.method public getChildCount(Ljava/lang/Object;)I
    .locals 0

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return p0

    .line 154
    :cond_0
    check-cast p1, Lorg/antlr/runtime/tree/Tree;

    invoke-interface {p1}, Lorg/antlr/runtime/tree/Tree;->getChildCount()I

    move-result p0

    return p0
.end method

.method public getChildIndex(Ljava/lang/Object;)I
    .locals 0

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return p0

    .line 171
    :cond_0
    check-cast p1, Lorg/antlr/runtime/tree/Tree;

    invoke-interface {p1}, Lorg/antlr/runtime/tree/Tree;->getChildIndex()I

    move-result p0

    return p0
.end method

.method public getParent(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 160
    :cond_0
    check-cast p1, Lorg/antlr/runtime/tree/Tree;

    invoke-interface {p1}, Lorg/antlr/runtime/tree/Tree;->getParent()Lorg/antlr/runtime/tree/Tree;

    move-result-object p0

    return-object p0
.end method

.method public getText(Ljava/lang/Object;)Ljava/lang/String;
    .locals 0

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 124
    :cond_0
    check-cast p1, Lorg/antlr/runtime/tree/Tree;

    invoke-interface {p1}, Lorg/antlr/runtime/tree/Tree;->getText()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getToken(Ljava/lang/Object;)Lorg/antlr/runtime/Token;
    .locals 0

    .line 139
    instance-of p0, p1, Lorg/antlr/runtime/tree/CommonTree;

    if-eqz p0, :cond_0

    .line 140
    check-cast p1, Lorg/antlr/runtime/tree/CommonTree;

    invoke-virtual {p1}, Lorg/antlr/runtime/tree/CommonTree;->getToken()Lorg/antlr/runtime/Token;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getTokenStartIndex(Ljava/lang/Object;)I
    .locals 0

    if-nez p1, :cond_0

    const/4 p0, -0x1

    return p0

    .line 112
    :cond_0
    check-cast p1, Lorg/antlr/runtime/tree/Tree;

    invoke-interface {p1}, Lorg/antlr/runtime/tree/Tree;->getTokenStartIndex()I

    move-result p0

    return p0
.end method

.method public getTokenStopIndex(Ljava/lang/Object;)I
    .locals 0

    if-nez p1, :cond_0

    const/4 p0, -0x1

    return p0

    .line 118
    :cond_0
    check-cast p1, Lorg/antlr/runtime/tree/Tree;

    invoke-interface {p1}, Lorg/antlr/runtime/tree/Tree;->getTokenStopIndex()I

    move-result p0

    return p0
.end method

.method public getType(Ljava/lang/Object;)I
    .locals 0

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return p0

    .line 130
    :cond_0
    check-cast p1, Lorg/antlr/runtime/tree/Tree;

    invoke-interface {p1}, Lorg/antlr/runtime/tree/Tree;->getType()I

    move-result p0

    return p0
.end method

.method public replaceChildren(Ljava/lang/Object;IILjava/lang/Object;)V
    .locals 0

    if-eqz p1, :cond_0

    .line 182
    check-cast p1, Lorg/antlr/runtime/tree/Tree;

    invoke-interface {p1, p2, p3, p4}, Lorg/antlr/runtime/tree/Tree;->replaceChildren(IILjava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public setChildIndex(Ljava/lang/Object;I)V
    .locals 0

    if-eqz p1, :cond_0

    .line 176
    check-cast p1, Lorg/antlr/runtime/tree/Tree;

    invoke-interface {p1, p2}, Lorg/antlr/runtime/tree/Tree;->setChildIndex(I)V

    :cond_0
    return-void
.end method

.method public setParent(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    if-eqz p1, :cond_0

    .line 165
    check-cast p1, Lorg/antlr/runtime/tree/Tree;

    check-cast p2, Lorg/antlr/runtime/tree/Tree;

    invoke-interface {p1, p2}, Lorg/antlr/runtime/tree/Tree;->setParent(Lorg/antlr/runtime/tree/Tree;)V

    :cond_0
    return-void
.end method

.method public setTokenBoundaries(Ljava/lang/Object;Lorg/antlr/runtime/Token;Lorg/antlr/runtime/Token;)V
    .locals 0

    if-nez p1, :cond_0

    return-void

    :cond_0
    const/4 p0, 0x0

    if-eqz p2, :cond_1

    .line 103
    invoke-interface {p2}, Lorg/antlr/runtime/Token;->getTokenIndex()I

    move-result p2

    goto :goto_0

    :cond_1
    move p2, p0

    :goto_0
    if-eqz p3, :cond_2

    .line 104
    invoke-interface {p3}, Lorg/antlr/runtime/Token;->getTokenIndex()I

    move-result p0

    .line 105
    :cond_2
    check-cast p1, Lorg/antlr/runtime/tree/Tree;

    invoke-interface {p1, p2}, Lorg/antlr/runtime/tree/Tree;->setTokenStartIndex(I)V

    .line 106
    invoke-interface {p1, p0}, Lorg/antlr/runtime/tree/Tree;->setTokenStopIndex(I)V

    return-void
.end method
