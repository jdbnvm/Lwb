.class public final synthetic Lcom/reandroid/dex/data/ShortIdList$$ExternalSyntheticLambda3;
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
    check-cast p1, Lcom/reandroid/dex/id/IdItem;

    invoke-static {p1}, Lcom/reandroid/dex/data/ShortIdList;->lambda$removeNulls$2(Lcom/reandroid/dex/id/IdItem;)Z

    move-result p0

    return p0
.end method
