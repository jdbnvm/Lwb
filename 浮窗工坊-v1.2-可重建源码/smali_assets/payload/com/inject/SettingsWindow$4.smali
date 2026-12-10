.class Lcom/inject/SettingsWindow$4;
.super Ljava/lang/Object;
.source "SettingsWindow.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/inject/SettingsWindow;->build()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/inject/SettingsWindow;

.field final synthetic val$a:I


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

    .line 158
    iput-object p1, p0, Lcom/inject/SettingsWindow$4;->this$0:Lcom/inject/SettingsWindow;

    iput p2, p0, Lcom/inject/SettingsWindow$4;->val$a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 161
    iget p1, p0, Lcom/inject/SettingsWindow$4;->val$a:I

    sput p1, Lcom/inject/BoSettings;->alpha:I

    .line 162
    iget-object p1, p0, Lcom/inject/SettingsWindow$4;->this$0:Lcom/inject/SettingsWindow;

    invoke-static {p1}, Lcom/inject/SettingsWindow;->access$300(Lcom/inject/SettingsWindow;)V

    .line 163
    return-void
.end method
