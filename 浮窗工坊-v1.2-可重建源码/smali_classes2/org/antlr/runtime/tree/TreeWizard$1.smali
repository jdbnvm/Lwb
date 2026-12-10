.class Lorg/antlr/runtime/tree/TreeWizard$1;
.super Lorg/antlr/runtime/tree/TreeWizard$Visitor;
.source "TreeWizard.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/antlr/runtime/tree/TreeWizard;->find(Ljava/lang/Object;I)Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/antlr/runtime/tree/TreeWizard;

.field final synthetic val$nodes:Ljava/util/List;


# direct methods
.method constructor <init>(Lorg/antlr/runtime/tree/TreeWizard;Ljava/util/List;)V
    .locals 0

    .line 205
    iput-object p1, p0, Lorg/antlr/runtime/tree/TreeWizard$1;->this$0:Lorg/antlr/runtime/tree/TreeWizard;

    iput-object p2, p0, Lorg/antlr/runtime/tree/TreeWizard$1;->val$nodes:Ljava/util/List;

    invoke-direct {p0}, Lorg/antlr/runtime/tree/TreeWizard$Visitor;-><init>()V

    return-void
.end method


# virtual methods
.method public visit(Ljava/lang/Object;)V
    .locals 0

    .line 208
    iget-object p0, p0, Lorg/antlr/runtime/tree/TreeWizard$1;->val$nodes:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method
