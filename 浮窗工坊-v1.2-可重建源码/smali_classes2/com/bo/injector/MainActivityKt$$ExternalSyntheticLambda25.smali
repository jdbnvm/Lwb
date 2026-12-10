.class public final synthetic Lcom/bo/injector/MainActivityKt$$ExternalSyntheticLambda25;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function3;


# instance fields
.field public final synthetic f$0:Lcom/bo/injector/core/Injector$Info;


# direct methods
.method public synthetic constructor <init>(Lcom/bo/injector/core/Injector$Info;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/bo/injector/MainActivityKt$$ExternalSyntheticLambda25;->f$0:Lcom/bo/injector/core/Injector$Info;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/bo/injector/MainActivityKt$$ExternalSyntheticLambda25;->f$0:Lcom/bo/injector/core/Injector$Info;

    check-cast p1, Landroidx/compose/foundation/layout/ColumnScope;

    check-cast p2, Landroidx/compose/runtime/Composer;

    check-cast p3, Ljava/lang/Integer;

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p3

    invoke-static {p0, p1, p2, p3}, Lcom/bo/injector/MainActivityKt;->$r8$lambda$ynspDQUjM-DXMFkRJ04p3L1m1I0(Lcom/bo/injector/core/Injector$Info;Landroidx/compose/foundation/layout/ColumnScope;Landroidx/compose/runtime/Composer;I)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
