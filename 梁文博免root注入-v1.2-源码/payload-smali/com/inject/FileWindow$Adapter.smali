.class Lcom/inject/FileWindow$Adapter;
.super Landroid/widget/BaseAdapter;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/inject/FileWindow;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "Adapter"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/inject/FileWindow;


# direct methods
.method private constructor <init>(Lcom/inject/FileWindow;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    iput-object p1, p0, Lcom/inject/FileWindow$Adapter;->this$0:Lcom/inject/FileWindow;

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/inject/FileWindow;Lcom/inject/FileWindow$1;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/inject/FileWindow$Adapter;-><init>(Lcom/inject/FileWindow;)V

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    iget-object v0, p0, Lcom/inject/FileWindow$Adapter;->this$0:Lcom/inject/FileWindow;

    invoke-static {v0}, Lcom/inject/FileWindow;->access$900(Lcom/inject/FileWindow;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lcom/inject/FileWindow$Adapter;->this$0:Lcom/inject/FileWindow;

    invoke-static {v0}, Lcom/inject/FileWindow;->access$900(Lcom/inject/FileWindow;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    int-to-long v0, p1

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 9

    instance-of p3, p2, Landroid/widget/LinearLayout;

    const/4 v0, 0x2

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz p3, :cond_0

    check-cast p2, Landroid/widget/LinearLayout;

    goto/16 :goto_0

    :cond_0
    new-instance p2, Landroid/widget/LinearLayout;

    iget-object p3, p0, Lcom/inject/FileWindow$Adapter;->this$0:Lcom/inject/FileWindow;

    invoke-static {p3}, Lcom/inject/FileWindow;->access$1700(Lcom/inject/FileWindow;)Landroid/content/Context;

    move-result-object p3

    invoke-direct {p2, p3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {p2, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 p3, 0x10

    invoke-virtual {p2, p3}, Landroid/widget/LinearLayout;->setGravity(I)V

    iget-object p3, p0, Lcom/inject/FileWindow$Adapter;->this$0:Lcom/inject/FileWindow;

    const/4 v3, 0x6

    invoke-static {p3, v3}, Lcom/inject/FileWindow;->access$1500(Lcom/inject/FileWindow;I)I

    move-result p3

    iget-object v4, p0, Lcom/inject/FileWindow$Adapter;->this$0:Lcom/inject/FileWindow;

    const/16 v5, 0x9

    invoke-static {v4, v5}, Lcom/inject/FileWindow;->access$1500(Lcom/inject/FileWindow;I)I

    move-result v4

    iget-object v6, p0, Lcom/inject/FileWindow$Adapter;->this$0:Lcom/inject/FileWindow;

    invoke-static {v6, v3}, Lcom/inject/FileWindow;->access$1500(Lcom/inject/FileWindow;I)I

    move-result v3

    iget-object v6, p0, Lcom/inject/FileWindow$Adapter;->this$0:Lcom/inject/FileWindow;

    invoke-static {v6, v5}, Lcom/inject/FileWindow;->access$1500(Lcom/inject/FileWindow;I)I

    move-result v5

    invoke-virtual {p2, p3, v4, v3, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance p3, Lcom/inject/FileWindow$RowIcon;

    iget-object v3, p0, Lcom/inject/FileWindow$Adapter;->this$0:Lcom/inject/FileWindow;

    iget-object v4, p0, Lcom/inject/FileWindow$Adapter;->this$0:Lcom/inject/FileWindow;

    invoke-static {v4}, Lcom/inject/FileWindow;->access$1700(Lcom/inject/FileWindow;)Landroid/content/Context;

    move-result-object v4

    invoke-direct {p3, v3, v4}, Lcom/inject/FileWindow$RowIcon;-><init>(Lcom/inject/FileWindow;Landroid/content/Context;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v4, p0, Lcom/inject/FileWindow$Adapter;->this$0:Lcom/inject/FileWindow;

    const/16 v5, 0x2c

    invoke-static {v4, v5}, Lcom/inject/FileWindow;->access$1500(Lcom/inject/FileWindow;I)I

    move-result v4

    iget-object v6, p0, Lcom/inject/FileWindow$Adapter;->this$0:Lcom/inject/FileWindow;

    invoke-static {v6, v5}, Lcom/inject/FileWindow;->access$1500(Lcom/inject/FileWindow;I)I

    move-result v5

    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p2, p3, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v4, p0, Lcom/inject/FileWindow$Adapter;->this$0:Lcom/inject/FileWindow;

    invoke-static {v4}, Lcom/inject/FileWindow;->access$1700(Lcom/inject/FileWindow;)Landroid/content/Context;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v4, p0, Lcom/inject/FileWindow$Adapter;->this$0:Lcom/inject/FileWindow;

    const/16 v5, 0xe

    invoke-static {v4, v5}, Lcom/inject/FileWindow;->access$1500(Lcom/inject/FileWindow;I)I

    move-result v4

    invoke-virtual {v3, v4, v2, v2, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v4, Landroid/widget/TextView;

    iget-object v5, p0, Lcom/inject/FileWindow$Adapter;->this$0:Lcom/inject/FileWindow;

    invoke-static {v5}, Lcom/inject/FileWindow;->access$1700(Lcom/inject/FileWindow;)Landroid/content/Context;

    move-result-object v5

    invoke-direct {v4, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/high16 v5, 0x41800000    # 16.0f

    invoke-virtual {v4, v0, v5}, Landroid/widget/TextView;->setTextSize(IF)V

    invoke-static {}, Lcom/inject/Ui;->text()I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    sget-object v5, Landroid/text/TextUtils$TruncateAt;->MIDDLE:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v5, Landroid/widget/TextView;

    iget-object v6, p0, Lcom/inject/FileWindow$Adapter;->this$0:Lcom/inject/FileWindow;

    invoke-static {v6}, Lcom/inject/FileWindow;->access$1700(Lcom/inject/FileWindow;)Landroid/content/Context;

    move-result-object v6

    invoke-direct {v5, v6}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/high16 v6, 0x41400000    # 12.0f

    invoke-virtual {v5, v0, v6}, Landroid/widget/TextView;->setTextSize(IF)V

    invoke-static {}, Lcom/inject/Ui;->dim()I

    move-result v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v5, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v6, v2, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p2, v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v3, 0x3

    new-array v3, v3, [Ljava/lang/Object;

    aput-object v4, v3, v2

    aput-object v5, v3, v1

    aput-object p3, v3, v0

    invoke-virtual {p2, v3}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    :goto_0
    if-ltz p1, :cond_8

    iget-object p3, p0, Lcom/inject/FileWindow$Adapter;->this$0:Lcom/inject/FileWindow;

    invoke-static {p3}, Lcom/inject/FileWindow;->access$900(Lcom/inject/FileWindow;)Ljava/util/List;

    move-result-object p3

    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result p3

    if-ge p1, p3, :cond_8

    invoke-virtual {p2}, Landroid/widget/LinearLayout;->getTag()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, [Ljava/lang/Object;

    iget-object v3, p0, Lcom/inject/FileWindow$Adapter;->this$0:Lcom/inject/FileWindow;

    invoke-static {v3}, Lcom/inject/FileWindow;->access$900(Lcom/inject/FileWindow;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/inject/FileScanner$Item;

    aget-object v3, p3, v2

    check-cast v3, Landroid/widget/TextView;

    aget-object v4, p3, v1

    check-cast v4, Landroid/widget/TextView;

    aget-object p3, p3, v0

    check-cast p3, Lcom/inject/FileWindow$RowIcon;

    new-instance v0, Ljava/io/File;

    iget-object v5, p1, Lcom/inject/FileScanner$Item;->path:Ljava/lang/String;

    invoke-direct {v0, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    iget-object v5, p1, Lcom/inject/FileScanner$Item;->note:Ljava/lang/String;

    const-string v6, "\u76ee\u5f55"

    if-eqz v5, :cond_1

    iget-object v5, p1, Lcom/inject/FileScanner$Item;->note:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    :goto_1
    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_2

    goto :goto_2

    :cond_2
    iget-object v0, p1, Lcom/inject/FileScanner$Item;->path:Ljava/lang/String;

    :goto_2
    invoke-static {v0, v1}, Lcom/inject/FileWindow;->access$2000(Ljava/lang/String;Z)I

    move-result v1

    iput v1, p3, Lcom/inject/FileWindow$RowIcon;->kind:I

    invoke-virtual {p3}, Lcom/inject/FileWindow$RowIcon;->invalidate()V

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p3, p0, Lcom/inject/FileWindow$Adapter;->this$0:Lcom/inject/FileWindow;

    iget-object v0, p1, Lcom/inject/FileScanner$Item;->path:Ljava/lang/String;

    invoke-static {p3, v0}, Lcom/inject/FileWindow;->access$2100(Lcom/inject/FileWindow;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_3
    iget-object p3, p1, Lcom/inject/FileScanner$Item;->note:Ljava/lang/String;

    const-string v1, "  \u00b7  "

    if-eqz p3, :cond_5

    iget-object p3, p1, Lcom/inject/FileScanner$Item;->note:Ljava/lang/String;

    invoke-virtual {p3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_5

    iget-object p3, p1, Lcom/inject/FileScanner$Item;->note:Ljava/lang/String;

    const-string v2, "\u6587\u4ef6"

    invoke-virtual {p3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_5

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p3

    if-lez p3, :cond_4

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_4
    iget-object p3, p1, Lcom/inject/FileScanner$Item;->note:Ljava/lang/String;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_3

    :cond_5
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p3

    if-lez p3, :cond_6

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_6
    iget-wide v1, p1, Lcom/inject/FileScanner$Item;->size:J

    invoke-static {v1, v2}, Lcom/inject/FileScanner;->human(J)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_3
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p3

    if-nez p3, :cond_7

    iget-object p1, p1, Lcom/inject/FileScanner$Item;->path:Ljava/lang/String;

    goto :goto_4

    :cond_7
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_4
    invoke-virtual {v4, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-static {}, Lcom/inject/Ui;->panel()I

    move-result p1

    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    return-object p2

    :cond_8
    return-object p2
.end method
