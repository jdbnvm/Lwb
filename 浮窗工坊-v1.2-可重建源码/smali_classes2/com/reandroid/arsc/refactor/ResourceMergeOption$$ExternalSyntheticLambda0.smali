.class public final synthetic Lcom/reandroid/arsc/refactor/ResourceMergeOption$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Ljava/util/function/Predicate;

.field public final synthetic f$1:Ljava/util/function/Predicate;


# direct methods
.method public synthetic constructor <init>(Ljava/util/function/Predicate;Ljava/util/function/Predicate;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/reandroid/arsc/refactor/ResourceMergeOption$$ExternalSyntheticLambda0;->f$0:Ljava/util/function/Predicate;

    iput-object p2, p0, Lcom/reandroid/arsc/refactor/ResourceMergeOption$$ExternalSyntheticLambda0;->f$1:Ljava/util/function/Predicate;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/reandroid/arsc/refactor/ResourceMergeOption$$ExternalSyntheticLambda0;->f$0:Ljava/util/function/Predicate;

    iget-object p0, p0, Lcom/reandroid/arsc/refactor/ResourceMergeOption$$ExternalSyntheticLambda0;->f$1:Ljava/util/function/Predicate;

    check-cast p1, Lcom/reandroid/arsc/model/ResourceEntry;

    invoke-static {v0, p0, p1}, Lcom/reandroid/arsc/refactor/ResourceMergeOption;->lambda$getKeepEntries$1(Ljava/util/function/Predicate;Ljava/util/function/Predicate;Lcom/reandroid/arsc/model/ResourceEntry;)Z

    move-result p0

    return p0
.end method
