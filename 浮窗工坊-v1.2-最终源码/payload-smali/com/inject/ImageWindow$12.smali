.class Lcom/inject/ImageWindow$12;
.super Ljava/lang/Object;
.source "ImageWindow.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/inject/ImageWindow;->startScan()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/inject/ImageWindow;


# direct methods
.method constructor <init>(Lcom/inject/ImageWindow;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 436
    iput-object p1, p0, Lcom/inject/ImageWindow$12;->this$0:Lcom/inject/ImageWindow;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 439
    nop

    .line 441
    :try_start_0
    new-instance v0, Lcom/inject/ImageWindow$12$1;

    invoke-direct {v0, p0}, Lcom/inject/ImageWindow$12$1;-><init>(Lcom/inject/ImageWindow$12;)V

    invoke-static {v0}, Lcom/inject/ImageScanner;->scan(Lcom/inject/ImageScanner$Progress;)Lcom/inject/ImageScanner$Result;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 455
    goto :goto_0

    .line 453
    :catchall_0
    move-exception v0

    .line 454
    const-string v1, "BOInject"

    const-string v2, "scan failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v0, 0x0

    .line 456
    :goto_0
    nop

    .line 457
    iget-object v1, p0, Lcom/inject/ImageWindow$12;->this$0:Lcom/inject/ImageWindow;

    invoke-static {v1}, Lcom/inject/ImageWindow;->access$1600(Lcom/inject/ImageWindow;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/inject/ImageWindow$12$2;

    invoke-direct {v2, p0, v0}, Lcom/inject/ImageWindow$12$2;-><init>(Lcom/inject/ImageWindow$12;Lcom/inject/ImageScanner$Result;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 479
    return-void
.end method
