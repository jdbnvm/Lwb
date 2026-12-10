.class Lcom/inject/ToolWindow$6;
.super Ljava/lang/Object;
.source "ToolWindow.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/inject/ToolWindow;->chipRow()Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/inject/ToolWindow;

.field final synthetic val$t:I


# direct methods
.method constructor <init>(Lcom/inject/ToolWindow;I)V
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

    .line 308
    iput-object p1, p0, Lcom/inject/ToolWindow$6;->this$0:Lcom/inject/ToolWindow;

    iput p2, p0, Lcom/inject/ToolWindow$6;->val$t:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 311
    iget-object p1, p0, Lcom/inject/ToolWindow$6;->this$0:Lcom/inject/ToolWindow;

    iget v0, p0, Lcom/inject/ToolWindow$6;->val$t:I

    invoke-static {p1, v0}, Lcom/inject/ToolWindow;->access$802(Lcom/inject/ToolWindow;I)I

    .line 312
    iget p1, p0, Lcom/inject/ToolWindow$6;->val$t:I

    sput p1, Lcom/inject/ToolState;->type:I

    .line 313
    iget-object p1, p0, Lcom/inject/ToolWindow$6;->this$0:Lcom/inject/ToolWindow;

    invoke-static {p1}, Lcom/inject/ToolWindow;->access$500(Lcom/inject/ToolWindow;)Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->clear()V

    .line 314
    iget-object p1, p0, Lcom/inject/ToolWindow$6;->this$0:Lcom/inject/ToolWindow;

    invoke-static {p1}, Lcom/inject/ToolWindow;->access$900(Lcom/inject/ToolWindow;)V

    .line 315
    return-void
.end method
