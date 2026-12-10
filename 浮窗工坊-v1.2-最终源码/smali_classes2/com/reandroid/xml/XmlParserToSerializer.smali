.class public Lcom/reandroid/xml/XmlParserToSerializer;
.super Ljava/lang/Object;
.source "XmlParserToSerializer.java"


# instance fields
.field private depth:I

.field private enableIndent:Z

.field private final parser:Lorg/xmlpull/v1/XmlPullParser;

.field processNamespace:Z

.field reportNamespaceAttrs:Z

.field private serializer:Lorg/xmlpull/v1/XmlSerializer;


# direct methods
.method public constructor <init>(Lorg/xmlpull/v1/XmlPullParser;Lorg/xmlpull/v1/XmlSerializer;)V
    .locals 1

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 30
    iput v0, p0, Lcom/reandroid/xml/XmlParserToSerializer;->depth:I

    .line 36
    iput-object p1, p0, Lcom/reandroid/xml/XmlParserToSerializer;->parser:Lorg/xmlpull/v1/XmlPullParser;

    .line 37
    invoke-static {p2}, Lcom/reandroid/xml/XmlIndentingSerializer;->create(Lorg/xmlpull/v1/XmlSerializer;)Lorg/xmlpull/v1/XmlSerializer;

    move-result-object p2

    iput-object p2, p0, Lcom/reandroid/xml/XmlParserToSerializer;->serializer:Lorg/xmlpull/v1/XmlSerializer;

    const/4 p2, 0x1

    .line 38
    iput-boolean p2, p0, Lcom/reandroid/xml/XmlParserToSerializer;->enableIndent:Z

    .line 39
    const-string p0, "http://xmlpull.org/v1/doc/features.html#process-namespaces"

    invoke-static {p1, p0, p2}, Lcom/reandroid/xml/XMLUtil;->setFeatureSafe(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;Z)V

    .line 40
    const-string p0, "http://xmlpull.org/v1/doc/features.html#report-namespace-prefixes"

    invoke-static {p1, p0, p2}, Lcom/reandroid/xml/XMLUtil;->setFeatureSafe(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;Z)V

    return-void
.end method

.method private close()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 72
    iget-object v0, p0, Lcom/reandroid/xml/XmlParserToSerializer;->parser:Lorg/xmlpull/v1/XmlPullParser;

    .line 73
    instance-of v1, v0, Ljava/io/Closeable;

    if-eqz v1, :cond_0

    .line 74
    check-cast v0, Ljava/io/Closeable;

    invoke-interface {v0}, Ljava/io/Closeable;->close()V

    .line 76
    :cond_0
    iget-object p0, p0, Lcom/reandroid/xml/XmlParserToSerializer;->serializer:Lorg/xmlpull/v1/XmlSerializer;

    invoke-static {p0}, Lcom/reandroid/xml/XMLUtil;->close(Lorg/xmlpull/v1/XmlSerializer;)V

    return-void
.end method

.method private nextEvent(I)Z
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-ltz p1, :cond_0

    move v2, v1

    goto :goto_0

    :cond_0
    move v2, v0

    :goto_0
    packed-switch p1, :pswitch_data_0

    return v2

    .line 105
    :pswitch_0
    invoke-direct {p0}, Lcom/reandroid/xml/XmlParserToSerializer;->onDocDecl()V

    return v2

    .line 99
    :pswitch_1
    invoke-direct {p0}, Lcom/reandroid/xml/XmlParserToSerializer;->onComment()V

    return v2

    .line 108
    :pswitch_2
    invoke-direct {p0}, Lcom/reandroid/xml/XmlParserToSerializer;->onProcessingInstruction()V

    return v2

    .line 102
    :pswitch_3
    invoke-direct {p0}, Lcom/reandroid/xml/XmlParserToSerializer;->onIgnorableWhitespace()V

    return v2

    .line 93
    :pswitch_4
    invoke-direct {p0}, Lcom/reandroid/xml/XmlParserToSerializer;->onEntityRef()V

    return v2

    .line 96
    :pswitch_5
    invoke-direct {p0}, Lcom/reandroid/xml/XmlParserToSerializer;->onCdsect()V

    return v2

    .line 90
    :pswitch_6
    invoke-direct {p0}, Lcom/reandroid/xml/XmlParserToSerializer;->onText()V

    return v2

    .line 111
    :pswitch_7
    invoke-direct {p0}, Lcom/reandroid/xml/XmlParserToSerializer;->onEndTag()V

    .line 112
    iget p1, p0, Lcom/reandroid/xml/XmlParserToSerializer;->depth:I

    sub-int/2addr p1, v1

    iput p1, p0, Lcom/reandroid/xml/XmlParserToSerializer;->depth:I

    if-eqz p1, :cond_1

    return v1

    :cond_1
    return v0

    .line 86
    :pswitch_8
    invoke-direct {p0}, Lcom/reandroid/xml/XmlParserToSerializer;->onStartTag()V

    .line 87
    iget p1, p0, Lcom/reandroid/xml/XmlParserToSerializer;->depth:I

    add-int/2addr p1, v1

    iput p1, p0, Lcom/reandroid/xml/XmlParserToSerializer;->depth:I

    return v2

    .line 116
    :pswitch_9
    invoke-direct {p0}, Lcom/reandroid/xml/XmlParserToSerializer;->onEndDocument()V

    .line 117
    iget p1, p0, Lcom/reandroid/xml/XmlParserToSerializer;->depth:I

    sub-int/2addr p1, v1

    iput p1, p0, Lcom/reandroid/xml/XmlParserToSerializer;->depth:I

    if-eqz p1, :cond_2

    return v1

    :cond_2
    return v0

    .line 82
    :pswitch_a
    invoke-direct {p0}, Lcom/reandroid/xml/XmlParserToSerializer;->onStartDocument()V

    .line 83
    iget p1, p0, Lcom/reandroid/xml/XmlParserToSerializer;->depth:I

    add-int/2addr p1, v1

    iput p1, p0, Lcom/reandroid/xml/XmlParserToSerializer;->depth:I

    return v2

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private onCdsect()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 161
    iget-object v0, p0, Lcom/reandroid/xml/XmlParserToSerializer;->serializer:Lorg/xmlpull/v1/XmlSerializer;

    iget-object p0, p0, Lcom/reandroid/xml/XmlParserToSerializer;->parser:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0}, Lorg/xmlpull/v1/XmlSerializer;->cdsect(Ljava/lang/String;)V

    return-void
.end method

.method private onComment()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 164
    iget-object v0, p0, Lcom/reandroid/xml/XmlParserToSerializer;->serializer:Lorg/xmlpull/v1/XmlSerializer;

    iget-object p0, p0, Lcom/reandroid/xml/XmlParserToSerializer;->parser:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0}, Lorg/xmlpull/v1/XmlSerializer;->comment(Ljava/lang/String;)V

    return-void
.end method

.method private onDocDecl()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 173
    iget-object v0, p0, Lcom/reandroid/xml/XmlParserToSerializer;->serializer:Lorg/xmlpull/v1/XmlSerializer;

    iget-object p0, p0, Lcom/reandroid/xml/XmlParserToSerializer;->parser:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0}, Lorg/xmlpull/v1/XmlSerializer;->docdecl(Ljava/lang/String;)V

    return-void
.end method

.method private onEndDocument()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 170
    iget-object p0, p0, Lcom/reandroid/xml/XmlParserToSerializer;->serializer:Lorg/xmlpull/v1/XmlSerializer;

    invoke-interface {p0}, Lorg/xmlpull/v1/XmlSerializer;->endDocument()V

    return-void
.end method

.method private onEndTag()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 167
    iget-object v0, p0, Lcom/reandroid/xml/XmlParserToSerializer;->serializer:Lorg/xmlpull/v1/XmlSerializer;

    iget-object v1, p0, Lcom/reandroid/xml/XmlParserToSerializer;->parser:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v1}, Lorg/xmlpull/v1/XmlPullParser;->getNamespace()Ljava/lang/String;

    move-result-object v1

    iget-object p0, p0, Lcom/reandroid/xml/XmlParserToSerializer;->parser:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, v1, p0}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    return-void
.end method

.method private onEntityRef()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 158
    iget-object v0, p0, Lcom/reandroid/xml/XmlParserToSerializer;->serializer:Lorg/xmlpull/v1/XmlSerializer;

    iget-object p0, p0, Lcom/reandroid/xml/XmlParserToSerializer;->parser:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0}, Lorg/xmlpull/v1/XmlSerializer;->entityRef(Ljava/lang/String;)V

    return-void
.end method

.method private onIgnorableWhitespace()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 176
    iget-object v0, p0, Lcom/reandroid/xml/XmlParserToSerializer;->serializer:Lorg/xmlpull/v1/XmlSerializer;

    iget-object p0, p0, Lcom/reandroid/xml/XmlParserToSerializer;->parser:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0}, Lorg/xmlpull/v1/XmlSerializer;->ignorableWhitespace(Ljava/lang/String;)V

    return-void
.end method

.method private onProcessingInstruction()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 179
    iget-object v0, p0, Lcom/reandroid/xml/XmlParserToSerializer;->serializer:Lorg/xmlpull/v1/XmlSerializer;

    iget-object p0, p0, Lcom/reandroid/xml/XmlParserToSerializer;->parser:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0}, Lorg/xmlpull/v1/XmlSerializer;->processingInstruction(Ljava/lang/String;)V

    return-void
.end method

.method private onStartDocument()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 125
    iget-object v0, p0, Lcom/reandroid/xml/XmlParserToSerializer;->serializer:Lorg/xmlpull/v1/XmlSerializer;

    iget-object v1, p0, Lcom/reandroid/xml/XmlParserToSerializer;->parser:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v1}, Lorg/xmlpull/v1/XmlPullParser;->getInputEncoding()Ljava/lang/String;

    move-result-object v1

    iget-object p0, p0, Lcom/reandroid/xml/XmlParserToSerializer;->parser:Lorg/xmlpull/v1/XmlPullParser;

    sget-object v2, Lcom/reandroid/xml/XMLUtil;->PROPERTY_XMLDECL_STANDALONE:Ljava/lang/String;

    .line 126
    invoke-static {p0, v2}, Lcom/reandroid/xml/XMLUtil;->getPropertySafe(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    .line 125
    invoke-interface {v0, v1, p0}, Lorg/xmlpull/v1/XmlSerializer;->startDocument(Ljava/lang/String;Ljava/lang/Boolean;)V

    return-void
.end method

.method private onStartTag()V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 129
    iget-object v0, p0, Lcom/reandroid/xml/XmlParserToSerializer;->parser:Lorg/xmlpull/v1/XmlPullParser;

    .line 130
    iget-object v1, p0, Lcom/reandroid/xml/XmlParserToSerializer;->serializer:Lorg/xmlpull/v1/XmlSerializer;

    .line 132
    iget-boolean v2, p0, Lcom/reandroid/xml/XmlParserToSerializer;->processNamespace:Z

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    .line 133
    iget-boolean p0, p0, Lcom/reandroid/xml/XmlParserToSerializer;->reportNamespaceAttrs:Z

    if-nez p0, :cond_1

    .line 136
    :cond_0
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    move-result p0

    invoke-interface {v0, p0}, Lorg/xmlpull/v1/XmlPullParser;->getNamespaceCount(I)I

    move-result p0

    move v4, v3

    :goto_0
    if-ge v4, p0, :cond_1

    .line 138
    invoke-interface {v0, v4}, Lorg/xmlpull/v1/XmlPullParser;->getNamespacePrefix(I)Ljava/lang/String;

    move-result-object v5

    .line 139
    invoke-interface {v0, v4}, Lorg/xmlpull/v1/XmlPullParser;->getNamespaceUri(I)Ljava/lang/String;

    move-result-object v6

    .line 140
    invoke-interface {v1, v5, v6}, Lorg/xmlpull/v1/XmlSerializer;->setPrefix(Ljava/lang/String;Ljava/lang/String;)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 143
    :cond_1
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getNamespace()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, p0, v4}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 144
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeCount()I

    move-result p0

    :goto_1
    if-ge v3, p0, :cond_3

    if-eqz v2, :cond_2

    .line 147
    invoke-interface {v0, v3}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeNamespace(I)Ljava/lang/String;

    move-result-object v4

    goto :goto_2

    :cond_2
    const/4 v4, 0x0

    .line 150
    :goto_2
    invoke-interface {v0, v3}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object v5

    .line 151
    invoke-interface {v0, v3}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v6

    .line 149
    invoke-interface {v1, v4, v5, v6}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_3
    return-void
.end method

.method private onText()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 155
    iget-object v0, p0, Lcom/reandroid/xml/XmlParserToSerializer;->serializer:Lorg/xmlpull/v1/XmlSerializer;

    iget-object p0, p0, Lcom/reandroid/xml/XmlParserToSerializer;->parser:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    return-void
.end method


# virtual methods
.method public setEnableIndent(Z)V
    .locals 1

    .line 44
    iget-boolean v0, p0, Lcom/reandroid/xml/XmlParserToSerializer;->enableIndent:Z

    if-eq p1, v0, :cond_1

    .line 47
    iput-boolean p1, p0, Lcom/reandroid/xml/XmlParserToSerializer;->enableIndent:Z

    .line 50
    iget-object v0, p0, Lcom/reandroid/xml/XmlParserToSerializer;->serializer:Lorg/xmlpull/v1/XmlSerializer;

    if-eqz p1, :cond_0

    .line 49
    invoke-static {v0}, Lcom/reandroid/xml/XmlIndentingSerializer;->create(Lorg/xmlpull/v1/XmlSerializer;)Lorg/xmlpull/v1/XmlSerializer;

    move-result-object p1

    iput-object p1, p0, Lcom/reandroid/xml/XmlParserToSerializer;->serializer:Lorg/xmlpull/v1/XmlSerializer;

    return-void

    .line 50
    :cond_0
    instance-of p1, v0, Lcom/reandroid/xml/XmlIndentingSerializer;

    if-eqz p1, :cond_1

    .line 51
    check-cast v0, Lcom/reandroid/xml/XmlIndentingSerializer;

    invoke-virtual {v0}, Lcom/reandroid/xml/XmlIndentingSerializer;->getBaseSerializer()Lorg/xmlpull/v1/XmlSerializer;

    move-result-object p1

    iput-object p1, p0, Lcom/reandroid/xml/XmlParserToSerializer;->serializer:Lorg/xmlpull/v1/XmlSerializer;

    :cond_1
    return-void
.end method

.method public write()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 56
    iget-object v0, p0, Lcom/reandroid/xml/XmlParserToSerializer;->parser:Lorg/xmlpull/v1/XmlPullParser;

    .line 58
    const-string v1, "http://xmlpull.org/v1/doc/features.html#process-namespaces"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/reandroid/xml/XMLUtil;->getFeatureSafe(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Lcom/reandroid/xml/XmlParserToSerializer;->processNamespace:Z

    .line 61
    const-string v1, "http://xmlpull.org/v1/doc/features.html#report-namespace-prefixes"

    invoke-static {v0, v1, v2}, Lcom/reandroid/xml/XMLUtil;->getFeatureSafe(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Lcom/reandroid/xml/XmlParserToSerializer;->reportNamespaceAttrs:Z

    .line 64
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->nextToken()I

    move-result v1

    .line 65
    :goto_0
    invoke-direct {p0, v1}, Lcom/reandroid/xml/XmlParserToSerializer;->nextEvent(I)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 66
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->nextToken()I

    move-result v1

    goto :goto_0

    .line 68
    :cond_0
    iget-object v0, p0, Lcom/reandroid/xml/XmlParserToSerializer;->serializer:Lorg/xmlpull/v1/XmlSerializer;

    invoke-interface {v0}, Lorg/xmlpull/v1/XmlSerializer;->flush()V

    .line 69
    invoke-direct {p0}, Lcom/reandroid/xml/XmlParserToSerializer;->close()V

    return-void
.end method
