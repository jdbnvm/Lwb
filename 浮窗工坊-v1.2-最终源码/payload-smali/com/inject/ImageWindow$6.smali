.class Lcom/inject/ImageWindow$6;
.super Ljava/lang/Object;
.source "ImageWindow.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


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

    .line 212
    iput-object p1, p0, Lcom/inject/ImageWindow$6;->this$0:Lcom/inject/ImageWindow;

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

    .line 215
    if-ltz p3, :cond_0

    iget-object p1, p0, Lcom/inject/ImageWindow$6;->this$0:Lcom/inject/ImageWindow;

    invoke-static {p1}, Lcom/inject/ImageWindow;->access$700(Lcom/inject/ImageWindow;)Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-ge p3, p1, :cond_0

    iget-object p1, p0, Lcom/inject/ImageWindow$6;->this$0:Lcom/inject/ImageWindow;

    iget-object p2, p0, Lcom/inject/ImageWindow$6;->this$0:Lcom/inject/ImageWindow;

    invoke-static {p2}, Lcom/inject/ImageWindow;->access$700(Lcom/inject/ImageWindow;)Ljava/util/ArrayList;

    move-result-object p2

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/inject/ImageScanner$Shot;

    invoke-static {p1, p2}, Lcom/inject/ImageWindow;->access$800(Lcom/inject/ImageWindow;Lcom/inject/ImageScanner$Shot;)V

    .line 216
    :cond_0
    return-void
.end method
