.class Lcom/inject/FileWindow$6;
.super Ljava/lang/Object;
.source "FileWindow.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/inject/FileWindow;->build()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/inject/FileWindow;


# direct methods
.method constructor <init>(Lcom/inject/FileWindow;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 211
    iput-object p1, p0, Lcom/inject/FileWindow$6;->this$0:Lcom/inject/FileWindow;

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

    .line 214
    if-ltz p3, :cond_0

    iget-object p1, p0, Lcom/inject/FileWindow$6;->this$0:Lcom/inject/FileWindow;

    invoke-static {p1}, Lcom/inject/FileWindow;->access$900(Lcom/inject/FileWindow;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-ge p3, p1, :cond_0

    iget-object p1, p0, Lcom/inject/FileWindow$6;->this$0:Lcom/inject/FileWindow;

    iget-object p2, p0, Lcom/inject/FileWindow$6;->this$0:Lcom/inject/FileWindow;

    invoke-static {p2}, Lcom/inject/FileWindow;->access$900(Lcom/inject/FileWindow;)Ljava/util/List;

    move-result-object p2

    invoke-interface {p2, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/inject/FileScanner$Item;

    invoke-static {p1, p2}, Lcom/inject/FileWindow;->access$1000(Lcom/inject/FileWindow;Lcom/inject/FileScanner$Item;)V

    .line 215
    :cond_0
    return-void
.end method
