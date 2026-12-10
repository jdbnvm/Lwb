.class Lcom/inject/ToolWindow$25$2;
.super Ljava/lang/Object;
.source "ToolWindow.java"

# interfaces
.implements Ljava/lang/Runnable;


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

.field final synthetic val$finalStats:[I

.field final synthetic val$finalVals:[D

.field final synthetic val$result:[J


# direct methods
.method constructor <init>(Lcom/inject/ToolWindow$25;[J[D[I)V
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

    .line 971
    iput-object p1, p0, Lcom/inject/ToolWindow$25$2;->this$1:Lcom/inject/ToolWindow$25;

    iput-object p2, p0, Lcom/inject/ToolWindow$25$2;->val$result:[J

    iput-object p3, p0, Lcom/inject/ToolWindow$25$2;->val$finalVals:[D

    iput-object p4, p0, Lcom/inject/ToolWindow$25$2;->val$finalStats:[I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 974
    iget-object v0, p0, Lcom/inject/ToolWindow$25$2;->this$1:Lcom/inject/ToolWindow$25;

    iget-object v0, v0, Lcom/inject/ToolWindow$25;->this$0:Lcom/inject/ToolWindow;

    iget-object v1, p0, Lcom/inject/ToolWindow$25$2;->val$result:[J

    invoke-static {v0, v1}, Lcom/inject/ToolWindow;->access$1402(Lcom/inject/ToolWindow;[J)[J

    .line 975
    iget-object v0, p0, Lcom/inject/ToolWindow$25$2;->val$result:[J

    sput-object v0, Lcom/inject/ToolState;->results:[J

    .line 976
    iget-object v0, p0, Lcom/inject/ToolWindow$25$2;->val$finalVals:[D

    sput-object v0, Lcom/inject/ToolState;->vals:[D

    .line 977
    iget-object v0, p0, Lcom/inject/ToolWindow$25$2;->this$1:Lcom/inject/ToolWindow$25;

    iget-object v0, v0, Lcom/inject/ToolWindow$25;->this$0:Lcom/inject/ToolWindow;

    invoke-static {v0}, Lcom/inject/ToolWindow;->access$500(Lcom/inject/ToolWindow;)Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 978
    iget-object v0, p0, Lcom/inject/ToolWindow$25$2;->this$1:Lcom/inject/ToolWindow$25;

    iget-object v0, v0, Lcom/inject/ToolWindow$25;->this$0:Lcom/inject/ToolWindow;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/inject/ToolWindow;->access$3002(Lcom/inject/ToolWindow;Z)Z

    .line 979
    iget-object v0, p0, Lcom/inject/ToolWindow$25$2;->this$1:Lcom/inject/ToolWindow$25;

    iget-object v0, v0, Lcom/inject/ToolWindow$25;->this$0:Lcom/inject/ToolWindow;

    invoke-static {v0}, Lcom/inject/ToolWindow;->access$600(Lcom/inject/ToolWindow;)V

    .line 980
    iget-object v0, p0, Lcom/inject/ToolWindow$25$2;->this$1:Lcom/inject/ToolWindow$25;

    iget-boolean v0, v0, Lcom/inject/ToolWindow$25;->val$useRefine:Z

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    .line 981
    iget-object v0, p0, Lcom/inject/ToolWindow$25$2;->this$1:Lcom/inject/ToolWindow$25;

    iget-object v0, v0, Lcom/inject/ToolWindow$25;->this$0:Lcom/inject/ToolWindow;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u7b5b\u9009\uff08"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/inject/ToolWindow$25$2;->this$1:Lcom/inject/ToolWindow$25;

    iget v4, v4, Lcom/inject/ToolWindow$25;->val$fOp:I

    invoke-static {v4}, Lcom/inject/MemTool;->opName(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\uff09\uff1a\u547d\u4e2d "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/inject/ToolWindow$25$2;->val$result:[J

    array-length v4, v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\uff08\u539f "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/inject/ToolWindow$25$2;->this$1:Lcom/inject/ToolWindow$25;

    iget v4, v4, Lcom/inject/ToolWindow$25;->val$prevCount:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\uff5c\u53ef\u8bfb "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/inject/ToolWindow$25$2;->val$finalStats:[I

    aget v4, v4, v1

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\uff5c\u672a\u53d8 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/inject/ToolWindow$25$2;->val$finalStats:[I

    aget v4, v4, v2

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\uff09"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/inject/ToolWindow$25$2;->val$result:[J

    array-length v4, v4

    if-lez v4, :cond_0

    const/4 v1, 0x1

    :cond_0
    invoke-static {v0, v3, v1}, Lcom/inject/ToolWindow;->access$2900(Lcom/inject/ToolWindow;Ljava/lang/String;Z)V

    goto :goto_0

    .line 985
    :cond_1
    iget-object v0, p0, Lcom/inject/ToolWindow$25$2;->this$1:Lcom/inject/ToolWindow$25;

    iget-object v0, v0, Lcom/inject/ToolWindow$25;->this$0:Lcom/inject/ToolWindow;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u547d\u4e2d "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/inject/ToolWindow$25$2;->val$result:[J

    array-length v4, v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " \u4e2a\uff08"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/inject/ToolWindow$25$2;->this$1:Lcom/inject/ToolWindow$25;

    iget v4, v4, Lcom/inject/ToolWindow$25;->val$fOp:I

    invoke-static {v4}, Lcom/inject/MemTool;->opName(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\uff09\uff5c\u626b\u63cf "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/inject/ToolWindow$25$2;->val$finalStats:[I

    aget v4, v4, v2

    shr-int/lit8 v4, v4, 0x14

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " MB / "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/inject/ToolWindow$25$2;->val$finalStats:[I

    aget v4, v4, v1

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " \u533a\u95f4"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/inject/ToolWindow$25$2;->val$result:[J

    array-length v4, v4

    if-lez v4, :cond_2

    const/4 v1, 0x1

    :cond_2
    invoke-static {v0, v3, v1}, Lcom/inject/ToolWindow;->access$2900(Lcom/inject/ToolWindow;Ljava/lang/String;Z)V

    .line 989
    :goto_0
    return-void
.end method
