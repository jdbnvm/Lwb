.class Lcom/inject/ToolMenuWindow$3;
.super Ljava/lang/Object;
.source "ToolMenuWindow.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/inject/ToolMenuWindow;->build()V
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

    .line 112
    iput-object p1, p0, Lcom/inject/ToolMenuWindow$3;->this$0:Lcom/inject/ToolMenuWindow;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 0

    .line 115
    invoke-static {}, Lcom/inject/OverlayHost;->closeMenu()V

    .line 116
    invoke-static {}, Lcom/inject/OverlayHost;->openSettings()V

    .line 117
    return-void
.end method
