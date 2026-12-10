.class Lcom/inject/ImageWindow$12$2;
.super Ljava/lang/Object;
.source "ImageWindow.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/inject/ImageWindow$12;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/inject/ImageWindow$12;

.field final synthetic val$result:Lcom/inject/ImageScanner$Result;


# direct methods
.method constructor <init>(Lcom/inject/ImageWindow$12;Lcom/inject/ImageScanner$Result;)V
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

    .line 457
    iput-object p1, p0, Lcom/inject/ImageWindow$12$2;->this$1:Lcom/inject/ImageWindow$12;

    iput-object p2, p0, Lcom/inject/ImageWindow$12$2;->val$result:Lcom/inject/ImageScanner$Result;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    .line 460
    iget-object v0, p0, Lcom/inject/ImageWindow$12$2;->this$1:Lcom/inject/ImageWindow$12;

    iget-object v0, v0, Lcom/inject/ImageWindow$12;->this$0:Lcom/inject/ImageWindow;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/inject/ImageWindow;->access$1702(Lcom/inject/ImageWindow;Z)Z

    .line 461
    iget-object v0, p0, Lcom/inject/ImageWindow$12$2;->val$result:Lcom/inject/ImageScanner$Result;

    if-nez v0, :cond_0

    .line 462
    iget-object v0, p0, Lcom/inject/ImageWindow$12$2;->this$1:Lcom/inject/ImageWindow$12;

    iget-object v0, v0, Lcom/inject/ImageWindow$12;->this$0:Lcom/inject/ImageWindow;

    invoke-static {v0}, Lcom/inject/ImageWindow;->access$1300(Lcom/inject/ImageWindow;)Landroid/widget/TextView;

    move-result-object v0

    const-string v1, "\u626b\u63cf\u5931\u8d25"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 463
    return-void

    .line 465
    :cond_0
    nop

    .line 466
    iget-object v0, p0, Lcom/inject/ImageWindow$12$2;->val$result:Lcom/inject/ImageScanner$Result;

    iget-object v0, v0, Lcom/inject/ImageScanner$Result;->shots:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/inject/ImageScanner$Shot;

    .line 467
    iget-object v3, v2, Lcom/inject/ImageScanner$Shot;->bmp:Landroid/graphics/Bitmap;

    iget v4, v2, Lcom/inject/ImageScanner$Shot;->w:I

    iget v5, v2, Lcom/inject/ImageScanner$Shot;->h:I

    invoke-static {v3, v4, v5}, Lcom/inject/ImageScanner;->keyOf(Landroid/graphics/Bitmap;II)J

    move-result-wide v3

    .line 468
    iget-object v5, p0, Lcom/inject/ImageWindow$12$2;->this$1:Lcom/inject/ImageWindow$12;

    iget-object v5, v5, Lcom/inject/ImageWindow$12;->this$0:Lcom/inject/ImageWindow;

    invoke-static {v5}, Lcom/inject/ImageWindow;->access$1800(Lcom/inject/ImageWindow;)Ljava/util/HashSet;

    move-result-object v5

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    goto :goto_0

    .line 469
    :cond_1
    iget-object v5, p0, Lcom/inject/ImageWindow$12$2;->this$1:Lcom/inject/ImageWindow$12;

    iget-object v5, v5, Lcom/inject/ImageWindow$12;->this$0:Lcom/inject/ImageWindow;

    invoke-static {v5}, Lcom/inject/ImageWindow;->access$1800(Lcom/inject/ImageWindow;)Ljava/util/HashSet;

    move-result-object v5

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v5, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 470
    iget-object v3, p0, Lcom/inject/ImageWindow$12$2;->this$1:Lcom/inject/ImageWindow$12;

    iget-object v3, v3, Lcom/inject/ImageWindow$12;->this$0:Lcom/inject/ImageWindow;

    invoke-static {v3}, Lcom/inject/ImageWindow;->access$700(Lcom/inject/ImageWindow;)Ljava/util/ArrayList;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 471
    add-int/lit8 v1, v1, 0x1

    .line 472
    goto :goto_0

    .line 473
    :cond_2
    iget-object v0, p0, Lcom/inject/ImageWindow$12$2;->this$1:Lcom/inject/ImageWindow$12;

    iget-object v0, v0, Lcom/inject/ImageWindow$12;->this$0:Lcom/inject/ImageWindow;

    invoke-static {v0}, Lcom/inject/ImageWindow;->access$1900(Lcom/inject/ImageWindow;)Lcom/inject/ImageWindow$ShotAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inject/ImageWindow$ShotAdapter;->notifyDataSetChanged()V

    .line 474
    iget-object v0, p0, Lcom/inject/ImageWindow$12$2;->this$1:Lcom/inject/ImageWindow$12;

    iget-object v0, v0, Lcom/inject/ImageWindow$12;->this$0:Lcom/inject/ImageWindow;

    invoke-static {v0}, Lcom/inject/ImageWindow;->access$1300(Lcom/inject/ImageWindow;)Landroid/widget/TextView;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u5171 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/inject/ImageWindow$12$2;->this$1:Lcom/inject/ImageWindow$12;

    iget-object v3, v3, Lcom/inject/ImageWindow$12;->this$0:Lcom/inject/ImageWindow;

    invoke-static {v3}, Lcom/inject/ImageWindow;->access$700(Lcom/inject/ImageWindow;)Ljava/util/ArrayList;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u5f20\uff08\u754c\u9762 + \u5185\u5b58\u65b0\u589e "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\uff09\uff5c\u5019\u9009 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/inject/ImageWindow$12$2;->val$result:Lcom/inject/ImageScanner$Result;

    iget v2, v2, Lcom/inject/ImageScanner$Result;->candidates:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\uff5c\u626b\u63cf "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/inject/ImageWindow$12$2;->val$result:Lcom/inject/ImageScanner$Result;

    iget-wide v2, v2, Lcom/inject/ImageScanner$Result;->scanned:J

    const/16 v4, 0x14

    shr-long/2addr v2, v4

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " MB\uff08\u70b9\u7f29\u7565\u56fe\u53ef\u653e\u5927\uff09"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 477
    return-void
.end method
