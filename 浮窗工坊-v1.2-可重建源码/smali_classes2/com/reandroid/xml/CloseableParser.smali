.class public Lcom/reandroid/xml/CloseableParser;
.super Lcom/reandroid/xml/kxml2/KXmlParser;
.source "CloseableParser.java"

# interfaces
.implements Ljava/io/Closeable;


# instance fields
.field private inputStream:Ljava/io/InputStream;

.field private reader:Ljava/io/Reader;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 33
    invoke-direct {p0}, Lcom/reandroid/xml/kxml2/KXmlParser;-><init>()V

    return-void
.end method

.method private isClosed()Z
    .locals 1

    .line 84
    iget-object v0, p0, Lcom/reandroid/xml/CloseableParser;->reader:Ljava/io/Reader;

    if-nez v0, :cond_0

    iget-object p0, p0, Lcom/reandroid/xml/CloseableParser;->inputStream:Ljava/io/InputStream;

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public close()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 74
    iget-object v0, p0, Lcom/reandroid/xml/CloseableParser;->reader:Ljava/io/Reader;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 75
    invoke-virtual {v0}, Ljava/io/Reader;->close()V

    .line 76
    iput-object v1, p0, Lcom/reandroid/xml/CloseableParser;->reader:Ljava/io/Reader;

    .line 78
    :cond_0
    iget-object v0, p0, Lcom/reandroid/xml/CloseableParser;->inputStream:Ljava/io/InputStream;

    if-eqz v0, :cond_1

    .line 79
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 80
    iput-object v1, p0, Lcom/reandroid/xml/CloseableParser;->inputStream:Ljava/io/InputStream;

    :cond_1
    return-void
.end method

.method public next()I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 39
    invoke-direct {p0}, Lcom/reandroid/xml/CloseableParser;->isClosed()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    .line 42
    :cond_0
    invoke-super {p0}, Lcom/reandroid/xml/kxml2/KXmlParser;->next()I

    move-result v0

    if-ne v0, v1, :cond_1

    .line 44
    invoke-virtual {p0}, Lcom/reandroid/xml/CloseableParser;->close()V

    :cond_1
    return v0
.end method

.method public nextToken()I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 52
    invoke-direct {p0}, Lcom/reandroid/xml/CloseableParser;->isClosed()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    .line 55
    :cond_0
    invoke-super {p0}, Lcom/reandroid/xml/kxml2/KXmlParser;->nextToken()I

    move-result v0

    if-ne v0, v1, :cond_1

    .line 57
    invoke-virtual {p0}, Lcom/reandroid/xml/CloseableParser;->close()V

    :cond_1
    return v0
.end method

.method public setInput(Ljava/io/InputStream;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 69
    invoke-super {p0, p1, p2}, Lcom/reandroid/xml/kxml2/KXmlParser;->setInput(Ljava/io/InputStream;Ljava/lang/String;)V

    .line 70
    iput-object p1, p0, Lcom/reandroid/xml/CloseableParser;->inputStream:Ljava/io/InputStream;

    return-void
.end method

.method public setInput(Ljava/io/Reader;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 64
    invoke-super {p0, p1}, Lcom/reandroid/xml/kxml2/KXmlParser;->setInput(Ljava/io/Reader;)V

    .line 65
    iput-object p1, p0, Lcom/reandroid/xml/CloseableParser;->reader:Ljava/io/Reader;

    return-void
.end method
