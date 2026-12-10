.class Lcom/inject/ImageWindow$10;
.super Ljava/lang/Object;
.source "ImageWindow.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/inject/ImageWindow;->savePreview()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/inject/ImageWindow;

.field final synthetic val$s:Lcom/inject/ImageScanner$Shot;


# direct methods
.method constructor <init>(Lcom/inject/ImageWindow;Lcom/inject/ImageScanner$Shot;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 363
    iput-object p1, p0, Lcom/inject/ImageWindow$10;->this$0:Lcom/inject/ImageWindow;

    iput-object p2, p0, Lcom/inject/ImageWindow$10;->val$s:Lcom/inject/ImageScanner$Shot;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 366
    iget-object v0, p0, Lcom/inject/ImageWindow$10;->this$0:Lcom/inject/ImageWindow;

    iget-object v1, p0, Lcom/inject/ImageWindow$10;->val$s:Lcom/inject/ImageScanner$Shot;

    invoke-static {v0, v1}, Lcom/inject/ImageWindow;->access$1400(Lcom/inject/ImageWindow;Lcom/inject/ImageScanner$Shot;)[B

    move-result-object v0

    .line 367
    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/inject/ImageWindow$10;->this$0:Lcom/inject/ImageWindow;

    invoke-static {v1}, Lcom/inject/ImageWindow;->access$1500(Lcom/inject/ImageWindow;)Landroid/content/Context;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "bo_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 368
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/inject/ImageWindow$10;->val$s:Lcom/inject/ImageScanner$Shot;

    iget-object v3, v3, Lcom/inject/ImageScanner$Shot;->ext:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/inject/ImageWindow$10;->val$s:Lcom/inject/ImageScanner$Shot;

    iget-object v3, v3, Lcom/inject/ImageScanner$Shot;->mime:Ljava/lang/String;

    .line 367
    invoke-static {v1, v0, v2, v3}, Lcom/inject/ImageSaver;->save(Landroid/content/Context;[BLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 369
    :goto_0
    iget-object v1, p0, Lcom/inject/ImageWindow$10;->this$0:Lcom/inject/ImageWindow;

    invoke-static {v1}, Lcom/inject/ImageWindow;->access$1600(Lcom/inject/ImageWindow;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/inject/ImageWindow$10$1;

    invoke-direct {v2, p0, v0}, Lcom/inject/ImageWindow$10$1;-><init>(Lcom/inject/ImageWindow$10;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 376
    return-void
.end method
