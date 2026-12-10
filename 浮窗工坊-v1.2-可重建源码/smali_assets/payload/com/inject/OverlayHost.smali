.class final Lcom/inject/OverlayHost;
.super Ljava/lang/Object;
.source "OverlayHost.java"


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

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()V
    .locals 0

    .line 21
    invoke-static {}, Lcom/inject/OverlayHost;->attachWhenAllowed()V

    return-void
.end method

.method static synthetic access$102(Ljava/lang/ref/WeakReference;)Ljava/lang/ref/WeakReference;
    .locals 0

    .line 21
    sput-object p0, Lcom/inject/OverlayHost;->sActivity:Ljava/lang/ref/WeakReference;

    return-object p0
.end method

.method static synthetic access$200()Z
    .locals 1

    .line 21
    sget-boolean v0, Lcom/inject/OverlayHost;->sAppVisible:Z

    return v0
.end method

.method static synthetic access$202(Z)Z
    .locals 0

    .line 21
    sput-boolean p0, Lcom/inject/OverlayHost;->sAppVisible:Z

    return p0
.end method

.method static synthetic access$300()V
    .locals 0

    .line 21
    invoke-static {}, Lcom/inject/OverlayHost;->maybeRequestOverlayPermission()V

    return-void
.end method

.method static synthetic access$400()Lcom/inject/Config;
    .locals 1

    .line 21
    sget-object v0, Lcom/inject/OverlayHost;->sCfg:Lcom/inject/Config;

    return-object v0
.end method

.method static synthetic access$500()V
    .locals 0

    .line 21
    invoke-static {}, Lcom/inject/OverlayHost;->hidePanel()V

    return-void
.end method

.method static synthetic access$600()Z
    .locals 1

    .line 21
    invoke-static {}, Lcom/inject/OverlayHost;->selfProcessVisible()Z

    move-result v0

    return v0
.end method

.method static synthetic access$700()Landroid/os/Handler;
    .locals 1

    .line 21
    sget-object v0, Lcom/inject/OverlayHost;->sHandler:Landroid/os/Handler;

    return-object v0
.end method

.method static applySettings()V
    .locals 5

    .line 287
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

    .line 289
    :goto_0
    :try_start_0
    sget-object v2, Lcom/inject/OverlayHost;->sPanel:Lcom/inject/OverlayPanel;

    const/4 v3, 0x0

    if-eqz v2, :cond_1

    .line 290
    sget-object v2, Lcom/inject/OverlayHost;->sPanel:Lcom/inject/OverlayPanel;

    invoke-virtual {v2}, Lcom/inject/OverlayPanel;->hide()V

    .line 291
    sput-object v3, Lcom/inject/OverlayHost;->sPanel:Lcom/inject/OverlayPanel;

    .line 293
    :cond_1
    sget-object v2, Lcom/inject/OverlayHost;->sMenu:Lcom/inject/ToolMenuWindow;

    if-eqz v2, :cond_2

    .line 294
    sget-object v2, Lcom/inject/OverlayHost;->sMenu:Lcom/inject/ToolMenuWindow;

    invoke-virtual {v2}, Lcom/inject/ToolMenuWindow;->hide()V

    .line 295
    sput-object v3, Lcom/inject/OverlayHost;->sMenu:Lcom/inject/ToolMenuWindow;

    .line 297
    :cond_2
    sget-object v2, Lcom/inject/OverlayHost;->sTool:Lcom/inject/ToolWindow;

    if-eqz v2, :cond_3

    .line 298
    sget-object v2, Lcom/inject/OverlayHost;->sTool:Lcom/inject/ToolWindow;

    invoke-virtual {v2}, Lcom/inject/ToolWindow;->hide()V

    .line 299
    sput-object v3, Lcom/inject/OverlayHost;->sTool:Lcom/inject/ToolWindow;

    .line 301
    :cond_3
    sget-object v2, Lcom/inject/OverlayHost;->sImage:Lcom/inject/ImageWindow;

    if-eqz v2, :cond_4

    .line 302
    sget-object v2, Lcom/inject/OverlayHost;->sImage:Lcom/inject/ImageWindow;

    invoke-virtual {v2}, Lcom/inject/ImageWindow;->hide()V

    .line 303
    sput-object v3, Lcom/inject/OverlayHost;->sImage:Lcom/inject/ImageWindow;

    .line 305
    :cond_4
    sget-object v2, Lcom/inject/OverlayHost;->sNet:Lcom/inject/NetWindow;

    if-eqz v2, :cond_5

    .line 306
    sget-object v2, Lcom/inject/OverlayHost;->sNet:Lcom/inject/NetWindow;

    invoke-virtual {v2}, Lcom/inject/NetWindow;->hide()V

    .line 307
    sput-object v3, Lcom/inject/OverlayHost;->sNet:Lcom/inject/NetWindow;

    .line 309
    :cond_5
    sget-object v2, Lcom/inject/OverlayHost;->sFiles:Lcom/inject/FileWindow;

    if-eqz v2, :cond_6

    .line 310
    sget-object v2, Lcom/inject/OverlayHost;->sFiles:Lcom/inject/FileWindow;

    invoke-virtual {v2}, Lcom/inject/FileWindow;->hide()V

    .line 311
    sput-object v3, Lcom/inject/OverlayHost;->sFiles:Lcom/inject/FileWindow;

    .line 313
    :cond_6
    sget-object v2, Lcom/inject/OverlayHost;->sSettings:Lcom/inject/SettingsWindow;

    if-eqz v2, :cond_7

    .line 314
    sget-object v2, Lcom/inject/OverlayHost;->sSettings:Lcom/inject/SettingsWindow;

    invoke-virtual {v2}, Lcom/inject/SettingsWindow;->hide()V

    .line 315
    sput-object v3, Lcom/inject/OverlayHost;->sSettings:Lcom/inject/SettingsWindow;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 319
    :cond_7
    goto :goto_1

    .line 317
    :catchall_0
    move-exception v2

    .line 318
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

    .line 320
    :goto_1
    sput v1, Lcom/inject/OverlayHost;->sAttempts:I

    .line 321
    if-eqz v0, :cond_8

    .line 322
    invoke-static {}, Lcom/inject/OverlayHost;->openSettings()V

    .line 324
    :cond_8
    sget-object v0, Lcom/inject/OverlayHost;->sCfg:Lcom/inject/Config;

    if-eqz v0, :cond_9

    invoke-static {}, Lcom/inject/OverlayHost;->attachWhenAllowed()V

    .line 325
    :cond_9
    return-void
.end method

.method private static asApplication(Landroid/content/Context;)Landroid/app/Application;
    .locals 2

    .line 162
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 163
    instance-of v1, v0, Landroid/app/Application;

    if-eqz v1, :cond_0

    check-cast v0, Landroid/app/Application;

    return-object v0

    .line 164
    :cond_0
    instance-of v0, p0, Landroid/app/Application;

    if-eqz v0, :cond_1

    check-cast p0, Landroid/app/Application;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 166
    :cond_1
    goto :goto_0

    .line 165
    :catchall_0
    move-exception p0

    .line 167
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private static attachWhenAllowed()V
    .locals 4

    .line 173
    sget-boolean v0, Lcom/inject/OverlayHost;->sUserHidden:Z

    if-eqz v0, :cond_0

    return-void

    .line 174
    :cond_0
    sget-object v0, Lcom/inject/OverlayHost;->sTool:Lcom/inject/ToolWindow;

    if-eqz v0, :cond_1

    sget-object v0, Lcom/inject/OverlayHost;->sTool:Lcom/inject/ToolWindow;

    invoke-virtual {v0}, Lcom/inject/ToolWindow;->isShown()Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    .line 175
    :cond_1
    sget-object v0, Lcom/inject/OverlayHost;->sImage:Lcom/inject/ImageWindow;

    if-eqz v0, :cond_2

    sget-object v0, Lcom/inject/OverlayHost;->sImage:Lcom/inject/ImageWindow;

    invoke-virtual {v0}, Lcom/inject/ImageWindow;->isShown()Z

    move-result v0

    if-eqz v0, :cond_2

    return-void

    .line 176
    :cond_2
    sget-object v0, Lcom/inject/OverlayHost;->sMenu:Lcom/inject/ToolMenuWindow;

    if-eqz v0, :cond_3

    sget-object v0, Lcom/inject/OverlayHost;->sMenu:Lcom/inject/ToolMenuWindow;

    invoke-virtual {v0}, Lcom/inject/ToolMenuWindow;->isShown()Z

    move-result v0

    if-eqz v0, :cond_3

    return-void

    .line 177
    :cond_3
    sget-object v0, Lcom/inject/OverlayHost;->sNet:Lcom/inject/NetWindow;

    if-eqz v0, :cond_4

    sget-object v0, Lcom/inject/OverlayHost;->sNet:Lcom/inject/NetWindow;

    invoke-virtual {v0}, Lcom/inject/NetWindow;->isShown()Z

    move-result v0

    if-eqz v0, :cond_4

    return-void

    .line 178
    :cond_4
    sget-object v0, Lcom/inject/OverlayHost;->sFiles:Lcom/inject/FileWindow;

    if-eqz v0, :cond_5

    sget-object v0, Lcom/inject/OverlayHost;->sFiles:Lcom/inject/FileWindow;

    invoke-virtual {v0}, Lcom/inject/FileWindow;->isShown()Z

    move-result v0

    if-eqz v0, :cond_5

    return-void

    .line 179
    :cond_5
    sget-object v0, Lcom/inject/OverlayHost;->sSettings:Lcom/inject/SettingsWindow;

    if-eqz v0, :cond_6

    sget-object v0, Lcom/inject/OverlayHost;->sSettings:Lcom/inject/SettingsWindow;

    invoke-virtual {v0}, Lcom/inject/SettingsWindow;->isShown()Z

    move-result v0

    if-eqz v0, :cond_6

    return-void

    .line 180
    :cond_6
    sget-object v0, Lcom/inject/OverlayHost;->sCfg:Lcom/inject/Config;

    iget v0, v0, Lcom/inject/Config;->mode:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_7

    sget-boolean v0, Lcom/inject/OverlayHost;->sAppVisible:Z

    if-nez v0, :cond_7

    return-void

    .line 181
    :cond_7
    sget-object v0, Lcom/inject/OverlayHost;->sPanel:Lcom/inject/OverlayPanel;

    if-eqz v0, :cond_8

    sget-object v0, Lcom/inject/OverlayHost;->sPanel:Lcom/inject/OverlayPanel;

    invoke-virtual {v0}, Lcom/inject/OverlayPanel;->isShown()Z

    move-result v0

    if-eqz v0, :cond_8

    return-void

    .line 182
    :cond_8
    sget-object v0, Lcom/inject/OverlayHost;->sApp:Landroid/content/Context;

    invoke-static {v0}, Lcom/inject/OverlayHost;->canDraw(Landroid/content/Context;)Z

    move-result v0

    const-string v2, "BOInject"

    if-nez v0, :cond_b

    .line 183
    sget v0, Lcom/inject/OverlayHost;->sAttempts:I

    const/16 v3, 0x78

    if-ge v0, v3, :cond_a

    .line 184
    sget v0, Lcom/inject/OverlayHost;->sAttempts:I

    rem-int/lit8 v0, v0, 0x14

    if-nez v0, :cond_9

    .line 185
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

    .line 187
    :cond_9
    sget v0, Lcom/inject/OverlayHost;->sAttempts:I

    add-int/2addr v0, v1

    sput v0, Lcom/inject/OverlayHost;->sAttempts:I

    .line 188
    sget-object v0, Lcom/inject/OverlayHost;->sHandler:Landroid/os/Handler;

    new-instance v1, Lcom/inject/OverlayHost$3;

    invoke-direct {v1}, Lcom/inject/OverlayHost$3;-><init>()V

    const-wide/16 v2, 0x5dc

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 195
    :cond_a
    return-void

    .line 198
    :cond_b
    :try_start_0
    sget-object v0, Lcom/inject/OverlayHost;->sPanel:Lcom/inject/OverlayPanel;

    if-nez v0, :cond_c

    new-instance v0, Lcom/inject/OverlayPanel;

    sget-object v1, Lcom/inject/OverlayHost;->sApp:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/inject/OverlayPanel;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/inject/OverlayHost;->sPanel:Lcom/inject/OverlayPanel;

    .line 199
    :cond_c
    sget-object v0, Lcom/inject/OverlayHost;->sPanel:Lcom/inject/OverlayPanel;

    invoke-virtual {v0}, Lcom/inject/OverlayPanel;->show()V

    .line 200
    const-string v0, "overlay shown"

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 209
    goto :goto_0

    .line 201
    :catchall_0
    move-exception v0

    .line 202
    const-string v1, "show failed"

    invoke-static {v2, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 203
    sget-object v0, Lcom/inject/OverlayHost;->sHandler:Landroid/os/Handler;

    new-instance v1, Lcom/inject/OverlayHost$4;

    invoke-direct {v1}, Lcom/inject/OverlayHost$4;-><init>()V

    const-wide/16 v2, 0x258

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 210
    :goto_0
    return-void
.end method

.method static canDraw(Landroid/content/Context;)Z
    .locals 2

    .line 69
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-lt v0, v1, :cond_0

    .line 71
    :try_start_0
    invoke-static {p0}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 72
    :catchall_0
    move-exception p0

    .line 73
    const/4 p0, 0x0

    return p0

    .line 76
    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method static closeFiles()V
    .locals 3

    .line 339
    :try_start_0
    sget-object v0, Lcom/inject/OverlayHost;->sFiles:Lcom/inject/FileWindow;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/inject/OverlayHost;->sFiles:Lcom/inject/FileWindow;

    invoke-virtual {v0}, Lcom/inject/FileWindow;->hide()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 342
    :cond_0
    goto :goto_0

    .line 340
    :catchall_0
    move-exception v0

    .line 341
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

    .line 343
    :goto_0
    sget-object v0, Lcom/inject/OverlayHost;->sCfg:Lcom/inject/Config;

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/inject/OverlayHost;->attachWhenAllowed()V

    .line 344
    :cond_1
    return-void
.end method

.method static closeImage()V
    .locals 3

    .line 400
    :try_start_0
    sget-object v0, Lcom/inject/OverlayHost;->sImage:Lcom/inject/ImageWindow;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/inject/OverlayHost;->sImage:Lcom/inject/ImageWindow;

    invoke-virtual {v0}, Lcom/inject/ImageWindow;->hide()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 403
    :cond_0
    goto :goto_0

    .line 401
    :catchall_0
    move-exception v0

    .line 402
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

    .line 404
    :goto_0
    sget-object v0, Lcom/inject/OverlayHost;->sCfg:Lcom/inject/Config;

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/inject/OverlayHost;->attachWhenAllowed()V

    .line 405
    :cond_1
    return-void
.end method

.method static closeMenu()V
    .locals 3

    .line 367
    :try_start_0
    sget-object v0, Lcom/inject/OverlayHost;->sMenu:Lcom/inject/ToolMenuWindow;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/inject/OverlayHost;->sMenu:Lcom/inject/ToolMenuWindow;

    invoke-virtual {v0}, Lcom/inject/ToolMenuWindow;->hide()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 370
    :cond_0
    goto :goto_0

    .line 368
    :catchall_0
    move-exception v0

    .line 369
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

    .line 371
    :goto_0
    sget-object v0, Lcom/inject/OverlayHost;->sCfg:Lcom/inject/Config;

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/inject/OverlayHost;->attachWhenAllowed()V

    .line 372
    :cond_1
    return-void
.end method

.method static closeNet()V
    .locals 3

    .line 358
    :try_start_0
    sget-object v0, Lcom/inject/OverlayHost;->sNet:Lcom/inject/NetWindow;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/inject/OverlayHost;->sNet:Lcom/inject/NetWindow;

    invoke-virtual {v0}, Lcom/inject/NetWindow;->hide()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 361
    :cond_0
    goto :goto_0

    .line 359
    :catchall_0
    move-exception v0

    .line 360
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

    .line 362
    :goto_0
    sget-object v0, Lcom/inject/OverlayHost;->sCfg:Lcom/inject/Config;

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/inject/OverlayHost;->attachWhenAllowed()V

    .line 363
    :cond_1
    return-void
.end method

.method static closeSettings()V
    .locals 3

    .line 278
    :try_start_0
    sget-object v0, Lcom/inject/OverlayHost;->sSettings:Lcom/inject/SettingsWindow;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/inject/OverlayHost;->sSettings:Lcom/inject/SettingsWindow;

    invoke-virtual {v0}, Lcom/inject/SettingsWindow;->hide()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 281
    :cond_0
    goto :goto_0

    .line 279
    :catchall_0
    move-exception v0

    .line 280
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

    .line 282
    :goto_0
    sget-object v0, Lcom/inject/OverlayHost;->sCfg:Lcom/inject/Config;

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/inject/OverlayHost;->attachWhenAllowed()V

    .line 283
    :cond_1
    return-void
.end method

.method static closeTool()V
    .locals 3

    .line 409
    :try_start_0
    sget-object v0, Lcom/inject/OverlayHost;->sTool:Lcom/inject/ToolWindow;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/inject/OverlayHost;->sTool:Lcom/inject/ToolWindow;

    invoke-virtual {v0}, Lcom/inject/ToolWindow;->hide()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 412
    :cond_0
    goto :goto_0

    .line 410
    :catchall_0
    move-exception v0

    .line 411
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

    .line 413
    :goto_0
    sget-object v0, Lcom/inject/OverlayHost;->sCfg:Lcom/inject/Config;

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/inject/OverlayHost;->attachWhenAllowed()V

    .line 414
    :cond_1
    return-void
.end method

.method static currentActivity()Landroid/app/Activity;
    .locals 1

    .line 417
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

    .line 246
    sget-object v0, Lcom/inject/OverlayHost;->sPanel:Lcom/inject/OverlayPanel;

    if-eqz v0, :cond_0

    .line 248
    :try_start_0
    sget-object v0, Lcom/inject/OverlayHost;->sPanel:Lcom/inject/OverlayPanel;

    invoke-virtual {v0}, Lcom/inject/OverlayPanel;->hide()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 251
    goto :goto_0

    .line 249
    :catchall_0
    move-exception v0

    .line 250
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

    .line 253
    :cond_0
    :goto_0
    return-void
.end method

.method private static maybeRequestOverlayPermission()V
    .locals 6

    .line 82
    const-string v0, "android.settings.action.MANAGE_OVERLAY_PERMISSION"

    const-string v1, "BOInject"

    sget-boolean v2, Lcom/inject/OverlayHost;->sPermRequested:Z

    if-eqz v2, :cond_0

    return-void

    .line 83
    :cond_0
    sget-object v2, Lcom/inject/OverlayHost;->sApp:Landroid/content/Context;

    invoke-static {v2}, Lcom/inject/OverlayHost;->canDraw(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_1

    return-void

    .line 84
    :cond_1
    const/4 v2, 0x1

    sput-boolean v2, Lcom/inject/OverlayHost;->sPermRequested:Z

    .line 86
    const/high16 v2, 0x10000000

    :try_start_0
    new-instance v3, Landroid/content/Intent;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "package:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    sget-object v5, Lcom/inject/OverlayHost;->sApp:Landroid/content/Context;

    .line 87
    invoke-virtual {v5}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    invoke-direct {v3, v0, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 88
    invoke-virtual {v3, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 89
    sget-object v4, Lcom/inject/OverlayHost;->sApp:Landroid/content/Context;

    invoke-virtual {v4, v3}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 90
    const-string v3, "auto request overlay permission"

    invoke-static {v1, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 99
    goto :goto_0

    .line 91
    :catchall_0
    move-exception v3

    .line 92
    const-string v4, "auto request failed"

    invoke-static {v1, v4, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 94
    :try_start_1
    sget-object v3, Lcom/inject/OverlayHost;->sApp:Landroid/content/Context;

    new-instance v4, Landroid/content/Intent;

    invoke-direct {v4, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 95
    invoke-virtual {v4, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v0

    .line 94
    invoke-virtual {v3, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 98
    goto :goto_0

    .line 96
    :catchall_1
    move-exception v0

    .line 97
    const-string v2, "auto request fallback failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 100
    :goto_0
    return-void
.end method

.method static onUserHidden()V
    .locals 2

    .line 421
    const/4 v0, 0x1

    sput-boolean v0, Lcom/inject/OverlayHost;->sUserHidden:Z

    .line 422
    const/4 v0, 0x0

    sput-object v0, Lcom/inject/OverlayHost;->sPanel:Lcom/inject/OverlayPanel;

    .line 423
    const-string v0, "BOInject"

    const-string v1, "hidden by user"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 424
    return-void
.end method

.method static openFiles()V
    .locals 3

    .line 329
    :try_start_0
    sget-object v0, Lcom/inject/OverlayHost;->sFiles:Lcom/inject/FileWindow;

    if-nez v0, :cond_0

    new-instance v0, Lcom/inject/FileWindow;

    sget-object v1, Lcom/inject/OverlayHost;->sApp:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/inject/FileWindow;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/inject/OverlayHost;->sFiles:Lcom/inject/FileWindow;

    .line 330
    :cond_0
    sget-object v0, Lcom/inject/OverlayHost;->sFiles:Lcom/inject/FileWindow;

    invoke-virtual {v0}, Lcom/inject/FileWindow;->show()V

    .line 331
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

    .line 334
    :cond_1
    goto :goto_0

    .line 332
    :catchall_0
    move-exception v0

    .line 333
    const-string v1, "BOInject"

    const-string v2, "open files failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 335
    :goto_0
    return-void
.end method

.method static openImage()V
    .locals 3

    .line 390
    :try_start_0
    sget-object v0, Lcom/inject/OverlayHost;->sImage:Lcom/inject/ImageWindow;

    if-nez v0, :cond_0

    new-instance v0, Lcom/inject/ImageWindow;

    sget-object v1, Lcom/inject/OverlayHost;->sApp:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/inject/ImageWindow;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/inject/OverlayHost;->sImage:Lcom/inject/ImageWindow;

    .line 391
    :cond_0
    sget-object v0, Lcom/inject/OverlayHost;->sImage:Lcom/inject/ImageWindow;

    invoke-virtual {v0}, Lcom/inject/ImageWindow;->show()V

    .line 392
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

    .line 395
    :cond_1
    goto :goto_0

    .line 393
    :catchall_0
    move-exception v0

    .line 394
    const-string v1, "BOInject"

    const-string v2, "open image failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 396
    :goto_0
    return-void
.end method

.method static openMenu()V
    .locals 3

    .line 258
    :try_start_0
    sget-object v0, Lcom/inject/OverlayHost;->sMenu:Lcom/inject/ToolMenuWindow;

    if-nez v0, :cond_0

    new-instance v0, Lcom/inject/ToolMenuWindow;

    sget-object v1, Lcom/inject/OverlayHost;->sApp:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/inject/ToolMenuWindow;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/inject/OverlayHost;->sMenu:Lcom/inject/ToolMenuWindow;

    .line 259
    :cond_0
    sget-object v0, Lcom/inject/OverlayHost;->sMenu:Lcom/inject/ToolMenuWindow;

    invoke-virtual {v0}, Lcom/inject/ToolMenuWindow;->show()V

    .line 260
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

    .line 263
    :cond_1
    goto :goto_0

    .line 261
    :catchall_0
    move-exception v0

    .line 262
    const-string v1, "BOInject"

    const-string v2, "open menu failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 264
    :goto_0
    return-void
.end method

.method static openNet()V
    .locals 3

    .line 348
    :try_start_0
    sget-object v0, Lcom/inject/OverlayHost;->sNet:Lcom/inject/NetWindow;

    if-nez v0, :cond_0

    new-instance v0, Lcom/inject/NetWindow;

    sget-object v1, Lcom/inject/OverlayHost;->sApp:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/inject/NetWindow;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/inject/OverlayHost;->sNet:Lcom/inject/NetWindow;

    .line 349
    :cond_0
    sget-object v0, Lcom/inject/OverlayHost;->sNet:Lcom/inject/NetWindow;

    invoke-virtual {v0}, Lcom/inject/NetWindow;->show()V

    .line 350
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

    .line 353
    :cond_1
    goto :goto_0

    .line 351
    :catchall_0
    move-exception v0

    .line 352
    const-string v1, "BOInject"

    const-string v2, "open net failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 354
    :goto_0
    return-void
.end method

.method static openSettings()V
    .locals 3

    .line 268
    :try_start_0
    sget-object v0, Lcom/inject/OverlayHost;->sSettings:Lcom/inject/SettingsWindow;

    if-nez v0, :cond_0

    new-instance v0, Lcom/inject/SettingsWindow;

    sget-object v1, Lcom/inject/OverlayHost;->sApp:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/inject/SettingsWindow;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/inject/OverlayHost;->sSettings:Lcom/inject/SettingsWindow;

    .line 269
    :cond_0
    sget-object v0, Lcom/inject/OverlayHost;->sSettings:Lcom/inject/SettingsWindow;

    invoke-virtual {v0}, Lcom/inject/SettingsWindow;->show()V

    .line 270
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

    .line 273
    :cond_1
    goto :goto_0

    .line 271
    :catchall_0
    move-exception v0

    .line 272
    const-string v1, "BOInject"

    const-string v2, "open settings failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 274
    :goto_0
    return-void
.end method

.method static openTool()V
    .locals 3

    .line 377
    :try_start_0
    sget-object v0, Lcom/inject/OverlayHost;->sTool:Lcom/inject/ToolWindow;

    if-nez v0, :cond_0

    new-instance v0, Lcom/inject/ToolWindow;

    sget-object v1, Lcom/inject/OverlayHost;->sApp:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/inject/ToolWindow;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/inject/OverlayHost;->sTool:Lcom/inject/ToolWindow;

    .line 378
    :cond_0
    sget-object v0, Lcom/inject/OverlayHost;->sTool:Lcom/inject/ToolWindow;

    invoke-virtual {v0}, Lcom/inject/ToolWindow;->show()V

    .line 379
    sget-object v0, Lcom/inject/OverlayHost;->sTool:Lcom/inject/ToolWindow;

    invoke-virtual {v0}, Lcom/inject/ToolWindow;->isShown()Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object v0, Lcom/inject/OverlayHost;->sPanel:Lcom/inject/OverlayPanel;

    if-eqz v0, :cond_1

    .line 380
    sget-object v0, Lcom/inject/OverlayHost;->sPanel:Lcom/inject/OverlayPanel;

    invoke-virtual {v0}, Lcom/inject/OverlayPanel;->hide()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 384
    :cond_1
    goto :goto_0

    .line 382
    :catchall_0
    move-exception v0

    .line 383
    const-string v1, "BOInject"

    const-string v2, "open tool failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 385
    :goto_0
    return-void
.end method

.method private static registerLifecycle()V
    .locals 4

    .line 105
    sget-object v0, Lcom/inject/OverlayHost;->sApp:Landroid/content/Context;

    invoke-static {v0}, Lcom/inject/OverlayHost;->asApplication(Landroid/content/Context;)Landroid/app/Application;

    move-result-object v0

    .line 106
    const/4 v1, 0x1

    const-string v2, "BOInject"

    if-nez v0, :cond_1

    .line 107
    const-string v0, "no Application, fallback"

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 108
    sget-object v0, Lcom/inject/OverlayHost;->sCfg:Lcom/inject/Config;

    iget v0, v0, Lcom/inject/Config;->mode:I

    if-ne v0, v1, :cond_0

    .line 109
    invoke-static {}, Lcom/inject/OverlayHost;->startImportancePoll()V

    .line 111
    :cond_0
    return-void

    .line 114
    :cond_1
    :try_start_0
    new-instance v3, Lcom/inject/OverlayHost$2;

    invoke-direct {v3}, Lcom/inject/OverlayHost$2;-><init>()V

    invoke-virtual {v0, v3}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    .line 153
    const-string v0, "lifecycle callbacks registered"

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 157
    goto :goto_0

    .line 154
    :catchall_0
    move-exception v0

    .line 155
    const-string v3, "register lifecycle failed"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 156
    sget-object v0, Lcom/inject/OverlayHost;->sCfg:Lcom/inject/Config;

    iget v0, v0, Lcom/inject/Config;->mode:I

    if-ne v0, v1, :cond_2

    invoke-static {}, Lcom/inject/OverlayHost;->startImportancePoll()V

    .line 158
    :cond_2
    :goto_0
    return-void
.end method

.method private static selfProcessVisible()Z
    .locals 5

    .line 232
    const/4 v0, 0x0

    :try_start_0
    sget-object v1, Lcom/inject/OverlayHost;->sApp:Landroid/content/Context;

    const-string v2, "activity"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/ActivityManager;

    .line 233
    if-nez v1, :cond_0

    return v0

    .line 234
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

    .line 235
    iget v3, v2, Landroid/app/ActivityManager$RunningAppProcessInfo;->pid:I

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v4

    if-ne v3, v4, :cond_2

    .line 236
    iget v1, v2, Landroid/app/ActivityManager$RunningAppProcessInfo;->importance:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 v2, 0xc8

    if-gt v1, v2, :cond_1

    const/4 v0, 0x1

    :cond_1
    return v0

    .line 238
    :cond_2
    goto :goto_0

    .line 241
    :cond_3
    goto :goto_1

    .line 239
    :catchall_0
    move-exception v1

    .line 240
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

    .line 242
    :goto_1
    return v0
.end method

.method static start(Landroid/content/Context;)V
    .locals 2

    .line 45
    sget-boolean v0, Lcom/inject/OverlayHost;->sStarted:Z

    const-string v1, "BOInject"

    if-eqz v0, :cond_0

    .line 46
    const-string p0, "already started"

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 47
    return-void

    .line 49
    :cond_0
    const/4 v0, 0x1

    sput-boolean v0, Lcom/inject/OverlayHost;->sStarted:Z

    .line 50
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    :cond_1
    sput-object p0, Lcom/inject/OverlayHost;->sApp:Landroid/content/Context;

    .line 51
    new-instance p0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object p0, Lcom/inject/OverlayHost;->sHandler:Landroid/os/Handler;

    .line 52
    sget-object p0, Lcom/inject/OverlayHost;->sApp:Landroid/content/Context;

    invoke-static {p0}, Lcom/inject/Config;->read(Landroid/content/Context;)Lcom/inject/Config;

    move-result-object p0

    sput-object p0, Lcom/inject/OverlayHost;->sCfg:Lcom/inject/Config;

    .line 53
    sget-object p0, Lcom/inject/OverlayHost;->sApp:Landroid/content/Context;

    invoke-static {p0}, Lcom/inject/BoSettings;->load(Landroid/content/Context;)V

    .line 54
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

    .line 56
    invoke-static {}, Lcom/inject/OverlayHost;->registerLifecycle()V

    .line 58
    sget-object p0, Lcom/inject/OverlayHost;->sCfg:Lcom/inject/Config;

    iget p0, p0, Lcom/inject/Config;->mode:I

    if-nez p0, :cond_2

    .line 59
    sget-object p0, Lcom/inject/OverlayHost;->sHandler:Landroid/os/Handler;

    new-instance v0, Lcom/inject/OverlayHost$1;

    invoke-direct {v0}, Lcom/inject/OverlayHost$1;-><init>()V

    invoke-virtual {p0, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 66
    :cond_2
    return-void
.end method

.method private static startImportancePoll()V
    .locals 2

    .line 213
    sget-object v0, Lcom/inject/OverlayHost;->sHandler:Landroid/os/Handler;

    new-instance v1, Lcom/inject/OverlayHost$5;

    invoke-direct {v1}, Lcom/inject/OverlayHost$5;-><init>()V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 228
    return-void
.end method
