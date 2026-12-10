.class Lantlr/TokenStreamRewriteEngine$1;
.super Ljava/lang/Object;
.source "TokenStreamRewriteEngine.java"

# interfaces
.implements Ljava/util/Comparator;


# instance fields
.field private final synthetic this$0:Lantlr/TokenStreamRewriteEngine;


# direct methods
.method constructor <init>(Lantlr/TokenStreamRewriteEngine;)V
    .locals 0

    .line 250
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lantlr/TokenStreamRewriteEngine$1;->this$0:Lantlr/TokenStreamRewriteEngine;

    return-void
.end method


# virtual methods
.method public compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 1

    .line 251
    check-cast p1, Lantlr/TokenStreamRewriteEngine$RewriteOperation;

    .line 252
    check-cast p2, Lantlr/TokenStreamRewriteEngine$RewriteOperation;

    .line 253
    iget p0, p1, Lantlr/TokenStreamRewriteEngine$RewriteOperation;->index:I

    iget v0, p2, Lantlr/TokenStreamRewriteEngine$RewriteOperation;->index:I

    if-ge p0, v0, :cond_0

    const/4 p0, -0x1

    return p0

    .line 254
    :cond_0
    iget p0, p1, Lantlr/TokenStreamRewriteEngine$RewriteOperation;->index:I

    iget p1, p2, Lantlr/TokenStreamRewriteEngine$RewriteOperation;->index:I

    if-le p0, p1, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method
