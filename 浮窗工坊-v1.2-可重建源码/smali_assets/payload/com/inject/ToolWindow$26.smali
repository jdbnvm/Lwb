.class Lcom/inject/ToolWindow$26;
.super Ljava/lang/Object;
.source "ToolWindow.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/inject/ToolWindow;->runSelfTest()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/inject/ToolWindow;


# direct methods
.method constructor <init>(Lcom/inject/ToolWindow;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 1013
    iput-object p1, p0, Lcom/inject/ToolWindow$26;->this$0:Lcom/inject/ToolWindow;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 14

    .line 1017
    const/4 v0, 0x1

    :try_start_0
    new-array v1, v0, [J

    const/4 v2, 0x0

    const-wide v3, 0x5151dead2718L

    aput-wide v3, v1, v2

    .line 1018
    iget-object v3, p0, Lcom/inject/ToolWindow$26;->this$0:Lcom/inject/ToolWindow;

    invoke-static {v3, v1}, Lcom/inject/ToolWindow;->access$3102(Lcom/inject/ToolWindow;[J)[J

    .line 1019
    const/4 v1, 0x2

    new-array v12, v1, [I

    .line 1020
    const/16 v11, 0xa

    const/4 v13, 0x0

    const/4 v3, 0x2

    const-wide v4, 0x419d6bbd00000000L    # 1.234E8

    const-wide v6, 0x419d6bbd00000000L    # 1.234E8

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-static/range {v3 .. v13}, Lcom/inject/MemTool;->search(IDDILcom/inject/MemTool$Progress;Lcom/inject/MemTool$Cancel;I[I[D)[J

    move-result-object v1

    .line 1022
    array-length v3, v1

    if-gtz v3, :cond_0

    const/4 v0, 0x0

    .line 1023
    :cond_0
    iget-object v2, p0, Lcom/inject/ToolWindow$26;->this$0:Lcom/inject/ToolWindow;

    invoke-static {v2}, Lcom/inject/ToolWindow;->access$2500(Lcom/inject/ToolWindow;)Landroid/os/Handler;

    move-result-object v2

    new-instance v3, Lcom/inject/ToolWindow$26$1;

    invoke-direct {v3, p0, v0, v1, v12}, Lcom/inject/ToolWindow$26$1;-><init>(Lcom/inject/ToolWindow$26;Z[J[I)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1040
    goto :goto_0

    .line 1031
    :catchall_0
    move-exception v0

    .line 1032
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u81ea\u68c0\u5f02\u5e38: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1033
    iget-object v1, p0, Lcom/inject/ToolWindow$26;->this$0:Lcom/inject/ToolWindow;

    invoke-static {v1}, Lcom/inject/ToolWindow;->access$2500(Lcom/inject/ToolWindow;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/inject/ToolWindow$26$2;

    invoke-direct {v2, p0, v0}, Lcom/inject/ToolWindow$26$2;-><init>(Lcom/inject/ToolWindow$26;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1041
    :goto_0
    return-void
.end method
