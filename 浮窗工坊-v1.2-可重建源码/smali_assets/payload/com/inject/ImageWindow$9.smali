.class Lcom/inject/ImageWindow$9;
.super Ljava/lang/Object;
.source "ImageWindow.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/inject/ImageWindow;->showDiag()V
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

    .line 313
    iput-object p1, p0, Lcom/inject/ImageWindow$9;->this$0:Lcom/inject/ImageWindow;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    .line 316
    iget-object p1, p0, Lcom/inject/ImageWindow$9;->this$0:Lcom/inject/ImageWindow;

    invoke-static {p1}, Lcom/inject/ImageWindow;->access$1000(Lcom/inject/ImageWindow;)Landroid/widget/LinearLayout;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 317
    iget-object p1, p0, Lcom/inject/ImageWindow$9;->this$0:Lcom/inject/ImageWindow;

    invoke-static {p1}, Lcom/inject/ImageWindow;->access$1000(Lcom/inject/ImageWindow;)Landroid/widget/LinearLayout;

    move-result-object p1

    iget-object v0, p0, Lcom/inject/ImageWindow$9;->this$0:Lcom/inject/ImageWindow;

    invoke-static {v0}, Lcom/inject/ImageWindow;->access$1200(Lcom/inject/ImageWindow;)Landroid/widget/GridView;

    move-result-object v0

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, -0x1

    invoke-direct {v1, v4, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 319
    iget-object p1, p0, Lcom/inject/ImageWindow$9;->this$0:Lcom/inject/ImageWindow;

    invoke-static {p1}, Lcom/inject/ImageWindow;->access$1300(Lcom/inject/ImageWindow;)Landroid/widget/TextView;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u5171 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/inject/ImageWindow$9;->this$0:Lcom/inject/ImageWindow;

    invoke-static {v1}, Lcom/inject/ImageWindow;->access$700(Lcom/inject/ImageWindow;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u5f20"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 320
    return-void
.end method
