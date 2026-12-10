.class Lcom/inject/SettingsWindow$9;
.super Ljava/lang/Object;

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

    iput-object p1, p0, Lcom/inject/SettingsWindow$9;->this$0:Lcom/inject/SettingsWindow;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    const/16 p1, 0x38

    sput p1, Lcom/inject/BoSettings;->sizeDp:I

    const/16 p1, 0x64

    sput p1, Lcom/inject/BoSettings;->alpha:I

    const/4 p1, 0x1

    sput-boolean p1, Lcom/inject/BoSettings;->rememberPos:Z

    const/4 v0, 0x0

    sput v0, Lcom/inject/BoSettings;->theme:I

    const/4 v1, 0x2

    const/4 v2, 0x3

    filled-new-array {v0, p1, v1, v2}, [I

    move-result-object p1

    sput-object p1, Lcom/inject/BoSettings;->order:[I

    const/4 p1, -0x1

    sput p1, Lcom/inject/BoSettings;->posX:I

    sput p1, Lcom/inject/BoSettings;->posY:I

    iget-object p1, p0, Lcom/inject/SettingsWindow$9;->this$0:Lcom/inject/SettingsWindow;

    invoke-static {p1}, Lcom/inject/SettingsWindow;->access$300(Lcom/inject/SettingsWindow;)V

    return-void
.end method
