.class Lcom/inject/ToolWindow$10;
.super Ljava/lang/Object;
.source "ToolWindow.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/inject/ToolWindow;->makeKeypad()Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/inject/ToolWindow;

.field final synthetic val$key:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/inject/ToolWindow;Ljava/lang/String;)V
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

    .line 398
    iput-object p1, p0, Lcom/inject/ToolWindow$10;->this$0:Lcom/inject/ToolWindow;

    iput-object p2, p0, Lcom/inject/ToolWindow$10;->val$key:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 401
    iget-object p1, p0, Lcom/inject/ToolWindow$10;->this$0:Lcom/inject/ToolWindow;

    iget-object v0, p0, Lcom/inject/ToolWindow$10;->val$key:Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/inject/ToolWindow;->access$1200(Lcom/inject/ToolWindow;Ljava/lang/String;)V

    .line 402
    return-void
.end method
