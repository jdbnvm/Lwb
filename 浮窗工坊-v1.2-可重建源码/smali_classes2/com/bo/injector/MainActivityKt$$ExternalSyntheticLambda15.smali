.class public final synthetic Lcom/bo/injector/MainActivityKt$$ExternalSyntheticLambda15;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function3;


# instance fields
.field public final synthetic f$0:Ljava/io/File;

.field public final synthetic f$1:Landroid/content/Context;

.field public final synthetic f$2:Landroidx/compose/runtime/MutableState;

.field public final synthetic f$3:Landroidx/compose/runtime/MutableState;


# direct methods
.method public synthetic constructor <init>(Ljava/io/File;Landroid/content/Context;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/bo/injector/MainActivityKt$$ExternalSyntheticLambda15;->f$0:Ljava/io/File;

    iput-object p2, p0, Lcom/bo/injector/MainActivityKt$$ExternalSyntheticLambda15;->f$1:Landroid/content/Context;

    iput-object p3, p0, Lcom/bo/injector/MainActivityKt$$ExternalSyntheticLambda15;->f$2:Landroidx/compose/runtime/MutableState;

    iput-object p4, p0, Lcom/bo/injector/MainActivityKt$$ExternalSyntheticLambda15;->f$3:Landroidx/compose/runtime/MutableState;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    .line 0
    iget-object v0, p0, Lcom/bo/injector/MainActivityKt$$ExternalSyntheticLambda15;->f$0:Ljava/io/File;

    iget-object v1, p0, Lcom/bo/injector/MainActivityKt$$ExternalSyntheticLambda15;->f$1:Landroid/content/Context;

    iget-object v2, p0, Lcom/bo/injector/MainActivityKt$$ExternalSyntheticLambda15;->f$2:Landroidx/compose/runtime/MutableState;

    iget-object v3, p0, Lcom/bo/injector/MainActivityKt$$ExternalSyntheticLambda15;->f$3:Landroidx/compose/runtime/MutableState;

    move-object v4, p1

    check-cast v4, Landroidx/compose/foundation/layout/ColumnScope;

    move-object v5, p2

    check-cast v5, Landroidx/compose/runtime/Composer;

    check-cast p3, Ljava/lang/Integer;

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result v6

    invoke-static/range {v0 .. v6}, Lcom/bo/injector/MainActivityKt;->$r8$lambda$dKizq-uuhiYEpTNQmqsaapgK2mI(Ljava/io/File;Landroid/content/Context;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/foundation/layout/ColumnScope;Landroidx/compose/runtime/Composer;I)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
