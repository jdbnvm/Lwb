.class Lcom/inject/FileWindow$10;
.super Ljava/lang/Object;
.source "FileWindow.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/inject/FileWindow;->exportAll()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/inject/FileWindow;

.field final synthetic val$snapshot:Ljava/util/ArrayList;


# direct methods
.method constructor <init>(Lcom/inject/FileWindow;Ljava/util/ArrayList;)V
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

    .line 578
    iput-object p1, p0, Lcom/inject/FileWindow$10;->this$0:Lcom/inject/FileWindow;

    iput-object p2, p0, Lcom/inject/FileWindow$10;->val$snapshot:Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 13

    .line 581
    nop

    .line 582
    nop

    .line 583
    nop

    .line 584
    nop

    .line 585
    iget-object v0, p0, Lcom/inject/FileWindow$10;->val$snapshot:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    const-wide/16 v2, 0x0

    move-wide v4, v2

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/inject/FileScanner$Item;

    .line 586
    const/16 v7, 0x1e

    if-lt v1, v7, :cond_0

    goto :goto_2

    .line 587
    :cond_0
    new-instance v7, Ljava/io/File;

    iget-object v8, v6, Lcom/inject/FileScanner$Item;->path:Ljava/lang/String;

    invoke-direct {v7, v8}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 588
    invoke-virtual {v7}, Ljava/io/File;->isFile()Z

    move-result v8

    if-nez v8, :cond_1

    goto :goto_0

    .line 589
    :cond_1
    iget-wide v8, v6, Lcom/inject/FileScanner$Item;->size:J

    const-wide/32 v10, 0x2000000

    cmp-long v12, v8, v10

    if-gtz v12, :cond_3

    const-wide/32 v8, 0x9600000

    cmp-long v10, v4, v8

    if-gtz v10, :cond_3

    .line 593
    add-int/lit8 v1, v1, 0x1

    .line 594
    iget-object v8, p0, Lcom/inject/FileWindow$10;->this$0:Lcom/inject/FileWindow;

    invoke-static {v8}, Lcom/inject/FileWindow;->access$1700(Lcom/inject/FileWindow;)Landroid/content/Context;

    move-result-object v8

    iget-object v9, v6, Lcom/inject/FileScanner$Item;->path:Ljava/lang/String;

    invoke-virtual {v7}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-static {v8, v9, v7}, Lcom/inject/FileSaver;->save(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 595
    if-eqz v7, :cond_2

    .line 596
    add-int/lit8 v2, v2, 0x1

    .line 597
    iget-wide v6, v6, Lcom/inject/FileScanner$Item;->size:J

    add-long/2addr v4, v6

    goto :goto_1

    .line 599
    :cond_2
    add-int/lit8 v3, v3, 0x1

    .line 601
    :goto_1
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\u6279\u91cf\u5bfc\u51fa "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " \u4e2a\uff08\u8df3\u8fc7 "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "\uff09\u2026"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 602
    iget-object v7, p0, Lcom/inject/FileWindow$10;->this$0:Lcom/inject/FileWindow;

    invoke-static {v7}, Lcom/inject/FileWindow;->access$1900(Lcom/inject/FileWindow;)Landroid/os/Handler;

    move-result-object v7

    new-instance v8, Lcom/inject/FileWindow$10$1;

    invoke-direct {v8, p0, v6}, Lcom/inject/FileWindow$10$1;-><init>(Lcom/inject/FileWindow$10;Ljava/lang/String;)V

    invoke-virtual {v7, v8}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 608
    goto :goto_0

    .line 590
    :cond_3
    add-int/lit8 v3, v3, 0x1

    .line 591
    goto :goto_0

    .line 609
    :cond_4
    :goto_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u6279\u91cf\u5bfc\u51fa\u5b8c\u6210\uff1a\u6210\u529f "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u4e2a\uff0c\u8df3\u8fc7 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u4e2a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 610
    iget-object v1, p0, Lcom/inject/FileWindow$10;->this$0:Lcom/inject/FileWindow;

    invoke-static {v1}, Lcom/inject/FileWindow;->access$1900(Lcom/inject/FileWindow;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/inject/FileWindow$10$2;

    invoke-direct {v2, p0, v0}, Lcom/inject/FileWindow$10$2;-><init>(Lcom/inject/FileWindow$10;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 616
    return-void
.end method
