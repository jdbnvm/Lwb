.class Lcom/inject/NetWindow$Adapter;
.super Landroid/widget/BaseAdapter;
.source "NetWindow.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/inject/NetWindow;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "Adapter"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/inject/NetWindow;


# direct methods
.method private constructor <init>(Lcom/inject/NetWindow;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 267
    iput-object p1, p0, Lcom/inject/NetWindow$Adapter;->this$0:Lcom/inject/NetWindow;

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/inject/NetWindow;Lcom/inject/NetWindow$1;)V
    .locals 0

    .line 267
    invoke-direct {p0, p1}, Lcom/inject/NetWindow$Adapter;-><init>(Lcom/inject/NetWindow;)V

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 270
    iget-object v0, p0, Lcom/inject/NetWindow$Adapter;->this$0:Lcom/inject/NetWindow;

    invoke-static {v0}, Lcom/inject/NetWindow;->access$500(Lcom/inject/NetWindow;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1

    .line 275
    iget-object v0, p0, Lcom/inject/NetWindow$Adapter;->this$0:Lcom/inject/NetWindow;

    invoke-static {v0}, Lcom/inject/NetWindow;->access$500(Lcom/inject/NetWindow;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    .line 280
    int-to-long v0, p1

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 7

    .line 286
    instance-of p3, p2, Landroid/widget/LinearLayout;

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x2

    if-eqz p3, :cond_0

    .line 287
    check-cast p2, Landroid/widget/LinearLayout;

    goto :goto_0

    .line 289
    :cond_0
    new-instance p2, Landroid/widget/LinearLayout;

    iget-object p3, p0, Lcom/inject/NetWindow$Adapter;->this$0:Lcom/inject/NetWindow;

    invoke-static {p3}, Lcom/inject/NetWindow;->access$900(Lcom/inject/NetWindow;)Landroid/content/Context;

    move-result-object p3

    invoke-direct {p2, p3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 290
    invoke-virtual {p2, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 291
    iget-object p3, p0, Lcom/inject/NetWindow$Adapter;->this$0:Lcom/inject/NetWindow;

    const/16 v3, 0x8

    invoke-static {p3, v3}, Lcom/inject/NetWindow;->access$1000(Lcom/inject/NetWindow;I)I

    move-result p3

    iget-object v4, p0, Lcom/inject/NetWindow$Adapter;->this$0:Lcom/inject/NetWindow;

    const/4 v5, 0x7

    invoke-static {v4, v5}, Lcom/inject/NetWindow;->access$1000(Lcom/inject/NetWindow;I)I

    move-result v4

    iget-object v6, p0, Lcom/inject/NetWindow$Adapter;->this$0:Lcom/inject/NetWindow;

    invoke-static {v6, v3}, Lcom/inject/NetWindow;->access$1000(Lcom/inject/NetWindow;I)I

    move-result v3

    iget-object v6, p0, Lcom/inject/NetWindow$Adapter;->this$0:Lcom/inject/NetWindow;

    invoke-static {v6, v5}, Lcom/inject/NetWindow;->access$1000(Lcom/inject/NetWindow;I)I

    move-result v5

    invoke-virtual {p2, p3, v4, v3, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 292
    new-instance p3, Landroid/widget/TextView;

    iget-object v3, p0, Lcom/inject/NetWindow$Adapter;->this$0:Lcom/inject/NetWindow;

    invoke-static {v3}, Lcom/inject/NetWindow;->access$900(Lcom/inject/NetWindow;)Landroid/content/Context;

    move-result-object v3

    invoke-direct {p3, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 293
    const/high16 v3, 0x41400000    # 12.0f

    invoke-virtual {p3, v2, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 294
    invoke-static {}, Lcom/inject/Ui;->text()I

    move-result v3

    invoke-virtual {p3, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 295
    sget-object v3, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {p3, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 296
    invoke-virtual {p2, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 297
    new-instance v3, Landroid/widget/TextView;

    iget-object v4, p0, Lcom/inject/NetWindow$Adapter;->this$0:Lcom/inject/NetWindow;

    invoke-static {v4}, Lcom/inject/NetWindow;->access$900(Lcom/inject/NetWindow;)Landroid/content/Context;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 298
    const/high16 v4, 0x41200000    # 10.0f

    invoke-virtual {v3, v2, v4}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 299
    invoke-static {}, Lcom/inject/Ui;->dim()I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 300
    invoke-virtual {p2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 301
    new-array v4, v2, [Ljava/lang/Object;

    aput-object p3, v4, v1

    aput-object v3, v4, v0

    invoke-virtual {p2, v4}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 303
    :goto_0
    if-ltz p1, :cond_6

    iget-object p3, p0, Lcom/inject/NetWindow$Adapter;->this$0:Lcom/inject/NetWindow;

    invoke-static {p3}, Lcom/inject/NetWindow;->access$500(Lcom/inject/NetWindow;)Ljava/util/List;

    move-result-object p3

    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result p3

    if-ge p1, p3, :cond_6

    .line 304
    invoke-virtual {p2}, Landroid/widget/LinearLayout;->getTag()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, [Ljava/lang/Object;

    .line 305
    iget-object v3, p0, Lcom/inject/NetWindow$Adapter;->this$0:Lcom/inject/NetWindow;

    invoke-static {v3}, Lcom/inject/NetWindow;->access$500(Lcom/inject/NetWindow;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/inject/NetHook$Rec;

    .line 306
    aget-object v4, p3, v1

    check-cast v4, Landroid/widget/TextView;

    .line 307
    aget-object p3, p3, v0

    check-cast p3, Landroid/widget/TextView;

    .line 308
    iget-object v0, v3, Lcom/inject/NetHook$Rec;->url:Ljava/lang/String;

    if-nez v0, :cond_1

    const-string v0, "?"

    goto :goto_1

    :cond_1
    iget-object v0, v3, Lcom/inject/NetHook$Rec;->url:Ljava/lang/String;

    .line 309
    :goto_1
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v5

    const/16 v6, 0x44

    if-le v5, v6, :cond_2

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, "\u2026"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 310
    :cond_2
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v6, v3, Lcom/inject/NetHook$Rec;->method:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget v6, v3, Lcom/inject/NetHook$Rec;->code:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "  "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 311
    iget-object v0, v3, Lcom/inject/NetHook$Rec;->respBody:Ljava/lang/String;

    if-eqz v0, :cond_3

    iget-object v0, v3, Lcom/inject/NetHook$Rec;->respBody:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    .line 312
    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-wide v3, v3, Lcom/inject/NetHook$Rec;->ms:J

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " ms \u00b7 \u54cd\u5e94 "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/high16 v3, 0x10000

    if-lt v1, v3, :cond_4

    const-string v1, "\u226565536"

    goto :goto_2

    :cond_4
    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    :goto_2
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u5b57"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 313
    rem-int/2addr p1, v2

    if-nez p1, :cond_5

    invoke-static {}, Lcom/inject/Ui;->panel()I

    move-result p1

    goto :goto_3

    :cond_5
    invoke-static {}, Lcom/inject/Ui;->panelAlt()I

    move-result p1

    :goto_3
    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 314
    return-object p2

    .line 303
    :cond_6
    return-object p2
.end method
