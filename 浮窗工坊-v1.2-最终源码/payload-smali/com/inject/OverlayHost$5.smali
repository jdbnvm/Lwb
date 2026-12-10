.class Lcom/inject/OverlayHost$5;
.super Ljava/lang/Object;
.source "OverlayHost.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/inject/OverlayHost;->startImportancePoll()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 213
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 216
    invoke-static {}, Lcom/inject/OverlayHost;->access$600()Z

    move-result v0

    .line 217
    invoke-static {}, Lcom/inject/OverlayHost;->access$200()Z

    move-result v1

    if-eq v0, v1, :cond_1

    .line 218
    invoke-static {v0}, Lcom/inject/OverlayHost;->access$202(Z)Z

    .line 219
    if-eqz v0, :cond_0

    .line 220
    invoke-static {}, Lcom/inject/OverlayHost;->access$000()V

    goto :goto_0

    .line 222
    :cond_0
    invoke-static {}, Lcom/inject/OverlayHost;->access$500()V

    .line 225
    :cond_1
    :goto_0
    invoke-static {}, Lcom/inject/OverlayHost;->access$700()Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x2bc

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 226
    return-void
.end method
