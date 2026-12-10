.class Lorg/antlr/runtime/tree/TreeWizard$3;
.super Ljava/lang/Object;
.source "TreeWizard.java"

# interfaces
.implements Lorg/antlr/runtime/tree/TreeWizard$ContextVisitor;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/antlr/runtime/tree/TreeWizard;->visit(Ljava/lang/Object;Ljava/lang/String;Lorg/antlr/runtime/tree/TreeWizard$ContextVisitor;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/antlr/runtime/tree/TreeWizard;

.field final synthetic val$labels:Ljava/util/Map;

.field final synthetic val$tpattern:Lorg/antlr/runtime/tree/TreeWizard$TreePattern;

.field final synthetic val$visitor:Lorg/antlr/runtime/tree/TreeWizard$ContextVisitor;


# direct methods
.method constructor <init>(Lorg/antlr/runtime/tree/TreeWizard;Ljava/util/Map;Lorg/antlr/runtime/tree/TreeWizard$TreePattern;Lorg/antlr/runtime/tree/TreeWizard$ContextVisitor;)V
    .locals 0

    .line 293
    iput-object p1, p0, Lorg/antlr/runtime/tree/TreeWizard$3;->this$0:Lorg/antlr/runtime/tree/TreeWizard;

    iput-object p2, p0, Lorg/antlr/runtime/tree/TreeWizard$3;->val$labels:Ljava/util/Map;

    iput-object p3, p0, Lorg/antlr/runtime/tree/TreeWizard$3;->val$tpattern:Lorg/antlr/runtime/tree/TreeWizard$TreePattern;

    iput-object p4, p0, Lorg/antlr/runtime/tree/TreeWizard$3;->val$visitor:Lorg/antlr/runtime/tree/TreeWizard$ContextVisitor;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public visit(Ljava/lang/Object;Ljava/lang/Object;ILjava/util/Map;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/lang/Object;",
            "I",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 297
    iget-object p4, p0, Lorg/antlr/runtime/tree/TreeWizard$3;->val$labels:Ljava/util/Map;

    invoke-interface {p4}, Ljava/util/Map;->clear()V

    .line 298
    iget-object p4, p0, Lorg/antlr/runtime/tree/TreeWizard$3;->this$0:Lorg/antlr/runtime/tree/TreeWizard;

    iget-object v0, p0, Lorg/antlr/runtime/tree/TreeWizard$3;->val$tpattern:Lorg/antlr/runtime/tree/TreeWizard$TreePattern;

    iget-object v1, p0, Lorg/antlr/runtime/tree/TreeWizard$3;->val$labels:Ljava/util/Map;

    invoke-virtual {p4, p1, v0, v1}, Lorg/antlr/runtime/tree/TreeWizard;->_parse(Ljava/lang/Object;Lorg/antlr/runtime/tree/TreeWizard$TreePattern;Ljava/util/Map;)Z

    move-result p4

    if-eqz p4, :cond_0

    .line 299
    iget-object p4, p0, Lorg/antlr/runtime/tree/TreeWizard$3;->val$visitor:Lorg/antlr/runtime/tree/TreeWizard$ContextVisitor;

    iget-object p0, p0, Lorg/antlr/runtime/tree/TreeWizard$3;->val$labels:Ljava/util/Map;

    invoke-interface {p4, p1, p2, p3, p0}, Lorg/antlr/runtime/tree/TreeWizard$ContextVisitor;->visit(Ljava/lang/Object;Ljava/lang/Object;ILjava/util/Map;)V

    :cond_0
    return-void
.end method
