.class public Lcom/reandroid/apk/xmlencoder/XMLEncodeSource;
.super Lcom/reandroid/archive/ByteInputSource;
.source "XMLEncodeSource.java"


# static fields
.field private static final DISPOSED:[B


# instance fields
.field private array:[B

.field private mLogger:Lcom/reandroid/apk/APKLogger;

.field private final packageBlock:Lcom/reandroid/arsc/chunk/PackageBlock;

.field private final parserSource:Lcom/reandroid/xml/source/XMLParserSource;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x0

    .line 96
    new-array v0, v0, [B

    sput-object v0, Lcom/reandroid/apk/xmlencoder/XMLEncodeSource;->DISPOSED:[B

    return-void
.end method

.method public constructor <init>(Lcom/reandroid/arsc/chunk/PackageBlock;Lcom/reandroid/xml/source/XMLParserSource;)V
    .locals 2

    .line 25
    sget-object v0, Lcom/reandroid/apk/xmlencoder/XMLEncodeSource;->DISPOSED:[B

    invoke-interface {p2}, Lcom/reandroid/xml/source/XMLParserSource;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/reandroid/archive/ByteInputSource;-><init>([BLjava/lang/String;)V

    .line 26
    iput-object p1, p0, Lcom/reandroid/apk/xmlencoder/XMLEncodeSource;->packageBlock:Lcom/reandroid/arsc/chunk/PackageBlock;

    .line 27
    iput-object p2, p0, Lcom/reandroid/apk/xmlencoder/XMLEncodeSource;->parserSource:Lcom/reandroid/xml/source/XMLParserSource;

    return-void
.end method

.method private encode()Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 72
    iget-object v0, p0, Lcom/reandroid/apk/xmlencoder/XMLEncodeSource;->parserSource:Lcom/reandroid/xml/source/XMLParserSource;

    .line 73
    invoke-interface {v0}, Lcom/reandroid/xml/source/XMLParserSource;->getPath()Ljava/lang/String;

    move-result-object v1

    .line 74
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Encoding: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/reandroid/apk/xmlencoder/XMLEncodeSource;->logVerbose(Ljava/lang/String;)V

    .line 75
    invoke-interface {v0}, Lcom/reandroid/xml/source/XMLParserSource;->getParser()Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v0

    .line 77
    sget-object v2, Lcom/reandroid/app/AndroidManifest;->FILE_NAME:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 78
    new-instance v1, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;

    invoke-direct {v1}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;-><init>()V

    goto :goto_0

    .line 80
    :cond_0
    new-instance v1, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;

    invoke-direct {v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;-><init>()V

    .line 82
    :goto_0
    iget-object p0, p0, Lcom/reandroid/apk/xmlencoder/XMLEncodeSource;->packageBlock:Lcom/reandroid/arsc/chunk/PackageBlock;

    invoke-virtual {v1, p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->setPackageBlock(Lcom/reandroid/arsc/chunk/PackageBlock;)V

    .line 83
    invoke-virtual {v1, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->parse(Lorg/xmlpull/v1/XmlPullParser;)V

    .line 84
    invoke-static {v0}, Lcom/reandroid/utils/io/IOUtil;->close(Ljava/lang/Object;)V

    return-object v1
.end method

.method private getArray()[B
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 61
    iget-object v0, p0, Lcom/reandroid/apk/xmlencoder/XMLEncodeSource;->array:[B

    if-eqz v0, :cond_0

    return-object v0

    .line 65
    :cond_0
    :try_start_0
    invoke-direct {p0}, Lcom/reandroid/apk/xmlencoder/XMLEncodeSource;->encode()Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->getBytes()[B

    move-result-object v0

    iput-object v0, p0, Lcom/reandroid/apk/xmlencoder/XMLEncodeSource;->array:[B
    :try_end_0
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception p0

    .line 67
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, p0}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method private logVerbose(Ljava/lang/String;)V
    .locals 0

    .line 91
    iget-object p0, p0, Lcom/reandroid/apk/xmlencoder/XMLEncodeSource;->mLogger:Lcom/reandroid/apk/APKLogger;

    if-eqz p0, :cond_0

    .line 93
    invoke-interface {p0, p1}, Lcom/reandroid/apk/APKLogger;->logVerbose(Ljava/lang/String;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public disposeInputSource()V
    .locals 1

    .line 58
    sget-object v0, Lcom/reandroid/apk/xmlencoder/XMLEncodeSource;->DISPOSED:[B

    iput-object v0, p0, Lcom/reandroid/apk/xmlencoder/XMLEncodeSource;->array:[B

    return-void
.end method

.method public getBytes()[B
    .locals 1

    .line 51
    :try_start_0
    invoke-direct {p0}, Lcom/reandroid/apk/xmlencoder/XMLEncodeSource;->getArray()[B

    move-result-object p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    .line 53
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method public getCrc()J
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 35
    new-instance v0, Lcom/reandroid/utils/Crc32;

    invoke-direct {v0}, Lcom/reandroid/utils/Crc32;-><init>()V

    .line 36
    invoke-direct {p0}, Lcom/reandroid/apk/xmlencoder/XMLEncodeSource;->getArray()[B

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/reandroid/utils/Crc32;->update([B)V

    .line 37
    invoke-virtual {v0}, Lcom/reandroid/utils/Crc32;->getValue()J

    move-result-wide v0

    return-wide v0
.end method

.method public getLength()J
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 31
    invoke-direct {p0}, Lcom/reandroid/apk/xmlencoder/XMLEncodeSource;->getArray()[B

    move-result-object p0

    array-length p0, p0

    int-to-long v0, p0

    return-wide v0
.end method

.method public setApkLogger(Lcom/reandroid/apk/APKLogger;)V
    .locals 0

    .line 88
    iput-object p1, p0, Lcom/reandroid/apk/xmlencoder/XMLEncodeSource;->mLogger:Lcom/reandroid/apk/APKLogger;

    return-void
.end method

.method public write(Ljava/io/OutputStream;)J
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 41
    invoke-direct {p0}, Lcom/reandroid/apk/xmlencoder/XMLEncodeSource;->getArray()[B

    move-result-object v0

    .line 42
    sget-object v1, Lcom/reandroid/apk/xmlencoder/XMLEncodeSource;->DISPOSED:[B

    if-eq v0, v1, :cond_0

    const/4 p0, 0x0

    .line 45
    array-length v1, v0

    invoke-virtual {p1, v0, p0, v1}, Ljava/io/OutputStream;->write([BII)V

    .line 46
    array-length p0, v0

    int-to-long p0, p0

    return-wide p0

    .line 43
    :cond_0
    new-instance p1, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Disposed source: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/apk/xmlencoder/XMLEncodeSource;->getAlias()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
