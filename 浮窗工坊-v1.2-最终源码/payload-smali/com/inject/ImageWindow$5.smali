.class Lcom/inject/ImageWindow$5;
.super Ljava/lang/Object;
.source "ImageWindow.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/inject/ImageWindow;->build()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private lx:F

.field private ly:F

.field final synthetic this$0:Lcom/inject/ImageWindow;


# direct methods
.method constructor <init>(Lcom/inject/ImageWindow;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 164
    iput-object p1, p0, Lcom/inject/ImageWindow$5;->this$0:Lcom/inject/ImageWindow;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 3

    .line 169
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 v0, 0x1

    packed-switch p1, :pswitch_data_0

    .line 189
    :pswitch_0
    const/4 p1, 0x0

    return p1

    .line 175
    :pswitch_1
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    iget v1, p0, Lcom/inject/ImageWindow$5;->lx:F

    sub-float/2addr p1, v1

    float-to-int p1, p1

    .line 176
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v1

    iget v2, p0, Lcom/inject/ImageWindow$5;->ly:F

    sub-float/2addr v1, v2

    float-to-int v1, v1

    .line 177
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v2

    iput v2, p0, Lcom/inject/ImageWindow$5;->lx:F

    .line 178
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p2

    iput p2, p0, Lcom/inject/ImageWindow$5;->ly:F

    .line 179
    if-nez p1, :cond_0

    if-nez v1, :cond_0

    goto :goto_0

    .line 180
    :cond_0
    iget-object p2, p0, Lcom/inject/ImageWindow$5;->this$0:Lcom/inject/ImageWindow;

    invoke-static {p2}, Lcom/inject/ImageWindow;->access$300(Lcom/inject/ImageWindow;)Landroid/view/WindowManager$LayoutParams;

    move-result-object p2

    iget v2, p2, Landroid/view/WindowManager$LayoutParams;->x:I

    add-int/2addr v2, p1

    iput v2, p2, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 181
    iget-object p1, p0, Lcom/inject/ImageWindow$5;->this$0:Lcom/inject/ImageWindow;

    invoke-static {p1}, Lcom/inject/ImageWindow;->access$300(Lcom/inject/ImageWindow;)Landroid/view/WindowManager$LayoutParams;

    move-result-object p1

    iget p2, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    add-int/2addr p2, v1

    iput p2, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 183
    :try_start_0
    iget-object p1, p0, Lcom/inject/ImageWindow$5;->this$0:Lcom/inject/ImageWindow;

    invoke-static {p1}, Lcom/inject/ImageWindow;->access$500(Lcom/inject/ImageWindow;)Landroid/view/WindowManager;

    move-result-object p1

    iget-object p2, p0, Lcom/inject/ImageWindow$5;->this$0:Lcom/inject/ImageWindow;

    invoke-static {p2}, Lcom/inject/ImageWindow;->access$400(Lcom/inject/ImageWindow;)Landroid/widget/LinearLayout;

    move-result-object p2

    iget-object v1, p0, Lcom/inject/ImageWindow$5;->this$0:Lcom/inject/ImageWindow;

    invoke-static {v1}, Lcom/inject/ImageWindow;->access$300(Lcom/inject/ImageWindow;)Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    invoke-interface {p1, p2, v1}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 185
    goto :goto_0

    .line 184
    :catchall_0
    move-exception p1

    .line 187
    :goto_0
    return v0

    .line 171
    :pswitch_2
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    iput p1, p0, Lcom/inject/ImageWindow$5;->lx:F

    .line 172
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iput p1, p0, Lcom/inject/ImageWindow$5;->ly:F

    .line 173
    return v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method
