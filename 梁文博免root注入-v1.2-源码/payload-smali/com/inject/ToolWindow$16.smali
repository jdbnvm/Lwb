.class Lcom/inject/ToolWindow$16;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/inject/ToolWindow;->actionRow2()Landroid/view/View;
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

    iput-object p1, p0, Lcom/inject/ToolWindow$16;->this$0:Lcom/inject/ToolWindow;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    iget-object p1, p0, Lcom/inject/ToolWindow$16;->this$0:Lcom/inject/ToolWindow;

    invoke-static {p1}, Lcom/inject/ToolWindow;->access$500(Lcom/inject/ToolWindow;)Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->clear()V

    const/4 p1, 0x0

    :goto_0
    iget-object v0, p0, Lcom/inject/ToolWindow$16;->this$0:Lcom/inject/ToolWindow;

    invoke-static {v0}, Lcom/inject/ToolWindow;->access$100(Lcom/inject/ToolWindow;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge p1, v0, :cond_1

    iget-object v0, p0, Lcom/inject/ToolWindow$16;->this$0:Lcom/inject/ToolWindow;

    invoke-static {v0, p1}, Lcom/inject/ToolWindow;->access$200(Lcom/inject/ToolWindow;I)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    iget-object v2, p0, Lcom/inject/ToolWindow$16;->this$0:Lcom/inject/ToolWindow;

    invoke-static {v2}, Lcom/inject/ToolWindow;->access$500(Lcom/inject/ToolWindow;)Ljava/util/Set;

    move-result-object v2

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {v2, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_1
    iget-object p1, p0, Lcom/inject/ToolWindow$16;->this$0:Lcom/inject/ToolWindow;

    invoke-static {p1}, Lcom/inject/ToolWindow;->access$1600(Lcom/inject/ToolWindow;)V

    return-void
.end method
