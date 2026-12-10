.class Lcom/inject/ToolWindow$25;
.super Ljava/lang/Object;
.source "ToolWindow.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/inject/ToolWindow;->startSearch(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/inject/ToolWindow;

.field final synthetic val$fOp:I

.field final synthetic val$fType:I

.field final synthetic val$hi:D

.field final synthetic val$lo:D

.field final synthetic val$prev:[J

.field final synthetic val$prevCount:I

.field final synthetic val$prevVals:[D

.field final synthetic val$useRefine:Z


# direct methods
.method constructor <init>(Lcom/inject/ToolWindow;Z[JIDDI[DI)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null,
            null,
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

    .line 944
    iput-object p1, p0, Lcom/inject/ToolWindow$25;->this$0:Lcom/inject/ToolWindow;

    iput-boolean p2, p0, Lcom/inject/ToolWindow$25;->val$useRefine:Z

    iput-object p3, p0, Lcom/inject/ToolWindow$25;->val$prev:[J

    iput p4, p0, Lcom/inject/ToolWindow$25;->val$fType:I

    iput-wide p5, p0, Lcom/inject/ToolWindow$25;->val$lo:D

    iput-wide p7, p0, Lcom/inject/ToolWindow$25;->val$hi:D

    iput p9, p0, Lcom/inject/ToolWindow$25;->val$fOp:I

    iput-object p10, p0, Lcom/inject/ToolWindow$25;->val$prevVals:[D

    iput p11, p0, Lcom/inject/ToolWindow$25;->val$prevCount:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 19

    .line 948
    move-object/from16 v1, p0

    :try_start_0
    new-instance v8, Lcom/inject/ToolWindow$25$1;

    invoke-direct {v8, v1}, Lcom/inject/ToolWindow$25$1;-><init>(Lcom/inject/ToolWindow$25;)V

    .line 954
    const/4 v0, 0x2

    new-array v11, v0, [I

    .line 958
    iget-boolean v0, v1, Lcom/inject/ToolWindow$25;->val$useRefine:Z

    if-eqz v0, :cond_0

    .line 959
    iget-object v0, v1, Lcom/inject/ToolWindow$25;->val$prev:[J

    array-length v0, v0

    const/4 v2, 0x1

    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result v0

    new-array v0, v0, [D

    .line 960
    iget v9, v1, Lcom/inject/ToolWindow$25;->val$fType:I

    move-object/from16 v17, v11

    iget-wide v10, v1, Lcom/inject/ToolWindow$25;->val$lo:D

    iget-wide v12, v1, Lcom/inject/ToolWindow$25;->val$hi:D

    iget v14, v1, Lcom/inject/ToolWindow$25;->val$fOp:I

    iget-object v15, v1, Lcom/inject/ToolWindow$25;->val$prev:[J

    iget-object v2, v1, Lcom/inject/ToolWindow$25;->val$prevVals:[D

    move-object/from16 v18, v0

    move-object/from16 v16, v2

    invoke-static/range {v9 .. v18}, Lcom/inject/MemTool;->refine(IDDI[J[D[I[D)[J

    move-result-object v0

    .line 961
    move-object/from16 v11, v17

    move-object/from16 v12, v18

    goto :goto_0

    .line 963
    :cond_0
    move-object/from16 v17, v11

    const v0, 0x493e0

    new-array v12, v0, [D

    .line 964
    iget v2, v1, Lcom/inject/ToolWindow$25;->val$fType:I

    iget-wide v3, v1, Lcom/inject/ToolWindow$25;->val$lo:D

    iget-wide v5, v1, Lcom/inject/ToolWindow$25;->val$hi:D

    iget v7, v1, Lcom/inject/ToolWindow$25;->val$fOp:I

    const/4 v9, 0x0

    const v10, 0x493e0

    move-object/from16 v11, v17

    invoke-static/range {v2 .. v12}, Lcom/inject/MemTool;->search(IDDILcom/inject/MemTool$Progress;Lcom/inject/MemTool$Cancel;I[I[D)[J

    move-result-object v0

    .line 965
    iget-wide v2, v1, Lcom/inject/ToolWindow$25;->val$lo:D

    sput-wide v2, Lcom/inject/ToolState;->lastValue:D

    .line 966
    nop

    .line 968
    :goto_0
    array-length v2, v0

    new-array v2, v2, [D

    .line 969
    array-length v3, v0

    array-length v4, v12

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    const/4 v4, 0x0

    invoke-static {v12, v4, v2, v4, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 970
    nop

    .line 971
    iget-object v3, v1, Lcom/inject/ToolWindow$25;->this$0:Lcom/inject/ToolWindow;

    invoke-static {v3}, Lcom/inject/ToolWindow;->access$2500(Lcom/inject/ToolWindow;)Landroid/os/Handler;

    move-result-object v3

    new-instance v4, Lcom/inject/ToolWindow$25$2;

    invoke-direct {v4, v1, v0, v2, v11}, Lcom/inject/ToolWindow$25$2;-><init>(Lcom/inject/ToolWindow$25;[J[D[I)V

    invoke-virtual {v3, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1000
    goto :goto_1

    .line 991
    :catchall_0
    move-exception v0

    .line 992
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u641c\u7d22\u5931\u8d25: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 993
    iget-object v2, v1, Lcom/inject/ToolWindow$25;->this$0:Lcom/inject/ToolWindow;

    invoke-static {v2}, Lcom/inject/ToolWindow;->access$2500(Lcom/inject/ToolWindow;)Landroid/os/Handler;

    move-result-object v2

    new-instance v3, Lcom/inject/ToolWindow$25$3;

    invoke-direct {v3, v1, v0}, Lcom/inject/ToolWindow$25$3;-><init>(Lcom/inject/ToolWindow$25;Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1001
    :goto_1
    return-void
.end method
