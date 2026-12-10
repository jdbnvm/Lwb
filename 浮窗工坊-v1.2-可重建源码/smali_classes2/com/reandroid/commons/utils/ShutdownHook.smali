.class public Lcom/reandroid/commons/utils/ShutdownHook;
.super Ljava/lang/Object;
.source "ShutdownHook.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/reandroid/commons/utils/ShutdownHook$ShutdownListener;
    }
.end annotation


# static fields
.field public static final INS:Lcom/reandroid/commons/utils/ShutdownHook;


# instance fields
.field private final mListeners:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/reandroid/commons/utils/ShutdownHook$ShutdownListener;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 38
    new-instance v0, Lcom/reandroid/commons/utils/ShutdownHook;

    invoke-direct {v0}, Lcom/reandroid/commons/utils/ShutdownHook;-><init>()V

    sput-object v0, Lcom/reandroid/commons/utils/ShutdownHook;->INS:Lcom/reandroid/commons/utils/ShutdownHook;

    .line 39
    new-instance v1, Ljava/lang/Thread;

    invoke-direct {v1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 40
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/Runtime;->addShutdownHook(Ljava/lang/Thread;)V

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 10
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/reandroid/commons/utils/ShutdownHook;->mListeners:Ljava/util/List;

    return-void
.end method

.method private callListener(Lcom/reandroid/commons/utils/ShutdownHook$ShutdownListener;)V
    .locals 0

    .line 32
    :try_start_0
    invoke-interface {p1}, Lcom/reandroid/commons/utils/ShutdownHook$ShutdownListener;->onShutdown()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method


# virtual methods
.method public addListener(Lcom/reandroid/commons/utils/ShutdownHook$ShutdownListener;)V
    .locals 2

    .line 13
    const-class v0, Lcom/reandroid/commons/utils/ShutdownHook;

    monitor-enter v0

    if-nez p1, :cond_0

    .line 15
    :try_start_0
    monitor-exit v0

    return-void

    .line 17
    :cond_0
    iget-object v1, p0, Lcom/reandroid/commons/utils/ShutdownHook;->mListeners:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 18
    iget-object p0, p0, Lcom/reandroid/commons/utils/ShutdownHook;->mListeners:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 20
    :cond_1
    monitor-exit v0

    return-void

    :goto_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :catchall_0
    move-exception p0

    goto :goto_0
.end method

.method public run()V
    .locals 3

    .line 24
    const-class v0, Lcom/reandroid/commons/utils/ShutdownHook;

    monitor-enter v0

    .line 25
    :try_start_0
    iget-object v1, p0, Lcom/reandroid/commons/utils/ShutdownHook;->mListeners:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/commons/utils/ShutdownHook$ShutdownListener;

    .line 26
    invoke-direct {p0, v2}, Lcom/reandroid/commons/utils/ShutdownHook;->callListener(Lcom/reandroid/commons/utils/ShutdownHook$ShutdownListener;)V

    goto :goto_0

    .line 28
    :cond_0
    monitor-exit v0

    return-void

    :goto_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :catchall_0
    move-exception p0

    goto :goto_1
.end method
