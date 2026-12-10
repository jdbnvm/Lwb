.class Lcom/inject/ImageWindow$10$1;
.super Ljava/lang/Object;
.source "ImageWindow.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/inject/ImageWindow$10;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/inject/ImageWindow$10;

.field final synthetic val$where:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/inject/ImageWindow$10;Ljava/lang/String;)V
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

    .line 369
    iput-object p1, p0, Lcom/inject/ImageWindow$10$1;->this$1:Lcom/inject/ImageWindow$10;

    iput-object p2, p0, Lcom/inject/ImageWindow$10$1;->val$where:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 372
    iget-object v0, p0, Lcom/inject/ImageWindow$10$1;->this$1:Lcom/inject/ImageWindow$10;

    iget-object v0, v0, Lcom/inject/ImageWindow$10;->this$0:Lcom/inject/ImageWindow;

    invoke-static {v0}, Lcom/inject/ImageWindow;->access$1300(Lcom/inject/ImageWindow;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/inject/ImageWindow$10$1;->val$where:Ljava/lang/String;

    if-eqz v1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u5df2\u4fdd\u5b58\u5230 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/inject/ImageWindow$10$1;->val$where:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    .line 373
    :cond_0
    const-string v1, "\u4fdd\u5b58\u5931\u8d25\uff08\u5730\u5740\u53ef\u80fd\u5df2\u5931\u6548\uff0c\u8bd5\u8bd5\u5237\u65b0\u540e\u91cd\u626b\uff09"

    .line 372
    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 374
    return-void
.end method
