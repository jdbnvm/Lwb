.class public Lorg/antlr/runtime/tree/TreeIterator;
.super Ljava/lang/Object;
.source "TreeIterator.java"

# interfaces
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Iterator<",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation


# instance fields
.field protected adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

.field public down:Ljava/lang/Object;

.field public eof:Ljava/lang/Object;

.field protected firstTime:Z

.field protected nodes:Lorg/antlr/runtime/misc/FastQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/antlr/runtime/misc/FastQueue<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field protected root:Ljava/lang/Object;

.field protected tree:Ljava/lang/Object;

.field public up:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Ljava/lang/Object;)V
    .locals 1

    .line 57
    new-instance v0, Lorg/antlr/runtime/tree/CommonTreeAdaptor;

    invoke-direct {v0}, Lorg/antlr/runtime/tree/CommonTreeAdaptor;-><init>()V

    invoke-direct {p0, v0, p1}, Lorg/antlr/runtime/tree/TreeIterator;-><init>(Lorg/antlr/runtime/tree/TreeAdaptor;Ljava/lang/Object;)V

    return-void
.end method

.method public constructor <init>(Lorg/antlr/runtime/tree/TreeAdaptor;Ljava/lang/Object;)V
    .locals 1

    .line 60
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 44
    iput-boolean v0, p0, Lorg/antlr/runtime/tree/TreeIterator;->firstTime:Z

    .line 61
    iput-object p1, p0, Lorg/antlr/runtime/tree/TreeIterator;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    .line 62
    iput-object p2, p0, Lorg/antlr/runtime/tree/TreeIterator;->tree:Ljava/lang/Object;

    .line 63
    iput-object p2, p0, Lorg/antlr/runtime/tree/TreeIterator;->root:Ljava/lang/Object;

    .line 64
    new-instance p2, Lorg/antlr/runtime/misc/FastQueue;

    invoke-direct {p2}, Lorg/antlr/runtime/misc/FastQueue;-><init>()V

    iput-object p2, p0, Lorg/antlr/runtime/tree/TreeIterator;->nodes:Lorg/antlr/runtime/misc/FastQueue;

    const/4 p2, 0x2

    .line 65
    const-string v0, "DOWN"

    invoke-interface {p1, p2, v0}, Lorg/antlr/runtime/tree/TreeAdaptor;->create(ILjava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    iput-object p2, p0, Lorg/antlr/runtime/tree/TreeIterator;->down:Ljava/lang/Object;

    const/4 p2, 0x3

    .line 66
    const-string v0, "UP"

    invoke-interface {p1, p2, v0}, Lorg/antlr/runtime/tree/TreeAdaptor;->create(ILjava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    iput-object p2, p0, Lorg/antlr/runtime/tree/TreeIterator;->up:Ljava/lang/Object;

    const/4 p2, -0x1

    .line 67
    const-string v0, "EOF"

    invoke-interface {p1, p2, v0}, Lorg/antlr/runtime/tree/TreeAdaptor;->create(ILjava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lorg/antlr/runtime/tree/TreeIterator;->eof:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .locals 4

    .line 78
    iget-boolean v0, p0, Lorg/antlr/runtime/tree/TreeIterator;->firstTime:Z

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    iget-object p0, p0, Lorg/antlr/runtime/tree/TreeIterator;->root:Ljava/lang/Object;

    if-eqz p0, :cond_0

    return v2

    :cond_0
    return v1

    .line 79
    :cond_1
    iget-object v0, p0, Lorg/antlr/runtime/tree/TreeIterator;->nodes:Lorg/antlr/runtime/misc/FastQueue;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lorg/antlr/runtime/misc/FastQueue;->size()I

    move-result v0

    if-lez v0, :cond_2

    return v2

    .line 80
    :cond_2
    iget-object v0, p0, Lorg/antlr/runtime/tree/TreeIterator;->tree:Ljava/lang/Object;

    if-nez v0, :cond_3

    return v1

    .line 81
    :cond_3
    iget-object v3, p0, Lorg/antlr/runtime/tree/TreeIterator;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    invoke-interface {v3, v0}, Lorg/antlr/runtime/tree/TreeAdaptor;->getChildCount(Ljava/lang/Object;)I

    move-result v0

    if-lez v0, :cond_4

    return v2

    .line 82
    :cond_4
    iget-object v0, p0, Lorg/antlr/runtime/tree/TreeIterator;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    iget-object p0, p0, Lorg/antlr/runtime/tree/TreeIterator;->tree:Ljava/lang/Object;

    invoke-interface {v0, p0}, Lorg/antlr/runtime/tree/TreeAdaptor;->getParent(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_5

    return v2

    :cond_5
    return v1
.end method

.method public next()Ljava/lang/Object;
    .locals 3

    .line 87
    iget-boolean v0, p0, Lorg/antlr/runtime/tree/TreeIterator;->firstTime:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 88
    iput-boolean v1, p0, Lorg/antlr/runtime/tree/TreeIterator;->firstTime:Z

    .line 89
    iget-object v0, p0, Lorg/antlr/runtime/tree/TreeIterator;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    iget-object v1, p0, Lorg/antlr/runtime/tree/TreeIterator;->tree:Ljava/lang/Object;

    invoke-interface {v0, v1}, Lorg/antlr/runtime/tree/TreeAdaptor;->getChildCount(Ljava/lang/Object;)I

    move-result v0

    if-nez v0, :cond_0

    .line 90
    iget-object v0, p0, Lorg/antlr/runtime/tree/TreeIterator;->nodes:Lorg/antlr/runtime/misc/FastQueue;

    iget-object v1, p0, Lorg/antlr/runtime/tree/TreeIterator;->eof:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Lorg/antlr/runtime/misc/FastQueue;->add(Ljava/lang/Object;)V

    .line 91
    iget-object p0, p0, Lorg/antlr/runtime/tree/TreeIterator;->tree:Ljava/lang/Object;

    return-object p0

    .line 93
    :cond_0
    iget-object p0, p0, Lorg/antlr/runtime/tree/TreeIterator;->tree:Ljava/lang/Object;

    return-object p0

    .line 96
    :cond_1
    iget-object v0, p0, Lorg/antlr/runtime/tree/TreeIterator;->nodes:Lorg/antlr/runtime/misc/FastQueue;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lorg/antlr/runtime/misc/FastQueue;->size()I

    move-result v0

    if-lez v0, :cond_2

    iget-object p0, p0, Lorg/antlr/runtime/tree/TreeIterator;->nodes:Lorg/antlr/runtime/misc/FastQueue;

    invoke-virtual {p0}, Lorg/antlr/runtime/misc/FastQueue;->remove()Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 99
    :cond_2
    iget-object v0, p0, Lorg/antlr/runtime/tree/TreeIterator;->tree:Ljava/lang/Object;

    if-nez v0, :cond_3

    iget-object p0, p0, Lorg/antlr/runtime/tree/TreeIterator;->eof:Ljava/lang/Object;

    return-object p0

    .line 102
    :cond_3
    iget-object v2, p0, Lorg/antlr/runtime/tree/TreeIterator;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    invoke-interface {v2, v0}, Lorg/antlr/runtime/tree/TreeAdaptor;->getChildCount(Ljava/lang/Object;)I

    move-result v0

    .line 108
    iget-object v2, p0, Lorg/antlr/runtime/tree/TreeIterator;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    if-lez v0, :cond_4

    .line 103
    iget-object v0, p0, Lorg/antlr/runtime/tree/TreeIterator;->tree:Ljava/lang/Object;

    invoke-interface {v2, v0, v1}, Lorg/antlr/runtime/tree/TreeAdaptor;->getChild(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Lorg/antlr/runtime/tree/TreeIterator;->tree:Ljava/lang/Object;

    .line 104
    iget-object v1, p0, Lorg/antlr/runtime/tree/TreeIterator;->nodes:Lorg/antlr/runtime/misc/FastQueue;

    invoke-virtual {v1, v0}, Lorg/antlr/runtime/misc/FastQueue;->add(Ljava/lang/Object;)V

    .line 105
    iget-object p0, p0, Lorg/antlr/runtime/tree/TreeIterator;->down:Ljava/lang/Object;

    return-object p0

    .line 108
    :cond_4
    iget-object v0, p0, Lorg/antlr/runtime/tree/TreeIterator;->tree:Ljava/lang/Object;

    invoke-interface {v2, v0}, Lorg/antlr/runtime/tree/TreeAdaptor;->getParent(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_0
    if-eqz v0, :cond_6

    .line 110
    iget-object v1, p0, Lorg/antlr/runtime/tree/TreeIterator;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    iget-object v2, p0, Lorg/antlr/runtime/tree/TreeIterator;->tree:Ljava/lang/Object;

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeAdaptor;->getChildIndex(Ljava/lang/Object;)I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    iget-object v2, p0, Lorg/antlr/runtime/tree/TreeIterator;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    invoke-interface {v2, v0}, Lorg/antlr/runtime/tree/TreeAdaptor;->getChildCount(Ljava/lang/Object;)I

    move-result v2

    if-lt v1, v2, :cond_5

    .line 113
    iget-object v1, p0, Lorg/antlr/runtime/tree/TreeIterator;->nodes:Lorg/antlr/runtime/misc/FastQueue;

    iget-object v2, p0, Lorg/antlr/runtime/tree/TreeIterator;->up:Ljava/lang/Object;

    invoke-virtual {v1, v2}, Lorg/antlr/runtime/misc/FastQueue;->add(Ljava/lang/Object;)V

    .line 114
    iput-object v0, p0, Lorg/antlr/runtime/tree/TreeIterator;->tree:Ljava/lang/Object;

    .line 115
    iget-object v1, p0, Lorg/antlr/runtime/tree/TreeIterator;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    invoke-interface {v1, v0}, Lorg/antlr/runtime/tree/TreeAdaptor;->getParent(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    goto :goto_0

    .line 126
    :cond_5
    iget-object v1, p0, Lorg/antlr/runtime/tree/TreeIterator;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    iget-object v2, p0, Lorg/antlr/runtime/tree/TreeIterator;->tree:Ljava/lang/Object;

    invoke-interface {v1, v2}, Lorg/antlr/runtime/tree/TreeAdaptor;->getChildIndex(Ljava/lang/Object;)I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    .line 127
    iget-object v2, p0, Lorg/antlr/runtime/tree/TreeIterator;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    invoke-interface {v2, v0, v1}, Lorg/antlr/runtime/tree/TreeAdaptor;->getChild(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Lorg/antlr/runtime/tree/TreeIterator;->tree:Ljava/lang/Object;

    .line 128
    iget-object v1, p0, Lorg/antlr/runtime/tree/TreeIterator;->nodes:Lorg/antlr/runtime/misc/FastQueue;

    invoke-virtual {v1, v0}, Lorg/antlr/runtime/misc/FastQueue;->add(Ljava/lang/Object;)V

    .line 129
    iget-object p0, p0, Lorg/antlr/runtime/tree/TreeIterator;->nodes:Lorg/antlr/runtime/misc/FastQueue;

    invoke-virtual {p0}, Lorg/antlr/runtime/misc/FastQueue;->remove()Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_6
    const/4 v0, 0x0

    .line 119
    iput-object v0, p0, Lorg/antlr/runtime/tree/TreeIterator;->tree:Ljava/lang/Object;

    .line 120
    iget-object v0, p0, Lorg/antlr/runtime/tree/TreeIterator;->nodes:Lorg/antlr/runtime/misc/FastQueue;

    iget-object v1, p0, Lorg/antlr/runtime/tree/TreeIterator;->eof:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Lorg/antlr/runtime/misc/FastQueue;->add(Ljava/lang/Object;)V

    .line 121
    iget-object p0, p0, Lorg/antlr/runtime/tree/TreeIterator;->nodes:Lorg/antlr/runtime/misc/FastQueue;

    invoke-virtual {p0}, Lorg/antlr/runtime/misc/FastQueue;->remove()Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public remove()V
    .locals 0

    .line 133
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0
.end method

.method public reset()V
    .locals 1

    const/4 v0, 0x1

    .line 71
    iput-boolean v0, p0, Lorg/antlr/runtime/tree/TreeIterator;->firstTime:Z

    .line 72
    iget-object v0, p0, Lorg/antlr/runtime/tree/TreeIterator;->root:Ljava/lang/Object;

    iput-object v0, p0, Lorg/antlr/runtime/tree/TreeIterator;->tree:Ljava/lang/Object;

    .line 73
    iget-object p0, p0, Lorg/antlr/runtime/tree/TreeIterator;->nodes:Lorg/antlr/runtime/misc/FastQueue;

    invoke-virtual {p0}, Lorg/antlr/runtime/misc/FastQueue;->clear()V

    return-void
.end method
