.class public Lcom/reandroid/json/JsonUtil;
.super Ljava/lang/Object;
.source "JsonUtil.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static parseBase64(Ljava/lang/String;)[B
    .locals 2

    if-eqz p0, :cond_0

    .line 15
    const-string v0, "data:binary/octet-stream;base64,"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 18
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 20
    :try_start_0
    invoke-static {}, Ljava/util/Base64;->getUrlDecoder()Ljava/util/Base64$Decoder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/util/Base64$Decoder;->decode(Ljava/lang/String;)[B

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    move-exception p0

    .line 22
    new-instance v0, Lcom/reandroid/json/JSONException;

    invoke-direct {v0, p0}, Lcom/reandroid/json/JSONException;-><init>(Ljava/lang/Throwable;)V

    throw v0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static readJSONArray(Ljava/io/File;Lcom/reandroid/json/JSONConvert;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Lcom/reandroid/json/JSONConvert<",
            "Lcom/reandroid/json/JSONArray;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 40
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 41
    invoke-static {v0, p1}, Lcom/reandroid/json/JsonUtil;->readJSONArray(Ljava/io/InputStream;Lcom/reandroid/json/JSONConvert;)V

    .line 42
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V

    return-void
.end method

.method public static readJSONArray(Ljava/io/InputStream;Lcom/reandroid/json/JSONConvert;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/InputStream;",
            "Lcom/reandroid/json/JSONConvert<",
            "Lcom/reandroid/json/JSONArray;",
            ">;)V"
        }
    .end annotation

    .line 45
    new-instance v0, Ljava/io/InputStreamReader;

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, p0, v1}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    .line 46
    invoke-static {v0, p1}, Lcom/reandroid/json/JsonUtil;->readJSONArray(Ljava/io/Reader;Lcom/reandroid/json/JSONConvert;)V

    return-void
.end method

.method public static readJSONArray(Ljava/io/Reader;Lcom/reandroid/json/JSONConvert;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/Reader;",
            "Lcom/reandroid/json/JSONConvert<",
            "Lcom/reandroid/json/JSONArray;",
            ">;)V"
        }
    .end annotation

    .line 49
    new-instance v0, Lcom/reandroid/json/JSONArray;

    new-instance v1, Lcom/reandroid/json/JSONTokener;

    invoke-direct {v1, p0}, Lcom/reandroid/json/JSONTokener;-><init>(Ljava/io/Reader;)V

    invoke-direct {v0, v1}, Lcom/reandroid/json/JSONArray;-><init>(Lcom/reandroid/json/JSONTokener;)V

    .line 50
    invoke-interface {p1, v0}, Lcom/reandroid/json/JSONConvert;->fromJson(Lcom/reandroid/json/JSONItem;)V

    return-void
.end method

.method public static readJSONObject(Ljava/io/File;Lcom/reandroid/json/JSONConvert;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Lcom/reandroid/json/JSONConvert<",
            "Lcom/reandroid/json/JSONObject;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 26
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 27
    invoke-static {v0, p1}, Lcom/reandroid/json/JsonUtil;->readJSONObject(Ljava/io/InputStream;Lcom/reandroid/json/JSONConvert;)V

    .line 28
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V

    return-void
.end method

.method public static readJSONObject(Ljava/io/InputStream;Lcom/reandroid/json/JSONConvert;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/InputStream;",
            "Lcom/reandroid/json/JSONConvert<",
            "Lcom/reandroid/json/JSONObject;",
            ">;)V"
        }
    .end annotation

    .line 31
    new-instance v0, Ljava/io/InputStreamReader;

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, p0, v1}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    .line 32
    invoke-static {v0, p1}, Lcom/reandroid/json/JsonUtil;->readJSONObject(Ljava/io/Reader;Lcom/reandroid/json/JSONConvert;)V

    return-void
.end method

.method public static readJSONObject(Ljava/io/Reader;Lcom/reandroid/json/JSONConvert;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/Reader;",
            "Lcom/reandroid/json/JSONConvert<",
            "Lcom/reandroid/json/JSONObject;",
            ">;)V"
        }
    .end annotation

    .line 35
    new-instance v0, Lcom/reandroid/json/JSONObject;

    new-instance v1, Lcom/reandroid/json/JSONTokener;

    invoke-direct {v1, p0}, Lcom/reandroid/json/JSONTokener;-><init>(Ljava/io/Reader;)V

    invoke-direct {v0, v1}, Lcom/reandroid/json/JSONObject;-><init>(Lcom/reandroid/json/JSONTokener;)V

    .line 36
    invoke-interface {p1, v0}, Lcom/reandroid/json/JSONConvert;->fromJson(Lcom/reandroid/json/JSONItem;)V

    return-void
.end method
