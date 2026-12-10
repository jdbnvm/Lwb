.class Lcom/inject/SettingsWindow$11;
.super Ljava/lang/Object;
.source "SettingsWindow.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/inject/SettingsWindow;->rebuildOrder()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/inject/SettingsWindow;

.field final synthetic val$pos:I


# direct methods
.method constructor <init>(Lcom/inject/SettingsWindow;I)V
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

    .line 310
    iput-object p1, p0, Lcom/inject/SettingsWindow$11;->this$0:Lcom/inject/SettingsWindow;

    iput p2, p0, Lcom/inject/SettingsWindow$11;->val$pos:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 313
    iget-object p1, p0, Lcom/inject/SettingsWindow$11;->this$0:Lcom/inject/SettingsWindow;

    iget v0, p0, Lcom/inject/SettingsWindow$11;->val$pos:I

    iget v1, p0, Lcom/inject/SettingsWindow$11;->val$pos:I

    add-int/lit8 v1, v1, -0x1

    invoke-static {p1, v0, v1}, Lcom/inject/SettingsWindow;->access$600(Lcom/inject/SettingsWindow;II)V

    .line 314
    return-void
.end method
