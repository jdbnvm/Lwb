.class public Lcom/reandroid/xml/XMLFactory;
.super Ljava/lang/Object;
.source "XMLFactory.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static getKXmlSerializer(Lorg/xmlpull/v1/XmlSerializer;)Lcom/reandroid/xml/kxml2/KXmlSerializer;
    .locals 1

    .line 105
    instance-of v0, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;

    if-eqz v0, :cond_0

    .line 106
    check-cast p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;

    return-object p0

    .line 108
    :cond_0
    instance-of v0, p0, Lcom/reandroid/xml/XmlSerializerWrapper;

    if-eqz v0, :cond_1

    .line 109
    check-cast p0, Lcom/reandroid/xml/XmlSerializerWrapper;

    invoke-virtual {p0}, Lcom/reandroid/xml/XmlSerializerWrapper;->getBaseSerializer()Lorg/xmlpull/v1/XmlSerializer;

    move-result-object p0

    .line 110
    instance-of v0, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;

    if-eqz v0, :cond_0

    .line 111
    check-cast p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;

    return-object p0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public static newPullParser()Lorg/xmlpull/v1/XmlPullParser;
    .locals 3

    .line 62
    new-instance v0, Lcom/reandroid/xml/CloseableParser;

    invoke-direct {v0}, Lcom/reandroid/xml/CloseableParser;-><init>()V

    .line 64
    :try_start_0
    const-string v1, "http://xmlpull.org/v1/doc/features.html#process-namespaces"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Lorg/xmlpull/v1/XmlPullParser;->setFeature(Ljava/lang/String;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-object v0
.end method

.method public static newPullParser(Ljava/io/File;)Lorg/xmlpull/v1/XmlPullParser;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 42
    invoke-static {}, Lcom/reandroid/xml/XMLFactory;->newPullParser()Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v0

    .line 44
    :try_start_0
    invoke-static {p0}, Lcom/reandroid/utils/io/FileUtil;->inputStream(Ljava/io/File;)Ljava/io/InputStream;

    move-result-object v1

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/InputStream;Ljava/lang/String;)V

    .line 45
    invoke-static {v0, p0}, Lcom/reandroid/xml/XMLUtil;->setLocation(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception p0

    .line 47
    new-instance v0, Lorg/xmlpull/v1/XmlPullParserException;

    invoke-virtual {p0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static newPullParser(Ljava/io/InputStream;)Lorg/xmlpull/v1/XmlPullParser;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 57
    invoke-static {}, Lcom/reandroid/xml/XMLFactory;->newPullParser()Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v0

    const/4 v1, 0x0

    .line 58
    invoke-interface {v0, p0, v1}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/InputStream;Ljava/lang/String;)V

    return-object v0
.end method

.method public static newPullParser(Ljava/io/Reader;)Lorg/xmlpull/v1/XmlPullParser;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 52
    invoke-static {}, Lcom/reandroid/xml/XMLFactory;->newPullParser()Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v0

    .line 53
    invoke-interface {v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/Reader;)V

    return-object v0
.end method

.method public static newPullParser(Ljava/lang/String;)Lorg/xmlpull/v1/XmlPullParser;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 35
    invoke-static {}, Lcom/reandroid/xml/XMLFactory;->newPullParser()Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v0

    .line 36
    new-instance v1, Ljava/io/StringReader;

    invoke-direct {v1, p0}, Ljava/io/StringReader;-><init>(Ljava/lang/String;)V

    .line 37
    invoke-interface {v0, v1}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/Reader;)V

    .line 38
    const-string p0, "<XML_STRING>"

    invoke-static {v0, p0}, Lcom/reandroid/xml/XMLUtil;->setLocation(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/Object;)V

    return-object v0
.end method

.method public static newSerializer()Lorg/xmlpull/v1/XmlSerializer;
    .locals 1

    .line 95
    new-instance v0, Lcom/reandroid/xml/CloseableSerializer;

    invoke-direct {v0}, Lcom/reandroid/xml/CloseableSerializer;-><init>()V

    return-object v0
.end method

.method public static newSerializer(Ljava/io/File;)Lorg/xmlpull/v1/XmlSerializer;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 76
    invoke-static {p0}, Lcom/reandroid/utils/io/FileUtil;->outputStream(Ljava/io/File;)Ljava/io/OutputStream;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/xml/XMLFactory;->newSerializer(Ljava/io/OutputStream;)Lorg/xmlpull/v1/XmlSerializer;

    move-result-object p0

    return-object p0
.end method

.method public static newSerializer(Ljava/io/File;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 79
    invoke-static {p0}, Lcom/reandroid/utils/io/FileUtil;->outputStream(Ljava/io/File;)Ljava/io/OutputStream;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/reandroid/xml/XMLFactory;->newSerializer(Ljava/io/OutputStream;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    move-result-object p0

    return-object p0
.end method

.method public static newSerializer(Ljava/io/OutputStream;)Lorg/xmlpull/v1/XmlSerializer;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 82
    invoke-static {}, Lcom/reandroid/xml/XMLFactory;->newSerializer()Lorg/xmlpull/v1/XmlSerializer;

    move-result-object v0

    .line 83
    const-string v1, "utf-8"

    invoke-interface {v0, p0, v1}, Lorg/xmlpull/v1/XmlSerializer;->setOutput(Ljava/io/OutputStream;Ljava/lang/String;)V

    return-object v0
.end method

.method public static newSerializer(Ljava/io/OutputStream;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 87
    invoke-static {}, Lcom/reandroid/xml/XMLFactory;->newSerializer()Lorg/xmlpull/v1/XmlSerializer;

    move-result-object v0

    if-nez p1, :cond_0

    .line 89
    const-string p1, "utf-8"

    .line 91
    :cond_0
    invoke-interface {v0, p0, p1}, Lorg/xmlpull/v1/XmlSerializer;->setOutput(Ljava/io/OutputStream;Ljava/lang/String;)V

    return-object v0
.end method

.method public static newSerializer(Ljava/io/Writer;)Lorg/xmlpull/v1/XmlSerializer;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 71
    invoke-static {}, Lcom/reandroid/xml/XMLFactory;->newSerializer()Lorg/xmlpull/v1/XmlSerializer;

    move-result-object v0

    .line 72
    invoke-interface {v0, p0}, Lorg/xmlpull/v1/XmlSerializer;->setOutput(Ljava/io/Writer;)V

    return-object v0
.end method

.method public static setEnableIndentAttributes(Lorg/xmlpull/v1/XmlSerializer;Z)V
    .locals 0

    .line 99
    invoke-static {p0}, Lcom/reandroid/xml/XMLFactory;->getKXmlSerializer(Lorg/xmlpull/v1/XmlSerializer;)Lcom/reandroid/xml/kxml2/KXmlSerializer;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 101
    invoke-virtual {p0, p1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->setEnableIndentAttributes(Z)V

    :cond_0
    return-void
.end method
