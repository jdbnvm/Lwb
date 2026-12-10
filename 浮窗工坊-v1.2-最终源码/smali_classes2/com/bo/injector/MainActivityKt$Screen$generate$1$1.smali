.class final Lcom/bo/injector/MainActivityKt$Screen$generate$1$1;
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
    c = "com.bo.injector.MainActivityKt$Screen$generate$1$1"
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
.field final synthetic $baseName:Ljava/lang/String;

.field final synthetic $cfg:[B

.field final synthetic $ctx:Landroid/content/Context;

.field final synthetic $hookNet$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $i:Lcom/bo/injector/core/Injector$Info;

.field final synthetic $icons:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[B>;"
        }
    .end annotation
.end field

.field final synthetic $nativeLib:[B

.field final synthetic $nativeLib32:[B

.field final synthetic $payload:[B

.field final synthetic $saved:Lkotlin/jvm/internal/Ref$ObjectRef;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/internal/Ref$ObjectRef<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $signed:Ljava/io/File;

.field final synthetic $src:Ljava/io/File;

.field final synthetic $unsigned:Ljava/io/File;

.field label:I


# direct methods
.method constructor <init>(Ljava/io/File;Ljava/io/File;Lcom/bo/injector/core/Injector$Info;[B[B[B[BLjava/util/Map;Landroid/content/Context;Ljava/io/File;Lkotlin/jvm/internal/Ref$ObjectRef;Ljava/lang/String;Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/io/File;",
            "Lcom/bo/injector/core/Injector$Info;",
            "[B[B[B[B",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[B>;",
            "Landroid/content/Context;",
            "Ljava/io/File;",
            "Lkotlin/jvm/internal/Ref$ObjectRef<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/bo/injector/MainActivityKt$Screen$generate$1$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/bo/injector/MainActivityKt$Screen$generate$1$1;->$src:Ljava/io/File;

    iput-object p2, p0, Lcom/bo/injector/MainActivityKt$Screen$generate$1$1;->$unsigned:Ljava/io/File;

    iput-object p3, p0, Lcom/bo/injector/MainActivityKt$Screen$generate$1$1;->$i:Lcom/bo/injector/core/Injector$Info;

    iput-object p4, p0, Lcom/bo/injector/MainActivityKt$Screen$generate$1$1;->$payload:[B

    iput-object p5, p0, Lcom/bo/injector/MainActivityKt$Screen$generate$1$1;->$cfg:[B

    iput-object p6, p0, Lcom/bo/injector/MainActivityKt$Screen$generate$1$1;->$nativeLib:[B

    iput-object p7, p0, Lcom/bo/injector/MainActivityKt$Screen$generate$1$1;->$nativeLib32:[B

    iput-object p8, p0, Lcom/bo/injector/MainActivityKt$Screen$generate$1$1;->$icons:Ljava/util/Map;

    iput-object p9, p0, Lcom/bo/injector/MainActivityKt$Screen$generate$1$1;->$ctx:Landroid/content/Context;

    iput-object p10, p0, Lcom/bo/injector/MainActivityKt$Screen$generate$1$1;->$signed:Ljava/io/File;

    iput-object p11, p0, Lcom/bo/injector/MainActivityKt$Screen$generate$1$1;->$saved:Lkotlin/jvm/internal/Ref$ObjectRef;

    iput-object p12, p0, Lcom/bo/injector/MainActivityKt$Screen$generate$1$1;->$baseName:Ljava/lang/String;

    iput-object p13, p0, Lcom/bo/injector/MainActivityKt$Screen$generate$1$1;->$hookNet$delegate:Landroidx/compose/runtime/MutableState;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p14}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 15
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

    new-instance v0, Lcom/bo/injector/MainActivityKt$Screen$generate$1$1;

    iget-object v1, p0, Lcom/bo/injector/MainActivityKt$Screen$generate$1$1;->$src:Ljava/io/File;

    iget-object v2, p0, Lcom/bo/injector/MainActivityKt$Screen$generate$1$1;->$unsigned:Ljava/io/File;

    iget-object v3, p0, Lcom/bo/injector/MainActivityKt$Screen$generate$1$1;->$i:Lcom/bo/injector/core/Injector$Info;

    iget-object v4, p0, Lcom/bo/injector/MainActivityKt$Screen$generate$1$1;->$payload:[B

    iget-object v5, p0, Lcom/bo/injector/MainActivityKt$Screen$generate$1$1;->$cfg:[B

    iget-object v6, p0, Lcom/bo/injector/MainActivityKt$Screen$generate$1$1;->$nativeLib:[B

    iget-object v7, p0, Lcom/bo/injector/MainActivityKt$Screen$generate$1$1;->$nativeLib32:[B

    iget-object v8, p0, Lcom/bo/injector/MainActivityKt$Screen$generate$1$1;->$icons:Ljava/util/Map;

    iget-object v9, p0, Lcom/bo/injector/MainActivityKt$Screen$generate$1$1;->$ctx:Landroid/content/Context;

    iget-object v10, p0, Lcom/bo/injector/MainActivityKt$Screen$generate$1$1;->$signed:Ljava/io/File;

    iget-object v11, p0, Lcom/bo/injector/MainActivityKt$Screen$generate$1$1;->$saved:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v12, p0, Lcom/bo/injector/MainActivityKt$Screen$generate$1$1;->$baseName:Ljava/lang/String;

    iget-object v13, p0, Lcom/bo/injector/MainActivityKt$Screen$generate$1$1;->$hookNet$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v14, p2

    invoke-direct/range {v0 .. v14}, Lcom/bo/injector/MainActivityKt$Screen$generate$1$1;-><init>(Ljava/io/File;Ljava/io/File;Lcom/bo/injector/core/Injector$Info;[B[B[B[BLjava/util/Map;Landroid/content/Context;Ljava/io/File;Lkotlin/jvm/internal/Ref$ObjectRef;Ljava/lang/String;Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/bo/injector/MainActivityKt$Screen$generate$1$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/bo/injector/MainActivityKt$Screen$generate$1$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/bo/injector/MainActivityKt$Screen$generate$1$1;

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p0, p1}, Lcom/bo/injector/MainActivityKt$Screen$generate$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 230
    iget v0, p0, Lcom/bo/injector/MainActivityKt$Screen$generate$1$1;->label:I

    if-nez v0, :cond_1

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 231
    iget-object v1, p0, Lcom/bo/injector/MainActivityKt$Screen$generate$1$1;->$src:Ljava/io/File;

    iget-object v2, p0, Lcom/bo/injector/MainActivityKt$Screen$generate$1$1;->$unsigned:Ljava/io/File;

    iget-object p1, p0, Lcom/bo/injector/MainActivityKt$Screen$generate$1$1;->$i:Lcom/bo/injector/core/Injector$Info;

    iget-object p1, p1, Lcom/bo/injector/core/Injector$Info;->pkg:Ljava/lang/String;

    if-nez p1, :cond_0

    const-string p1, "app"

    :cond_0
    invoke-static {p1}, Lcom/bo/injector/core/Injector;->newAuthority(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/bo/injector/MainActivityKt$Screen$generate$1$1;->$payload:[B

    iget-object v5, p0, Lcom/bo/injector/MainActivityKt$Screen$generate$1$1;->$cfg:[B

    iget-object v6, p0, Lcom/bo/injector/MainActivityKt$Screen$generate$1$1;->$nativeLib:[B

    iget-object v7, p0, Lcom/bo/injector/MainActivityKt$Screen$generate$1$1;->$nativeLib32:[B

    iget-object v8, p0, Lcom/bo/injector/MainActivityKt$Screen$generate$1$1;->$icons:Ljava/util/Map;

    iget-object p1, p0, Lcom/bo/injector/MainActivityKt$Screen$generate$1$1;->$hookNet$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {p1}, Lcom/bo/injector/MainActivityKt;->access$Screen$lambda$31(Landroidx/compose/runtime/MutableState;)Z

    move-result v9

    invoke-static/range {v1 .. v9}, Lcom/bo/injector/core/Injector;->inject(Ljava/io/File;Ljava/io/File;Ljava/lang/String;[B[B[B[BLjava/util/Map;Z)V

    .line 232
    iget-object p1, p0, Lcom/bo/injector/MainActivityKt$Screen$generate$1$1;->$ctx:Landroid/content/Context;

    invoke-static {p1}, Lcom/bo/injector/MainActivityKt;->access$loadKey(Landroid/content/Context;)Ljava/security/PrivateKey;

    move-result-object p1

    .line 233
    iget-object v0, p0, Lcom/bo/injector/MainActivityKt$Screen$generate$1$1;->$ctx:Landroid/content/Context;

    invoke-static {v0}, Lcom/bo/injector/MainActivityKt;->access$loadCert(Landroid/content/Context;)Ljava/security/cert/X509Certificate;

    move-result-object v0

    .line 234
    iget-object v1, p0, Lcom/bo/injector/MainActivityKt$Screen$generate$1$1;->$unsigned:Ljava/io/File;

    iget-object v2, p0, Lcom/bo/injector/MainActivityKt$Screen$generate$1$1;->$signed:Ljava/io/File;

    iget-object v3, p0, Lcom/bo/injector/MainActivityKt$Screen$generate$1$1;->$i:Lcom/bo/injector/core/Injector$Info;

    iget v3, v3, Lcom/bo/injector/core/Injector$Info;->minSdk:I

    invoke-static {v1, v2, p1, v0, v3}, Lcom/bo/injector/core/Signer;->sign(Ljava/io/File;Ljava/io/File;Ljava/security/PrivateKey;Ljava/security/cert/X509Certificate;I)V

    .line 235
    iget-object p1, p0, Lcom/bo/injector/MainActivityKt$Screen$generate$1$1;->$unsigned:Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    .line 236
    iget-object p1, p0, Lcom/bo/injector/MainActivityKt$Screen$generate$1$1;->$saved:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v0, p0, Lcom/bo/injector/MainActivityKt$Screen$generate$1$1;->$ctx:Landroid/content/Context;

    iget-object v1, p0, Lcom/bo/injector/MainActivityKt$Screen$generate$1$1;->$signed:Ljava/io/File;

    iget-object p0, p0, Lcom/bo/injector/MainActivityKt$Screen$generate$1$1;->$baseName:Ljava/lang/String;

    invoke-static {v0, v1, p0}, Lcom/bo/injector/MainActivityKt;->access$exportToDownloads(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, p1, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 237
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0

    .line 230
    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
