.class Lcom/inject/ImageWindow$12$1;
.super Ljava/lang/Object;
.source "ImageWindow.java"

# interfaces
.implements Lcom/inject/ImageScanner$Progress;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/inject/ImageWindow$12;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/inject/ImageWindow$12;


# direct methods
.method constructor <init>(Lcom/inject/ImageWindow$12;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 441
    iput-object p1, p0, Lcom/inject/ImageWindow$12$1;->this$1:Lcom/inject/ImageWindow$12;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgress(Ljava/lang/String;)V
    .locals 2

    .line 444
    nop

    .line 445
    iget-object v0, p0, Lcom/inject/ImageWindow$12$1;->this$1:Lcom/inject/ImageWindow$12;

    iget-object v0, v0, Lcom/inject/ImageWindow$12;->this$0:Lcom/inject/ImageWindow;

    invoke-static {v0}, Lcom/inject/ImageWindow;->access$1600(Lcom/inject/ImageWindow;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/inject/ImageWindow$12$1$1;

    invoke-direct {v1, p0, p1}, Lcom/inject/ImageWindow$12$1$1;-><init>(Lcom/inject/ImageWindow$12$1;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 451
    return-void
.end method
