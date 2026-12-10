.class public final synthetic Lcom/reandroid/arsc/container/SpecTypePair$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic f$0:I

.field public final synthetic f$1:Z


# direct methods
.method public synthetic constructor <init>(IZ)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/reandroid/arsc/container/SpecTypePair$$ExternalSyntheticLambda0;->f$0:I

    iput-boolean p2, p0, Lcom/reandroid/arsc/container/SpecTypePair$$ExternalSyntheticLambda0;->f$1:Z

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 0
    iget v0, p0, Lcom/reandroid/arsc/container/SpecTypePair$$ExternalSyntheticLambda0;->f$0:I

    iget-boolean p0, p0, Lcom/reandroid/arsc/container/SpecTypePair$$ExternalSyntheticLambda0;->f$1:Z

    check-cast p1, Lcom/reandroid/arsc/chunk/TypeBlock;

    invoke-static {v0, p0, p1}, Lcom/reandroid/arsc/container/SpecTypePair;->lambda$getEntries$0(IZLcom/reandroid/arsc/chunk/TypeBlock;)Lcom/reandroid/arsc/value/Entry;

    move-result-object p0

    return-object p0
.end method
