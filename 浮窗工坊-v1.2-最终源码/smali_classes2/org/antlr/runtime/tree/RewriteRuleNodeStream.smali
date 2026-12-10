.class public Lorg/antlr/runtime/tree/RewriteRuleNodeStream;
.super Lorg/antlr/runtime/tree/RewriteRuleElementStream;
.source "RewriteRuleNodeStream.java"


# direct methods
.method public constructor <init>(Lorg/antlr/runtime/tree/TreeAdaptor;Ljava/lang/String;)V
    .locals 0

    .line 38
    invoke-direct {p0, p1, p2}, Lorg/antlr/runtime/tree/RewriteRuleElementStream;-><init>(Lorg/antlr/runtime/tree/TreeAdaptor;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Lorg/antlr/runtime/tree/TreeAdaptor;Ljava/lang/String;Ljava/lang/Object;)V
    .locals 0

    .line 46
    invoke-direct {p0, p1, p2, p3}, Lorg/antlr/runtime/tree/RewriteRuleElementStream;-><init>(Lorg/antlr/runtime/tree/TreeAdaptor;Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public constructor <init>(Lorg/antlr/runtime/tree/TreeAdaptor;Ljava/lang/String;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/antlr/runtime/tree/TreeAdaptor;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 54
    invoke-direct {p0, p1, p2, p3}, Lorg/antlr/runtime/tree/RewriteRuleElementStream;-><init>(Lorg/antlr/runtime/tree/TreeAdaptor;Ljava/lang/String;Ljava/util/List;)V

    return-void
.end method


# virtual methods
.method protected dup(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 70
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string p1, "dup can\'t be called for a node stream."

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public nextNode()Ljava/lang/Object;
    .locals 0

    .line 58
    invoke-virtual {p0}, Lorg/antlr/runtime/tree/RewriteRuleNodeStream;->_next()Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method protected toTree(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 63
    iget-object p0, p0, Lorg/antlr/runtime/tree/RewriteRuleNodeStream;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    invoke-interface {p0, p1}, Lorg/antlr/runtime/tree/TreeAdaptor;->dupNode(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
