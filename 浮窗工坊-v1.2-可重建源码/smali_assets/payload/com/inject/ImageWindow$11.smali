.class Lcom/inject/ImageWindow$11;
.super Ljava/lang/Object;
.source "ImageWindow.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/inject/ImageWindow;->saveAll()V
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

    .line 386
    iput-object p1, p0, Lcom/inject/ImageWindow$11;->this$0:Lcom/inject/ImageWindow;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    .line 389
    nop

    .line 390
    iget-object v0, p0, Lcom/inject/ImageWindow$11;->this$0:Lcom/inject/ImageWindow;

    invoke-static {v0}, Lcom/inject/ImageWindow;->access$700(Lcom/inject/ImageWindow;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/16 v1, 0x3c

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 391
    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    .line 392
    iget-object v3, p0, Lcom/inject/ImageWindow$11;->this$0:Lcom/inject/ImageWindow;

    invoke-static {v3}, Lcom/inject/ImageWindow;->access$700(Lcom/inject/ImageWindow;)Ljava/util/ArrayList;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/inject/ImageScanner$Shot;

    .line 393
    iget-object v4, p0, Lcom/inject/ImageWindow$11;->this$0:Lcom/inject/ImageWindow;

    invoke-static {v4, v3}, Lcom/inject/ImageWindow;->access$1400(Lcom/inject/ImageWindow;Lcom/inject/ImageScanner$Shot;)[B

    move-result-object v4

    .line 394
    if-nez v4, :cond_0

    goto :goto_1

    .line 395
    :cond_0
    iget-object v5, p0, Lcom/inject/ImageWindow$11;->this$0:Lcom/inject/ImageWindow;

    invoke-static {v5}, Lcom/inject/ImageWindow;->access$1500(Lcom/inject/ImageWindow;)Landroid/content/Context;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "bo_"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    invoke-virtual {v6, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "_"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v7, v3, Lcom/inject/ImageScanner$Shot;->ext:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    iget-object v3, v3, Lcom/inject/ImageScanner$Shot;->mime:Ljava/lang/String;

    invoke-static {v5, v4, v6, v3}, Lcom/inject/ImageSaver;->save(Landroid/content/Context;[BLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_1

    .line 396
    add-int/lit8 v2, v2, 0x1

    .line 391
    :cond_1
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 399
    :cond_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u5df2\u4fdd\u5b58 "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u5f20\u5230 \u76f8\u518c/BOInject"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 400
    iget-object v1, p0, Lcom/inject/ImageWindow$11;->this$0:Lcom/inject/ImageWindow;

    invoke-static {v1}, Lcom/inject/ImageWindow;->access$1600(Lcom/inject/ImageWindow;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/inject/ImageWindow$11$1;

    invoke-direct {v2, p0, v0}, Lcom/inject/ImageWindow$11$1;-><init>(Lcom/inject/ImageWindow$11;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 406
    return-void
.end method
