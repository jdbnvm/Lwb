.class Lcom/inject/ToolWindow$24;
.super Ljava/lang/Object;
.source "ToolWindow.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/inject/ToolWindow;->startFreezeLoop()V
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

    .line 871
    iput-object p1, p0, Lcom/inject/ToolWindow$24;->this$0:Lcom/inject/ToolWindow;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    .line 874
    iget-object v0, p0, Lcom/inject/ToolWindow$24;->this$0:Lcom/inject/ToolWindow;

    invoke-static {v0}, Lcom/inject/ToolWindow;->access$2600(Lcom/inject/ToolWindow;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 876
    :try_start_0
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/inject/ToolWindow$Froze;

    iget v2, v2, Lcom/inject/ToolWindow$Froze;->type:I

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Long;

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/inject/ToolWindow$Froze;

    iget-wide v5, v1, Lcom/inject/ToolWindow$Froze;->val:D

    invoke-static {v2, v3, v4, v5, v6}, Lcom/inject/MemTool;->writeValue(IJD)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 877
    iget-object v1, p0, Lcom/inject/ToolWindow$24;->this$0:Lcom/inject/ToolWindow;

    invoke-static {v1}, Lcom/inject/ToolWindow;->access$2708(Lcom/inject/ToolWindow;)I

    goto :goto_1

    .line 879
    :cond_0
    iget-object v1, p0, Lcom/inject/ToolWindow$24;->this$0:Lcom/inject/ToolWindow;

    invoke-static {v1}, Lcom/inject/ToolWindow;->access$2808(Lcom/inject/ToolWindow;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 883
    :goto_1
    goto :goto_2

    .line 881
    :catchall_0
    move-exception v1

    .line 882
    iget-object v1, p0, Lcom/inject/ToolWindow$24;->this$0:Lcom/inject/ToolWindow;

    invoke-static {v1}, Lcom/inject/ToolWindow;->access$2808(Lcom/inject/ToolWindow;)I

    .line 884
    :goto_2
    goto :goto_0

    .line 885
    :cond_1
    iget-object v0, p0, Lcom/inject/ToolWindow$24;->this$0:Lcom/inject/ToolWindow;

    invoke-static {v0}, Lcom/inject/ToolWindow;->access$400(Lcom/inject/ToolWindow;)I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_2

    iget-object v0, p0, Lcom/inject/ToolWindow$24;->this$0:Lcom/inject/ToolWindow;

    invoke-static {v0}, Lcom/inject/ToolWindow;->access$2700(Lcom/inject/ToolWindow;)I

    move-result v0

    iget-object v1, p0, Lcom/inject/ToolWindow$24;->this$0:Lcom/inject/ToolWindow;

    invoke-static {v1}, Lcom/inject/ToolWindow;->access$2800(Lcom/inject/ToolWindow;)I

    move-result v1

    add-int/2addr v0, v1

    rem-int/lit8 v0, v0, 0x14

    iget-object v1, p0, Lcom/inject/ToolWindow$24;->this$0:Lcom/inject/ToolWindow;

    invoke-static {v1}, Lcom/inject/ToolWindow;->access$2600(Lcom/inject/ToolWindow;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v1

    const/4 v2, 0x1

    add-int/2addr v1, v2

    if-ge v0, v1, :cond_2

    .line 886
    iget-object v0, p0, Lcom/inject/ToolWindow$24;->this$0:Lcom/inject/ToolWindow;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u51bb\u7ed3 "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p0, Lcom/inject/ToolWindow$24;->this$0:Lcom/inject/ToolWindow;

    invoke-static {v3}, Lcom/inject/ToolWindow;->access$2600(Lcom/inject/ToolWindow;)Ljava/util/Map;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Map;->size()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " \u9879\uff5c\u56de\u5199\u6210\u529f "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p0, Lcom/inject/ToolWindow$24;->this$0:Lcom/inject/ToolWindow;

    invoke-static {v3}, Lcom/inject/ToolWindow;->access$2700(Lcom/inject/ToolWindow;)I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " \u6b21\uff5c\u5931\u8d25 "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p0, Lcom/inject/ToolWindow$24;->this$0:Lcom/inject/ToolWindow;

    .line 887
    invoke-static {v3}, Lcom/inject/ToolWindow;->access$2800(Lcom/inject/ToolWindow;)I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " \u6b21"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 886
    invoke-static {v0, v1, v2}, Lcom/inject/ToolWindow;->access$2900(Lcom/inject/ToolWindow;Ljava/lang/String;Z)V

    .line 889
    :cond_2
    iget-object v0, p0, Lcom/inject/ToolWindow$24;->this$0:Lcom/inject/ToolWindow;

    invoke-static {v0}, Lcom/inject/ToolWindow;->access$2500(Lcom/inject/ToolWindow;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x50

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 890
    return-void
.end method
