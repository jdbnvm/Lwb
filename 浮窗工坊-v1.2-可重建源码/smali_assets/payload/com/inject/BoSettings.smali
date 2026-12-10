.class final Lcom/inject/BoSettings;
.super Ljava/lang/Object;
.source "BoSettings.java"


# static fields
.field static alpha:I

.field static order:[I

.field static posX:I

.field static posY:I

.field static rememberPos:Z

.field static sizeDp:I

.field static theme:I


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 14
    const/16 v0, 0x38

    sput v0, Lcom/inject/BoSettings;->sizeDp:I

    .line 15
    const/16 v0, 0x64

    sput v0, Lcom/inject/BoSettings;->alpha:I

    .line 16
    const/4 v0, 0x1

    sput-boolean v0, Lcom/inject/BoSettings;->rememberPos:Z

    .line 17
    const/4 v1, 0x0

    sput v1, Lcom/inject/BoSettings;->theme:I

    .line 18
    const/4 v2, 0x2

    const/4 v3, 0x3

    filled-new-array {v1, v0, v2, v3}, [I

    move-result-object v0

    sput-object v0, Lcom/inject/BoSettings;->order:[I

    .line 19
    const/4 v0, -0x1

    sput v0, Lcom/inject/BoSettings;->posX:I

    .line 20
    sput v0, Lcom/inject/BoSettings;->posY:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    return-void
.end method

.method private static file(Landroid/content/Context;)Ljava/io/File;
    .locals 2

    .line 26
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object p0

    const-string v1, "bo_settings.json"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method static load(Landroid/content/Context;)V
    .locals 4

    .line 31
    :try_start_0
    invoke-static {p0}, Lcom/inject/BoSettings;->file(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    .line 32
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 33
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 34
    new-instance v1, Ljava/io/FileReader;

    invoke-direct {v1, p0}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 36
    const/16 p0, 0x1000

    :try_start_1
    new-array p0, p0, [C

    .line 38
    :goto_0
    invoke-virtual {v1, p0}, Ljava/io/FileReader;->read([C)I

    move-result v2

    const/4 v3, 0x0

    if-lez v2, :cond_1

    invoke-virtual {v0, p0, v3, v2}, Ljava/lang/StringBuilder;->append([CII)Ljava/lang/StringBuilder;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 40
    :cond_1
    :try_start_2
    invoke-virtual {v1}, Ljava/io/FileReader;->close()V

    .line 41
    nop

    .line 42
    new-instance p0, Lorg/json/JSONObject;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 43
    const-string v0, "size"

    sget v1, Lcom/inject/BoSettings;->sizeDp:I

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    sput v0, Lcom/inject/BoSettings;->sizeDp:I

    .line 44
    const-string v0, "alpha"

    sget v1, Lcom/inject/BoSettings;->alpha:I

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    sput v0, Lcom/inject/BoSettings;->alpha:I

    .line 45
    const-string v0, "remember"

    sget-boolean v1, Lcom/inject/BoSettings;->rememberPos:Z

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/inject/BoSettings;->rememberPos:Z

    .line 46
    const-string v0, "theme"

    sget v1, Lcom/inject/BoSettings;->theme:I

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    sput v0, Lcom/inject/BoSettings;->theme:I

    .line 47
    const-string v0, "x"

    sget v1, Lcom/inject/BoSettings;->posX:I

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    sput v0, Lcom/inject/BoSettings;->posX:I

    .line 48
    const-string v0, "y"

    sget v1, Lcom/inject/BoSettings;->posY:I

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    sput v0, Lcom/inject/BoSettings;->posY:I

    .line 49
    const-string v0, "order"

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 50
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x7

    if-lt v0, v1, :cond_3

    .line 51
    const-string v0, ","

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 52
    array-length v0, p0

    const/4 v1, 0x4

    if-ne v0, v1, :cond_3

    .line 53
    new-array v0, v1, [I

    .line 54
    nop

    :goto_1
    if-ge v3, v1, :cond_2

    aget-object v2, p0, v3

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    aput v2, v0, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 55
    :cond_2
    sput-object v0, Lcom/inject/BoSettings;->order:[I

    .line 58
    :cond_3
    sget p0, Lcom/inject/BoSettings;->sizeDp:I

    const/16 v0, 0x24

    if-ge p0, v0, :cond_4

    sput v0, Lcom/inject/BoSettings;->sizeDp:I

    .line 59
    :cond_4
    sget p0, Lcom/inject/BoSettings;->sizeDp:I

    const/16 v0, 0x50

    if-le p0, v0, :cond_5

    sput v0, Lcom/inject/BoSettings;->sizeDp:I

    .line 60
    :cond_5
    sget p0, Lcom/inject/BoSettings;->alpha:I

    const/16 v0, 0x1e

    if-ge p0, v0, :cond_6

    sput v0, Lcom/inject/BoSettings;->alpha:I

    .line 61
    :cond_6
    sget p0, Lcom/inject/BoSettings;->alpha:I

    const/16 v0, 0x64

    if-le p0, v0, :cond_7

    sput v0, Lcom/inject/BoSettings;->alpha:I

    .line 64
    :cond_7
    goto :goto_2

    .line 40
    :catchall_0
    move-exception p0

    invoke-virtual {v1}, Ljava/io/FileReader;->close()V

    .line 41
    throw p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 62
    :catchall_1
    move-exception p0

    .line 63
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "settings load: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "BOInject"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 65
    :goto_2
    return-void
.end method

.method static save(Landroid/content/Context;)V
    .locals 4

    .line 69
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 70
    const-string v1, "size"

    sget v2, Lcom/inject/BoSettings;->sizeDp:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 71
    const-string v1, "alpha"

    sget v2, Lcom/inject/BoSettings;->alpha:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 72
    const-string v1, "remember"

    sget-boolean v2, Lcom/inject/BoSettings;->rememberPos:Z

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 73
    const-string v1, "theme"

    sget v2, Lcom/inject/BoSettings;->theme:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 74
    const-string v1, "x"

    sget v2, Lcom/inject/BoSettings;->posX:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 75
    const-string v1, "y"

    sget v2, Lcom/inject/BoSettings;->posY:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 76
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 77
    const/4 v2, 0x0

    :goto_0
    sget-object v3, Lcom/inject/BoSettings;->order:[I

    array-length v3, v3

    if-ge v2, v3, :cond_1

    .line 78
    if-lez v2, :cond_0

    const/16 v3, 0x2c

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 79
    :cond_0
    sget-object v3, Lcom/inject/BoSettings;->order:[I

    aget v3, v3, v2

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 77
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 81
    :cond_1
    const-string v2, "order"

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 82
    new-instance v1, Ljava/io/FileWriter;

    invoke-static {p0}, Lcom/inject/BoSettings;->file(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    invoke-direct {v1, p0}, Ljava/io/FileWriter;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 84
    :try_start_1
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/io/FileWriter;->write(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 86
    :try_start_2
    invoke-virtual {v1}, Ljava/io/FileWriter;->close()V

    .line 87
    nop

    .line 90
    goto :goto_1

    .line 86
    :catchall_0
    move-exception p0

    invoke-virtual {v1}, Ljava/io/FileWriter;->close()V

    .line 87
    throw p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 88
    :catchall_1
    move-exception p0

    .line 89
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "settings save: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "BOInject"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 91
    :goto_1
    return-void
.end method
