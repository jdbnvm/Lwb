.class public final synthetic Lcom/reandroid/dex/ins/TryItem$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# direct methods
.method public synthetic constructor <init>()V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 0
    check-cast p1, Lcom/reandroid/dex/ins/CatchTypedHandler;

    invoke-virtual {p1}, Lcom/reandroid/dex/ins/CatchTypedHandler;->getTypeId()Lcom/reandroid/dex/id/TypeId;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/id/IdItem;

    return-object p0
.end method
