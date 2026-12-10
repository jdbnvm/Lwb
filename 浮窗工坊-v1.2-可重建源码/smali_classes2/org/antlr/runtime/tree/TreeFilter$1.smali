.class Lorg/antlr/runtime/tree/TreeFilter$1;
.super Ljava/lang/Object;
.source "TreeFilter.java"

# interfaces
.implements Lorg/antlr/runtime/tree/TreeVisitorAction;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/antlr/runtime/tree/TreeFilter;->downup(Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/antlr/runtime/tree/TreeFilter;


# direct methods
.method constructor <init>(Lorg/antlr/runtime/tree/TreeFilter;)V
    .locals 0

    .line 111
    iput-object p1, p0, Lorg/antlr/runtime/tree/TreeFilter$1;->this$0:Lorg/antlr/runtime/tree/TreeFilter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public post(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 115
    iget-object p0, p0, Lorg/antlr/runtime/tree/TreeFilter$1;->this$0:Lorg/antlr/runtime/tree/TreeFilter;

    iget-object v0, p0, Lorg/antlr/runtime/tree/TreeFilter;->bottomup_fptr:Lorg/antlr/runtime/tree/TreeFilter$fptr;

    invoke-virtual {p0, p1, v0}, Lorg/antlr/runtime/tree/TreeFilter;->applyOnce(Ljava/lang/Object;Lorg/antlr/runtime/tree/TreeFilter$fptr;)V

    return-object p1
.end method

.method public pre(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 113
    iget-object p0, p0, Lorg/antlr/runtime/tree/TreeFilter$1;->this$0:Lorg/antlr/runtime/tree/TreeFilter;

    iget-object v0, p0, Lorg/antlr/runtime/tree/TreeFilter;->topdown_fptr:Lorg/antlr/runtime/tree/TreeFilter$fptr;

    invoke-virtual {p0, p1, v0}, Lorg/antlr/runtime/tree/TreeFilter;->applyOnce(Ljava/lang/Object;Lorg/antlr/runtime/tree/TreeFilter$fptr;)V

    return-object p1
.end method
