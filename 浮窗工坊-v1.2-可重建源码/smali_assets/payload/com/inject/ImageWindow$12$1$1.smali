.class Lcom/inject/ImageWindow$12$1$1;
.super Ljava/lang/Object;
.source "ImageWindow.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/inject/ImageWindow$12$1;->onProgress(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/inject/ImageWindow$12$1;

.field final synthetic val$m:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/inject/ImageWindow$12$1;Ljava/lang/String;)V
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

    .line 445
    iput-object p1, p0, Lcom/inject/ImageWindow$12$1$1;->this$2:Lcom/inject/ImageWindow$12$1;

    iput-object p2, p0, Lcom/inject/ImageWindow$12$1$1;->val$m:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 448
    iget-object v0, p0, Lcom/inject/ImageWindow$12$1$1;->this$2:Lcom/inject/ImageWindow$12$1;

    iget-object v0, v0, Lcom/inject/ImageWindow$12$1;->this$1:Lcom/inject/ImageWindow$12;

    iget-object v0, v0, Lcom/inject/ImageWindow$12;->this$0:Lcom/inject/ImageWindow;

    invoke-static {v0}, Lcom/inject/ImageWindow;->access$1300(Lcom/inject/ImageWindow;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/inject/ImageWindow$12$1$1;->val$m:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 449
    return-void
.end method
