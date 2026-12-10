.class final Lcom/bo/injector/MainActivityKt$Screen$analyze$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "MainActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bo/injector/MainActivityKt;->Screen$analyze(Lkotlinx/coroutines/CoroutineScope;Landroid/content/Context;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroid/net/Uri;)V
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
        "Lkotlin/Unit;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"
    }
    d2 = {
        "<anonymous>",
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
    c = "com.bo.injector.MainActivityKt$Screen$analyze$1"
    f = "MainActivity.kt"
    i = {
        0x1
    }
    l = {
        0xa8,
        0xac
    }
    m = "invokeSuspend"
    n = {
        "f"
    }
    nl = {
        0xa9,
        0xad
    }
    s = {
        "L$0"
    }
    v = 0x2
.end annotation


# instance fields
.field final synthetic $busy$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $ctx:Landroid/content/Context;

.field final synthetic $error$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $info$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Lcom/bo/injector/core/Injector$Info;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $outApk$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $picked$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $pickedName$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $status$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $uri:Landroid/net/Uri;

.field L$0:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Landroid/content/Context;Landroid/net/Uri;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroid/net/Uri;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/io/File;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Lcom/bo/injector/core/Injector$Info;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/io/File;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/bo/injector/MainActivityKt$Screen$analyze$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/bo/injector/MainActivityKt$Screen$analyze$1;->$ctx:Landroid/content/Context;

    iput-object p2, p0, Lcom/bo/injector/MainActivityKt$Screen$analyze$1;->$uri:Landroid/net/Uri;

    iput-object p3, p0, Lcom/bo/injector/MainActivityKt$Screen$analyze$1;->$busy$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p4, p0, Lcom/bo/injector/MainActivityKt$Screen$analyze$1;->$error$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p5, p0, Lcom/bo/injector/MainActivityKt$Screen$analyze$1;->$outApk$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p6, p0, Lcom/bo/injector/MainActivityKt$Screen$analyze$1;->$info$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p7, p0, Lcom/bo/injector/MainActivityKt$Screen$analyze$1;->$status$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p8, p0, Lcom/bo/injector/MainActivityKt$Screen$analyze$1;->$picked$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p9, p0, Lcom/bo/injector/MainActivityKt$Screen$analyze$1;->$pickedName$delegate:Landroidx/compose/runtime/MutableState;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p10}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 11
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

    new-instance v0, Lcom/bo/injector/MainActivityKt$Screen$analyze$1;

    iget-object v1, p0, Lcom/bo/injector/MainActivityKt$Screen$analyze$1;->$ctx:Landroid/content/Context;

    iget-object v2, p0, Lcom/bo/injector/MainActivityKt$Screen$analyze$1;->$uri:Landroid/net/Uri;

    iget-object v3, p0, Lcom/bo/injector/MainActivityKt$Screen$analyze$1;->$busy$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v4, p0, Lcom/bo/injector/MainActivityKt$Screen$analyze$1;->$error$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v5, p0, Lcom/bo/injector/MainActivityKt$Screen$analyze$1;->$outApk$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v6, p0, Lcom/bo/injector/MainActivityKt$Screen$analyze$1;->$info$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v7, p0, Lcom/bo/injector/MainActivityKt$Screen$analyze$1;->$status$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v8, p0, Lcom/bo/injector/MainActivityKt$Screen$analyze$1;->$picked$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v9, p0, Lcom/bo/injector/MainActivityKt$Screen$analyze$1;->$pickedName$delegate:Landroidx/compose/runtime/MutableState;

    move-object v10, p2

    invoke-direct/range {v0 .. v10}, Lcom/bo/injector/MainActivityKt$Screen$analyze$1;-><init>(Landroid/content/Context;Landroid/net/Uri;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/bo/injector/MainActivityKt$Screen$analyze$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/bo/injector/MainActivityKt$Screen$analyze$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/bo/injector/MainActivityKt$Screen$analyze$1;

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p0, p1}, Lcom/bo/injector/MainActivityKt$Screen$analyze$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 161
    iget v1, p0, Lcom/bo/injector/MainActivityKt$Screen$analyze$1;->label:I

    const/4 v2, 0x2

    const/4 v3, 0x0

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v1, :cond_2

    if-eq v1, v4, :cond_1

    if-ne v1, v2, :cond_0

    iget-object v0, p0, Lcom/bo/injector/MainActivityKt$Screen$analyze$1;->L$0:Ljava/lang/Object;

    check-cast v0, Ljava/io/File;

    :try_start_0
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto/16 :goto_1

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    :try_start_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :cond_2
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 162
    iget-object p1, p0, Lcom/bo/injector/MainActivityKt$Screen$analyze$1;->$busy$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {p1, v4}, Lcom/bo/injector/MainActivityKt;->access$Screen$lambda$2(Landroidx/compose/runtime/MutableState;Z)V

    .line 163
    iget-object p1, p0, Lcom/bo/injector/MainActivityKt$Screen$analyze$1;->$error$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {p1, v5}, Lcom/bo/injector/MainActivityKt;->access$Screen$lambda$23(Landroidx/compose/runtime/MutableState;Ljava/lang/String;)V

    .line 164
    iget-object p1, p0, Lcom/bo/injector/MainActivityKt$Screen$analyze$1;->$outApk$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {p1, v5}, Lcom/bo/injector/MainActivityKt;->access$Screen$lambda$17(Landroidx/compose/runtime/MutableState;Ljava/io/File;)V

    .line 165
    iget-object p1, p0, Lcom/bo/injector/MainActivityKt$Screen$analyze$1;->$info$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {p1, v5}, Lcom/bo/injector/MainActivityKt;->access$Screen$lambda$14(Landroidx/compose/runtime/MutableState;Lcom/bo/injector/core/Injector$Info;)V

    .line 166
    iget-object p1, p0, Lcom/bo/injector/MainActivityKt$Screen$analyze$1;->$status$delegate:Landroidx/compose/runtime/MutableState;

    const-string v1, "\u8bfb\u53d6\u6587\u4ef6\u2026"

    invoke-static {p1, v1}, Lcom/bo/injector/MainActivityKt;->access$Screen$lambda$5(Landroidx/compose/runtime/MutableState;Ljava/lang/String;)V

    .line 168
    :try_start_2
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object p1

    check-cast p1, Lkotlin/coroutines/CoroutineContext;

    new-instance v1, Lcom/bo/injector/MainActivityKt$Screen$analyze$1$f$1;

    iget-object v6, p0, Lcom/bo/injector/MainActivityKt$Screen$analyze$1;->$ctx:Landroid/content/Context;

    iget-object v7, p0, Lcom/bo/injector/MainActivityKt$Screen$analyze$1;->$uri:Landroid/net/Uri;

    invoke-direct {v1, v6, v7, v5}, Lcom/bo/injector/MainActivityKt$Screen$analyze$1$f$1;-><init>(Landroid/content/Context;Landroid/net/Uri;Lkotlin/coroutines/Continuation;)V

    check-cast v1, Lkotlin/jvm/functions/Function2;

    move-object v6, p0

    check-cast v6, Lkotlin/coroutines/Continuation;

    iput v4, p0, Lcom/bo/injector/MainActivityKt$Screen$analyze$1;->label:I

    invoke-static {p1, v1, v6}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-eq p1, v0, :cond_4

    .line 161
    :goto_0
    check-cast p1, Ljava/io/File;

    .line 169
    iget-object v1, p0, Lcom/bo/injector/MainActivityKt$Screen$analyze$1;->$picked$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v1, p1}, Lcom/bo/injector/MainActivityKt;->access$Screen$lambda$8(Landroidx/compose/runtime/MutableState;Ljava/io/File;)V

    .line 170
    iget-object v1, p0, Lcom/bo/injector/MainActivityKt$Screen$analyze$1;->$pickedName$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v4, p0, Lcom/bo/injector/MainActivityKt$Screen$analyze$1;->$ctx:Landroid/content/Context;

    iget-object v6, p0, Lcom/bo/injector/MainActivityKt$Screen$analyze$1;->$uri:Landroid/net/Uri;

    invoke-static {v4, v6}, Lcom/bo/injector/MainActivityKt;->access$queryName(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_3

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    :cond_3
    invoke-static {v1, v4}, Lcom/bo/injector/MainActivityKt;->access$Screen$lambda$11(Landroidx/compose/runtime/MutableState;Ljava/lang/String;)V

    .line 171
    iget-object v1, p0, Lcom/bo/injector/MainActivityKt$Screen$analyze$1;->$status$delegate:Landroidx/compose/runtime/MutableState;

    const-string v4, "\u89e3\u6790\u6e05\u5355\u2026"

    invoke-static {v1, v4}, Lcom/bo/injector/MainActivityKt;->access$Screen$lambda$5(Landroidx/compose/runtime/MutableState;Ljava/lang/String;)V

    .line 172
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v1

    check-cast v1, Lkotlin/coroutines/CoroutineContext;

    new-instance v4, Lcom/bo/injector/MainActivityKt$Screen$analyze$1$i$1;

    invoke-direct {v4, p1, v5}, Lcom/bo/injector/MainActivityKt$Screen$analyze$1$i$1;-><init>(Ljava/io/File;Lkotlin/coroutines/Continuation;)V

    check-cast v4, Lkotlin/jvm/functions/Function2;

    move-object v5, p0

    check-cast v5, Lkotlin/coroutines/Continuation;

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lcom/bo/injector/MainActivityKt$Screen$analyze$1;->L$0:Ljava/lang/Object;

    iput v2, p0, Lcom/bo/injector/MainActivityKt$Screen$analyze$1;->label:I

    invoke-static {v1, v4, v5}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_5

    :cond_4
    return-object v0

    .line 161
    :cond_5
    :goto_1
    check-cast p1, Lcom/bo/injector/core/Injector$Info;

    .line 173
    iget-object v0, p0, Lcom/bo/injector/MainActivityKt$Screen$analyze$1;->$info$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v0, p1}, Lcom/bo/injector/MainActivityKt;->access$Screen$lambda$14(Landroidx/compose/runtime/MutableState;Lcom/bo/injector/core/Injector$Info;)V

    .line 174
    iget-object p1, p0, Lcom/bo/injector/MainActivityKt$Screen$analyze$1;->$status$delegate:Landroidx/compose/runtime/MutableState;

    const-string v0, "\u5c31\u7eea\uff0c\u53ef\u4ee5\u6ce8\u5165"

    invoke-static {p1, v0}, Lcom/bo/injector/MainActivityKt;->access$Screen$lambda$5(Landroidx/compose/runtime/MutableState;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception p1

    .line 176
    :try_start_3
    iget-object v0, p0, Lcom/bo/injector/MainActivityKt$Screen$analyze$1;->$status$delegate:Landroidx/compose/runtime/MutableState;

    const-string v1, "\u89e3\u6790\u5931\u8d25"

    invoke-static {v0, v1}, Lcom/bo/injector/MainActivityKt;->access$Screen$lambda$5(Landroidx/compose/runtime/MutableState;Ljava/lang/String;)V

    .line 177
    iget-object v0, p0, Lcom/bo/injector/MainActivityKt$Screen$analyze$1;->$error$delegate:Landroidx/compose/runtime/MutableState;

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_6

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    :cond_6
    invoke-static {v0, v1}, Lcom/bo/injector/MainActivityKt;->access$Screen$lambda$23(Landroidx/compose/runtime/MutableState;Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 179
    :goto_2
    iget-object p0, p0, Lcom/bo/injector/MainActivityKt$Screen$analyze$1;->$busy$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {p0, v3}, Lcom/bo/injector/MainActivityKt;->access$Screen$lambda$2(Landroidx/compose/runtime/MutableState;Z)V

    .line 181
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0

    :catchall_1
    move-exception p1

    .line 179
    iget-object p0, p0, Lcom/bo/injector/MainActivityKt$Screen$analyze$1;->$busy$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {p0, v3}, Lcom/bo/injector/MainActivityKt;->access$Screen$lambda$2(Landroidx/compose/runtime/MutableState;Z)V

    throw p1
.end method
