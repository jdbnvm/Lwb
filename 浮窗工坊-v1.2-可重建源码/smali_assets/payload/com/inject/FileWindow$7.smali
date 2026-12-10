.class Lcom/inject/FileWindow$7;
.super Ljava/lang/Object;
.source "FileWindow.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

    .line 234
    iput-object p1, p0, Lcom/inject/FileWindow$7;->this$0:Lcom/inject/FileWindow;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 237
    iget-object p1, p0, Lcom/inject/FileWindow$7;->this$0:Lcom/inject/FileWindow;

    invoke-static {p1}, Lcom/inject/FileWindow;->access$1100(Lcom/inject/FileWindow;)Landroid/widget/ScrollView;

    move-result-object p1

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/ScrollView;->setVisibility(I)V

    .line 238
    iget-object p1, p0, Lcom/inject/FileWindow$7;->this$0:Lcom/inject/FileWindow;

    invoke-static {p1}, Lcom/inject/FileWindow;->access$1200(Lcom/inject/FileWindow;)Landroid/widget/ListView;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setVisibility(I)V

    .line 239
    return-void
.end method
