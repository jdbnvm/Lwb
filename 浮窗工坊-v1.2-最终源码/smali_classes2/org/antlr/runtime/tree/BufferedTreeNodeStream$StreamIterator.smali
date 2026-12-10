.class public Lorg/antlr/runtime/tree/BufferedTreeNodeStream$StreamIterator;
.super Ljava/lang/Object;
.source "BufferedTreeNodeStream.java"

# interfaces
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/antlr/runtime/tree/BufferedTreeNodeStream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4
    name = "StreamIterator"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Iterator<",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation


# instance fields
.field i:I

.field final synthetic this$0:Lorg/antlr/runtime/tree/BufferedTreeNodeStream;


# direct methods
.method protected constructor <init>(Lorg/antlr/runtime/tree/BufferedTreeNodeStream;)V
    .locals 0

    .line 61
    iput-object p1, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream$StreamIterator;->this$0:Lorg/antlr/runtime/tree/BufferedTreeNodeStream;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 62
    iput p1, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream$StreamIterator;->i:I

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .locals 1

    .line 65
    iget v0, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream$StreamIterator;->i:I

    iget-object p0, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream$StreamIterator;->this$0:Lorg/antlr/runtime/tree/BufferedTreeNodeStream;

    iget-object p0, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->nodes:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    if-ge v0, p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public next()Ljava/lang/Object;
    .locals 2

    .line 70
    iget v0, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream$StreamIterator;->i:I

    add-int/lit8 v1, v0, 0x1

    .line 71
    iput v1, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream$StreamIterator;->i:I

    .line 72
    iget-object v1, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream$StreamIterator;->this$0:Lorg/antlr/runtime/tree/BufferedTreeNodeStream;

    iget-object v1, v1, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->nodes:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    .line 75
    iget-object p0, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream$StreamIterator;->this$0:Lorg/antlr/runtime/tree/BufferedTreeNodeStream;

    if-ge v0, v1, :cond_0

    .line 73
    iget-object p0, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->nodes:Ljava/util/List;

    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 75
    :cond_0
    iget-object p0, p0, Lorg/antlr/runtime/tree/BufferedTreeNodeStream;->eof:Ljava/lang/Object;

    return-object p0
.end method

.method public remove()V
    .locals 1

    .line 80
    new-instance p0, Ljava/lang/RuntimeException;

    const-string v0, "cannot remove nodes from stream"

    invoke-direct {p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
