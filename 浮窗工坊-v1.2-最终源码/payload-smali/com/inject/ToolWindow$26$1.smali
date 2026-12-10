.class Lcom/inject/ToolWindow$26$1;
.super Ljava/lang/Object;
.source "ToolWindow.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/inject/ToolWindow$26;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/inject/ToolWindow$26;

.field final synthetic val$found:[J

.field final synthetic val$ok:Z

.field final synthetic val$stats:[I


# direct methods
.method constructor <init>(Lcom/inject/ToolWindow$26;Z[J[I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1023
    iput-object p1, p0, Lcom/inject/ToolWindow$26$1;->this$1:Lcom/inject/ToolWindow$26;

    iput-boolean p2, p0, Lcom/inject/ToolWindow$26$1;->val$ok:Z

    iput-object p3, p0, Lcom/inject/ToolWindow$26$1;->val$found:[J

    iput-object p4, p0, Lcom/inject/ToolWindow$26$1;->val$stats:[I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 1026
    iget-object v0, p0, Lcom/inject/ToolWindow$26$1;->this$1:Lcom/inject/ToolWindow$26;

    iget-object v0, v0, Lcom/inject/ToolWindow$26;->this$0:Lcom/inject/ToolWindow;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/inject/ToolWindow;->access$3002(Lcom/inject/ToolWindow;Z)Z

    .line 1027
    iget-object v0, p0, Lcom/inject/ToolWindow$26$1;->this$1:Lcom/inject/ToolWindow$26;

    iget-object v0, v0, Lcom/inject/ToolWindow$26;->this$0:Lcom/inject/ToolWindow;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-boolean v3, p0, Lcom/inject/ToolWindow$26$1;->val$ok:Z

    if-eqz v3, :cond_0

    const-string v3, "\u81ea\u68c0\u901a\u8fc7\uff1a\u627e\u5230 "

    goto :goto_0

    :cond_0
    const-string v3, "\u81ea\u68c0\u5931\u8d25\uff1a"

    :goto_0
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/inject/ToolWindow$26$1;->val$found:[J

    array-length v3, v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u4e2a\uff08\u626b\u63cf "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/inject/ToolWindow$26$1;->val$stats:[I

    const/4 v4, 0x1

    aget v3, v3, v4

    shr-int/lit8 v3, v3, 0x14

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " MB / "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/inject/ToolWindow$26$1;->val$stats:[I

    aget v1, v3, v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u533a\u95f4\uff09"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget-boolean v2, p0, Lcom/inject/ToolWindow$26$1;->val$ok:Z

    invoke-static {v0, v1, v2}, Lcom/inject/ToolWindow;->access$2900(Lcom/inject/ToolWindow;Ljava/lang/String;Z)V

    .line 1029
    return-void
.end method
