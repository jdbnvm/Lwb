.class Lcom/inject/ToolWindow$23;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/inject/ToolWindow;->startMemLoop()V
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

    iput-object p1, p0, Lcom/inject/ToolWindow$23;->this$0:Lcom/inject/ToolWindow;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    iget-object v0, p0, Lcom/inject/ToolWindow$23;->this$0:Lcom/inject/ToolWindow;

    invoke-static {v0}, Lcom/inject/ToolWindow;->access$2200(Lcom/inject/ToolWindow;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/inject/ToolWindow$23;->this$0:Lcom/inject/ToolWindow;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/inject/ToolWindow;->access$2302(Lcom/inject/ToolWindow;Ljava/lang/Runnable;)Ljava/lang/Runnable;

    return-void

    :cond_0
    iget-object v0, p0, Lcom/inject/ToolWindow$23;->this$0:Lcom/inject/ToolWindow;

    invoke-static {v0}, Lcom/inject/ToolWindow;->access$2400(Lcom/inject/ToolWindow;)V

    iget-object v0, p0, Lcom/inject/ToolWindow$23;->this$0:Lcom/inject/ToolWindow;

    invoke-static {v0}, Lcom/inject/ToolWindow;->access$2500(Lcom/inject/ToolWindow;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x7d0

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
