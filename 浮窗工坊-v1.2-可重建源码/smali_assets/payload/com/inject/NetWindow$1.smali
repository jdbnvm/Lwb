.class Lcom/inject/NetWindow$1;
.super Ljava/lang/Object;
.source "NetWindow.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/inject/NetWindow;->build()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/inject/NetWindow;


# direct methods
.method constructor <init>(Lcom/inject/NetWindow;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 116
    iput-object p1, p0, Lcom/inject/NetWindow$1;->this$0:Lcom/inject/NetWindow;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 119
    invoke-static {}, Lcom/inject/NetHook;->clear()V

    .line 120
    iget-object p1, p0, Lcom/inject/NetWindow$1;->this$0:Lcom/inject/NetWindow;

    invoke-static {p1}, Lcom/inject/NetWindow;->access$000(Lcom/inject/NetWindow;)V

    .line 121
    return-void
.end method
