.class Lcom/inject/FileWindow$11$1;
.super Ljava/lang/Object;
.source "FileWindow.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/inject/FileWindow$11;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/inject/FileWindow$11;

.field final synthetic val$where:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/inject/FileWindow$11;Ljava/lang/String;)V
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

    .line 636
    iput-object p1, p0, Lcom/inject/FileWindow$11$1;->this$1:Lcom/inject/FileWindow$11;

    iput-object p2, p0, Lcom/inject/FileWindow$11$1;->val$where:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 639
    iget-object v0, p0, Lcom/inject/FileWindow$11$1;->this$1:Lcom/inject/FileWindow$11;

    iget-object v0, v0, Lcom/inject/FileWindow$11;->this$0:Lcom/inject/FileWindow;

    invoke-static {v0}, Lcom/inject/FileWindow;->access$1800(Lcom/inject/FileWindow;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/inject/FileWindow$11$1;->val$where:Ljava/lang/String;

    if-eqz v1, :cond_0

    .line 640
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u5df2\u5bfc\u51fa\u5230 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/inject/FileWindow$11$1;->val$where:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    .line 641
    :cond_0
    const-string v1, "\u5bfc\u51fa\u5931\u8d25\uff08\u6ca1\u6743\u9650\u8bfb\u53d6\u6216\u6587\u4ef6\u5df2\u4e0d\u5b58\u5728\uff09"

    .line 639
    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 642
    return-void
.end method
