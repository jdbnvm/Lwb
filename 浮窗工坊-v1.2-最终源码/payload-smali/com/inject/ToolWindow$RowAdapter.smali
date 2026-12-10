.class Lcom/inject/ToolWindow$RowAdapter;
.super Landroid/widget/BaseAdapter;
.source "ToolWindow.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/inject/ToolWindow;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "RowAdapter"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/inject/ToolWindow;


# direct methods
.method private constructor <init>(Lcom/inject/ToolWindow;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 1102
    iput-object p1, p0, Lcom/inject/ToolWindow$RowAdapter;->this$0:Lcom/inject/ToolWindow;

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/inject/ToolWindow;Lcom/inject/ToolWindow$1;)V
    .locals 0

    .line 1102
    invoke-direct {p0, p1}, Lcom/inject/ToolWindow$RowAdapter;-><init>(Lcom/inject/ToolWindow;)V

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 1105
    iget-object v0, p0, Lcom/inject/ToolWindow$RowAdapter;->this$0:Lcom/inject/ToolWindow;

    invoke-static {v0}, Lcom/inject/ToolWindow;->access$100(Lcom/inject/ToolWindow;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1

    .line 1110
    iget-object v0, p0, Lcom/inject/ToolWindow$RowAdapter;->this$0:Lcom/inject/ToolWindow;

    invoke-static {v0}, Lcom/inject/ToolWindow;->access$100(Lcom/inject/ToolWindow;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    .line 1115
    int-to-long v0, p1

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 10

    .line 1121
    instance-of p3, p2, Landroid/widget/LinearLayout;

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x2

    if-eqz p3, :cond_0

    .line 1122
    check-cast p2, Landroid/widget/LinearLayout;

    goto/16 :goto_0

    .line 1124
    :cond_0
    new-instance p2, Landroid/widget/LinearLayout;

    iget-object p3, p0, Lcom/inject/ToolWindow$RowAdapter;->this$0:Lcom/inject/ToolWindow;

    invoke-static {p3}, Lcom/inject/ToolWindow;->access$3300(Lcom/inject/ToolWindow;)Landroid/content/Context;

    move-result-object p3

    invoke-direct {p2, p3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1125
    invoke-virtual {p2, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1126
    const/16 p3, 0x10

    invoke-virtual {p2, p3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1127
    iget-object p3, p0, Lcom/inject/ToolWindow$RowAdapter;->this$0:Lcom/inject/ToolWindow;

    const/16 v3, 0x8

    invoke-static {p3, v3}, Lcom/inject/ToolWindow;->access$3400(Lcom/inject/ToolWindow;I)I

    move-result p3

    iget-object v4, p0, Lcom/inject/ToolWindow$RowAdapter;->this$0:Lcom/inject/ToolWindow;

    invoke-static {v4, v3}, Lcom/inject/ToolWindow;->access$3400(Lcom/inject/ToolWindow;I)I

    move-result v4

    iget-object v5, p0, Lcom/inject/ToolWindow$RowAdapter;->this$0:Lcom/inject/ToolWindow;

    invoke-static {v5, v3}, Lcom/inject/ToolWindow;->access$3400(Lcom/inject/ToolWindow;I)I

    move-result v5

    iget-object v6, p0, Lcom/inject/ToolWindow$RowAdapter;->this$0:Lcom/inject/ToolWindow;

    invoke-static {v6, v3}, Lcom/inject/ToolWindow;->access$3400(Lcom/inject/ToolWindow;I)I

    move-result v3

    invoke-virtual {p2, p3, v4, v5, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1129
    new-instance p3, Landroid/widget/TextView;

    iget-object v3, p0, Lcom/inject/ToolWindow$RowAdapter;->this$0:Lcom/inject/ToolWindow;

    invoke-static {v3}, Lcom/inject/ToolWindow;->access$3300(Lcom/inject/ToolWindow;)Landroid/content/Context;

    move-result-object v3

    invoke-direct {p3, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1130
    const/high16 v3, 0x41400000    # 12.0f

    invoke-virtual {p3, v2, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1131
    sget-object v3, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {p3, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1132
    invoke-static {}, Lcom/inject/Ui;->text()I

    move-result v3

    invoke-virtual {p3, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1133
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, -0x2

    invoke-direct {v3, v1, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p2, p3, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1135
    new-instance v3, Landroid/widget/TextView;

    iget-object v4, p0, Lcom/inject/ToolWindow$RowAdapter;->this$0:Lcom/inject/ToolWindow;

    invoke-static {v4}, Lcom/inject/ToolWindow;->access$3300(Lcom/inject/ToolWindow;)Landroid/content/Context;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1136
    const/high16 v4, 0x41800000    # 16.0f

    invoke-virtual {v3, v2, v4}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1137
    const/16 v4, 0x11

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 1138
    iget-object v4, p0, Lcom/inject/ToolWindow$RowAdapter;->this$0:Lcom/inject/ToolWindow;

    const/4 v6, 0x6

    invoke-static {v4, v6}, Lcom/inject/ToolWindow;->access$3400(Lcom/inject/ToolWindow;I)I

    move-result v4

    iget-object v7, p0, Lcom/inject/ToolWindow$RowAdapter;->this$0:Lcom/inject/ToolWindow;

    invoke-static {v7, v2}, Lcom/inject/ToolWindow;->access$3400(Lcom/inject/ToolWindow;I)I

    move-result v7

    iget-object v8, p0, Lcom/inject/ToolWindow$RowAdapter;->this$0:Lcom/inject/ToolWindow;

    invoke-static {v8, v6}, Lcom/inject/ToolWindow;->access$3400(Lcom/inject/ToolWindow;I)I

    move-result v8

    iget-object v9, p0, Lcom/inject/ToolWindow$RowAdapter;->this$0:Lcom/inject/ToolWindow;

    invoke-static {v9, v2}, Lcom/inject/ToolWindow;->access$3400(Lcom/inject/ToolWindow;I)I

    move-result v9

    invoke-virtual {v3, v4, v7, v8, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1139
    iget-object v4, p0, Lcom/inject/ToolWindow$RowAdapter;->this$0:Lcom/inject/ToolWindow;

    invoke-static {}, Lcom/inject/Ui;->chip()I

    move-result v7

    iget-object v8, p0, Lcom/inject/ToolWindow$RowAdapter;->this$0:Lcom/inject/ToolWindow;

    invoke-static {v8, v6}, Lcom/inject/ToolWindow;->access$3400(Lcom/inject/ToolWindow;I)I

    move-result v6

    invoke-static {v4, v7, v6, v1, v1}, Lcom/inject/ToolWindow;->access$3500(Lcom/inject/ToolWindow;IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1140
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v5, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1142
    new-array v4, v2, [Ljava/lang/Object;

    aput-object p3, v4, v1

    aput-object v3, v4, v0

    invoke-virtual {p2, v4}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 1145
    :goto_0
    if-ltz p1, :cond_8

    iget-object p3, p0, Lcom/inject/ToolWindow$RowAdapter;->this$0:Lcom/inject/ToolWindow;

    invoke-static {p3}, Lcom/inject/ToolWindow;->access$100(Lcom/inject/ToolWindow;)Ljava/util/ArrayList;

    move-result-object p3

    invoke-virtual {p3}, Ljava/util/ArrayList;->size()I

    move-result p3

    if-ge p1, p3, :cond_8

    .line 1146
    iget-object p3, p0, Lcom/inject/ToolWindow$RowAdapter;->this$0:Lcom/inject/ToolWindow;

    invoke-static {p3}, Lcom/inject/ToolWindow;->access$400(Lcom/inject/ToolWindow;)I

    move-result p3

    if-nez p3, :cond_1

    iget-object p3, p0, Lcom/inject/ToolWindow$RowAdapter;->this$0:Lcom/inject/ToolWindow;

    invoke-static {p3}, Lcom/inject/ToolWindow;->access$1400(Lcom/inject/ToolWindow;)[J

    move-result-object p3

    array-length p3, p3

    if-lt p1, p3, :cond_1

    return-object p2

    .line 1147
    :cond_1
    iget-object p3, p0, Lcom/inject/ToolWindow$RowAdapter;->this$0:Lcom/inject/ToolWindow;

    invoke-static {p3}, Lcom/inject/ToolWindow;->access$400(Lcom/inject/ToolWindow;)I

    move-result p3

    if-ne p3, v0, :cond_2

    iget-object p3, p0, Lcom/inject/ToolWindow$RowAdapter;->this$0:Lcom/inject/ToolWindow;

    invoke-static {p3}, Lcom/inject/ToolWindow;->access$3600(Lcom/inject/ToolWindow;)Ljava/util/ArrayList;

    move-result-object p3

    invoke-virtual {p3}, Ljava/util/ArrayList;->size()I

    move-result p3

    if-lt p1, p3, :cond_2

    return-object p2

    .line 1148
    :cond_2
    iget-object p3, p0, Lcom/inject/ToolWindow$RowAdapter;->this$0:Lcom/inject/ToolWindow;

    invoke-static {p3}, Lcom/inject/ToolWindow;->access$400(Lcom/inject/ToolWindow;)I

    move-result p3

    if-ne p3, v2, :cond_3

    iget-object p3, p0, Lcom/inject/ToolWindow$RowAdapter;->this$0:Lcom/inject/ToolWindow;

    invoke-static {p3}, Lcom/inject/ToolWindow;->access$2600(Lcom/inject/ToolWindow;)Ljava/util/Map;

    move-result-object p3

    invoke-interface {p3}, Ljava/util/Map;->size()I

    move-result p3

    if-lt p1, p3, :cond_3

    return-object p2

    .line 1149
    :cond_3
    invoke-virtual {p2}, Landroid/widget/LinearLayout;->getTag()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, [Ljava/lang/Object;

    .line 1150
    aget-object v1, p3, v1

    check-cast v1, Landroid/widget/TextView;

    .line 1151
    aget-object p3, p3, v0

    check-cast p3, Landroid/widget/TextView;

    .line 1152
    iget-object v0, p0, Lcom/inject/ToolWindow$RowAdapter;->this$0:Lcom/inject/ToolWindow;

    invoke-static {v0, p1}, Lcom/inject/ToolWindow;->access$200(Lcom/inject/ToolWindow;I)J

    move-result-wide v3

    .line 1153
    iget-object v0, p0, Lcom/inject/ToolWindow$RowAdapter;->this$0:Lcom/inject/ToolWindow;

    invoke-static {v0}, Lcom/inject/ToolWindow;->access$500(Lcom/inject/ToolWindow;)Ljava/util/Set;

    move-result-object v0

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-interface {v0, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    .line 1154
    iget-object v5, p0, Lcom/inject/ToolWindow$RowAdapter;->this$0:Lcom/inject/ToolWindow;

    invoke-static {v5}, Lcom/inject/ToolWindow;->access$2600(Lcom/inject/ToolWindow;)Ljava/util/Map;

    move-result-object v5

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {v5, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    .line 1156
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz v3, :cond_4

    const-string v3, "\u2744 "

    goto :goto_1

    :cond_4
    const-string v3, ""

    :goto_1
    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/inject/ToolWindow$RowAdapter;->this$0:Lcom/inject/ToolWindow;

    invoke-static {v4}, Lcom/inject/ToolWindow;->access$100(Lcom/inject/ToolWindow;)Ljava/util/ArrayList;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1157
    if-eqz v0, :cond_5

    const-string v1, "\u2611"

    goto :goto_2

    :cond_5
    const-string v1, "\u2610"

    :goto_2
    invoke-virtual {p3, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1158
    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/inject/ToolWindow$RowAdapter;->this$0:Lcom/inject/ToolWindow;

    invoke-virtual {v0}, Lcom/inject/ToolWindow;->accent()I

    move-result v0

    goto :goto_3

    :cond_6
    invoke-static {}, Lcom/inject/Ui;->dim()I

    move-result v0

    :goto_3
    invoke-virtual {p3, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1159
    rem-int/2addr p1, v2

    if-nez p1, :cond_7

    invoke-static {}, Lcom/inject/Ui;->panel()I

    move-result p1

    goto :goto_4

    :cond_7
    invoke-static {}, Lcom/inject/Ui;->panelAlt()I

    move-result p1

    :goto_4
    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 1160
    return-object p2

    .line 1145
    :cond_8
    return-object p2
.end method
