.class Lcom/inject/ImageWindow$11$1;
.super Ljava/lang/Object;
.source "ImageWindow.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/inject/ImageWindow$11;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/inject/ImageWindow$11;

.field final synthetic val$msg:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/inject/ImageWindow$11;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 400
    iput-object p1, p0, Lcom/inject/ImageWindow$11$1;->this$1:Lcom/inject/ImageWindow$11;

    iput-object p2, p0, Lcom/inject/ImageWindow$11$1;->val$msg:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 403
    iget-object v0, p0, Lcom/inject/ImageWindow$11$1;->this$1:Lcom/inject/ImageWindow$11;

    iget-object v0, v0, Lcom/inject/ImageWindow$11;->this$0:Lcom/inject/ImageWindow;

    invoke-static {v0}, Lcom/inject/ImageWindow;->access$1300(Lcom/inject/ImageWindow;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/inject/ImageWindow$11$1;->val$msg:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 404
    return-void
.end method
