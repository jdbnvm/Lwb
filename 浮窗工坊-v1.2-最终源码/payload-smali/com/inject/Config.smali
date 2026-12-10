.class final Lcom/inject/Config;
.super Ljava/lang/Object;
.source "Config.java"


# static fields
.field static final ASSET:Ljava/lang/String; = "bo_inject.json"

.field static final MODE_IN_APP:I = 0x1

.field static final MODE_SYSTEM:I


# instance fields
.field color:I

.field mode:I

.field net:Z

.field sizeDp:I

.field text:Ljava/lang/String;

.field title:Ljava/lang/String;

.field x:I

.field y:I


# direct methods
.method constructor <init>()V
    .locals 1

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    const-string v0, "\u60ac\u6d6e\u7a97\u5df2\u6ce8\u5165"

    iput-object v0, p0, Lcom/inject/Config;->title:Ljava/lang/String;

    .line 18
    const-string v0, "\u8fd9\u662f\u9759\u6001\u6ce8\u5165\u7684\u60ac\u6d6e\u7a97\uff0c\u5bbf\u4e3b\u539f\u6709\u4ee3\u7801\u672a\u88ab\u4fee\u6539\u3002"

    iput-object v0, p0, Lcom/inject/Config;->text:Ljava/lang/String;

    .line 19
    const v0, -0xd1820a

    iput v0, p0, Lcom/inject/Config;->color:I

    .line 20
    const/16 v0, 0x38

    iput v0, p0, Lcom/inject/Config;->sizeDp:I

    .line 21
    const/16 v0, 0x10

    iput v0, p0, Lcom/inject/Config;->x:I

    .line 22
    const/16 v0, 0xdc

    iput v0, p0, Lcom/inject/Config;->y:I

    .line 23
    const/4 v0, 0x0

    iput v0, p0, Lcom/inject/Config;->mode:I

    return-void
.end method

.method static parseColor(Ljava/lang/String;)I
    .locals 3

    .line 59
    const-string v0, "#"

    const v1, -0xd1820a

    if-nez p0, :cond_0

    return v1

    .line 60
    :cond_0
    :try_start_0
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :cond_1
    invoke-static {p0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 61
    :catchall_0
    move-exception p0

    .line 62
    return v1
.end method

.method static read(Landroid/content/Context;)Lcom/inject/Config;
    .locals 6

    .line 27
    new-instance v0, Lcom/inject/Config;

    invoke-direct {v0}, Lcom/inject/Config;-><init>()V

    .line 28
    nop

    .line 30
    const/4 v1, 0x0

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    const-string v2, "bo_inject.json"

    invoke-virtual {p0, v2}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1

    .line 31
    new-instance p0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 32
    const/16 v2, 0x1000

    new-array v2, v2, [B

    .line 34
    :goto_0
    invoke-virtual {v1, v2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    const/4 v4, 0x0

    if-lez v3, :cond_0

    invoke-virtual {p0, v2, v4, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 35
    :cond_0
    new-instance v2, Lorg/json/JSONObject;

    const-string v3, "UTF-8"

    invoke-virtual {p0, v3}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v2, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 36
    const-string p0, "title"

    iget-object v3, v0, Lcom/inject/Config;->title:Ljava/lang/String;

    invoke-virtual {v2, p0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Lcom/inject/Config;->title:Ljava/lang/String;

    .line 37
    const-string p0, "text"

    iget-object v3, v0, Lcom/inject/Config;->text:Ljava/lang/String;

    invoke-virtual {v2, p0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Lcom/inject/Config;->text:Ljava/lang/String;

    .line 38
    const-string p0, "color"

    const-string v3, "#2E7DF6"

    invoke-virtual {v2, p0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/inject/Config;->parseColor(Ljava/lang/String;)I

    move-result p0

    iput p0, v0, Lcom/inject/Config;->color:I

    .line 39
    const-string p0, "size"

    iget v3, v0, Lcom/inject/Config;->sizeDp:I

    invoke-virtual {v2, p0, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    iput p0, v0, Lcom/inject/Config;->sizeDp:I

    .line 40
    const-string p0, "x"

    iget v3, v0, Lcom/inject/Config;->x:I

    invoke-virtual {v2, p0, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    iput p0, v0, Lcom/inject/Config;->x:I

    .line 41
    const-string p0, "y"

    iget v3, v0, Lcom/inject/Config;->y:I

    invoke-virtual {v2, p0, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    iput p0, v0, Lcom/inject/Config;->y:I

    .line 42
    const-string p0, "app"

    const-string v3, "mode"

    const-string v5, "system"

    invoke-virtual {v2, v3, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 v4, 0x1

    :cond_1
    iput v4, v0, Lcom/inject/Config;->mode:I

    .line 43
    const-string p0, "1"

    const-string v3, "net"

    const-string v4, "0"

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    iput-boolean p0, v0, Lcom/inject/Config;->net:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 47
    if-eqz v1, :cond_2

    .line 49
    goto :goto_1

    .line 44
    :catchall_0
    move-exception p0

    .line 45
    :try_start_1
    const-string v2, "BOInject"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "config fallback: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 47
    if-eqz v1, :cond_2

    .line 49
    :goto_1
    :try_start_2
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 51
    :goto_2
    goto :goto_3

    .line 50
    :catchall_1
    move-exception p0

    goto :goto_2

    .line 54
    :cond_2
    :goto_3
    return-object v0

    .line 47
    :catchall_2
    move-exception p0

    if-eqz v1, :cond_3

    .line 49
    :try_start_3
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 51
    goto :goto_4

    .line 50
    :catchall_3
    move-exception v0

    .line 53
    :cond_3
    :goto_4
    throw p0
.end method
