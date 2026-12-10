.class public Lorg/jf/dexlib2/rewriter/DebugItemRewriter$RewrittenStartLocal;
.super Lorg/jf/dexlib2/rewriter/DebugItemRewriter$BaseRewrittenLocalInfoDebugItem;
.source "DebugItemRewriter.java"

# interfaces
.implements Lorg/jf/dexlib2/iface/debug/StartLocal;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jf/dexlib2/rewriter/DebugItemRewriter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4
    name = "RewrittenStartLocal"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/jf/dexlib2/rewriter/DebugItemRewriter$BaseRewrittenLocalInfoDebugItem<",
        "Lorg/jf/dexlib2/iface/debug/StartLocal;",
        ">;",
        "Lorg/jf/dexlib2/iface/debug/StartLocal;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lorg/jf/dexlib2/rewriter/DebugItemRewriter;


# direct methods
.method public constructor <init>(Lorg/jf/dexlib2/rewriter/DebugItemRewriter;Lorg/jf/dexlib2/iface/debug/StartLocal;)V
    .locals 0

    .line 94
    iput-object p1, p0, Lorg/jf/dexlib2/rewriter/DebugItemRewriter$RewrittenStartLocal;->this$0:Lorg/jf/dexlib2/rewriter/DebugItemRewriter;

    .line 95
    invoke-direct {p0, p1, p2}, Lorg/jf/dexlib2/rewriter/DebugItemRewriter$BaseRewrittenLocalInfoDebugItem;-><init>(Lorg/jf/dexlib2/rewriter/DebugItemRewriter;Lorg/jf/dexlib2/iface/debug/DebugItem;)V

    return-void
.end method


# virtual methods
.method public getNameReference()Lorg/jf/dexlib2/iface/reference/StringReference;
    .locals 0

    .line 103
    iget-object p0, p0, Lorg/jf/dexlib2/rewriter/DebugItemRewriter$RewrittenStartLocal;->debugItem:Lorg/jf/dexlib2/iface/debug/DebugItem;

    check-cast p0, Lorg/jf/dexlib2/iface/debug/StartLocal;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/debug/StartLocal;->getNameReference()Lorg/jf/dexlib2/iface/reference/StringReference;

    move-result-object p0

    return-object p0
.end method

.method public getRegister()I
    .locals 0

    .line 99
    iget-object p0, p0, Lorg/jf/dexlib2/rewriter/DebugItemRewriter$RewrittenStartLocal;->debugItem:Lorg/jf/dexlib2/iface/debug/DebugItem;

    check-cast p0, Lorg/jf/dexlib2/iface/debug/StartLocal;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/debug/StartLocal;->getRegister()I

    move-result p0

    return p0
.end method

.method public getSignatureReference()Lorg/jf/dexlib2/iface/reference/StringReference;
    .locals 0

    .line 116
    iget-object p0, p0, Lorg/jf/dexlib2/rewriter/DebugItemRewriter$RewrittenStartLocal;->debugItem:Lorg/jf/dexlib2/iface/debug/DebugItem;

    check-cast p0, Lorg/jf/dexlib2/iface/debug/StartLocal;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/debug/StartLocal;->getSignatureReference()Lorg/jf/dexlib2/iface/reference/StringReference;

    move-result-object p0

    return-object p0
.end method

.method public getTypeReference()Lorg/jf/dexlib2/iface/reference/TypeReference;
    .locals 1

    .line 107
    iget-object v0, p0, Lorg/jf/dexlib2/rewriter/DebugItemRewriter$RewrittenStartLocal;->debugItem:Lorg/jf/dexlib2/iface/debug/DebugItem;

    check-cast v0, Lorg/jf/dexlib2/iface/debug/StartLocal;

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/debug/StartLocal;->getTypeReference()Lorg/jf/dexlib2/iface/reference/TypeReference;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 112
    :cond_0
    iget-object p0, p0, Lorg/jf/dexlib2/rewriter/DebugItemRewriter$RewrittenStartLocal;->this$0:Lorg/jf/dexlib2/rewriter/DebugItemRewriter;

    iget-object p0, p0, Lorg/jf/dexlib2/rewriter/DebugItemRewriter;->rewriters:Lorg/jf/dexlib2/rewriter/Rewriters;

    invoke-interface {p0}, Lorg/jf/dexlib2/rewriter/Rewriters;->getTypeRewriter()Lorg/jf/dexlib2/rewriter/Rewriter;

    move-result-object p0

    invoke-static {p0, v0}, Lorg/jf/dexlib2/rewriter/RewriterUtils;->rewriteTypeReference(Lorg/jf/dexlib2/rewriter/Rewriter;Lorg/jf/dexlib2/iface/reference/TypeReference;)Lorg/jf/dexlib2/iface/reference/TypeReference;

    move-result-object p0

    return-object p0
.end method
