.class Lcom/inject/ToolMenuWindow$6;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/inject/ToolMenuWindow;->entryFor(I)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/inject/ToolMenuWindow;


# direct methods
.method constructor <init>(Lcom/inject/ToolMenuWindow;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    iput-object p1, p0, Lcom/inject/ToolMenuWindow$6;->this$0:Lcom/inject/ToolMenuWindow;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 0

    invoke-static {}, Lcom/inject/OverlayHost;->closeMenu()V

    invoke-static {}, Lcom/inject/OverlayHost;->openFiles()V

    return-void
.end method
