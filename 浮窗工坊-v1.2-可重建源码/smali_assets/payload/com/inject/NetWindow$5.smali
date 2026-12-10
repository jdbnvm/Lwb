.class Lcom/inject/NetWindow$5;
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

    .line 199
    iput-object p1, p0, Lcom/inject/NetWindow$5;->this$0:Lcom/inject/NetWindow;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 202
    iget-object p1, p0, Lcom/inject/NetWindow$5;->this$0:Lcom/inject/NetWindow;

    invoke-static {p1}, Lcom/inject/NetWindow;->access$700(Lcom/inject/NetWindow;)Landroid/widget/ScrollView;

    move-result-object p1

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/ScrollView;->setVisibility(I)V

    .line 203
    iget-object p1, p0, Lcom/inject/NetWindow$5;->this$0:Lcom/inject/NetWindow;

    invoke-static {p1}, Lcom/inject/NetWindow;->access$800(Lcom/inject/NetWindow;)Landroid/widget/ListView;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setVisibility(I)V

    .line 204
    return-void
.end method
