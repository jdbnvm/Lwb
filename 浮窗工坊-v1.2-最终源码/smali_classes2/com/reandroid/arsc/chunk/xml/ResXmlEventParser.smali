.class public Lcom/reandroid/arsc/chunk/xml/ResXmlEventParser;
.super Ljava/lang/Object;
.source "ResXmlEventParser.java"

# interfaces
.implements Lorg/xmlpull/v1/XmlPullParser;


# instance fields
.field private final eventIterator:Ljava/util/Iterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/chunk/xml/ResXmlEvent;",
            ">;"
        }
    .end annotation
.end field

.field private location:Ljava/lang/Object;

.field private mCurrent:Lcom/reandroid/arsc/chunk/xml/ResXmlEvent;

.field private mFinished:Z

.field private mFirstPulled:Z

.field private processNamespaces:Z

.field private reportNamespaceAttrs:Z


# direct methods
.method public constructor <init>(Ljava/util/Iterator;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/chunk/xml/ResXmlEvent;",
            ">;)V"
        }
    .end annotation

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    iput-object p1, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlEventParser;->eventIterator:Ljava/util/Iterator;

    const/4 p1, 0x1

    .line 45
    iput-boolean p1, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlEventParser;->processNamespaces:Z

    .line 46
    iput-boolean p1, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlEventParser;->reportNamespaceAttrs:Z

    return-void
.end method

.method private decodeAttributeName(Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;)Ljava/lang/String;
    .locals 1

    if-eqz p1, :cond_1

    .line 136
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object v0

    if-nez v0, :cond_0

    .line 137
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEventParser;->isProcessNamespaces()Z

    move-result p0

    invoke-virtual {p1, p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getName(Z)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 139
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEventParser;->isProcessNamespaces()Z

    move-result p0

    invoke-virtual {p1, p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->decodeName(Z)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private decodeAttributeValue(Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;)Ljava/lang/String;
    .locals 1

    if-eqz p1, :cond_1

    .line 153
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->decodeValue()Ljava/lang/String;

    move-result-object p0

    .line 154
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object p1

    sget-object v0, Lcom/reandroid/arsc/value/ValueType;->STRING:Lcom/reandroid/arsc/value/ValueType;

    if-ne p1, v0, :cond_0

    .line 155
    invoke-static {p0}, Lcom/reandroid/arsc/coder/XmlSanitizer;->escapeSpecialCharacter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :cond_0
    return-object p0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private getNamespaceAttributeName(I)Ljava/lang/String;
    .locals 1

    .line 130
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEventParser;->getCurrentElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    .line 131
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getNamespaceAt(I)Lcom/reandroid/arsc/chunk/xml/ResXmlNamespace;

    move-result-object p0

    .line 132
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "xmlns:"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNamespace;->getPrefix()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private getNamespaceAttributeValue(I)Ljava/lang/String;
    .locals 0

    .line 169
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEventParser;->getCurrentElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    .line 170
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getNamespaceAt(I)Lcom/reandroid/arsc/chunk/xml/ResXmlNamespace;

    move-result-object p0

    .line 171
    invoke-interface {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNamespace;->getUri()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private getNamespaceCountInternal()I
    .locals 0

    .line 123
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEventParser;->getCurrentElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 125
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getNamespaceCount()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private getRealAttributeIndex(I)I
    .locals 1

    .line 117
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEventParser;->isCountNamespacesAsAttribute()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 118
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEventParser;->getNamespaceCountInternal()I

    move-result p0

    sub-int/2addr p1, p0

    :cond_0
    return p1
.end method

.method private getXmlNode()Lcom/reandroid/arsc/chunk/xml/ResXmlNode;
    .locals 0

    .line 73
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEventParser;->getCurrent()Lcom/reandroid/arsc/chunk/xml/ResXmlEvent;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 75
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEvent;->getXmlNode()Lcom/reandroid/arsc/chunk/xml/ResXmlNode;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private isCountNamespacesAsAttribute()Z
    .locals 1

    .line 106
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEventParser;->isProcessNamespaces()Z

    move-result v0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEventParser;->isReportNamespaceAttrs()Z

    move-result p0

    and-int/2addr v0, p0

    return v0
.end method

.method private nextParserEvent()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 62
    iput-boolean v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlEventParser;->mFirstPulled:Z

    .line 63
    iget-boolean v1, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlEventParser;->mFinished:Z

    if-nez v1, :cond_0

    iget-object v1, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlEventParser;->eventIterator:Ljava/util/Iterator;

    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 64
    iget-object v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlEventParser;->eventIterator:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/chunk/xml/ResXmlEvent;

    iput-object v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlEventParser;->mCurrent:Lcom/reandroid/arsc/chunk/xml/ResXmlEvent;

    return-void

    .line 66
    :cond_0
    iget-boolean v1, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlEventParser;->mFinished:Z

    if-nez v1, :cond_1

    .line 69
    iput-boolean v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlEventParser;->mFinished:Z

    return-void

    .line 67
    :cond_1
    new-instance v0, Lorg/xmlpull/v1/XmlPullParserException;

    const-string v1, "Finished"

    const/4 v2, 0x0

    invoke-direct {v0, v1, p0, v2}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/Throwable;)V

    throw v0
.end method


# virtual methods
.method public defineEntityReplacementText(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public getAttribute(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;
    .locals 0

    .line 162
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEventParser;->getCurrentElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 164
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->searchAttribute(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getAttributeCount()I
    .locals 2

    .line 395
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEventParser;->getCurrentElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 397
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getAttributeCount()I

    move-result v1

    .line 398
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEventParser;->isCountNamespacesAsAttribute()Z

    move-result p0

    if-eqz p0, :cond_0

    .line 399
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getNamespaceCount()I

    move-result p0

    add-int/2addr v1, p0

    :cond_0
    return v1

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public getAttributeName(I)Ljava/lang/String;
    .locals 1

    .line 418
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEventParser;->isCountNamespacesAsAttribute()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 419
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEventParser;->getNamespaceCountInternal()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 421
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlEventParser;->getNamespaceAttributeName(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 424
    :cond_0
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlEventParser;->getResXmlAttributeAt(I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlEventParser;->decodeAttributeName(Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getAttributeNamespace(I)Ljava/lang/String;
    .locals 1

    .line 407
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEventParser;->isProcessNamespaces()Z

    move-result v0

    if-nez v0, :cond_0

    .line 408
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlEventParser;->getResXmlAttributeAt(I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 410
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getUri()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getAttributePrefix(I)Ljava/lang/String;
    .locals 1

    .line 429
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEventParser;->isProcessNamespaces()Z

    move-result v0

    if-nez v0, :cond_0

    .line 430
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlEventParser;->getResXmlAttributeAt(I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 432
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getPrefix()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getAttributeType(I)Ljava/lang/String;
    .locals 0

    .line 440
    const-string p0, "CDATA"

    return-object p0
.end method

.method public getAttributeValue(I)Ljava/lang/String;
    .locals 1

    .line 450
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEventParser;->isCountNamespacesAsAttribute()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 451
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEventParser;->getNamespaceCountInternal()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 453
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlEventParser;->getNamespaceAttributeValue(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 456
    :cond_0
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlEventParser;->getResXmlAttributeAt(I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlEventParser;->decodeAttributeValue(Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 461
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlEventParser;->getAttribute(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlEventParser;->decodeAttributeValue(Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getColumnNumber()I
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public getCurrent()Lcom/reandroid/arsc/chunk/xml/ResXmlEvent;
    .locals 1

    .line 50
    iget-boolean v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlEventParser;->mFinished:Z

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 53
    :cond_0
    iget-boolean v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlEventParser;->mFirstPulled:Z

    if-nez v0, :cond_1

    .line 55
    :try_start_0
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEventParser;->nextParserEvent()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 59
    :catchall_0
    :cond_1
    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlEventParser;->mCurrent:Lcom/reandroid/arsc/chunk/xml/ResXmlEvent;

    return-object p0
.end method

.method public getCurrentElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;
    .locals 1

    .line 80
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEventParser;->getXmlNode()Lcom/reandroid/arsc/chunk/xml/ResXmlNode;

    move-result-object p0

    .line 81
    instance-of v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    if-eqz v0, :cond_0

    .line 82
    check-cast p0, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    return-object p0

    .line 84
    :cond_0
    invoke-static {}, Lcom/reandroid/utils/ObjectsUtil;->getNull()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    return-object p0
.end method

.method public getDepth()I
    .locals 0

    .line 282
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEventParser;->getCurrent()Lcom/reandroid/arsc/chunk/xml/ResXmlEvent;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 284
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEvent;->getDepth()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public getDocument()Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;
    .locals 1

    .line 87
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEventParser;->getXmlNode()Lcom/reandroid/arsc/chunk/xml/ResXmlNode;

    move-result-object p0

    .line 88
    instance-of v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;

    if-eqz v0, :cond_0

    .line 89
    check-cast p0, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;

    return-object p0

    .line 91
    :cond_0
    instance-of v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    if-eqz v0, :cond_1

    .line 92
    check-cast p0, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getParentDocument()Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;

    move-result-object p0

    return-object p0

    .line 94
    :cond_1
    instance-of v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;

    if-eqz v0, :cond_3

    .line 95
    check-cast p0, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;->getParentNode()Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;

    move-result-object p0

    .line 96
    instance-of v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;

    if-eqz v0, :cond_2

    .line 97
    check-cast p0, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;

    return-object p0

    .line 99
    :cond_2
    instance-of v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    if-eqz v0, :cond_3

    .line 100
    check-cast p0, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getParentDocument()Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;

    move-result-object p0

    return-object p0

    .line 103
    :cond_3
    invoke-static {}, Lcom/reandroid/utils/ObjectsUtil;->getNull()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;

    return-object p0
.end method

.method public getEventType()I
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 466
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEventParser;->getCurrent()Lcom/reandroid/arsc/chunk/xml/ResXmlEvent;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 468
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEvent;->getType()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, -0x1

    return p0
.end method

.method public getFeature(Ljava/lang/String;)Z
    .locals 1

    .line 186
    const-string v0, "http://xmlpull.org/v1/doc/features.html#process-namespaces"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 187
    iget-boolean p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlEventParser;->processNamespaces:Z

    return p0

    .line 188
    :cond_0
    const-string v0, "http://xmlpull.org/v1/doc/features.html#report-namespace-prefixes"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 189
    iget-boolean p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlEventParser;->reportNamespaceAttrs:Z

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public getInputEncoding()Ljava/lang/String;
    .locals 0

    .line 223
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEventParser;->getDocument()Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 225
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->getEncoding()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getLineNumber()I
    .locals 0

    .line 315
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEventParser;->getCurrent()Lcom/reandroid/arsc/chunk/xml/ResXmlEvent;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 317
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEvent;->getLineNumber()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    .line 369
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEventParser;->getCurrentElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 371
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getNamespace()Ljava/lang/String;
    .locals 0

    .line 361
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEventParser;->getCurrentElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 363
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getUri()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getNamespace(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 270
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEventParser;->getCurrentElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 272
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getNamespaceForPrefix(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlNamespace;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 274
    invoke-interface {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNamespace;->getUri()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getNamespaceCount(I)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 237
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEventParser;->isCountNamespacesAsAttribute()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 240
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEventParser;->getCurrentElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    :goto_0
    if-eqz p0, :cond_2

    .line 241
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getDepth()I

    move-result v0

    if-le v0, p1, :cond_1

    .line 242
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getParentElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    goto :goto_0

    .line 245
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getNamespaceCount()I

    move-result p0

    return p0

    :cond_2
    return v1
.end method

.method public getNamespacePrefix(I)Ljava/lang/String;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 252
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEventParser;->getCurrentElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 254
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getNamespaceAt(I)Lcom/reandroid/arsc/chunk/xml/ResXmlNamespace;

    move-result-object p0

    invoke-interface {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNamespace;->getPrefix()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getNamespaceUri(I)Ljava/lang/String;
    .locals 0

    .line 261
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEventParser;->getCurrentElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 263
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getNamespaceAt(I)Lcom/reandroid/arsc/chunk/xml/ResXmlNamespace;

    move-result-object p0

    invoke-interface {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNamespace;->getUri()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getPositionDescription()Ljava/lang/String;
    .locals 3

    .line 291
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 292
    invoke-static {p0}, Lcom/reandroid/xml/XMLUtil;->getLocation(Lorg/xmlpull/v1/XmlPullParser;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 294
    const-string v2, " at "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 295
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 297
    :cond_0
    const-string v1, " Binary XML file line #"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 298
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEventParser;->getLineNumber()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 299
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEventParser;->getCurrentElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 301
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEventParser;->getCurrent()Lcom/reandroid/arsc/chunk/xml/ResXmlEvent;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEvent;->getType()I

    move-result p0

    const/4 v2, 0x2

    if-ne p0, v2, :cond_1

    .line 302
    const-string p0, " START_TAG "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 304
    :cond_1
    const-string p0, " END_TAG "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_0
    const/16 p0, 0x3c

    .line 306
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/4 p0, 0x1

    .line 307
    invoke-virtual {v1, p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getName(Z)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p0, 0x3e

    .line 308
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 310
    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getPrefix()Ljava/lang/String;
    .locals 0

    .line 377
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEventParser;->getCurrentElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 379
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getPrefix()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getProperty(Ljava/lang/String;)Ljava/lang/Object;
    .locals 1

    .line 205
    sget-object v0, Lcom/reandroid/xml/XMLUtil;->PROPERTY_LOCATION:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 206
    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlEventParser;->location:Ljava/lang/Object;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getResXmlAttributeAt(I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;
    .locals 0

    .line 144
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlEventParser;->getRealAttributeIndex(I)I

    move-result p1

    .line 145
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEventParser;->getCurrentElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 149
    :cond_0
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getAttributeAt(I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object p0

    return-object p0
.end method

.method public getText()Ljava/lang/String;
    .locals 0

    .line 338
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEventParser;->getCurrent()Lcom/reandroid/arsc/chunk/xml/ResXmlEvent;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 340
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEvent;->getText()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getTextCharacters([I)[C
    .locals 2

    .line 347
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEventParser;->getText()Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-nez p0, :cond_0

    const/4 p0, -0x1

    .line 349
    aput p0, p1, v1

    .line 350
    aput p0, p1, v0

    const/4 p0, 0x0

    return-object p0

    .line 353
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->toCharArray()[C

    move-result-object p0

    .line 354
    aput v1, p1, v1

    .line 355
    array-length v1, p0

    aput v1, p1, v0

    return-object p0
.end method

.method public isAttributeDefault(I)Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public isEmptyElementTag()Z
    .locals 2

    .line 385
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEventParser;->getCurrentElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    const/4 v0, 0x1

    if-eqz p0, :cond_1

    .line 387
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->size()I

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getAttributeCount()I

    move-result p0

    if-nez p0, :cond_0

    return v0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    return v0
.end method

.method public isProcessNamespaces()Z
    .locals 0

    .line 110
    iget-boolean p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlEventParser;->processNamespaces:Z

    return p0
.end method

.method public isReportNamespaceAttrs()Z
    .locals 0

    .line 113
    iget-boolean p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlEventParser;->reportNamespaceAttrs:Z

    return p0
.end method

.method public isWhitespace()Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 329
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEventParser;->getXmlNode()Lcom/reandroid/arsc/chunk/xml/ResXmlNode;

    move-result-object p0

    .line 330
    instance-of v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;

    if-eqz v0, :cond_0

    .line 331
    check-cast p0, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;->isBlank()Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public next()I
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 475
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEventParser;->nextParserEvent()V

    .line 476
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEventParser;->getEventType()I

    move-result p0

    return p0
.end method

.method public nextTag()I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 512
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEventParser;->getEventType()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    .line 516
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEventParser;->next()I

    move-result v0

    :goto_0
    if-eq v0, v1, :cond_0

    const/4 v2, 0x1

    if-eq v0, v2, :cond_0

    .line 518
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEventParser;->next()I

    move-result v0

    goto :goto_0

    :cond_0
    return v0

    .line 514
    :cond_1
    new-instance v0, Lorg/xmlpull/v1/XmlPullParserException;

    const-string v1, "precondition: START_TAG"

    const/4 v2, 0x0

    invoke-direct {v0, v1, p0, v2}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/Throwable;)V

    throw v0
.end method

.method public nextText()Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 497
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEventParser;->getEventType()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_2

    :goto_0
    const/4 v1, 0x4

    if-eq v0, v1, :cond_0

    const/4 v2, 0x3

    if-eq v0, v2, :cond_0

    const/4 v2, 0x1

    if-eq v0, v2, :cond_0

    .line 502
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEventParser;->next()I

    move-result v0

    goto :goto_0

    :cond_0
    if-ne v0, v1, :cond_1

    .line 505
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEventParser;->getText()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 507
    :cond_1
    const-string p0, ""

    return-object p0

    .line 499
    :cond_2
    new-instance v0, Lorg/xmlpull/v1/XmlPullParserException;

    const-string v1, "precondition: START_TAG"

    const/4 v2, 0x0

    invoke-direct {v0, v1, p0, v2}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/Throwable;)V

    throw v0
.end method

.method public nextToken()I
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 481
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEventParser;->nextParserEvent()V

    .line 482
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEventParser;->getEventType()I

    move-result p0

    return p0
.end method

.method public require(ILjava/lang/String;Ljava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 487
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEventParser;->getEventType()I

    move-result v0

    if-ne p1, v0, :cond_2

    if-eqz p2, :cond_0

    .line 488
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEventParser;->getNamespace()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_0
    if-eqz p3, :cond_1

    .line 489
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEventParser;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_1
    return-void

    .line 490
    :cond_2
    new-instance v0, Lorg/xmlpull/v1/XmlPullParserException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "expected: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v2, Lcom/reandroid/arsc/chunk/xml/ResXmlEventParser;->TYPES:[Ljava/lang/String;

    aget-object p1, v2, p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " {"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "}"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    invoke-direct {v0, p1, p0, p2}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/Throwable;)V

    throw v0
.end method

.method public setFeature(Ljava/lang/String;Z)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 176
    const-string v0, "http://xmlpull.org/v1/doc/features.html#process-namespaces"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 177
    iput-boolean p2, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlEventParser;->processNamespaces:Z

    return-void

    .line 178
    :cond_0
    const-string v0, "http://xmlpull.org/v1/doc/features.html#report-namespace-prefixes"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 179
    iput-boolean p2, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlEventParser;->reportNamespaceAttrs:Z

    return-void

    .line 181
    :cond_1
    new-instance p0, Lorg/xmlpull/v1/XmlPullParserException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Unsupported feature: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public setInput(Ljava/io/InputStream;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    return-void
.end method

.method public setInput(Ljava/io/Reader;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    return-void
.end method

.method public setProperty(Ljava/lang/String;Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 196
    sget-object v0, Lcom/reandroid/xml/XMLUtil;->PROPERTY_LOCATION:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 197
    iput-object p2, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlEventParser;->location:Ljava/lang/Object;

    return-void

    .line 199
    :cond_0
    new-instance p0, Lorg/xmlpull/v1/XmlPullParserException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "unsupported property: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
