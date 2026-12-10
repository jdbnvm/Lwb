.class Lcom/inject/SettingsWindow$9;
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


# direct methods
.method constructor <init>(Lcom/inject/SettingsWindow;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 228
    iput-object p1, p0, Lcom/inject/SettingsWindow$9;->this$0:Lcom/inject/SettingsWindow;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 231
    const/16 p1, 0x38

    sput p1, Lcom/inject/BoSettings;->sizeDp:I

    .line 232
    const/16 p1, 0x64

    sput p1, Lcom/inject/BoSettings;->alpha:I

    .line 233
    const/4 p1, 0x1

    sput-boolean p1, Lcom/inject/BoSettings;->rememberPos:Z

    .line 234
    const/4 v0, 0x0

    sput v0, Lcom/inject/BoSettings;->theme:I

    .line 235
    const/4 v1, 0x2

    const/4 v2, 0x3

    filled-new-array {v0, p1, v1, v2}, [I

    move-result-object p1

    sput-object p1, Lcom/inject/BoSettings;->order:[I

    .line 236
    const/4 p1, -0x1

    sput p1, Lcom/inject/BoSettings;->posX:I

    .line 237
    sput p1, Lcom/inject/BoSettings;->posY:I

    .line 238
    iget-object p1, p0, Lcom/inject/SettingsWindow$9;->this$0:Lcom/inject/SettingsWindow;

    invoke-static {p1}, Lcom/inject/SettingsWindow;->access$300(Lcom/inject/SettingsWindow;)V

    .line 239
    return-void
.end method
