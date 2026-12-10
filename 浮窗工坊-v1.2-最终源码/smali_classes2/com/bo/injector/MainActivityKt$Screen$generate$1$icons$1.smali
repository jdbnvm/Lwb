.class final Lcom/bo/injector/MainActivityKt$Screen$generate$1$icons$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "MainActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bo/injector/MainActivityKt$Screen$generate$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/coroutines/jvm/internal/SuspendLambda;",
        "Lkotlin/jvm/functions/Function2<",
        "Lkotlinx/coroutines/CoroutineScope;",
        "Lkotlin/coroutines/Continuation<",
        "-",
        "Ljava/util/Map<",
        "Ljava/lang/String;",
        "[B>;>;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0012\n\u0000\n\u0002\u0010%\n\u0002\u0010\u000e\n\u0002\u0010\u0012\n\u0002\u0018\u0002\u0010\u0000\u001a\u000e\u0012\u0004\u0012\u00020\u0002\u0012\u0004\u0012\u00020\u00030\u0001*\u00020\u0004H\n"
    }
    d2 = {
        "<anonymous>",
        "",
        "",
        "",
        "Lkotlinx/coroutines/CoroutineScope;"
    }
    k = 0x3
    mv = {
        0x2,
        0x4,
        0x0
    }
    xi = 0x530
.end annotation

.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
    c = "com.bo.injector.MainActivityKt$Screen$generate$1$icons$1"
    f = "MainActivity.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    nl = {}
    s = {}
    v = 0x2
.end annotation


# instance fields
.field final synthetic $ballIdx$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $bgIdx$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $ctx:Landroid/content/Context;

.field final synthetic $customBall$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "[B>;"
        }
    .end annotation
.end field

.field final synthetic $customBg$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "[B>;"
        }
    .end annotation
.end field

.field label:I


# direct methods
.method constructor <init>(Landroid/content/Context;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Integer;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "[B>;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Integer;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "[B>;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/bo/injector/MainActivityKt$Screen$generate$1$icons$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/bo/injector/MainActivityKt$Screen$generate$1$icons$1;->$ctx:Landroid/content/Context;

    iput-object p2, p0, Lcom/bo/injector/MainActivityKt$Screen$generate$1$icons$1;->$ballIdx$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p3, p0, Lcom/bo/injector/MainActivityKt$Screen$generate$1$icons$1;->$customBall$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p4, p0, Lcom/bo/injector/MainActivityKt$Screen$generate$1$icons$1;->$bgIdx$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p5, p0, Lcom/bo/injector/MainActivityKt$Screen$generate$1$icons$1;->$customBg$delegate:Landroidx/compose/runtime/MutableState;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p6}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Lkotlin/coroutines/Continuation<",
            "*>;)",
            "Lkotlin/coroutines/Continuation<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation

    new-instance v0, Lcom/bo/injector/MainActivityKt$Screen$generate$1$icons$1;

    iget-object v1, p0, Lcom/bo/injector/MainActivityKt$Screen$generate$1$icons$1;->$ctx:Landroid/content/Context;

    iget-object v2, p0, Lcom/bo/injector/MainActivityKt$Screen$generate$1$icons$1;->$ballIdx$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v3, p0, Lcom/bo/injector/MainActivityKt$Screen$generate$1$icons$1;->$customBall$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v4, p0, Lcom/bo/injector/MainActivityKt$Screen$generate$1$icons$1;->$bgIdx$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v5, p0, Lcom/bo/injector/MainActivityKt$Screen$generate$1$icons$1;->$customBg$delegate:Landroidx/compose/runtime/MutableState;

    move-object v6, p2

    invoke-direct/range {v0 .. v6}, Lcom/bo/injector/MainActivityKt$Screen$generate$1$icons$1;-><init>(Landroid/content/Context;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/bo/injector/MainActivityKt$Screen$generate$1$icons$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[B>;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/bo/injector/MainActivityKt$Screen$generate$1$icons$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/bo/injector/MainActivityKt$Screen$generate$1$icons$1;

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p0, p1}, Lcom/bo/injector/MainActivityKt$Screen$generate$1$icons$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 200
    iget v0, p0, Lcom/bo/injector/MainActivityKt$Screen$generate$1$icons$1;->label:I

    if-nez v0, :cond_8

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    const/4 p1, 0x4

    .line 202
    new-array v0, p1, [Lkotlin/Pair;

    iget-object v1, p0, Lcom/bo/injector/MainActivityKt$Screen$generate$1$icons$1;->$ctx:Landroid/content/Context;

    const-string v2, "icon_mem.png"

    invoke-static {v1, v2}, Lcom/bo/injector/MainActivityKt;->access$readAsset(Landroid/content/Context;Ljava/lang/String;)[B

    move-result-object v1

    const-string v2, "assets/bo_icon_mem.png"

    invoke-static {v2, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    .line 203
    iget-object v1, p0, Lcom/bo/injector/MainActivityKt$Screen$generate$1$icons$1;->$ctx:Landroid/content/Context;

    const-string v3, "icon_img.png"

    invoke-static {v1, v3}, Lcom/bo/injector/MainActivityKt;->access$readAsset(Landroid/content/Context;Ljava/lang/String;)[B

    move-result-object v1

    const-string v3, "assets/bo_icon_img.png"

    invoke-static {v3, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/4 v3, 0x1

    aput-object v1, v0, v3

    .line 204
    iget-object v1, p0, Lcom/bo/injector/MainActivityKt$Screen$generate$1$icons$1;->$ctx:Landroid/content/Context;

    const-string v4, "icon_net.png"

    invoke-static {v1, v4}, Lcom/bo/injector/MainActivityKt;->access$readAsset(Landroid/content/Context;Ljava/lang/String;)[B

    move-result-object v1

    const-string v4, "assets/bo_icon_net.png"

    invoke-static {v4, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/4 v4, 0x2

    aput-object v1, v0, v4

    .line 205
    iget-object v1, p0, Lcom/bo/injector/MainActivityKt$Screen$generate$1$icons$1;->$ctx:Landroid/content/Context;

    const-string v5, "icon_file.png"

    invoke-static {v1, v5}, Lcom/bo/injector/MainActivityKt;->access$readAsset(Landroid/content/Context;Ljava/lang/String;)[B

    move-result-object v1

    const-string v5, "assets/bo_icon_file.png"

    invoke-static {v5, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/4 v5, 0x3

    aput-object v1, v0, v5

    .line 201
    invoke-static {v0}, Lkotlin/collections/MapsKt;->mutableMapOf([Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v0

    .line 207
    iget-object v1, p0, Lcom/bo/injector/MainActivityKt$Screen$generate$1$icons$1;->$ballIdx$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v1}, Lcom/bo/injector/MainActivityKt;->access$Screen$lambda$34(Landroidx/compose/runtime/MutableState;)I

    move-result v1

    if-eq v1, v3, :cond_3

    if-eq v1, v4, :cond_2

    if-eq v1, v5, :cond_1

    if-eq v1, p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    .line 211
    :cond_0
    iget-object p1, p0, Lcom/bo/injector/MainActivityKt$Screen$generate$1$icons$1;->$customBall$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {p1}, Lcom/bo/injector/MainActivityKt;->access$Screen$lambda$37(Landroidx/compose/runtime/MutableState;)[B

    move-result-object p1

    goto :goto_0

    .line 210
    :cond_1
    iget-object p1, p0, Lcom/bo/injector/MainActivityKt$Screen$generate$1$icons$1;->$ctx:Landroid/content/Context;

    const-string v1, "ball_pink.png"

    invoke-static {p1, v1}, Lcom/bo/injector/MainActivityKt;->access$readAsset(Landroid/content/Context;Ljava/lang/String;)[B

    move-result-object p1

    goto :goto_0

    .line 209
    :cond_2
    iget-object p1, p0, Lcom/bo/injector/MainActivityKt$Screen$generate$1$icons$1;->$ctx:Landroid/content/Context;

    const-string v1, "ball_green.png"

    invoke-static {p1, v1}, Lcom/bo/injector/MainActivityKt;->access$readAsset(Landroid/content/Context;Ljava/lang/String;)[B

    move-result-object p1

    goto :goto_0

    .line 208
    :cond_3
    iget-object p1, p0, Lcom/bo/injector/MainActivityKt$Screen$generate$1$icons$1;->$ctx:Landroid/content/Context;

    const-string v1, "ball_blue.png"

    invoke-static {p1, v1}, Lcom/bo/injector/MainActivityKt;->access$readAsset(Landroid/content/Context;Ljava/lang/String;)[B

    move-result-object p1

    :goto_0
    if-eqz p1, :cond_5

    .line 214
    array-length v1, p1

    if-nez v1, :cond_4

    move v1, v3

    goto :goto_1

    :cond_4
    move v1, v2

    :goto_1
    if-nez v1, :cond_5

    const-string v1, "assets/bo_ball.png"

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 215
    :cond_5
    iget-object p1, p0, Lcom/bo/injector/MainActivityKt$Screen$generate$1$icons$1;->$bgIdx$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {p1}, Lcom/bo/injector/MainActivityKt;->access$Screen$lambda$40(Landroidx/compose/runtime/MutableState;)I

    move-result p1

    if-ne p1, v3, :cond_7

    iget-object p1, p0, Lcom/bo/injector/MainActivityKt$Screen$generate$1$icons$1;->$customBg$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {p1}, Lcom/bo/injector/MainActivityKt;->access$Screen$lambda$43(Landroidx/compose/runtime/MutableState;)[B

    move-result-object p1

    if-eqz p1, :cond_7

    iget-object p1, p0, Lcom/bo/injector/MainActivityKt$Screen$generate$1$icons$1;->$customBg$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {p1}, Lcom/bo/injector/MainActivityKt;->access$Screen$lambda$43(Landroidx/compose/runtime/MutableState;)[B

    move-result-object p1

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    array-length p1, p1

    if-nez p1, :cond_6

    move v2, v3

    :cond_6
    if-nez v2, :cond_7

    .line 216
    iget-object p0, p0, Lcom/bo/injector/MainActivityKt$Screen$generate$1$icons$1;->$customBg$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {p0}, Lcom/bo/injector/MainActivityKt;->access$Screen$lambda$43(Landroidx/compose/runtime/MutableState;)[B

    move-result-object p0

    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const-string p1, "assets/bo_bg.png"

    invoke-interface {v0, p1, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_7
    return-object v0

    .line 200
    :cond_8
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
