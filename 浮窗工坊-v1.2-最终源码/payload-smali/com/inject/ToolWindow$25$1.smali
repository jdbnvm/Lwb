.class Lcom/inject/ToolWindow$25$1;
.super Ljava/lang/Object;
.source "ToolWindow.java"

# interfaces
.implements Lcom/inject/MemTool$Progress;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/inject/ToolWindow$25;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/inject/ToolWindow$25;


# direct methods
.method constructor <init>(Lcom/inject/ToolWindow$25;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 948
    iput-object p1, p0, Lcom/inject/ToolWindow$25$1;->this$1:Lcom/inject/ToolWindow$25;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgress(Ljava/lang/String;)V
    .locals 2

    .line 951
    iget-object v0, p0, Lcom/inject/ToolWindow$25$1;->this$1:Lcom/inject/ToolWindow$25;

    iget-object v0, v0, Lcom/inject/ToolWindow$25;->this$0:Lcom/inject/ToolWindow;

    const/4 v1, 0x1

    invoke-static {v0, p1, v1}, Lcom/inject/ToolWindow;->access$2900(Lcom/inject/ToolWindow;Ljava/lang/String;Z)V

    .line 952
    return-void
.end method
