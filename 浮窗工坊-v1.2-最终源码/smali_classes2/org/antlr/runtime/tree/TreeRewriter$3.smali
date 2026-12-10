.class Lorg/antlr/runtime/tree/TreeRewriter$3;
.super Ljava/lang/Object;
.source "TreeRewriter.java"

# interfaces
.implements Lorg/antlr/runtime/tree/TreeRewriter$fptr;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/antlr/runtime/tree/TreeRewriter;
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

    .line 114
    iput-object p1, p0, Lorg/antlr/runtime/tree/TreeRewriter$3;->this$0:Lorg/antlr/runtime/tree/TreeRewriter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public rule()Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    .line 116
    iget-object p0, p0, Lorg/antlr/runtime/tree/TreeRewriter$3;->this$0:Lorg/antlr/runtime/tree/TreeRewriter;

    invoke-virtual {p0}, Lorg/antlr/runtime/tree/TreeRewriter;->bottomup()Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
