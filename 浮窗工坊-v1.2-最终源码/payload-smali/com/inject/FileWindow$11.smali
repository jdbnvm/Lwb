.class Lcom/inject/FileWindow$11;
.super Ljava/lang/Object;
.source "FileWindow.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/inject/FileWindow;->exportCurrent()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/inject/FileWindow;

.field final synthetic val$f:Ljava/io/File;

.field final synthetic val$item:Lcom/inject/FileScanner$Item;


# direct methods
.method constructor <init>(Lcom/inject/FileWindow;Lcom/inject/FileScanner$Item;Ljava/io/File;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 632
    iput-object p1, p0, Lcom/inject/FileWindow$11;->this$0:Lcom/inject/FileWindow;

    iput-object p2, p0, Lcom/inject/FileWindow$11;->val$item:Lcom/inject/FileScanner$Item;

    iput-object p3, p0, Lcom/inject/FileWindow$11;->val$f:Ljava/io/File;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 635
    iget-object v0, p0, Lcom/inject/FileWindow$11;->this$0:Lcom/inject/FileWindow;

    invoke-static {v0}, Lcom/inject/FileWindow;->access$1700(Lcom/inject/FileWindow;)Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/inject/FileWindow$11;->val$item:Lcom/inject/FileScanner$Item;

    iget-object v1, v1, Lcom/inject/FileScanner$Item;->path:Ljava/lang/String;

    iget-object v2, p0, Lcom/inject/FileWindow$11;->val$f:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/inject/FileSaver;->save(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 636
    iget-object v1, p0, Lcom/inject/FileWindow$11;->this$0:Lcom/inject/FileWindow;

    invoke-static {v1}, Lcom/inject/FileWindow;->access$1900(Lcom/inject/FileWindow;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/inject/FileWindow$11$1;

    invoke-direct {v2, p0, v0}, Lcom/inject/FileWindow$11$1;-><init>(Lcom/inject/FileWindow$11;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 644
    return-void
.end method
