.class public final synthetic Lcom/bo/injector/MainActivityKt$$ExternalSyntheticLambda33;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic f$0:J

.field public final synthetic f$1:Z

.field public final synthetic f$2:Lkotlin/jvm/functions/Function0;

.field public final synthetic f$3:I


# direct methods
.method public synthetic constructor <init>(JZLkotlin/jvm/functions/Function0;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lcom/bo/injector/MainActivityKt$$ExternalSyntheticLambda33;->f$0:J

    iput-boolean p3, p0, Lcom/bo/injector/MainActivityKt$$ExternalSyntheticLambda33;->f$1:Z

    iput-object p4, p0, Lcom/bo/injector/MainActivityKt$$ExternalSyntheticLambda33;->f$2:Lkotlin/jvm/functions/Function0;

    iput p5, p0, Lcom/bo/injector/MainActivityKt$$ExternalSyntheticLambda33;->f$3:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    .line 0
    iget-wide v0, p0, Lcom/bo/injector/MainActivityKt$$ExternalSyntheticLambda33;->f$0:J

    iget-boolean v2, p0, Lcom/bo/injector/MainActivityKt$$ExternalSyntheticLambda33;->f$1:Z

    iget-object v3, p0, Lcom/bo/injector/MainActivityKt$$ExternalSyntheticLambda33;->f$2:Lkotlin/jvm/functions/Function0;

    iget v4, p0, Lcom/bo/injector/MainActivityKt$$ExternalSyntheticLambda33;->f$3:I

    move-object v5, p1

    check-cast v5, Landroidx/compose/runtime/Composer;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v6

    invoke-static/range {v0 .. v6}, Lcom/bo/injector/MainActivityKt;->ColorDot_3J_VO9M$lambda$1(JZLkotlin/jvm/functions/Function0;ILandroidx/compose/runtime/Composer;I)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
