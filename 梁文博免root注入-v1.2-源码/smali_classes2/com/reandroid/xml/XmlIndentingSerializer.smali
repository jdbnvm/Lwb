.class public Lcom/reandroid/xml/XmlIndentingSerializer;
.super Lcom/reandroid/xml/XmlSerializerWrapper;


# direct methods
.method public constructor <init>(Lorg/xmlpull/v1/XmlSerializer;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/reandroid/xml/XmlSerializerWrapper;-><init>(Lorg/xmlpull/v1/XmlSerializer;)V

    return-void
.end method

.method private static containsIndenting(Lorg/xmlpull/v1/XmlSerializer;)Z
    .locals 2

    :goto_0
    instance-of v0, p0, Lcom/reandroid/xml/XmlIndentingSerializer;

    if-nez v0, :cond_0

    instance-of v1, p0, Lcom/reandroid/xml/XmlSerializerWrapper;

    if-eqz v1, :cond_0

    check-cast p0, Lcom/reandroid/xml/XmlSerializerWrapper;

    invoke-virtual {p0}, Lcom/reandroid/xml/XmlSerializerWrapper;->getBaseSerializer()Lorg/xmlpull/v1/XmlSerializer;

    move-result-object p0

    goto :goto_0

    :cond_0
    return v0
.end method

.method public static create(Lorg/xmlpull/v1/XmlSerializer;)Lorg/xmlpull/v1/XmlSerializer;
    .locals 1

    invoke-static {p0}, Lcom/reandroid/xml/XmlIndentingSerializer;->containsIndenting(Lorg/xmlpull/v1/XmlSerializer;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p0

    :cond_0
    new-instance v0, Lcom/reandroid/xml/XmlIndentingSerializer;

    invoke-direct {v0, p0}, Lcom/reandroid/xml/XmlIndentingSerializer;-><init>(Lorg/xmlpull/v1/XmlSerializer;)V

    return-object v0
.end method

.method private setIndentFeature()V
    .locals 2

    sget-object v0, Lcom/reandroid/xml/XMLUtil;->FEATURE_INDENT_OUTPUT:Ljava/lang/String;

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Lcom/reandroid/xml/XMLUtil;->setFeatureSafe(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Z)V

    return-void
.end method


# virtual methods
.method public startDocument(Ljava/lang/String;Ljava/lang/Boolean;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/IllegalArgumentException;,
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    invoke-super {p0, p1, p2}, Lcom/reandroid/xml/XmlSerializerWrapper;->startDocument(Ljava/lang/String;Ljava/lang/Boolean;)V

    invoke-direct {p0}, Lcom/reandroid/xml/XmlIndentingSerializer;->setIndentFeature()V

    return-void
.end method

.method public startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/IllegalArgumentException;,
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    invoke-direct {p0}, Lcom/reandroid/xml/XmlIndentingSerializer;->setIndentFeature()V

    invoke-super {p0, p1, p2}, Lcom/reandroid/xml/XmlSerializerWrapper;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    move-result-object p0

    return-object p0
.end method
