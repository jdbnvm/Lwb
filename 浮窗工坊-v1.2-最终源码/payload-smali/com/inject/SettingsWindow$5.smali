.class Lcom/inject/SettingsWindow$5;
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

    .line 173
    iput-object p1, p0, Lcom/inject/SettingsWindow$5;->this$0:Lcom/inject/SettingsWindow;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 176
    const/4 p1, 0x1

    sput-boolean p1, Lcom/inject/BoSettings;->rememberPos:Z

    .line 177
    iget-object p1, p0, Lcom/inject/SettingsWindow$5;->this$0:Lcom/inject/SettingsWindow;

    invoke-static {p1}, Lcom/inject/SettingsWindow;->access$300(Lcom/inject/SettingsWindow;)V

    .line 178
    return-void
.end method
