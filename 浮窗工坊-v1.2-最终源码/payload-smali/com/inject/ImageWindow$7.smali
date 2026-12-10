.class Lcom/inject/ImageWindow$7;
.super Ljava/lang/Object;
.source "ImageWindow.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/inject/ImageWindow;->build()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/inject/ImageWindow;


# direct methods
.method constructor <init>(Lcom/inject/ImageWindow;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 238
    iput-object p1, p0, Lcom/inject/ImageWindow$7;->this$0:Lcom/inject/ImageWindow;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 241
    iget-object p1, p0, Lcom/inject/ImageWindow$7;->this$0:Lcom/inject/ImageWindow;

    invoke-static {p1}, Lcom/inject/ImageWindow;->access$900(Lcom/inject/ImageWindow;)Landroid/widget/FrameLayout;

    move-result-object p1

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 242
    iget-object p1, p0, Lcom/inject/ImageWindow$7;->this$0:Lcom/inject/ImageWindow;

    invoke-static {p1}, Lcom/inject/ImageWindow;->access$1000(Lcom/inject/ImageWindow;)Landroid/widget/LinearLayout;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 243
    return-void
.end method
