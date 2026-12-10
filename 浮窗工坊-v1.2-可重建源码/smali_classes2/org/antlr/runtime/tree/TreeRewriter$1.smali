.class Lorg/antlr/runtime/tree/TreeRewriter$1;
.super Ljava/lang/Object;
.source "TreeRewriter.java"

# interfaces
.implements Lorg/antlr/runtime/tree/TreeVisitorAction;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/antlr/runtime/tree/TreeRewriter;->downup(Ljava/lang/Object;Z)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/antlr/runtime/tree/TreeRewriter;


# direct methods
.method constructor <init>(Lorg/antlr/runtime/tree/TreeRewriter;)V
    .locals 0

    .line 91
    iput-object p1, p0, Lorg/antlr/runtime/tree/TreeRewriter$1;->this$0:Lorg/antlr/runtime/tree/TreeRewriter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public post(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 95
    iget-object p0, p0, Lorg/antlr/runtime/tree/TreeRewriter$1;->this$0:Lorg/antlr/runtime/tree/TreeRewriter;

    iget-object v0, p0, Lorg/antlr/runtime/tree/TreeRewriter;->bottomup_ftpr:Lorg/antlr/runtime/tree/TreeRewriter$fptr;

    invoke-virtual {p0, p1, v0}, Lorg/antlr/runtime/tree/TreeRewriter;->applyRepeatedly(Ljava/lang/Object;Lorg/antlr/runtime/tree/TreeRewriter$fptr;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public pre(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 93
    iget-object p0, p0, Lorg/antlr/runtime/tree/TreeRewriter$1;->this$0:Lorg/antlr/runtime/tree/TreeRewriter;

    iget-object v0, p0, Lorg/antlr/runtime/tree/TreeRewriter;->topdown_fptr:Lorg/antlr/runtime/tree/TreeRewriter$fptr;

    invoke-virtual {p0, p1, v0}, Lorg/antlr/runtime/tree/TreeRewriter;->applyOnce(Ljava/lang/Object;Lorg/antlr/runtime/tree/TreeRewriter$fptr;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
