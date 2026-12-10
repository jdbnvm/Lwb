.class Lcom/inject/ToolWindow$26$2;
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

.field final synthetic val$m:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/inject/ToolWindow$26;Ljava/lang/String;)V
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

    .line 1033
    iput-object p1, p0, Lcom/inject/ToolWindow$26$2;->this$1:Lcom/inject/ToolWindow$26;

    iput-object p2, p0, Lcom/inject/ToolWindow$26$2;->val$m:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1036
    iget-object v0, p0, Lcom/inject/ToolWindow$26$2;->this$1:Lcom/inject/ToolWindow$26;

    iget-object v0, v0, Lcom/inject/ToolWindow$26;->this$0:Lcom/inject/ToolWindow;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/inject/ToolWindow;->access$3002(Lcom/inject/ToolWindow;Z)Z

    .line 1037
    iget-object v0, p0, Lcom/inject/ToolWindow$26$2;->this$1:Lcom/inject/ToolWindow$26;

    iget-object v0, v0, Lcom/inject/ToolWindow$26;->this$0:Lcom/inject/ToolWindow;

    iget-object v2, p0, Lcom/inject/ToolWindow$26$2;->val$m:Ljava/lang/String;

    invoke-static {v0, v2, v1}, Lcom/inject/ToolWindow;->access$2900(Lcom/inject/ToolWindow;Ljava/lang/String;Z)V

    .line 1038
    return-void
.end method
