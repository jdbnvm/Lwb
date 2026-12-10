.class public final synthetic Lcom/reandroid/arsc/array/TypeBlockArray$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# direct methods
.method public synthetic constructor <init>()V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .locals 0

    .line 0
    check-cast p1, Lcom/reandroid/arsc/chunk/TypeBlock;

    invoke-static {p1}, Lcom/reandroid/arsc/array/TypeBlockArray;->lambda$iteratorNonEmpty$0(Lcom/reandroid/arsc/chunk/TypeBlock;)Z

    move-result p0

    return p0
.end method
