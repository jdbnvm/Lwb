.class Lcom/inject/ToolWindow$13;
.super Ljava/lang/Object;
.source "ToolWindow.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/inject/ToolWindow;->actionRow1()Landroid/view/View;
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

    .line 460
    iput-object p1, p0, Lcom/inject/ToolWindow$13;->this$0:Lcom/inject/ToolWindow;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 463
    iget-object p1, p0, Lcom/inject/ToolWindow$13;->this$0:Lcom/inject/ToolWindow;

    const/4 v0, 0x0

    new-array v0, v0, [J

    invoke-static {p1, v0}, Lcom/inject/ToolWindow;->access$1402(Lcom/inject/ToolWindow;[J)[J

    .line 464
    iget-object p1, p0, Lcom/inject/ToolWindow$13;->this$0:Lcom/inject/ToolWindow;

    invoke-static {p1}, Lcom/inject/ToolWindow;->access$1400(Lcom/inject/ToolWindow;)[J

    move-result-object p1

    sput-object p1, Lcom/inject/ToolState;->results:[J

    .line 465
    iget-object p1, p0, Lcom/inject/ToolWindow$13;->this$0:Lcom/inject/ToolWindow;

    invoke-static {p1}, Lcom/inject/ToolWindow;->access$500(Lcom/inject/ToolWindow;)Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->clear()V

    .line 466
    iget-object p1, p0, Lcom/inject/ToolWindow$13;->this$0:Lcom/inject/ToolWindow;

    invoke-static {p1}, Lcom/inject/ToolWindow;->access$900(Lcom/inject/ToolWindow;)V

    .line 467
    return-void
.end method
