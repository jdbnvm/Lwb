.class final Lcom/inject/Layout2;
.super Ljava/lang/Object;


# instance fields
.field final controls:Landroid/widget/LinearLayout;

.field final listParent:Landroid/widget/LinearLayout;

.field final root:Landroid/widget/LinearLayout;


# direct methods
.method constructor <init>(Landroid/content/Context;Z)V
    .locals 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/inject/Layout2;->root:Landroid/widget/LinearLayout;

    const/4 v0, 0x1

    if-eqz p2, :cond_0

    iget-object p2, p0, Lcom/inject/Layout2;->root:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {p2, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance p2, Landroid/widget/ScrollView;

    invoke-direct {p2, p1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {p2, v2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v0, 0x3f800000    # 1.0f

    const/4 v4, -0x1

    invoke-direct {p1, v1, v4, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const v5, 0x3f99999a    # 1.2f

    invoke-direct {v0, v1, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    iget-object v1, p0, Lcom/inject/Layout2;->root:Landroid/widget/LinearLayout;

    invoke-virtual {v1, p2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object p1, p0, Lcom/inject/Layout2;->root:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iput-object v2, p0, Lcom/inject/Layout2;->controls:Landroid/widget/LinearLayout;

    iput-object v3, p0, Lcom/inject/Layout2;->listParent:Landroid/widget/LinearLayout;

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/inject/Layout2;->root:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object p1, p0, Lcom/inject/Layout2;->root:Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcom/inject/Layout2;->controls:Landroid/widget/LinearLayout;

    iget-object p1, p0, Lcom/inject/Layout2;->root:Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcom/inject/Layout2;->listParent:Landroid/widget/LinearLayout;

    :goto_0
    return-void
.end method
