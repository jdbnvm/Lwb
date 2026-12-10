.class Lcom/inject/ToolWindow$12;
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

    .line 451
    iput-object p1, p0, Lcom/inject/ToolWindow$12;->this$0:Lcom/inject/ToolWindow;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 454
    iget-object p1, p0, Lcom/inject/ToolWindow$12;->this$0:Lcom/inject/ToolWindow;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/inject/ToolWindow;->access$1300(Lcom/inject/ToolWindow;Z)V

    .line 455
    return-void
.end method
