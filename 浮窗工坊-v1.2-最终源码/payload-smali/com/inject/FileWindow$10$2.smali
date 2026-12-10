.class Lcom/inject/FileWindow$10$2;
.super Ljava/lang/Object;
.source "FileWindow.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/inject/FileWindow$10;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/inject/FileWindow$10;

.field final synthetic val$done:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/inject/FileWindow$10;Ljava/lang/String;)V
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

    .line 610
    iput-object p1, p0, Lcom/inject/FileWindow$10$2;->this$1:Lcom/inject/FileWindow$10;

    iput-object p2, p0, Lcom/inject/FileWindow$10$2;->val$done:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 613
    iget-object v0, p0, Lcom/inject/FileWindow$10$2;->this$1:Lcom/inject/FileWindow$10;

    iget-object v0, v0, Lcom/inject/FileWindow$10;->this$0:Lcom/inject/FileWindow;

    invoke-static {v0}, Lcom/inject/FileWindow;->access$1800(Lcom/inject/FileWindow;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/inject/FileWindow$10$2;->val$done:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 614
    return-void
.end method
