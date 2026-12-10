.class Lorg/antlr/runtime/TokenRewriteStream$ReplaceOp;
.super Lorg/antlr/runtime/TokenRewriteStream$RewriteOperation;
.source "TokenRewriteStream.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/antlr/runtime/TokenRewriteStream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "ReplaceOp"
.end annotation


# instance fields
.field protected lastIndex:I

.field final synthetic this$0:Lorg/antlr/runtime/TokenRewriteStream;


# direct methods
.method public constructor <init>(Lorg/antlr/runtime/TokenRewriteStream;IILjava/lang/Object;)V
    .locals 0

    .line 140
    iput-object p1, p0, Lorg/antlr/runtime/TokenRewriteStream$ReplaceOp;->this$0:Lorg/antlr/runtime/TokenRewriteStream;

    .line 141
    invoke-direct {p0, p1, p2, p4}, Lorg/antlr/runtime/TokenRewriteStream$RewriteOperation;-><init>(Lorg/antlr/runtime/TokenRewriteStream;ILjava/lang/Object;)V

    .line 142
    iput p3, p0, Lorg/antlr/runtime/TokenRewriteStream$ReplaceOp;->lastIndex:I

    return-void
.end method


# virtual methods
.method public execute(Ljava/lang/StringBuffer;)I
    .locals 1

    .line 146
    iget-object v0, p0, Lorg/antlr/runtime/TokenRewriteStream$ReplaceOp;->text:Ljava/lang/Object;

    if-eqz v0, :cond_0

    .line 147
    iget-object v0, p0, Lorg/antlr/runtime/TokenRewriteStream$ReplaceOp;->text:Ljava/lang/Object;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    .line 149
    :cond_0
    iget p0, p0, Lorg/antlr/runtime/TokenRewriteStream$ReplaceOp;->lastIndex:I

    add-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    .line 153
    iget-object v0, p0, Lorg/antlr/runtime/TokenRewriteStream$ReplaceOp;->text:Ljava/lang/Object;

    .line 157
    iget-object v1, p0, Lorg/antlr/runtime/TokenRewriteStream$ReplaceOp;->this$0:Lorg/antlr/runtime/TokenRewriteStream;

    .line 153
    const-string v2, ".."

    if-nez v0, :cond_0

    .line 154
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "<DeleteOp@"

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, v1, Lorg/antlr/runtime/TokenRewriteStream;->tokens:Ljava/util/List;

    iget v3, p0, Lorg/antlr/runtime/TokenRewriteStream$ReplaceOp;->index:I

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lorg/antlr/runtime/TokenRewriteStream$ReplaceOp;->this$0:Lorg/antlr/runtime/TokenRewriteStream;

    iget-object v1, v1, Lorg/antlr/runtime/TokenRewriteStream;->tokens:Ljava/util/List;

    iget p0, p0, Lorg/antlr/runtime/TokenRewriteStream$ReplaceOp;->lastIndex:I

    invoke-interface {v1, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ">"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 157
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "<ReplaceOp@"

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, v1, Lorg/antlr/runtime/TokenRewriteStream;->tokens:Ljava/util/List;

    iget v3, p0, Lorg/antlr/runtime/TokenRewriteStream$ReplaceOp;->index:I

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lorg/antlr/runtime/TokenRewriteStream$ReplaceOp;->this$0:Lorg/antlr/runtime/TokenRewriteStream;

    iget-object v1, v1, Lorg/antlr/runtime/TokenRewriteStream;->tokens:Ljava/util/List;

    iget v2, p0, Lorg/antlr/runtime/TokenRewriteStream$ReplaceOp;->lastIndex:I

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":\""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object p0, p0, Lorg/antlr/runtime/TokenRewriteStream$ReplaceOp;->text:Ljava/lang/Object;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "\">"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
