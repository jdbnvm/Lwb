.class public final synthetic Lcom/reandroid/graph/InlineFieldIntResolver$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Lcom/reandroid/arsc/chunk/TableBlock;


# direct methods
.method public synthetic constructor <init>(Lcom/reandroid/arsc/chunk/TableBlock;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/reandroid/graph/InlineFieldIntResolver$$ExternalSyntheticLambda1;->f$0:Lcom/reandroid/arsc/chunk/TableBlock;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/reandroid/graph/InlineFieldIntResolver$$ExternalSyntheticLambda1;->f$0:Lcom/reandroid/arsc/chunk/TableBlock;

    check-cast p1, Ljava/lang/Integer;

    invoke-static {p0, p1}, Lcom/reandroid/graph/InlineFieldIntResolver;->lambda$createChecker$0(Lcom/reandroid/arsc/chunk/TableBlock;Ljava/lang/Integer;)Z

    move-result p0

    return p0
.end method
