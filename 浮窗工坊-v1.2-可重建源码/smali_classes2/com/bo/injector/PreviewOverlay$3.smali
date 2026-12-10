.class Lcom/bo/injector/PreviewOverlay$3;
.super Ljava/lang/Object;
.source "PreviewOverlay.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bo/injector/PreviewOverlay;->buildMenu()Landroid/widget/LinearLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/bo/injector/PreviewOverlay;


# direct methods
.method constructor <init>(Lcom/bo/injector/PreviewOverlay;)V
    .locals 0

    .line 194
    iput-object p1, p0, Lcom/bo/injector/PreviewOverlay$3;->this$0:Lcom/bo/injector/PreviewOverlay;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 197
    iget-object p0, p0, Lcom/bo/injector/PreviewOverlay$3;->this$0:Lcom/bo/injector/PreviewOverlay;

    invoke-virtual {p0}, Lcom/bo/injector/PreviewOverlay;->hide()V

    return-void
.end method
