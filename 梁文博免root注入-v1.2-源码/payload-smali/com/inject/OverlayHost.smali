.class final Lcom/inject/OverlayHost;
.super Ljava/lang/Object;


# static fields
.field private static final MAX_ATTEMPTS:I = 0x78

.field private static final POLL_MS:I = 0x2bc

.field private static final RETRY_MS:I = 0x5dc

.field private static final TAG:Ljava/lang/String; = "BOInject"

.field private static sActivity:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/app/Activity;",
            ">;"
        }
    .end annotation
.end field

.field private static sApp:Landroid/content/Context;

.field private static sAppVisible:Z

.field private static sAttempts:I

.field private static sCfg:Lcom/inject/Config;

.field private static sFiles:Lcom/inject/FileWindow;

.field private static sHandler:Landroid/os/Handler;

.field private static sImage:Lcom/inject/ImageWindow;

.field private static sMenu:Lcom/inject/ToolMenuWindow;

.field private static sNet:Lcom/inject/NetWindow;

.field private static sPanel:Lcom/inject/OverlayPanel;

.field private static sPermRequested:Z

.field private static sSettings:Lcom/inject/SettingsWindow;

.field private static sStarted:Z

.field private static sTool:Lcom/inject/ToolWindow;

.field private static sUserHidden:Z


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()V
    .locals 0

    invoke-static {}, Lcom/inject/OverlayHost;->attachWhenAllowed()V

    return-void
.end method

.method static synthetic access$102(Ljava/lang/ref/WeakReference;)Ljava/lang/ref/WeakReference;
    .locals 0

    sput-object p0, Lcom/inject/OverlayHost;->sActivity:Ljava/lang/ref/WeakReference;

    return-object p0
.end method

.method static synthetic access$200()Z
    .locals 1

    sget-boolean v0, Lcom/inject/OverlayHost;->sAppVisible:Z

    return v0
.end method

.method static synthetic access$202(Z)Z
    .locals 0

    sput-boolean p0, Lcom/inject/OverlayHost;->sAppVisible:Z

    return p0
.end method

.method static synthetic access$300()V
    .locals 0

    invoke-static {}, Lcom/inject/OverlayHost;->maybeRequestOverlayPermission()V

    return-void
.end method

.method static synthetic access$400()Lcom/inject/Config;
    .locals 1

    sget-object v0, Lcom/inject/OverlayHost;->sCfg:Lcom/inject/Config;

    return-object v0
.end method

.method static synthetic access$500()V
    .locals 0

    invoke-static {}, Lcom/inject/OverlayHost;->hidePanel()V

    return-void
.end method

.method static synthetic access$600()Z
    .locals 1

    invoke-static {}, Lcom/inject/OverlayHost;->selfProcessVisible()Z

    move-result v0

    return v0
.end method

.method static synthetic access$700()Landroid/os/Handler;
    .locals 1

    sget-object v0, Lcom/inject/OverlayHost;->sHandler:Landroid/os/Handler;

    return-object v0
.end method

.method static applySettings()V
    .locals 5

    sget-object v0, Lcom/inject/OverlayHost;->sSettings:Lcom/inject/SettingsWindow;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/inject/OverlayHost;->sSettings:Lcom/inject/SettingsWindow;

    invoke-virtual {v0}, Lcom/inject/SettingsWindow;->isShown()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    :try_start_0
    sget-object v2, Lcom/inject/OverlayHost;->sPanel:Lcom/inject/OverlayPanel;

    const/4 v3, 0x0

    if-eqz v2, :cond_1

    sget-object v2, Lcom/inject/OverlayHost;->sPanel:Lcom/inject/OverlayPanel;

    invoke-virtual {v2}, Lcom/inject/OverlayPanel;->hide()V

    sput-object v3, Lcom/inject/OverlayHost;->sPanel:Lcom/inject/OverlayPanel;

    :cond_1
    sget-object v2, Lcom/inject/OverlayHost;->sMenu:Lcom/inject/ToolMenuWindow;

    if-eqz v2, :cond_2

    sget-object v2, Lcom/inject/OverlayHost;->sMenu:Lcom/inject/ToolMenuWindow;

    invoke-virtual {v2}, Lcom/inject/ToolMenuWindow;->hide()V

    sput-object v3, Lcom/inject/OverlayHost;->sMenu:Lcom/inject/ToolMenuWindow;

    :cond_2
    sget-object v2, Lcom/inject/OverlayHost;->sTool:Lcom/inject/ToolWindow;

    if-eqz v2, :cond_3

    sget-object v2, Lcom/inject/OverlayHost;->sTool:Lcom/inject/ToolWindow;

    invoke-virtual {v2}, Lcom/inject/ToolWindow;->hide()V

    sput-object v3, Lcom/inject/OverlayHost;->sTool:Lcom/inject/ToolWindow;

    :cond_3
    sget-object v2, Lcom/inject/OverlayHost;->sImage:Lcom/inject/ImageWindow;

    if-eqz v2, :cond_4

    sget-object v2, Lcom/inject/OverlayHost;->sImage:Lcom/inject/ImageWindow;

    invoke-virtual {v2}, Lcom/inject/ImageWindow;->hide()V

    sput-object v3, Lcom/inject/OverlayHost;->sImage:Lcom/inject/ImageWindow;

    :cond_4
    sget-object v2, Lcom/inject/OverlayHost;->sNet:Lcom/inject/NetWindow;

    if-eqz v2, :cond_5

    sget-object v2, Lcom/inject/OverlayHost;->sNet:Lcom/inject/NetWindow;

    invoke-virtual {v2}, Lcom/inject/NetWindow;->hide()V

    sput-object v3, Lcom/inject/OverlayHost;->sNet:Lcom/inject/NetWindow;

    :cond_5
    sget-object v2, Lcom/inject/OverlayHost;->sFiles:Lcom/inject/FileWindow;

    if-eqz v2, :cond_6

    sget-object v2, Lcom/inject/OverlayHost;->sFiles:Lcom/inject/FileWindow;

    invoke-virtual {v2}, Lcom/inject/FileWindow;->hide()V

    sput-object v3, Lcom/inject/OverlayHost;->sFiles:Lcom/inject/FileWindow;

    :cond_6
    sget-object v2, Lcom/inject/OverlayHost;->sSettings:Lcom/inject/SettingsWindow;

    if-eqz v2, :cond_7

    sget-object v2, Lcom/inject/OverlayHost;->sSettings:Lcom/inject/SettingsWindow;

    invoke-virtual {v2}, Lcom/inject/SettingsWindow;->hide()V

    sput-object v3, Lcom/inject/OverlayHost;->sSettings:Lcom/inject/SettingsWindow;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_7
    goto :goto_1

    :catchall_0
    move-exception v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "applySettings: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "BOInject"

    invoke-static {v3, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :goto_1
    sput v1, Lcom/inject/OverlayHost;->sAttempts:I

    if-eqz v0, :cond_8

    invoke-static {}, Lcom/inject/OverlayHost;->openSettings()V

    :cond_8
    sget-object v0, Lcom/inject/OverlayHost;->sCfg:Lcom/inject/Config;

    if-eqz v0, :cond_9

    invoke-static {}, Lcom/inject/OverlayHost;->attachWhenAllowed()V

    :cond_9
    return-void
.end method

.method private static asApplication(Landroid/content/Context;)Landroid/app/Application;
    .locals 2

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    instance-of v1, v0, Landroid/app/Application;

    if-eqz v1, :cond_0

    check-cast v0, Landroid/app/Application;

    return-object v0

    :cond_0
    instance-of v0, p0, Landroid/app/Application;

    if-eqz v0, :cond_1

    check-cast p0, Landroid/app/Application;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :cond_1
    goto :goto_0

    :catchall_0
    move-exception p0

    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private static attachWhenAllowed()V
    .locals 4

    sget-boolean v0, Lcom/inject/OverlayHost;->sUserHidden:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    sget-object v0, Lcom/inject/OverlayHost;->sTool:Lcom/inject/ToolWindow;

    if-eqz v0, :cond_1

    sget-object v0, Lcom/inject/OverlayHost;->sTool:Lcom/inject/ToolWindow;

    invoke-virtual {v0}, Lcom/inject/ToolWindow;->isShown()Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    :cond_1
    sget-object v0, Lcom/inject/OverlayHost;->sImage:Lcom/inject/ImageWindow;

    if-eqz v0, :cond_2

    sget-object v0, Lcom/inject/OverlayHost;->sImage:Lcom/inject/ImageWindow;

    invoke-virtual {v0}, Lcom/inject/ImageWindow;->isShown()Z

    move-result v0

    if-eqz v0, :cond_2

    return-void

    :cond_2
    sget-object v0, Lcom/inject/OverlayHost;->sMenu:Lcom/inject/ToolMenuWindow;

    if-eqz v0, :cond_3

    sget-object v0, Lcom/inject/OverlayHost;->sMenu:Lcom/inject/ToolMenuWindow;

    invoke-virtual {v0}, Lcom/inject/ToolMenuWindow;->isShown()Z

    move-result v0

    if-eqz v0, :cond_3

    return-void

    :cond_3
    sget-object v0, Lcom/inject/OverlayHost;->sNet:Lcom/inject/NetWindow;

    if-eqz v0, :cond_4

    sget-object v0, Lcom/inject/OverlayHost;->sNet:Lcom/inject/NetWindow;

    invoke-virtual {v0}, Lcom/inject/NetWindow;->isShown()Z

    move-result v0

    if-eqz v0, :cond_4

    return-void

    :cond_4
    sget-object v0, Lcom/inject/OverlayHost;->sFiles:Lcom/inject/FileWindow;

    if-eqz v0, :cond_5

    sget-object v0, Lcom/inject/OverlayHost;->sFiles:Lcom/inject/FileWindow;

    invoke-virtual {v0}, Lcom/inject/FileWindow;->isShown()Z

    move-result v0

    if-eqz v0, :cond_5

    return-void

    :cond_5
    sget-object v0, Lcom/inject/OverlayHost;->sSettings:Lcom/inject/SettingsWindow;

    if-eqz v0, :cond_6

    sget-object v0, Lcom/inject/OverlayHost;->sSettings:Lcom/inject/SettingsWindow;

    invoke-virtual {v0}, Lcom/inject/SettingsWindow;->isShown()Z

    move-result v0

    if-eqz v0, :cond_6

    return-void

    :cond_6
    sget-object v0, Lcom/inject/OverlayHost;->sCfg:Lcom/inject/Config;

    iget v0, v0, Lcom/inject/Config;->mode:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_7

    sget-boolean v0, Lcom/inject/OverlayHost;->sAppVisible:Z

    if-nez v0, :cond_7

    return-void

    :cond_7
    sget-object v0, Lcom/inject/OverlayHost;->sPanel:Lcom/inject/OverlayPanel;

    if-eqz v0, :cond_8

    sget-object v0, Lcom/inject/OverlayHost;->sPanel:Lcom/inject/OverlayPanel;

    invoke-virtual {v0}, Lcom/inject/OverlayPanel;->isShown()Z

    move-result v0

    if-eqz v0, :cond_8

    return-void

    :cond_8
    sget-object v0, Lcom/inject/OverlayHost;->sApp:Landroid/content/Context;

    invoke-static {v0}, Lcom/inject/OverlayHost;->canDraw(Landroid/content/Context;)Z

    move-result v0

    const-string v2, "BOInject"

    if-nez v0, :cond_b

    sget v0, Lcom/inject/OverlayHost;->sAttempts:I

    const/16 v3, 0x78

    if-ge v0, v3, :cond_a

    sget v0, Lcom/inject/OverlayHost;->sAttempts:I

    rem-int/lit8 v0, v0, 0x14

    if-nez v0, :cond_9

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "waiting overlay permission, attempts="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v3, Lcom/inject/OverlayHost;->sAttempts:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_9
    sget v0, Lcom/inject/OverlayHost;->sAttempts:I

    add-int/2addr v0, v1

    sput v0, Lcom/inject/OverlayHost;->sAttempts:I

    sget-object v0, Lcom/inject/OverlayHost;->sHandler:Landroid/os/Handler;

    new-instance v1, Lcom/inject/OverlayHost$3;

    invoke-direct {v1}, Lcom/inject/OverlayHost$3;-><init>()V

    const-wide/16 v2, 0x5dc

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_a
    return-void

    :cond_b
    :try_start_0
    sget-object v0, Lcom/inject/OverlayHost;->sPanel:Lcom/inject/OverlayPanel;

    if-nez v0, :cond_c

    new-instance v0, Lcom/inject/OverlayPanel;

    sget-object v1, Lcom/inject/OverlayHost;->sApp:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/inject/OverlayPanel;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/inject/OverlayHost;->sPanel:Lcom/inject/OverlayPanel;

    :cond_c
    sget-object v0, Lcom/inject/OverlayHost;->sPanel:Lcom/inject/OverlayPanel;

    invoke-virtual {v0}, Lcom/inject/OverlayPanel;->show()V

    const-string v0, "overlay shown"

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    const-string v1, "show failed"

    invoke-static {v2, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    sget-object v0, Lcom/inject/OverlayHost;->sHandler:Landroid/os/Handler;

    new-instance v1, Lcom/inject/OverlayHost$4;

    invoke-direct {v1}, Lcom/inject/OverlayHost$4;-><init>()V

    const-wide/16 v2, 0x258

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_0
    return-void
.end method

.method static canDraw(Landroid/content/Context;)Z
    .locals 2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-lt v0, v1, :cond_0

    :try_start_0
    invoke-static {p0}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    move-exception p0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method static closeFiles()V
    .locals 3

    :try_start_0
    sget-object v0, Lcom/inject/OverlayHost;->sFiles:Lcom/inject/FileWindow;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/inject/OverlayHost;->sFiles:Lcom/inject/FileWindow;

    invoke-virtual {v0}, Lcom/inject/FileWindow;->hide()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    goto :goto_0

    :catchall_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "close files: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "BOInject"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    sget-object v0, Lcom/inject/OverlayHost;->sCfg:Lcom/inject/Config;

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/inject/OverlayHost;->attachWhenAllowed()V

    :cond_1
    return-void
.end method

.method static closeImage()V
    .locals 3

    :try_start_0
    sget-object v0, Lcom/inject/OverlayHost;->sImage:Lcom/inject/ImageWindow;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/inject/OverlayHost;->sImage:Lcom/inject/ImageWindow;

    invoke-virtual {v0}, Lcom/inject/ImageWindow;->hide()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    goto :goto_0

    :catchall_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "close image: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "BOInject"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    sget-object v0, Lcom/inject/OverlayHost;->sCfg:Lcom/inject/Config;

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/inject/OverlayHost;->attachWhenAllowed()V

    :cond_1
    return-void
.end method

.method static closeMenu()V
    .locals 3

    :try_start_0
    sget-object v0, Lcom/inject/OverlayHost;->sMenu:Lcom/inject/ToolMenuWindow;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/inject/OverlayHost;->sMenu:Lcom/inject/ToolMenuWindow;

    invoke-virtual {v0}, Lcom/inject/ToolMenuWindow;->hide()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    goto :goto_0

    :catchall_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "close menu: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "BOInject"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    sget-object v0, Lcom/inject/OverlayHost;->sCfg:Lcom/inject/Config;

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/inject/OverlayHost;->attachWhenAllowed()V

    :cond_1
    return-void
.end method

.method static closeNet()V
    .locals 3

    :try_start_0
    sget-object v0, Lcom/inject/OverlayHost;->sNet:Lcom/inject/NetWindow;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/inject/OverlayHost;->sNet:Lcom/inject/NetWindow;

    invoke-virtual {v0}, Lcom/inject/NetWindow;->hide()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    goto :goto_0

    :catchall_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "close net: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "BOInject"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    sget-object v0, Lcom/inject/OverlayHost;->sCfg:Lcom/inject/Config;

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/inject/OverlayHost;->attachWhenAllowed()V

    :cond_1
    return-void
.end method

.method static closeSettings()V
    .locals 3

    :try_start_0
    sget-object v0, Lcom/inject/OverlayHost;->sSettings:Lcom/inject/SettingsWindow;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/inject/OverlayHost;->sSettings:Lcom/inject/SettingsWindow;

    invoke-virtual {v0}, Lcom/inject/SettingsWindow;->hide()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    goto :goto_0

    :catchall_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "close settings: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "BOInject"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    sget-object v0, Lcom/inject/OverlayHost;->sCfg:Lcom/inject/Config;

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/inject/OverlayHost;->attachWhenAllowed()V

    :cond_1
    return-void
.end method

.method static closeTool()V
    .locals 3

    :try_start_0
    sget-object v0, Lcom/inject/OverlayHost;->sTool:Lcom/inject/ToolWindow;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/inject/OverlayHost;->sTool:Lcom/inject/ToolWindow;

    invoke-virtual {v0}, Lcom/inject/ToolWindow;->hide()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    goto :goto_0

    :catchall_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "close tool: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "BOInject"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    sget-object v0, Lcom/inject/OverlayHost;->sCfg:Lcom/inject/Config;

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/inject/OverlayHost;->attachWhenAllowed()V

    :cond_1
    return-void
.end method

.method static currentActivity()Landroid/app/Activity;
    .locals 1

    sget-object v0, Lcom/inject/OverlayHost;->sActivity:Ljava/lang/ref/WeakReference;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/inject/OverlayHost;->sActivity:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    :goto_0
    return-object v0
.end method

.method private static hidePanel()V
    .locals 3

    sget-object v0, Lcom/inject/OverlayHost;->sPanel:Lcom/inject/OverlayPanel;

    if-eqz v0, :cond_0

    :try_start_0
    sget-object v0, Lcom/inject/OverlayHost;->sPanel:Lcom/inject/OverlayPanel;

    invoke-virtual {v0}, Lcom/inject/OverlayPanel;->hide()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "hide: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "BOInject"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    :goto_0
    return-void
.end method

.method private static maybeRequestOverlayPermission()V
    .locals 6

    const-string v0, "android.settings.action.MANAGE_OVERLAY_PERMISSION"

    const-string v1, "BOInject"

    sget-boolean v2, Lcom/inject/OverlayHost;->sPermRequested:Z

    if-eqz v2, :cond_0

    return-void

    :cond_0
    sget-object v2, Lcom/inject/OverlayHost;->sApp:Landroid/content/Context;

    invoke-static {v2}, Lcom/inject/OverlayHost;->canDraw(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_1

    return-void

    :cond_1
    const/4 v2, 0x1

    sput-boolean v2, Lcom/inject/OverlayHost;->sPermRequested:Z

    const/high16 v2, 0x10000000

    :try_start_0
    new-instance v3, Landroid/content/Intent;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "package:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    sget-object v5, Lcom/inject/OverlayHost;->sApp:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    invoke-direct {v3, v0, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {v3, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    sget-object v4, Lcom/inject/OverlayHost;->sApp:Landroid/content/Context;

    invoke-virtual {v4, v3}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    const-string v3, "auto request overlay permission"

    invoke-static {v1, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v3

    const-string v4, "auto request failed"

    invoke-static {v1, v4, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :try_start_1
    sget-object v3, Lcom/inject/OverlayHost;->sApp:Landroid/content/Context;

    new-instance v4, Landroid/content/Intent;

    invoke-direct {v4, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    const-string v2, "auto request fallback failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    return-void
.end method

.method static onUserHidden()V
    .locals 2

    const/4 v0, 0x1

    sput-boolean v0, Lcom/inject/OverlayHost;->sUserHidden:Z

    const/4 v0, 0x0

    sput-object v0, Lcom/inject/OverlayHost;->sPanel:Lcom/inject/OverlayPanel;

    const-string v0, "BOInject"

    const-string v1, "hidden by user"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method static openFiles()V
    .locals 3

    :try_start_0
    sget-object v0, Lcom/inject/OverlayHost;->sFiles:Lcom/inject/FileWindow;

    if-nez v0, :cond_0

    new-instance v0, Lcom/inject/FileWindow;

    sget-object v1, Lcom/inject/OverlayHost;->sApp:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/inject/FileWindow;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/inject/OverlayHost;->sFiles:Lcom/inject/FileWindow;

    :cond_0
    sget-object v0, Lcom/inject/OverlayHost;->sFiles:Lcom/inject/FileWindow;

    invoke-virtual {v0}, Lcom/inject/FileWindow;->show()V

    sget-object v0, Lcom/inject/OverlayHost;->sFiles:Lcom/inject/FileWindow;

    invoke-virtual {v0}, Lcom/inject/FileWindow;->isShown()Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object v0, Lcom/inject/OverlayHost;->sPanel:Lcom/inject/OverlayPanel;

    if-eqz v0, :cond_1

    sget-object v0, Lcom/inject/OverlayHost;->sPanel:Lcom/inject/OverlayPanel;

    invoke-virtual {v0}, Lcom/inject/OverlayPanel;->hide()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    goto :goto_0

    :catchall_0
    move-exception v0

    const-string v1, "BOInject"

    const-string v2, "open files failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    return-void
.end method

.method static openImage()V
    .locals 3

    :try_start_0
    sget-object v0, Lcom/inject/OverlayHost;->sImage:Lcom/inject/ImageWindow;

    if-nez v0, :cond_0

    new-instance v0, Lcom/inject/ImageWindow;

    sget-object v1, Lcom/inject/OverlayHost;->sApp:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/inject/ImageWindow;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/inject/OverlayHost;->sImage:Lcom/inject/ImageWindow;

    :cond_0
    sget-object v0, Lcom/inject/OverlayHost;->sImage:Lcom/inject/ImageWindow;

    invoke-virtual {v0}, Lcom/inject/ImageWindow;->show()V

    sget-object v0, Lcom/inject/OverlayHost;->sImage:Lcom/inject/ImageWindow;

    invoke-virtual {v0}, Lcom/inject/ImageWindow;->isShown()Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object v0, Lcom/inject/OverlayHost;->sPanel:Lcom/inject/OverlayPanel;

    if-eqz v0, :cond_1

    sget-object v0, Lcom/inject/OverlayHost;->sPanel:Lcom/inject/OverlayPanel;

    invoke-virtual {v0}, Lcom/inject/OverlayPanel;->hide()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    goto :goto_0

    :catchall_0
    move-exception v0

    const-string v1, "BOInject"

    const-string v2, "open image failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    return-void
.end method

.method static openMenu()V
    .locals 3

    :try_start_0
    sget-object v0, Lcom/inject/OverlayHost;->sMenu:Lcom/inject/ToolMenuWindow;

    if-nez v0, :cond_0

    new-instance v0, Lcom/inject/ToolMenuWindow;

    sget-object v1, Lcom/inject/OverlayHost;->sApp:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/inject/ToolMenuWindow;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/inject/OverlayHost;->sMenu:Lcom/inject/ToolMenuWindow;

    :cond_0
    sget-object v0, Lcom/inject/OverlayHost;->sMenu:Lcom/inject/ToolMenuWindow;

    invoke-virtual {v0}, Lcom/inject/ToolMenuWindow;->show()V

    sget-object v0, Lcom/inject/OverlayHost;->sMenu:Lcom/inject/ToolMenuWindow;

    invoke-virtual {v0}, Lcom/inject/ToolMenuWindow;->isShown()Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object v0, Lcom/inject/OverlayHost;->sPanel:Lcom/inject/OverlayPanel;

    if-eqz v0, :cond_1

    sget-object v0, Lcom/inject/OverlayHost;->sPanel:Lcom/inject/OverlayPanel;

    invoke-virtual {v0}, Lcom/inject/OverlayPanel;->hide()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    goto :goto_0

    :catchall_0
    move-exception v0

    const-string v1, "BOInject"

    const-string v2, "open menu failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    return-void
.end method

.method static openNet()V
    .locals 3

    :try_start_0
    sget-object v0, Lcom/inject/OverlayHost;->sNet:Lcom/inject/NetWindow;

    if-nez v0, :cond_0

    new-instance v0, Lcom/inject/NetWindow;

    sget-object v1, Lcom/inject/OverlayHost;->sApp:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/inject/NetWindow;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/inject/OverlayHost;->sNet:Lcom/inject/NetWindow;

    :cond_0
    sget-object v0, Lcom/inject/OverlayHost;->sNet:Lcom/inject/NetWindow;

    invoke-virtual {v0}, Lcom/inject/NetWindow;->show()V

    sget-object v0, Lcom/inject/OverlayHost;->sNet:Lcom/inject/NetWindow;

    invoke-virtual {v0}, Lcom/inject/NetWindow;->isShown()Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object v0, Lcom/inject/OverlayHost;->sPanel:Lcom/inject/OverlayPanel;

    if-eqz v0, :cond_1

    sget-object v0, Lcom/inject/OverlayHost;->sPanel:Lcom/inject/OverlayPanel;

    invoke-virtual {v0}, Lcom/inject/OverlayPanel;->hide()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    goto :goto_0

    :catchall_0
    move-exception v0

    const-string v1, "BOInject"

    const-string v2, "open net failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    return-void
.end method

.method static openSettings()V
    .locals 3

    :try_start_0
    sget-object v0, Lcom/inject/OverlayHost;->sSettings:Lcom/inject/SettingsWindow;

    if-nez v0, :cond_0

    new-instance v0, Lcom/inject/SettingsWindow;

    sget-object v1, Lcom/inject/OverlayHost;->sApp:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/inject/SettingsWindow;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/inject/OverlayHost;->sSettings:Lcom/inject/SettingsWindow;

    :cond_0
    sget-object v0, Lcom/inject/OverlayHost;->sSettings:Lcom/inject/SettingsWindow;

    invoke-virtual {v0}, Lcom/inject/SettingsWindow;->show()V

    sget-object v0, Lcom/inject/OverlayHost;->sSettings:Lcom/inject/SettingsWindow;

    invoke-virtual {v0}, Lcom/inject/SettingsWindow;->isShown()Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object v0, Lcom/inject/OverlayHost;->sPanel:Lcom/inject/OverlayPanel;

    if-eqz v0, :cond_1

    sget-object v0, Lcom/inject/OverlayHost;->sPanel:Lcom/inject/OverlayPanel;

    invoke-virtual {v0}, Lcom/inject/OverlayPanel;->hide()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    goto :goto_0

    :catchall_0
    move-exception v0

    const-string v1, "BOInject"

    const-string v2, "open settings failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    return-void
.end method

.method static openTool()V
    .locals 3

    :try_start_0
    sget-object v0, Lcom/inject/OverlayHost;->sTool:Lcom/inject/ToolWindow;

    if-nez v0, :cond_0

    new-instance v0, Lcom/inject/ToolWindow;

    sget-object v1, Lcom/inject/OverlayHost;->sApp:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/inject/ToolWindow;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/inject/OverlayHost;->sTool:Lcom/inject/ToolWindow;

    :cond_0
    sget-object v0, Lcom/inject/OverlayHost;->sTool:Lcom/inject/ToolWindow;

    invoke-virtual {v0}, Lcom/inject/ToolWindow;->show()V

    sget-object v0, Lcom/inject/OverlayHost;->sTool:Lcom/inject/ToolWindow;

    invoke-virtual {v0}, Lcom/inject/ToolWindow;->isShown()Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object v0, Lcom/inject/OverlayHost;->sPanel:Lcom/inject/OverlayPanel;

    if-eqz v0, :cond_1

    sget-object v0, Lcom/inject/OverlayHost;->sPanel:Lcom/inject/OverlayPanel;

    invoke-virtual {v0}, Lcom/inject/OverlayPanel;->hide()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    goto :goto_0

    :catchall_0
    move-exception v0

    const-string v1, "BOInject"

    const-string v2, "open tool failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    return-void
.end method

.method private static registerLifecycle()V
    .locals 4

    sget-object v0, Lcom/inject/OverlayHost;->sApp:Landroid/content/Context;

    invoke-static {v0}, Lcom/inject/OverlayHost;->asApplication(Landroid/content/Context;)Landroid/app/Application;

    move-result-object v0

    const/4 v1, 0x1

    const-string v2, "BOInject"

    if-nez v0, :cond_1

    const-string v0, "no Application, fallback"

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    sget-object v0, Lcom/inject/OverlayHost;->sCfg:Lcom/inject/Config;

    iget v0, v0, Lcom/inject/Config;->mode:I

    if-ne v0, v1, :cond_0

    invoke-static {}, Lcom/inject/OverlayHost;->startImportancePoll()V

    :cond_0
    return-void

    :cond_1
    :try_start_0
    new-instance v3, Lcom/inject/OverlayHost$2;

    invoke-direct {v3}, Lcom/inject/OverlayHost$2;-><init>()V

    invoke-virtual {v0, v3}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    const-string v0, "lifecycle callbacks registered"

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    const-string v3, "register lifecycle failed"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    sget-object v0, Lcom/inject/OverlayHost;->sCfg:Lcom/inject/Config;

    iget v0, v0, Lcom/inject/Config;->mode:I

    if-ne v0, v1, :cond_2

    invoke-static {}, Lcom/inject/OverlayHost;->startImportancePoll()V

    :cond_2
    :goto_0
    return-void
.end method

.method private static selfProcessVisible()Z
    .locals 5

    const/4 v0, 0x0

    :try_start_0
    sget-object v1, Lcom/inject/OverlayHost;->sApp:Landroid/content/Context;

    const-string v2, "activity"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/ActivityManager;

    if-nez v1, :cond_0

    return v0

    :cond_0
    invoke-virtual {v1}, Landroid/app/ActivityManager;->getRunningAppProcesses()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/ActivityManager$RunningAppProcessInfo;

    iget v3, v2, Landroid/app/ActivityManager$RunningAppProcessInfo;->pid:I

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v4

    if-ne v3, v4, :cond_2

    iget v1, v2, Landroid/app/ActivityManager$RunningAppProcessInfo;->importance:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 v2, 0xc8

    if-gt v1, v2, :cond_1

    const/4 v0, 0x1

    :cond_1
    return v0

    :cond_2
    goto :goto_0

    :cond_3
    goto :goto_1

    :catchall_0
    move-exception v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "importance: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "BOInject"

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :goto_1
    return v0
.end method

.method static start(Landroid/content/Context;)V
    .locals 2

    sget-boolean v0, Lcom/inject/OverlayHost;->sStarted:Z

    const-string v1, "BOInject"

    if-eqz v0, :cond_0

    const-string p0, "already started"

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    const/4 v0, 0x1

    sput-boolean v0, Lcom/inject/OverlayHost;->sStarted:Z

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    :cond_1
    sput-object p0, Lcom/inject/OverlayHost;->sApp:Landroid/content/Context;

    new-instance p0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object p0, Lcom/inject/OverlayHost;->sHandler:Landroid/os/Handler;

    sget-object p0, Lcom/inject/OverlayHost;->sApp:Landroid/content/Context;

    invoke-static {p0}, Lcom/inject/Config;->read(Landroid/content/Context;)Lcom/inject/Config;

    move-result-object p0

    sput-object p0, Lcom/inject/OverlayHost;->sCfg:Lcom/inject/Config;

    sget-object p0, Lcom/inject/OverlayHost;->sApp:Landroid/content/Context;

    invoke-static {p0}, Lcom/inject/BoSettings;->load(Landroid/content/Context;)V

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "start mode="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-object v0, Lcom/inject/OverlayHost;->sCfg:Lcom/inject/Config;

    iget v0, v0, Lcom/inject/Config;->mode:I

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " canDraw="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-object v0, Lcom/inject/OverlayHost;->sApp:Landroid/content/Context;

    invoke-static {v0}, Lcom/inject/OverlayHost;->canDraw(Landroid/content/Context;)Z

    move-result v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, Lcom/inject/OverlayHost;->registerLifecycle()V

    sget-object p0, Lcom/inject/OverlayHost;->sCfg:Lcom/inject/Config;

    iget p0, p0, Lcom/inject/Config;->mode:I

    if-nez p0, :cond_2

    sget-object p0, Lcom/inject/OverlayHost;->sHandler:Landroid/os/Handler;

    new-instance v0, Lcom/inject/OverlayHost$1;

    invoke-direct {v0}, Lcom/inject/OverlayHost$1;-><init>()V

    invoke-virtual {p0, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_2
    return-void
.end method

.method private static startImportancePoll()V
    .locals 2

    sget-object v0, Lcom/inject/OverlayHost;->sHandler:Landroid/os/Handler;

    new-instance v1, Lcom/inject/OverlayHost$5;

    invoke-direct {v1}, Lcom/inject/OverlayHost$5;-><init>()V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
