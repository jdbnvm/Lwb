.class Lcom/inject/ToolWindow$1;
.super Ljava/lang/Object;
.source "ToolWindow.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/inject/ToolWindow;->build()V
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

    .line 200
    iput-object p1, p0, Lcom/inject/ToolWindow$1;->this$0:Lcom/inject/ToolWindow;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 203
    if-ltz p3, :cond_0

    iget-object p1, p0, Lcom/inject/ToolWindow$1;->this$0:Lcom/inject/ToolWindow;

    invoke-static {p1}, Lcom/inject/ToolWindow;->access$100(Lcom/inject/ToolWindow;)Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-ge p3, p1, :cond_0

    .line 204
    iget-object p1, p0, Lcom/inject/ToolWindow$1;->this$0:Lcom/inject/ToolWindow;

    iget-object p2, p0, Lcom/inject/ToolWindow$1;->this$0:Lcom/inject/ToolWindow;

    invoke-static {p2, p3}, Lcom/inject/ToolWindow;->access$200(Lcom/inject/ToolWindow;I)J

    move-result-wide p2

    invoke-static {p1, p2, p3}, Lcom/inject/ToolWindow;->access$300(Lcom/inject/ToolWindow;J)V

    .line 206
    :cond_0
    return-void
.end method
