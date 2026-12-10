.class public Lcom/reandroid/arsc/chunk/xml/ResXmlPullSerializer;
.super Ljava/lang/Object;
.source "ResXmlPullSerializer.java"

# interfaces
.implements Lorg/xmlpull/v1/XmlSerializer;


# instance fields
.field private mCurrentElement:Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

.field private mCurrentPackage:Lcom/reandroid/arsc/chunk/PackageBlock;

.field private mCurrentText:Ljava/lang/StringBuilder;

.field private mDocument:Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;

.field private mEndDocument:Z

.field private mValidateValues:Z


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private appendText(Ljava/lang/String;)V
    .locals 1

    if-nez p1, :cond_0

    return-void

    .line 323
    :cond_0
    iget-object v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlPullSerializer;->mCurrentText:Ljava/lang/StringBuilder;

    if-nez v0, :cond_1

    .line 325
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 326
    iput-object v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlPullSerializer;->mCurrentText:Ljava/lang/StringBuilder;

    .line 328
    :cond_1
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void
.end method

.method private flushText()V
    .locals 2

    .line 308
    iget-object v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlPullSerializer;->mCurrentText:Ljava/lang/StringBuilder;

    if-eqz v0, :cond_0

    .line 311
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    .line 312
    iput-object v1, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlPullSerializer;->mCurrentText:Ljava/lang/StringBuilder;

    .line 313
    invoke-static {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlPullSerializer;->isIndent(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    :cond_0
    return-void

    .line 316
    :cond_1
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlPullSerializer;->getCurrentElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    .line 317
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->newText()Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;

    move-result-object p0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;->setText(Ljava/lang/String;)V

    return-void
.end method

.method private getCurrentDocument()Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;
    .locals 3

    .line 74
    iget-object v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlPullSerializer;->mDocument:Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;

    .line 75
    iget-boolean v1, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlPullSerializer;->mEndDocument:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 77
    iput-object v2, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlPullSerializer;->mCurrentElement:Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    const/4 v0, 0x0

    .line 78
    iput-boolean v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlPullSerializer;->mEndDocument:Z

    move-object v0, v2

    :cond_0
    if-nez v0, :cond_1

    .line 81
    new-instance v0, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;

    invoke-direct {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;-><init>()V

    .line 82
    iput-object v2, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlPullSerializer;->mCurrentElement:Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    .line 83
    iput-object v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlPullSerializer;->mDocument:Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;

    .line 85
    :cond_1
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object v1

    if-nez v1, :cond_2

    .line 86
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlPullSerializer;->getCurrentPackage()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->setPackageBlock(Lcom/reandroid/arsc/chunk/PackageBlock;)V

    :cond_2
    return-object v0
.end method

.method private getCurrentElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;
    .locals 2

    .line 92
    iget-object v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlPullSerializer;->mCurrentElement:Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    if-nez v0, :cond_1

    .line 94
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlPullSerializer;->getCurrentDocument()Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;

    move-result-object v0

    .line 95
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->getDocumentElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object v1

    if-nez v1, :cond_0

    .line 97
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->newElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object v1

    .line 99
    :cond_0
    iput-object v1, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlPullSerializer;->mCurrentElement:Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    return-object v1

    :cond_1
    return-object v0
.end method

.method private static isIndent(Ljava/lang/String;)Z
    .locals 5

    .line 331
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    return v1

    .line 334
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->toCharArray()[C

    move-result-object p0

    const/4 v0, 0x0

    .line 335
    aget-char v2, p0, v0

    const/16 v3, 0xa

    if-eq v2, v3, :cond_1

    return v0

    :cond_1
    move v2, v1

    .line 338
    :goto_0
    array-length v3, p0

    if-ge v2, v3, :cond_3

    .line 339
    aget-char v3, p0, v2

    const/16 v4, 0x20

    if-eq v3, v4, :cond_2

    return v0

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    return v1
.end method


# virtual methods
.method public attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlPullSerializer;
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/IllegalArgumentException;,
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    .line 235
    iget-object v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlPullSerializer;->mCurrentElement:Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    const/16 v1, 0x3a

    .line 237
    invoke-virtual {p2, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-lez v1, :cond_0

    const/4 v2, 0x0

    .line 239
    invoke-virtual {p2, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    add-int/lit8 v1, v1, 0x1

    .line 240
    invoke-virtual {p2, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    move-object v7, p2

    if-nez v2, :cond_1

    .line 243
    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getNamespaceForUri(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlNamespace;

    move-result-object p2

    if-eqz p2, :cond_1

    .line 245
    invoke-interface {p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlNamespace;->getPrefix()Ljava/lang/String;

    move-result-object v2

    :cond_1
    move-object v6, v2

    .line 248
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->newAttribute()Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object v3

    .line 249
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlPullSerializer;->isValidateValues()Z

    move-result v4

    move-object v5, p1

    move-object v8, p3

    invoke-virtual/range {v3 .. v8}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->encode(ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method

.method public bridge synthetic attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/IllegalArgumentException;,
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    .line 27
    invoke-virtual {p0, p1, p2, p3}, Lcom/reandroid/arsc/chunk/xml/ResXmlPullSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlPullSerializer;

    move-result-object p0

    return-object p0
.end method

.method public cdsect(Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/IllegalArgumentException;,
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    return-void
.end method

.method public comment(Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/IllegalArgumentException;,
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    .line 288
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlPullSerializer;->getCurrentElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    .line 289
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->setComment(Ljava/lang/String;)V

    return-void
.end method

.method public docdecl(Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/IllegalArgumentException;,
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    return-void
.end method

.method public endDocument()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/IllegalArgumentException;,
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 141
    iput-boolean v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlPullSerializer;->mEndDocument:Z

    return-void
.end method

.method public endTag(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlPullSerializer;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/IllegalArgumentException;,
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    .line 255
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlPullSerializer;->flushText()V

    .line 256
    iget-object p1, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlPullSerializer;->mCurrentElement:Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getParentElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p1

    iput-object p1, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlPullSerializer;->mCurrentElement:Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    return-object p0
.end method

.method public bridge synthetic endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/IllegalArgumentException;,
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    .line 27
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlPullSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlPullSerializer;

    move-result-object p0

    return-object p0
.end method

.method public entityRef(Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/IllegalArgumentException;,
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    .line 278
    invoke-static {p1}, Lcom/reandroid/xml/XMLUtil;->decodeEntityRef(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlPullSerializer;->appendText(Ljava/lang/String;)V

    return-void
.end method

.method public flush()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    return-void
.end method

.method public getCurrentPackage()Lcom/reandroid/arsc/chunk/PackageBlock;
    .locals 0

    .line 52
    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlPullSerializer;->mCurrentPackage:Lcom/reandroid/arsc/chunk/PackageBlock;

    return-object p0
.end method

.method public getDepth()I
    .locals 0

    .line 182
    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlPullSerializer;->mCurrentElement:Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    if-eqz p0, :cond_0

    .line 184
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getDepth()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public getFeature(Ljava/lang/String;)Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    .line 199
    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlPullSerializer;->mCurrentElement:Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    if-eqz p0, :cond_0

    .line 201
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getNamespace()Ljava/lang/String;
    .locals 0

    .line 191
    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlPullSerializer;->mCurrentElement:Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    if-eqz p0, :cond_0

    .line 193
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getUri()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getPrefix(Ljava/lang/String;Z)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 159
    :cond_0
    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlPullSerializer;->mCurrentElement:Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    if-nez p0, :cond_1

    return-object v0

    .line 164
    :cond_1
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getNamespaceForUri(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlNamespace;

    move-result-object v1

    if-nez v1, :cond_3

    if-eqz p2, :cond_3

    .line 167
    sget-object p2, Lcom/reandroid/arsc/model/ResourceLibrary;->URI_ANDROID:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_2

    .line 168
    sget-object p2, Lcom/reandroid/arsc/model/ResourceLibrary;->PREFIX_ANDROID:Ljava/lang/String;

    goto :goto_0

    .line 170
    :cond_2
    sget-object p2, Lcom/reandroid/arsc/model/ResourceLibrary;->PREFIX_APP:Ljava/lang/String;

    .line 172
    :goto_0
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getOrCreateNamespace(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlNamespace;

    move-result-object v1

    :cond_3
    if-nez v1, :cond_4

    return-object v0

    .line 177
    :cond_4
    invoke-interface {v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlNamespace;->getPrefix()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getProperty(Ljava/lang/String;)Ljava/lang/Object;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public getResultDocument()Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;
    .locals 0

    .line 39
    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlPullSerializer;->mDocument:Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;

    if-eqz p0, :cond_0

    .line 41
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->refreshFull()V

    :cond_0
    return-object p0
.end method

.method public ignorableWhitespace(Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/IllegalArgumentException;,
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    return-void
.end method

.method public isValidateValues()Z
    .locals 0

    .line 49
    iget-boolean p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlPullSerializer;->mValidateValues:Z

    return p0
.end method

.method public processingInstruction(Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/IllegalArgumentException;,
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    return-void
.end method

.method public setCurrentPackage(Lcom/reandroid/arsc/chunk/PackageBlock;)V
    .locals 0

    .line 55
    iput-object p1, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlPullSerializer;->mCurrentPackage:Lcom/reandroid/arsc/chunk/PackageBlock;

    .line 56
    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlPullSerializer;->mDocument:Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;

    if-eqz p0, :cond_0

    .line 57
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->setPackageBlock(Lcom/reandroid/arsc/chunk/PackageBlock;)V

    :cond_0
    return-void
.end method

.method public setDocument(Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;)V
    .locals 1

    .line 61
    iput-object p1, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlPullSerializer;->mDocument:Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;

    if-eqz p1, :cond_1

    .line 65
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object v0

    if-nez v0, :cond_0

    .line 67
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlPullSerializer;->getCurrentPackage()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->setPackageBlock(Lcom/reandroid/arsc/chunk/PackageBlock;)V

    return-void

    .line 68
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlPullSerializer;->getCurrentPackage()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object p1

    if-nez p1, :cond_1

    .line 69
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlPullSerializer;->setCurrentPackage(Lcom/reandroid/arsc/chunk/PackageBlock;)V

    :cond_1
    return-void
.end method

.method public setFeature(Ljava/lang/String;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;,
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    return-void
.end method

.method public setOutput(Ljava/io/OutputStream;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/IllegalArgumentException;,
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    .line 125
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Can not set OutputStream"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public setOutput(Ljava/io/Writer;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/IllegalArgumentException;,
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    .line 130
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Can not set OutputStream"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public setPrefix(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/IllegalArgumentException;,
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    .line 146
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlPullSerializer;->getCurrentElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    if-nez p0, :cond_0

    return-void

    .line 151
    :cond_0
    invoke-virtual {p0, p2, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getOrCreateNamespace(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlNamespace;

    return-void
.end method

.method public setProperty(Ljava/lang/String;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;,
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    return-void
.end method

.method public setValidateValues(Z)V
    .locals 0

    .line 46
    iput-boolean p1, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlPullSerializer;->mValidateValues:Z

    return-void
.end method

.method public startDocument(Ljava/lang/String;Ljava/lang/Boolean;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/IllegalArgumentException;,
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    .line 134
    iget-object p1, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlPullSerializer;->mCurrentElement:Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    .line 135
    iput-boolean p1, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlPullSerializer;->mEndDocument:Z

    :cond_0
    return-void
.end method

.method public startTag(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlPullSerializer;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/IllegalArgumentException;,
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    .line 208
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlPullSerializer;->flushText()V

    .line 209
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlPullSerializer;->getCurrentElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object v0

    const/16 v1, 0x3a

    .line 211
    invoke-virtual {p2, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-lez v1, :cond_0

    const/4 v2, 0x0

    .line 213
    invoke-virtual {p2, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    add-int/lit8 v1, v1, 0x1

    .line 214
    invoke-virtual {p2, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    .line 216
    :cond_0
    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getNamespaceForUri(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlNamespace;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 218
    invoke-interface {v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlNamespace;->getPrefix()Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    .line 221
    :goto_0
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getName()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_2

    .line 222
    invoke-virtual {v0, p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->setName(Ljava/lang/String;)V

    goto :goto_1

    .line 224
    :cond_2
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->newElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object v0

    .line 225
    iput-object v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlPullSerializer;->mCurrentElement:Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    .line 226
    invoke-virtual {v0, p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->setName(Ljava/lang/String;)V

    .line 228
    :goto_1
    invoke-virtual {v0, p1, v2}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->setNamespace(Ljava/lang/String;Ljava/lang/String;)V

    .line 229
    iput-object v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlPullSerializer;->mCurrentElement:Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    return-object p0
.end method

.method public bridge synthetic startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/IllegalArgumentException;,
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    .line 27
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlPullSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlPullSerializer;

    move-result-object p0

    return-object p0
.end method

.method public text(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlPullSerializer;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/IllegalArgumentException;,
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    .line 262
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlPullSerializer;->appendText(Ljava/lang/String;)V

    return-object p0
.end method

.method public text([CII)Lcom/reandroid/arsc/chunk/xml/ResXmlPullSerializer;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/IllegalArgumentException;,
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    .line 268
    new-instance v0, Ljava/lang/String;

    invoke-direct {v0, p1, p2, p3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlPullSerializer;->text(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlPullSerializer;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/IllegalArgumentException;,
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    .line 27
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlPullSerializer;->text(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlPullSerializer;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic text([CII)Lorg/xmlpull/v1/XmlSerializer;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/IllegalArgumentException;,
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    .line 27
    invoke-virtual {p0, p1, p2, p3}, Lcom/reandroid/arsc/chunk/xml/ResXmlPullSerializer;->text([CII)Lcom/reandroid/arsc/chunk/xml/ResXmlPullSerializer;

    move-result-object p0

    return-object p0
.end method
