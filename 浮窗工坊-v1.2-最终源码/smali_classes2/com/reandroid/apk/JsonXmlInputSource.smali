.class public Lcom/reandroid/apk/JsonXmlInputSource;
.super Lcom/reandroid/archive/InputSource;
.source "JsonXmlInputSource.java"


# instance fields
.field private apkLogger:Lcom/reandroid/apk/APKLogger;

.field private final inputSource:Lcom/reandroid/archive/InputSource;


# direct methods
.method public constructor <init>(Lcom/reandroid/archive/InputSource;)V
    .locals 1

    .line 30
    invoke-virtual {p1}, Lcom/reandroid/archive/InputSource;->getAlias()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/reandroid/archive/InputSource;-><init>(Ljava/lang/String;)V

    .line 31
    iput-object p1, p0, Lcom/reandroid/apk/JsonXmlInputSource;->inputSource:Lcom/reandroid/archive/InputSource;

    return-void
.end method

.method public static fromFile(Ljava/io/File;Ljava/io/File;)Lcom/reandroid/apk/JsonXmlInputSource;
    .locals 1

    .line 82
    invoke-static {p0, p1}, Lcom/reandroid/apk/ApkUtil;->jsonToArchiveResourcePath(Ljava/io/File;Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    .line 83
    new-instance v0, Lcom/reandroid/archive/FileInputSource;

    invoke-direct {v0, p1, p0}, Lcom/reandroid/archive/FileInputSource;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 84
    new-instance p0, Lcom/reandroid/apk/JsonXmlInputSource;

    invoke-direct {p0, v0}, Lcom/reandroid/apk/JsonXmlInputSource;-><init>(Lcom/reandroid/archive/InputSource;)V

    return-object p0
.end method

.method private getResXmlBlock()Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 48
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "From json: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/apk/JsonXmlInputSource;->getAlias()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/reandroid/apk/JsonXmlInputSource;->logVerbose(Ljava/lang/String;)V

    .line 49
    invoke-virtual {p0}, Lcom/reandroid/apk/JsonXmlInputSource;->newInstance()Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;

    move-result-object v0

    .line 50
    iget-object v1, p0, Lcom/reandroid/apk/JsonXmlInputSource;->inputSource:Lcom/reandroid/archive/InputSource;

    invoke-virtual {v1}, Lcom/reandroid/archive/InputSource;->openStream()Ljava/io/InputStream;

    move-result-object v1

    .line 52
    :try_start_0
    new-instance v2, Lcom/reandroid/json/JSONObject;

    invoke-direct {v2, v1}, Lcom/reandroid/json/JSONObject;-><init>(Ljava/io/InputStream;)V

    .line 53
    invoke-virtual {v0, v2}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->fromJson(Lcom/reandroid/json/JSONObject;)V
    :try_end_0
    .catch Lcom/reandroid/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 55
    new-instance v1, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p0, p0, Lcom/reandroid/apk/JsonXmlInputSource;->inputSource:Lcom/reandroid/archive/InputSource;

    invoke-virtual {p0}, Lcom/reandroid/archive/InputSource;->getAlias()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, ": "

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {v0}, Lcom/reandroid/json/JSONException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method private logError(Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 0

    .line 71
    iget-object p0, p0, Lcom/reandroid/apk/JsonXmlInputSource;->apkLogger:Lcom/reandroid/apk/APKLogger;

    if-eqz p0, :cond_0

    .line 72
    invoke-interface {p0, p1, p2}, Lcom/reandroid/apk/APKLogger;->logError(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_0
    return-void
.end method

.method private logVerbose(Ljava/lang/String;)V
    .locals 0

    .line 76
    iget-object p0, p0, Lcom/reandroid/apk/JsonXmlInputSource;->apkLogger:Lcom/reandroid/apk/APKLogger;

    if-eqz p0, :cond_0

    .line 77
    invoke-interface {p0, p1}, Lcom/reandroid/apk/APKLogger;->logVerbose(Ljava/lang/String;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public getLength()J
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 44
    invoke-direct {p0}, Lcom/reandroid/apk/JsonXmlInputSource;->getResXmlBlock()Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;

    move-result-object p0

    .line 45
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->countBytes()I

    move-result p0

    int-to-long v0, p0

    return-wide v0
.end method

.method logMessage(Ljava/lang/String;)V
    .locals 0

    .line 66
    iget-object p0, p0, Lcom/reandroid/apk/JsonXmlInputSource;->apkLogger:Lcom/reandroid/apk/APKLogger;

    if-eqz p0, :cond_0

    .line 67
    invoke-interface {p0, p1}, Lcom/reandroid/apk/APKLogger;->logMessage(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method newInstance()Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;
    .locals 0

    .line 60
    new-instance p0, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;

    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;-><init>()V

    return-object p0
.end method

.method public openStream()Ljava/io/InputStream;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 39
    invoke-direct {p0}, Lcom/reandroid/apk/JsonXmlInputSource;->getResXmlBlock()Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;

    move-result-object p0

    .line 40
    new-instance v0, Ljava/io/ByteArrayInputStream;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->getBytes()[B

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    return-object v0
.end method

.method setAPKLogger(Lcom/reandroid/apk/APKLogger;)V
    .locals 0

    .line 63
    iput-object p1, p0, Lcom/reandroid/apk/JsonXmlInputSource;->apkLogger:Lcom/reandroid/apk/APKLogger;

    return-void
.end method

.method public write(Ljava/io/OutputStream;)J
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 35
    invoke-direct {p0}, Lcom/reandroid/apk/JsonXmlInputSource;->getResXmlBlock()Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->writeBytes(Ljava/io/OutputStream;)I

    move-result p0

    int-to-long p0, p0

    return-wide p0
.end method
