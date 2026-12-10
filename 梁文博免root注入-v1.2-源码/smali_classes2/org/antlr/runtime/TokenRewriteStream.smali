.class public Lorg/antlr/runtime/TokenRewriteStream;
.super Lorg/antlr/runtime/CommonTokenStream;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/antlr/runtime/TokenRewriteStream$ReplaceOp;,
        Lorg/antlr/runtime/TokenRewriteStream$InsertBeforeOp;,
        Lorg/antlr/runtime/TokenRewriteStream$RewriteOperation;
    }
.end annotation


# static fields
.field public static final DEFAULT_PROGRAM_NAME:Ljava/lang/String; = "default"

.field public static final MIN_TOKEN_INDEX:I = 0x0

.field public static final PROGRAM_INIT_SIZE:I = 0x64


# instance fields
.field protected lastRewriteTokenIndexes:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field protected programs:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lorg/antlr/runtime/TokenRewriteStream$RewriteOperation;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lorg/antlr/runtime/CommonTokenStream;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lorg/antlr/runtime/TokenRewriteStream;->programs:Ljava/util/Map;

    iput-object v0, p0, Lorg/antlr/runtime/TokenRewriteStream;->lastRewriteTokenIndexes:Ljava/util/Map;

    invoke-virtual {p0}, Lorg/antlr/runtime/TokenRewriteStream;->init()V

    return-void
.end method

.method public constructor <init>(Lorg/antlr/runtime/TokenSource;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/antlr/runtime/CommonTokenStream;-><init>(Lorg/antlr/runtime/TokenSource;)V

    const/4 p1, 0x0

    iput-object p1, p0, Lorg/antlr/runtime/TokenRewriteStream;->programs:Ljava/util/Map;

    iput-object p1, p0, Lorg/antlr/runtime/TokenRewriteStream;->lastRewriteTokenIndexes:Ljava/util/Map;

    invoke-virtual {p0}, Lorg/antlr/runtime/TokenRewriteStream;->init()V

    return-void
.end method

.method public constructor <init>(Lorg/antlr/runtime/TokenSource;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lorg/antlr/runtime/CommonTokenStream;-><init>(Lorg/antlr/runtime/TokenSource;I)V

    const/4 p1, 0x0

    iput-object p1, p0, Lorg/antlr/runtime/TokenRewriteStream;->programs:Ljava/util/Map;

    iput-object p1, p0, Lorg/antlr/runtime/TokenRewriteStream;->lastRewriteTokenIndexes:Ljava/util/Map;

    invoke-virtual {p0}, Lorg/antlr/runtime/TokenRewriteStream;->init()V

    return-void
.end method

.method private initializeProgram(Ljava/lang/String;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lorg/antlr/runtime/TokenRewriteStream$RewriteOperation;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    const/16 v1, 0x64

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iget-object p0, p0, Lorg/antlr/runtime/TokenRewriteStream;->programs:Ljava/util/Map;

    invoke-interface {p0, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method


# virtual methods
.method protected catOpText(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;
    .locals 0

    const-string p0, ""

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    move-object p1, p0

    :goto_0
    if-eqz p2, :cond_1

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    :cond_1
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public delete(I)V
    .locals 1

    const-string v0, "default"

    invoke-virtual {p0, v0, p1, p1}, Lorg/antlr/runtime/TokenRewriteStream;->delete(Ljava/lang/String;II)V

    return-void
.end method

.method public delete(II)V
    .locals 1

    const-string v0, "default"

    invoke-virtual {p0, v0, p1, p2}, Lorg/antlr/runtime/TokenRewriteStream;->delete(Ljava/lang/String;II)V

    return-void
.end method

.method public delete(Ljava/lang/String;II)V
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, p3, v0}, Lorg/antlr/runtime/TokenRewriteStream;->replace(Ljava/lang/String;IILjava/lang/Object;)V

    return-void
.end method

.method public delete(Ljava/lang/String;Lorg/antlr/runtime/Token;Lorg/antlr/runtime/Token;)V
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, p3, v0}, Lorg/antlr/runtime/TokenRewriteStream;->replace(Ljava/lang/String;Lorg/antlr/runtime/Token;Lorg/antlr/runtime/Token;Ljava/lang/Object;)V

    return-void
.end method

.method public delete(Lorg/antlr/runtime/Token;)V
    .locals 1

    const-string v0, "default"

    invoke-virtual {p0, v0, p1, p1}, Lorg/antlr/runtime/TokenRewriteStream;->delete(Ljava/lang/String;Lorg/antlr/runtime/Token;Lorg/antlr/runtime/Token;)V

    return-void
.end method

.method public delete(Lorg/antlr/runtime/Token;Lorg/antlr/runtime/Token;)V
    .locals 1

    const-string v0, "default"

    invoke-virtual {p0, v0, p1, p2}, Lorg/antlr/runtime/TokenRewriteStream;->delete(Ljava/lang/String;Lorg/antlr/runtime/Token;Lorg/antlr/runtime/Token;)V

    return-void
.end method

.method public deleteProgram()V
    .locals 1

    const-string v0, "default"

    invoke-virtual {p0, v0}, Lorg/antlr/runtime/TokenRewriteStream;->deleteProgram(Ljava/lang/String;)V

    return-void
.end method

.method public deleteProgram(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lorg/antlr/runtime/TokenRewriteStream;->rollback(Ljava/lang/String;I)V

    return-void
.end method

.method protected getKindOfOps(Ljava/util/List;Ljava/lang/Class;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lorg/antlr/runtime/TokenRewriteStream$RewriteOperation;",
            ">(",
            "Ljava/util/List<",
            "+",
            "Lorg/antlr/runtime/TokenRewriteStream$RewriteOperation;",
            ">;",
            "Ljava/lang/Class<",
            "TT;>;)",
            "Ljava/util/List<",
            "+TT;>;"
        }
    .end annotation

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    invoke-virtual {p0, p1, p2, v0}, Lorg/antlr/runtime/TokenRewriteStream;->getKindOfOps(Ljava/util/List;Ljava/lang/Class;I)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method protected getKindOfOps(Ljava/util/List;Ljava/lang/Class;I)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lorg/antlr/runtime/TokenRewriteStream$RewriteOperation;",
            ">(",
            "Ljava/util/List<",
            "+",
            "Lorg/antlr/runtime/TokenRewriteStream$RewriteOperation;",
            ">;",
            "Ljava/lang/Class<",
            "TT;>;I)",
            "Ljava/util/List<",
            "+TT;>;"
        }
    .end annotation

    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p3, :cond_1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/TokenRewriteStream$RewriteOperation;

    if-eqz v1, :cond_0

    invoke-virtual {p2, v1}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {p2, v1}, Ljava/lang/Class;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-interface {p0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-object p0
.end method

.method public getLastRewriteTokenIndex()I
    .locals 1

    const-string v0, "default"

    invoke-virtual {p0, v0}, Lorg/antlr/runtime/TokenRewriteStream;->getLastRewriteTokenIndex(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method protected getLastRewriteTokenIndex(Ljava/lang/String;)I
    .locals 0

    iget-object p0, p0, Lorg/antlr/runtime/TokenRewriteStream;->lastRewriteTokenIndexes:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    if-nez p0, :cond_0

    const/4 p0, -0x1

    return p0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method protected getProgram(Ljava/lang/String;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lorg/antlr/runtime/TokenRewriteStream$RewriteOperation;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lorg/antlr/runtime/TokenRewriteStream;->programs:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    if-nez v0, :cond_0

    invoke-direct {p0, p1}, Lorg/antlr/runtime/TokenRewriteStream;->initializeProgram(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0

    :cond_0
    return-object v0
.end method

.method protected init()V
    .locals 3

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/antlr/runtime/TokenRewriteStream;->programs:Ljava/util/Map;

    new-instance v1, Ljava/util/ArrayList;

    const/16 v2, 0x64

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    const-string v2, "default"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/antlr/runtime/TokenRewriteStream;->lastRewriteTokenIndexes:Ljava/util/Map;

    return-void
.end method

.method public insertAfter(ILjava/lang/Object;)V
    .locals 1

    const-string v0, "default"

    invoke-virtual {p0, v0, p1, p2}, Lorg/antlr/runtime/TokenRewriteStream;->insertAfter(Ljava/lang/String;ILjava/lang/Object;)V

    return-void
.end method

.method public insertAfter(Ljava/lang/String;ILjava/lang/Object;)V
    .locals 0

    add-int/lit8 p2, p2, 0x1

    invoke-virtual {p0, p1, p2, p3}, Lorg/antlr/runtime/TokenRewriteStream;->insertBefore(Ljava/lang/String;ILjava/lang/Object;)V

    return-void
.end method

.method public insertAfter(Ljava/lang/String;Lorg/antlr/runtime/Token;Ljava/lang/Object;)V
    .locals 0

    invoke-interface {p2}, Lorg/antlr/runtime/Token;->getTokenIndex()I

    move-result p2

    invoke-virtual {p0, p1, p2, p3}, Lorg/antlr/runtime/TokenRewriteStream;->insertAfter(Ljava/lang/String;ILjava/lang/Object;)V

    return-void
.end method

.method public insertAfter(Lorg/antlr/runtime/Token;Ljava/lang/Object;)V
    .locals 1

    const-string v0, "default"

    invoke-virtual {p0, v0, p1, p2}, Lorg/antlr/runtime/TokenRewriteStream;->insertAfter(Ljava/lang/String;Lorg/antlr/runtime/Token;Ljava/lang/Object;)V

    return-void
.end method

.method public insertBefore(ILjava/lang/Object;)V
    .locals 1

    const-string v0, "default"

    invoke-virtual {p0, v0, p1, p2}, Lorg/antlr/runtime/TokenRewriteStream;->insertBefore(Ljava/lang/String;ILjava/lang/Object;)V

    return-void
.end method

.method public insertBefore(Ljava/lang/String;ILjava/lang/Object;)V
    .locals 1

    new-instance v0, Lorg/antlr/runtime/TokenRewriteStream$InsertBeforeOp;

    invoke-direct {v0, p0, p2, p3}, Lorg/antlr/runtime/TokenRewriteStream$InsertBeforeOp;-><init>(Lorg/antlr/runtime/TokenRewriteStream;ILjava/lang/Object;)V

    invoke-virtual {p0, p1}, Lorg/antlr/runtime/TokenRewriteStream;->getProgram(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p1

    iput p1, v0, Lorg/antlr/runtime/TokenRewriteStream$RewriteOperation;->instructionIndex:I

    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public insertBefore(Ljava/lang/String;Lorg/antlr/runtime/Token;Ljava/lang/Object;)V
    .locals 0

    invoke-interface {p2}, Lorg/antlr/runtime/Token;->getTokenIndex()I

    move-result p2

    invoke-virtual {p0, p1, p2, p3}, Lorg/antlr/runtime/TokenRewriteStream;->insertBefore(Ljava/lang/String;ILjava/lang/Object;)V

    return-void
.end method

.method public insertBefore(Lorg/antlr/runtime/Token;Ljava/lang/Object;)V
    .locals 1

    const-string v0, "default"

    invoke-virtual {p0, v0, p1, p2}, Lorg/antlr/runtime/TokenRewriteStream;->insertBefore(Ljava/lang/String;Lorg/antlr/runtime/Token;Ljava/lang/Object;)V

    return-void
.end method

.method protected reduceToSingleOperationPerIndex(Ljava/util/List;)Ljava/util/Map;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Lorg/antlr/runtime/TokenRewriteStream$RewriteOperation;",
            ">;)",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "+",
            "Lorg/antlr/runtime/TokenRewriteStream$RewriteOperation;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x0

    if-ge v1, v2, :cond_b

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/antlr/runtime/TokenRewriteStream$RewriteOperation;

    if-eqz v2, :cond_a

    instance-of v2, v2, Lorg/antlr/runtime/TokenRewriteStream$ReplaceOp;

    if-eqz v2, :cond_a

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/antlr/runtime/TokenRewriteStream$ReplaceOp;

    const-class v4, Lorg/antlr/runtime/TokenRewriteStream$InsertBeforeOp;

    invoke-virtual {p0, p1, v4, v1}, Lorg/antlr/runtime/TokenRewriteStream;->getKindOfOps(Ljava/util/List;Ljava/lang/Class;I)Ljava/util/List;

    move-result-object v4

    move v5, v0

    :goto_1
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v6

    if-ge v5, v6, :cond_3

    invoke-interface {v4, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/antlr/runtime/TokenRewriteStream$InsertBeforeOp;

    iget v7, v6, Lorg/antlr/runtime/TokenRewriteStream$InsertBeforeOp;->index:I

    iget v8, v2, Lorg/antlr/runtime/TokenRewriteStream$ReplaceOp;->index:I

    if-ne v7, v8, :cond_1

    iget v7, v6, Lorg/antlr/runtime/TokenRewriteStream$InsertBeforeOp;->instructionIndex:I

    invoke-interface {p1, v7, v3}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v6, v6, Lorg/antlr/runtime/TokenRewriteStream$InsertBeforeOp;->text:Ljava/lang/Object;

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v7, v2, Lorg/antlr/runtime/TokenRewriteStream$ReplaceOp;->text:Ljava/lang/Object;

    if-eqz v7, :cond_0

    iget-object v7, v2, Lorg/antlr/runtime/TokenRewriteStream$ReplaceOp;->text:Ljava/lang/Object;

    invoke-virtual {v7}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v7

    goto :goto_2

    :cond_0
    const-string v7, ""

    :goto_2
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    iput-object v6, v2, Lorg/antlr/runtime/TokenRewriteStream$ReplaceOp;->text:Ljava/lang/Object;

    goto :goto_3

    :cond_1
    iget v7, v6, Lorg/antlr/runtime/TokenRewriteStream$InsertBeforeOp;->index:I

    iget v8, v2, Lorg/antlr/runtime/TokenRewriteStream$ReplaceOp;->index:I

    if-le v7, v8, :cond_2

    iget v7, v6, Lorg/antlr/runtime/TokenRewriteStream$InsertBeforeOp;->index:I

    iget v8, v2, Lorg/antlr/runtime/TokenRewriteStream$ReplaceOp;->lastIndex:I

    if-gt v7, v8, :cond_2

    iget v6, v6, Lorg/antlr/runtime/TokenRewriteStream$InsertBeforeOp;->instructionIndex:I

    invoke-interface {p1, v6, v3}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    :cond_2
    :goto_3
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_3
    const-class v4, Lorg/antlr/runtime/TokenRewriteStream$ReplaceOp;

    invoke-virtual {p0, p1, v4, v1}, Lorg/antlr/runtime/TokenRewriteStream;->getKindOfOps(Ljava/util/List;Ljava/lang/Class;I)Ljava/util/List;

    move-result-object v4

    move v5, v0

    :goto_4
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v6

    if-ge v5, v6, :cond_a

    invoke-interface {v4, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/antlr/runtime/TokenRewriteStream$ReplaceOp;

    iget v7, v6, Lorg/antlr/runtime/TokenRewriteStream$ReplaceOp;->index:I

    iget v8, v2, Lorg/antlr/runtime/TokenRewriteStream$ReplaceOp;->index:I

    if-lt v7, v8, :cond_4

    iget v7, v6, Lorg/antlr/runtime/TokenRewriteStream$ReplaceOp;->lastIndex:I

    iget v8, v2, Lorg/antlr/runtime/TokenRewriteStream$ReplaceOp;->lastIndex:I

    if-gt v7, v8, :cond_4

    iget v6, v6, Lorg/antlr/runtime/TokenRewriteStream$ReplaceOp;->instructionIndex:I

    invoke-interface {p1, v6, v3}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_6

    :cond_4
    iget v7, v6, Lorg/antlr/runtime/TokenRewriteStream$ReplaceOp;->lastIndex:I

    iget v8, v2, Lorg/antlr/runtime/TokenRewriteStream$ReplaceOp;->index:I

    const/4 v9, 0x1

    if-lt v7, v8, :cond_5

    iget v7, v6, Lorg/antlr/runtime/TokenRewriteStream$ReplaceOp;->index:I

    iget v8, v2, Lorg/antlr/runtime/TokenRewriteStream$ReplaceOp;->lastIndex:I

    if-gt v7, v8, :cond_5

    move v7, v0

    goto :goto_5

    :cond_5
    move v7, v9

    :goto_5
    iget v8, v6, Lorg/antlr/runtime/TokenRewriteStream$ReplaceOp;->index:I

    iget v10, v2, Lorg/antlr/runtime/TokenRewriteStream$ReplaceOp;->index:I

    if-ne v8, v10, :cond_6

    iget v8, v6, Lorg/antlr/runtime/TokenRewriteStream$ReplaceOp;->lastIndex:I

    iget v10, v2, Lorg/antlr/runtime/TokenRewriteStream$ReplaceOp;->lastIndex:I

    if-eq v8, v10, :cond_7

    :cond_6
    move v9, v0

    :cond_7
    iget-object v8, v6, Lorg/antlr/runtime/TokenRewriteStream$ReplaceOp;->text:Ljava/lang/Object;

    if-nez v8, :cond_8

    iget-object v8, v2, Lorg/antlr/runtime/TokenRewriteStream$ReplaceOp;->text:Ljava/lang/Object;

    if-nez v8, :cond_8

    if-nez v7, :cond_8

    iget v7, v6, Lorg/antlr/runtime/TokenRewriteStream$ReplaceOp;->instructionIndex:I

    invoke-interface {p1, v7, v3}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    iget v7, v6, Lorg/antlr/runtime/TokenRewriteStream$ReplaceOp;->index:I

    iget v8, v2, Lorg/antlr/runtime/TokenRewriteStream$ReplaceOp;->index:I

    invoke-static {v7, v8}, Ljava/lang/Math;->min(II)I

    move-result v7

    iput v7, v2, Lorg/antlr/runtime/TokenRewriteStream$ReplaceOp;->index:I

    iget v6, v6, Lorg/antlr/runtime/TokenRewriteStream$ReplaceOp;->lastIndex:I

    iget v7, v2, Lorg/antlr/runtime/TokenRewriteStream$ReplaceOp;->lastIndex:I

    invoke-static {v6, v7}, Ljava/lang/Math;->max(II)I

    move-result v6

    iput v6, v2, Lorg/antlr/runtime/TokenRewriteStream$ReplaceOp;->lastIndex:I

    sget-object v6, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "new rop "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_6

    :cond_8
    if-nez v7, :cond_9

    if-nez v9, :cond_9

    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "replace op boundaries of "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " overlap with previous "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_9
    :goto_6
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_4

    :cond_a
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    :cond_b
    move v1, v0

    :goto_7
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_11

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/antlr/runtime/TokenRewriteStream$RewriteOperation;

    if-eqz v2, :cond_10

    instance-of v2, v2, Lorg/antlr/runtime/TokenRewriteStream$InsertBeforeOp;

    if-eqz v2, :cond_10

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/antlr/runtime/TokenRewriteStream$InsertBeforeOp;

    const-class v4, Lorg/antlr/runtime/TokenRewriteStream$InsertBeforeOp;

    invoke-virtual {p0, p1, v4, v1}, Lorg/antlr/runtime/TokenRewriteStream;->getKindOfOps(Ljava/util/List;Ljava/lang/Class;I)Ljava/util/List;

    move-result-object v4

    move v5, v0

    :goto_8
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v6

    if-ge v5, v6, :cond_d

    invoke-interface {v4, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/antlr/runtime/TokenRewriteStream$InsertBeforeOp;

    iget v7, v6, Lorg/antlr/runtime/TokenRewriteStream$InsertBeforeOp;->index:I

    iget v8, v2, Lorg/antlr/runtime/TokenRewriteStream$InsertBeforeOp;->index:I

    if-ne v7, v8, :cond_c

    iget-object v7, v2, Lorg/antlr/runtime/TokenRewriteStream$InsertBeforeOp;->text:Ljava/lang/Object;

    iget-object v8, v6, Lorg/antlr/runtime/TokenRewriteStream$InsertBeforeOp;->text:Ljava/lang/Object;

    invoke-virtual {p0, v7, v8}, Lorg/antlr/runtime/TokenRewriteStream;->catOpText(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    iput-object v7, v2, Lorg/antlr/runtime/TokenRewriteStream$InsertBeforeOp;->text:Ljava/lang/Object;

    iget v6, v6, Lorg/antlr/runtime/TokenRewriteStream$InsertBeforeOp;->instructionIndex:I

    invoke-interface {p1, v6, v3}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    :cond_c
    add-int/lit8 v5, v5, 0x1

    goto :goto_8

    :cond_d
    const-class v4, Lorg/antlr/runtime/TokenRewriteStream$ReplaceOp;

    invoke-virtual {p0, p1, v4, v1}, Lorg/antlr/runtime/TokenRewriteStream;->getKindOfOps(Ljava/util/List;Ljava/lang/Class;I)Ljava/util/List;

    move-result-object v4

    move v5, v0

    :goto_9
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v6

    if-ge v5, v6, :cond_10

    invoke-interface {v4, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/antlr/runtime/TokenRewriteStream$ReplaceOp;

    iget v7, v2, Lorg/antlr/runtime/TokenRewriteStream$InsertBeforeOp;->index:I

    iget v8, v6, Lorg/antlr/runtime/TokenRewriteStream$ReplaceOp;->index:I

    if-ne v7, v8, :cond_e

    iget-object v7, v2, Lorg/antlr/runtime/TokenRewriteStream$InsertBeforeOp;->text:Ljava/lang/Object;

    iget-object v8, v6, Lorg/antlr/runtime/TokenRewriteStream$ReplaceOp;->text:Ljava/lang/Object;

    invoke-virtual {p0, v7, v8}, Lorg/antlr/runtime/TokenRewriteStream;->catOpText(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    iput-object v7, v6, Lorg/antlr/runtime/TokenRewriteStream$ReplaceOp;->text:Ljava/lang/Object;

    invoke-interface {p1, v1, v3}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    goto :goto_a

    :cond_e
    iget v7, v2, Lorg/antlr/runtime/TokenRewriteStream$InsertBeforeOp;->index:I

    iget v8, v6, Lorg/antlr/runtime/TokenRewriteStream$ReplaceOp;->index:I

    if-lt v7, v8, :cond_f

    iget v7, v2, Lorg/antlr/runtime/TokenRewriteStream$InsertBeforeOp;->index:I

    iget v8, v6, Lorg/antlr/runtime/TokenRewriteStream$ReplaceOp;->lastIndex:I

    if-gt v7, v8, :cond_f

    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "insert op "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " within boundaries of previous "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_f
    :goto_a
    add-int/lit8 v5, v5, 0x1

    goto :goto_9

    :cond_10
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_7

    :cond_11
    new-instance p0, Ljava/util/HashMap;

    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    :goto_b
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_14

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/TokenRewriteStream$RewriteOperation;

    if-eqz v1, :cond_12

    iget v2, v1, Lorg/antlr/runtime/TokenRewriteStream$RewriteOperation;->index:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {p0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_13

    iget v2, v1, Lorg/antlr/runtime/TokenRewriteStream$RewriteOperation;->index:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {p0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_12
    add-int/lit8 v0, v0, 0x1

    goto :goto_b

    :cond_13
    new-instance p0, Ljava/lang/Error;

    const-string p1, "should only be one op per index"

    invoke-direct {p0, p1}, Ljava/lang/Error;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_14
    return-object p0
.end method

.method public replace(IILjava/lang/Object;)V
    .locals 1

    const-string v0, "default"

    invoke-virtual {p0, v0, p1, p2, p3}, Lorg/antlr/runtime/TokenRewriteStream;->replace(Ljava/lang/String;IILjava/lang/Object;)V

    return-void
.end method

.method public replace(ILjava/lang/Object;)V
    .locals 1

    const-string v0, "default"

    invoke-virtual {p0, v0, p1, p1, p2}, Lorg/antlr/runtime/TokenRewriteStream;->replace(Ljava/lang/String;IILjava/lang/Object;)V

    return-void
.end method

.method public replace(Ljava/lang/String;IILjava/lang/Object;)V
    .locals 1

    if-gt p2, p3, :cond_0

    if-ltz p2, :cond_0

    if-ltz p3, :cond_0

    iget-object v0, p0, Lorg/antlr/runtime/TokenRewriteStream;->tokens:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p3, v0, :cond_0

    new-instance v0, Lorg/antlr/runtime/TokenRewriteStream$ReplaceOp;

    invoke-direct {v0, p0, p2, p3, p4}, Lorg/antlr/runtime/TokenRewriteStream$ReplaceOp;-><init>(Lorg/antlr/runtime/TokenRewriteStream;IILjava/lang/Object;)V

    invoke-virtual {p0, p1}, Lorg/antlr/runtime/TokenRewriteStream;->getProgram(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p1

    iput p1, v0, Lorg/antlr/runtime/TokenRewriteStream$RewriteOperation;->instructionIndex:I

    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void

    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance p4, Ljava/lang/StringBuilder;

    const-string v0, "replace: range invalid: "

    invoke-direct {p4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p4, ".."

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, "(size="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-object p0, p0, Lorg/antlr/runtime/TokenRewriteStream;->tokens:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p2, ")"

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public replace(Ljava/lang/String;Lorg/antlr/runtime/Token;Lorg/antlr/runtime/Token;Ljava/lang/Object;)V
    .locals 0

    invoke-interface {p2}, Lorg/antlr/runtime/Token;->getTokenIndex()I

    move-result p2

    invoke-interface {p3}, Lorg/antlr/runtime/Token;->getTokenIndex()I

    move-result p3

    invoke-virtual {p0, p1, p2, p3, p4}, Lorg/antlr/runtime/TokenRewriteStream;->replace(Ljava/lang/String;IILjava/lang/Object;)V

    return-void
.end method

.method public replace(Lorg/antlr/runtime/Token;Ljava/lang/Object;)V
    .locals 1

    const-string v0, "default"

    invoke-virtual {p0, v0, p1, p1, p2}, Lorg/antlr/runtime/TokenRewriteStream;->replace(Ljava/lang/String;Lorg/antlr/runtime/Token;Lorg/antlr/runtime/Token;Ljava/lang/Object;)V

    return-void
.end method

.method public replace(Lorg/antlr/runtime/Token;Lorg/antlr/runtime/Token;Ljava/lang/Object;)V
    .locals 1

    const-string v0, "default"

    invoke-virtual {p0, v0, p1, p2, p3}, Lorg/antlr/runtime/TokenRewriteStream;->replace(Ljava/lang/String;Lorg/antlr/runtime/Token;Lorg/antlr/runtime/Token;Ljava/lang/Object;)V

    return-void
.end method

.method public rollback(I)V
    .locals 1

    const-string v0, "default"

    invoke-virtual {p0, v0, p1}, Lorg/antlr/runtime/TokenRewriteStream;->rollback(Ljava/lang/String;I)V

    return-void
.end method

.method public rollback(Ljava/lang/String;I)V
    .locals 2

    iget-object v0, p0, Lorg/antlr/runtime/TokenRewriteStream;->programs:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    if-eqz v0, :cond_0

    iget-object p0, p0, Lorg/antlr/runtime/TokenRewriteStream;->programs:Ljava/util/Map;

    const/4 v1, 0x0

    invoke-interface {v0, v1, p2}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object p2

    invoke-interface {p0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method protected setLastRewriteTokenIndex(Ljava/lang/String;I)V
    .locals 0

    iget-object p0, p0, Lorg/antlr/runtime/TokenRewriteStream;->lastRewriteTokenIndexes:Ljava/util/Map;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {p0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public toDebugString()Ljava/lang/String;
    .locals 2

    invoke-virtual {p0}, Lorg/antlr/runtime/TokenRewriteStream;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Lorg/antlr/runtime/TokenRewriteStream;->toDebugString(II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public toDebugString(II)Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    :goto_0
    if-ltz p1, :cond_0

    if-gt p1, p2, :cond_0

    iget-object v1, p0, Lorg/antlr/runtime/TokenRewriteStream;->tokens:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge p1, v1, :cond_0

    invoke-virtual {p0, p1}, Lorg/antlr/runtime/TokenRewriteStream;->get(I)Lorg/antlr/runtime/Token;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public toOriginalString()Ljava/lang/String;
    .locals 2

    invoke-virtual {p0}, Lorg/antlr/runtime/TokenRewriteStream;->fill()V

    invoke-virtual {p0}, Lorg/antlr/runtime/TokenRewriteStream;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Lorg/antlr/runtime/TokenRewriteStream;->toOriginalString(II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public toOriginalString(II)Ljava/lang/String;
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    :goto_0
    if-ltz p1, :cond_1

    if-gt p1, p2, :cond_1

    iget-object v1, p0, Lorg/antlr/runtime/TokenRewriteStream;->tokens:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge p1, v1, :cond_1

    invoke-virtual {p0, p1}, Lorg/antlr/runtime/TokenRewriteStream;->get(I)Lorg/antlr/runtime/Token;

    move-result-object v1

    invoke-interface {v1}, Lorg/antlr/runtime/Token;->getType()I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    invoke-virtual {p0, p1}, Lorg/antlr/runtime/TokenRewriteStream;->get(I)Lorg/antlr/runtime/Token;

    move-result-object v1

    invoke-interface {v1}, Lorg/antlr/runtime/Token;->getText()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_0
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    invoke-virtual {p0}, Lorg/antlr/runtime/TokenRewriteStream;->fill()V

    invoke-virtual {p0}, Lorg/antlr/runtime/TokenRewriteStream;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Lorg/antlr/runtime/TokenRewriteStream;->toString(II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public toString(II)Ljava/lang/String;
    .locals 1

    const-string v0, "default"

    invoke-virtual {p0, v0, p1, p2}, Lorg/antlr/runtime/TokenRewriteStream;->toString(Ljava/lang/String;II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public toString(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    invoke-virtual {p0}, Lorg/antlr/runtime/TokenRewriteStream;->fill()V

    invoke-virtual {p0}, Lorg/antlr/runtime/TokenRewriteStream;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v1, v0}, Lorg/antlr/runtime/TokenRewriteStream;->toString(Ljava/lang/String;II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public toString(Ljava/lang/String;II)Ljava/lang/String;
    .locals 4

    iget-object v0, p0, Lorg/antlr/runtime/TokenRewriteStream;->programs:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    iget-object v0, p0, Lorg/antlr/runtime/TokenRewriteStream;->tokens:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    if-le p3, v0, :cond_0

    iget-object p3, p0, Lorg/antlr/runtime/TokenRewriteStream;->tokens:Ljava/util/List;

    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result p3

    add-int/lit8 p3, p3, -0x1

    :cond_0
    if-gez p2, :cond_1

    const/4 p2, 0x0

    :cond_1
    if-eqz p1, :cond_7

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_7

    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {p0, p1}, Lorg/antlr/runtime/TokenRewriteStream;->reduceToSingleOperationPerIndex(Ljava/util/List;)Ljava/util/Map;

    move-result-object p1

    :goto_0
    if-gt p2, p3, :cond_4

    iget-object v1, p0, Lorg/antlr/runtime/TokenRewriteStream;->tokens:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge p2, v1, :cond_4

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/antlr/runtime/TokenRewriteStream$RewriteOperation;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {p1, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v2, p0, Lorg/antlr/runtime/TokenRewriteStream;->tokens:Ljava/util/List;

    invoke-interface {v2, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/antlr/runtime/Token;

    if-nez v1, :cond_3

    invoke-interface {v2}, Lorg/antlr/runtime/Token;->getType()I

    move-result v1

    const/4 v3, -0x1

    if-eq v1, v3, :cond_2

    invoke-interface {v2}, Lorg/antlr/runtime/Token;->getText()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :cond_2
    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_3
    invoke-virtual {v1, v0}, Lorg/antlr/runtime/TokenRewriteStream$RewriteOperation;->execute(Ljava/lang/StringBuffer;)I

    move-result p2

    goto :goto_0

    :cond_4
    iget-object p2, p0, Lorg/antlr/runtime/TokenRewriteStream;->tokens:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    add-int/lit8 p2, p2, -0x1

    if-ne p3, p2, :cond_6

    invoke-interface {p1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_5
    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_6

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lorg/antlr/runtime/TokenRewriteStream$RewriteOperation;

    iget p3, p2, Lorg/antlr/runtime/TokenRewriteStream$RewriteOperation;->index:I

    iget-object v1, p0, Lorg/antlr/runtime/TokenRewriteStream;->tokens:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    if-lt p3, v1, :cond_5

    iget-object p2, p2, Lorg/antlr/runtime/TokenRewriteStream$RewriteOperation;->text:Ljava/lang/Object;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    goto :goto_1

    :cond_6
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_7
    invoke-virtual {p0, p2, p3}, Lorg/antlr/runtime/TokenRewriteStream;->toOriginalString(II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
