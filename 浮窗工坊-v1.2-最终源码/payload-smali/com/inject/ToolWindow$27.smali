.class Lcom/inject/ToolWindow$27;
.super Ljava/lang/Object;
.source "ToolWindow.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/inject/ToolWindow;->setStatus(Ljava/lang/String;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/inject/ToolWindow;

.field final synthetic val$msg:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/inject/ToolWindow;Ljava/lang/String;)V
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

    .line 1048
    iput-object p1, p0, Lcom/inject/ToolWindow$27;->this$0:Lcom/inject/ToolWindow;

    iput-object p2, p0, Lcom/inject/ToolWindow$27;->val$msg:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 1051
    iget-object v0, p0, Lcom/inject/ToolWindow$27;->this$0:Lcom/inject/ToolWindow;

    invoke-static {v0}, Lcom/inject/ToolWindow;->access$3200(Lcom/inject/ToolWindow;)Landroid/widget/TextView;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 1052
    :cond_0
    iget-object v0, p0, Lcom/inject/ToolWindow$27;->this$0:Lcom/inject/ToolWindow;

    invoke-static {v0}, Lcom/inject/ToolWindow;->access$3200(Lcom/inject/ToolWindow;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/inject/ToolWindow$27;->val$msg:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1053
    iget-object v0, p0, Lcom/inject/ToolWindow$27;->val$msg:Ljava/lang/String;

    const-string v1, "\u5931\u8d25"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/inject/ToolWindow$27;->val$msg:Ljava/lang/String;

    const-string v3, "\u5f02\u5e38"

    invoke-virtual {v0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/inject/ToolWindow$27;->val$msg:Ljava/lang/String;

    const-string v3, "\u4e0d\u5bf9"

    invoke-virtual {v0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    const/4 v0, 0x0

    goto :goto_0

    :cond_1
    const/4 v0, 0x1

    .line 1054
    :goto_0
    iget-object v3, p0, Lcom/inject/ToolWindow$27;->val$msg:Ljava/lang/String;

    const-string v4, "\u547d\u4e2d"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_2

    iget-object v3, p0, Lcom/inject/ToolWindow$27;->val$msg:Ljava/lang/String;

    const-string v4, "\u901a\u8fc7"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_2

    iget-object v3, p0, Lcom/inject/ToolWindow$27;->val$msg:Ljava/lang/String;

    const-string v4, "\u5199\u5165"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_2

    iget-object v3, p0, Lcom/inject/ToolWindow$27;->val$msg:Ljava/lang/String;

    const-string v4, "\u51bb\u7ed3"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_2

    goto :goto_1

    :cond_2
    const/4 v1, 0x1

    .line 1055
    :goto_1
    iget-object v2, p0, Lcom/inject/ToolWindow$27;->this$0:Lcom/inject/ToolWindow;

    invoke-static {v2}, Lcom/inject/ToolWindow;->access$3200(Lcom/inject/ToolWindow;)Landroid/widget/TextView;

    move-result-object v2

    if-eqz v0, :cond_3

    const v0, -0x9495

    goto :goto_2

    :cond_3
    if-eqz v1, :cond_4

    const v0, -0xb52180

    goto :goto_2

    :cond_4
    invoke-static {}, Lcom/inject/Ui;->dim()I

    move-result v0

    :goto_2
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1056
    return-void
.end method
