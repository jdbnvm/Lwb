.class public Lorg/antlr/runtime/tree/TreeFilter;
.super Lorg/antlr/runtime/tree/TreeParser;
.source "TreeFilter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/antlr/runtime/tree/TreeFilter$fptr;
    }
.end annotation


# instance fields
.field bottomup_fptr:Lorg/antlr/runtime/tree/TreeFilter$fptr;

.field protected originalAdaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

.field protected originalTokenStream:Lorg/antlr/runtime/TokenStream;

.field topdown_fptr:Lorg/antlr/runtime/tree/TreeFilter$fptr;


# direct methods
.method public constructor <init>(Lorg/antlr/runtime/tree/TreeNodeStream;)V
    .locals 1

    .line 87
    new-instance v0, Lorg/antlr/runtime/RecognizerSharedState;

    invoke-direct {v0}, Lorg/antlr/runtime/RecognizerSharedState;-><init>()V

    invoke-direct {p0, p1, v0}, Lorg/antlr/runtime/tree/TreeFilter;-><init>(Lorg/antlr/runtime/tree/TreeNodeStream;Lorg/antlr/runtime/RecognizerSharedState;)V

    return-void
.end method

.method public constructor <init>(Lorg/antlr/runtime/tree/TreeNodeStream;Lorg/antlr/runtime/RecognizerSharedState;)V
    .locals 0

    .line 90
    invoke-direct {p0, p1, p2}, Lorg/antlr/runtime/tree/TreeParser;-><init>(Lorg/antlr/runtime/tree/TreeNodeStream;Lorg/antlr/runtime/RecognizerSharedState;)V

    .line 120
    new-instance p2, Lorg/antlr/runtime/tree/TreeFilter$2;

    invoke-direct {p2, p0}, Lorg/antlr/runtime/tree/TreeFilter$2;-><init>(Lorg/antlr/runtime/tree/TreeFilter;)V

    iput-object p2, p0, Lorg/antlr/runtime/tree/TreeFilter;->topdown_fptr:Lorg/antlr/runtime/tree/TreeFilter$fptr;

    .line 127
    new-instance p2, Lorg/antlr/runtime/tree/TreeFilter$3;

    invoke-direct {p2, p0}, Lorg/antlr/runtime/tree/TreeFilter$3;-><init>(Lorg/antlr/runtime/tree/TreeFilter;)V

    iput-object p2, p0, Lorg/antlr/runtime/tree/TreeFilter;->bottomup_fptr:Lorg/antlr/runtime/tree/TreeFilter$fptr;

    .line 91
    invoke-interface {p1}, Lorg/antlr/runtime/tree/TreeNodeStream;->getTreeAdaptor()Lorg/antlr/runtime/tree/TreeAdaptor;

    move-result-object p2

    iput-object p2, p0, Lorg/antlr/runtime/tree/TreeFilter;->originalAdaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    .line 92
    invoke-interface {p1}, Lorg/antlr/runtime/tree/TreeNodeStream;->getTokenStream()Lorg/antlr/runtime/TokenStream;

    move-result-object p1

    iput-object p1, p0, Lorg/antlr/runtime/tree/TreeFilter;->originalTokenStream:Lorg/antlr/runtime/TokenStream;

    return-void
.end method


# virtual methods
.method public applyOnce(Ljava/lang/Object;Lorg/antlr/runtime/tree/TreeFilter$fptr;)V
    .locals 2

    if-eqz p1, :cond_0

    .line 99
    :try_start_0
    new-instance v0, Lorg/antlr/runtime/RecognizerSharedState;

    invoke-direct {v0}, Lorg/antlr/runtime/RecognizerSharedState;-><init>()V

    iput-object v0, p0, Lorg/antlr/runtime/tree/TreeFilter;->state:Lorg/antlr/runtime/RecognizerSharedState;

    .line 100
    new-instance v0, Lorg/antlr/runtime/tree/CommonTreeNodeStream;

    iget-object v1, p0, Lorg/antlr/runtime/tree/TreeFilter;->originalAdaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    invoke-direct {v0, v1, p1}, Lorg/antlr/runtime/tree/CommonTreeNodeStream;-><init>(Lorg/antlr/runtime/tree/TreeAdaptor;Ljava/lang/Object;)V

    iput-object v0, p0, Lorg/antlr/runtime/tree/TreeFilter;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    .line 101
    iget-object p1, p0, Lorg/antlr/runtime/tree/TreeFilter;->input:Lorg/antlr/runtime/tree/TreeNodeStream;

    check-cast p1, Lorg/antlr/runtime/tree/CommonTreeNodeStream;

    iget-object v0, p0, Lorg/antlr/runtime/tree/TreeFilter;->originalTokenStream:Lorg/antlr/runtime/TokenStream;

    invoke-virtual {p1, v0}, Lorg/antlr/runtime/tree/CommonTreeNodeStream;->setTokenStream(Lorg/antlr/runtime/TokenStream;)V

    const/4 p1, 0x1

    .line 102
    invoke-virtual {p0, p1}, Lorg/antlr/runtime/tree/TreeFilter;->setBacktrackingLevel(I)V

    .line 103
    invoke-interface {p2}, Lorg/antlr/runtime/tree/TreeFilter$fptr;->rule()V

    const/4 p1, 0x0

    .line 104
    invoke-virtual {p0, p1}, Lorg/antlr/runtime/tree/TreeFilter;->setBacktrackingLevel(I)V
    :try_end_0
    .catch Lorg/antlr/runtime/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void
.end method

.method public bottomup()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    return-void
.end method

.method public downup(Ljava/lang/Object;)V
    .locals 2

    .line 110
    new-instance v0, Lorg/antlr/runtime/tree/TreeVisitor;

    new-instance v1, Lorg/antlr/runtime/tree/CommonTreeAdaptor;

    invoke-direct {v1}, Lorg/antlr/runtime/tree/CommonTreeAdaptor;-><init>()V

    invoke-direct {v0, v1}, Lorg/antlr/runtime/tree/TreeVisitor;-><init>(Lorg/antlr/runtime/tree/TreeAdaptor;)V

    .line 111
    new-instance v1, Lorg/antlr/runtime/tree/TreeFilter$1;

    invoke-direct {v1, p0}, Lorg/antlr/runtime/tree/TreeFilter$1;-><init>(Lorg/antlr/runtime/tree/TreeFilter;)V

    .line 117
    invoke-virtual {v0, p1, v1}, Lorg/antlr/runtime/tree/TreeVisitor;->visit(Ljava/lang/Object;Lorg/antlr/runtime/tree/TreeVisitorAction;)Ljava/lang/Object;

    return-void
.end method

.method public topdown()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    return-void
.end method
