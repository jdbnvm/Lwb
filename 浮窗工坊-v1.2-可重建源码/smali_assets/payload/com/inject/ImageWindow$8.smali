.class Lcom/inject/ImageWindow$8;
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

    .line 248
    iput-object p1, p0, Lcom/inject/ImageWindow$8;->this$0:Lcom/inject/ImageWindow;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 251
    iget-object p1, p0, Lcom/inject/ImageWindow$8;->this$0:Lcom/inject/ImageWindow;

    invoke-static {p1}, Lcom/inject/ImageWindow;->access$1100(Lcom/inject/ImageWindow;)V

    .line 252
    return-void
.end method
