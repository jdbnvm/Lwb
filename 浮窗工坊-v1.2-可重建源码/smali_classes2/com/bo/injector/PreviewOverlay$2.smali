.class Lcom/bo/injector/PreviewOverlay$2;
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

    .line 184
    iput-object p1, p0, Lcom/bo/injector/PreviewOverlay$2;->this$0:Lcom/bo/injector/PreviewOverlay;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 187
    iget-object p1, p0, Lcom/bo/injector/PreviewOverlay$2;->this$0:Lcom/bo/injector/PreviewOverlay;

    invoke-static {p1}, Lcom/bo/injector/PreviewOverlay;->-$$Nest$fgetlight(Lcom/bo/injector/PreviewOverlay;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-static {p1, v0}, Lcom/bo/injector/PreviewOverlay;->-$$Nest$fputlight(Lcom/bo/injector/PreviewOverlay;Z)V

    .line 188
    iget-object p0, p0, Lcom/bo/injector/PreviewOverlay$2;->this$0:Lcom/bo/injector/PreviewOverlay;

    invoke-static {p0}, Lcom/bo/injector/PreviewOverlay;->-$$Nest$mstyleMenu(Lcom/bo/injector/PreviewOverlay;)V

    return-void
.end method
