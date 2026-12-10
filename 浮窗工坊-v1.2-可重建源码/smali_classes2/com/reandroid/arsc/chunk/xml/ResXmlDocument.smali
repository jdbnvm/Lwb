.class public Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;
.super Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;
.source "ResXmlDocument.java"

# interfaces
.implements Lcom/reandroid/xml/base/Document;
.implements Lcom/reandroid/arsc/chunk/MainChunk;
.implements Lcom/reandroid/arsc/chunk/ParentChunk;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;",
        "Lcom/reandroid/xml/base/Document<",
        "Lcom/reandroid/arsc/chunk/xml/ResXmlElement;",
        ">;",
        "Lcom/reandroid/arsc/chunk/MainChunk;",
        "Lcom/reandroid/arsc/chunk/ParentChunk;"
    }
.end annotation


# instance fields
.field private apkFile:Lcom/reandroid/arsc/ApkFile;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 39
    new-instance v0, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentChunk;

    invoke-direct {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentChunk;-><init>()V

    invoke-direct {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;-><init>(Lcom/reandroid/arsc/base/Block;)V

    return-void
.end method

.method private getParentDocument()Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;
    .locals 1

    .line 102
    const-class v0, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;

    return-object p0
.end method

.method public static isResXmlBlock(Lcom/reandroid/archive/InputSource;)Z
    .locals 1

    const/4 v0, 0x0

    .line 372
    :try_start_0
    invoke-virtual {p0}, Lcom/reandroid/archive/InputSource;->openStream()Ljava/io/InputStream;

    move-result-object p0

    .line 373
    invoke-static {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->isResXmlBlock(Ljava/io/InputStream;)Z

    move-result v0

    .line 374
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return v0
.end method

.method public static isResXmlBlock(Lcom/reandroid/arsc/header/HeaderBlock;)Z
    .locals 3

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 420
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/header/HeaderBlock;->getChunkType()Lcom/reandroid/arsc/chunk/ChunkType;

    move-result-object v1

    .line 421
    sget-object v2, Lcom/reandroid/arsc/chunk/ChunkType;->XML:Lcom/reandroid/arsc/chunk/ChunkType;

    if-eq v1, v2, :cond_1

    return v0

    .line 424
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/arsc/header/HeaderBlock;->getHeaderSize()I

    move-result v1

    const/16 v2, 0x8

    if-ge v1, v2, :cond_2

    return v0

    .line 428
    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/arsc/header/HeaderBlock;->getChunkSize()I

    move-result p0

    if-le p0, v1, :cond_3

    const/4 p0, 0x1

    return p0

    :cond_3
    return v0
.end method

.method public static isResXmlBlock(Lcom/reandroid/arsc/io/BlockReader;)Z
    .locals 1

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 410
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/io/BlockReader;->readHeaderBlock()Lcom/reandroid/arsc/header/InfoHeader;

    move-result-object p0

    .line 411
    invoke-static {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->isResXmlBlock(Lcom/reandroid/arsc/header/HeaderBlock;)Z

    move-result p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    return v0
.end method

.method public static isResXmlBlock(Ljava/io/File;)Z
    .locals 1

    const/4 v0, 0x0

    .line 382
    :try_start_0
    invoke-static {p0}, Lcom/reandroid/utils/io/FileUtil;->inputStream(Ljava/io/File;)Ljava/io/InputStream;

    move-result-object p0

    .line 383
    invoke-static {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->isResXmlBlock(Ljava/io/InputStream;)Z

    move-result v0

    .line 384
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return v0
.end method

.method public static isResXmlBlock(Ljava/io/InputStream;)Z
    .locals 0

    .line 391
    :try_start_0
    invoke-static {p0}, Lcom/reandroid/arsc/io/BlockReader;->readHeaderBlock(Ljava/io/InputStream;)Lcom/reandroid/arsc/header/InfoHeader;

    move-result-object p0

    .line 392
    invoke-static {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->isResXmlBlock(Lcom/reandroid/arsc/header/HeaderBlock;)Z

    move-result p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    const/4 p0, 0x0

    return p0
.end method

.method public static isResXmlBlock([B)Z
    .locals 0

    .line 399
    :try_start_0
    invoke-static {p0}, Lcom/reandroid/arsc/io/BlockReader;->readHeaderBlock([B)Lcom/reandroid/arsc/header/InfoHeader;

    move-result-object p0

    .line 400
    invoke-static {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->isResXmlBlock(Lcom/reandroid/arsc/header/HeaderBlock;)Z

    move-result p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public bridge synthetic autoSetAttributeNames()Z
    .locals 0

    .line 33
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->autoSetAttributeNames()Z

    move-result p0

    return p0
.end method

.method autoSetLineNumber(I)I
    .locals 1

    .line 304
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->iterator()Ljava/util/Iterator;

    move-result-object p0

    .line 305
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 306
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/chunk/xml/ResXmlNode;

    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlNode;->autoSetLineNumber(I)I

    move-result p1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public bridge synthetic fixAttributeNames()V
    .locals 0

    .line 33
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->fixAttributeNames()V

    return-void
.end method

.method public bridge synthetic fixNamespaces()V
    .locals 0

    .line 33
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->fixNamespaces()V

    return-void
.end method

.method public bridge synthetic fromJson(Lcom/reandroid/json/JSONItem;)V
    .locals 0

    .line 33
    check-cast p1, Lcom/reandroid/json/JSONObject;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->fromJson(Lcom/reandroid/json/JSONObject;)V

    return-void
.end method

.method public fromJson(Lcom/reandroid/json/JSONObject;)V
    .locals 2

    .line 238
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->getStringPool()Lcom/reandroid/arsc/pool/ResXmlStringPool;

    move-result-object v0

    sget-object v1, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->JSON_encoding:Ljava/lang/String;

    invoke-virtual {p1, v1}, Lcom/reandroid/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/pool/ResXmlStringPool;->setEncoding(Ljava/lang/String;)V

    .line 239
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->nodesFromJson(Lcom/reandroid/json/JSONObject;)V

    .line 240
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->refresh()V

    return-void
.end method

.method public getApkFile()Lcom/reandroid/arsc/ApkFile;
    .locals 1

    .line 59
    iget-object v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->apkFile:Lcom/reandroid/arsc/ApkFile;

    if-nez v0, :cond_0

    .line 61
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->getParentDocument()Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 63
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->getApkFile()Lcom/reandroid/arsc/ApkFile;

    move-result-object p0

    return-object p0

    :cond_0
    return-object v0
.end method

.method bridge synthetic getChunk()Lcom/reandroid/arsc/base/Block;
    .locals 0

    .line 33
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->getChunk()Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentChunk;

    move-result-object p0

    return-object p0
.end method

.method getChunk()Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentChunk;
    .locals 0

    .line 176
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->getChunk()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentChunk;

    return-object p0
.end method

.method public getDocumentElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;
    .locals 2

    .line 44
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->getElements()Ljava/util/Iterator;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/utils/collection/CollectionUtil;->getFirst(Ljava/util/Iterator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    if-nez v0, :cond_1

    .line 46
    const-class v1, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;

    .line 47
    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->iterator(Ljava/lang/Class;)Ljava/util/Iterator;

    move-result-object v1

    invoke-static {v1}, Lcom/reandroid/utils/collection/CollectionUtil;->getFirst(Ljava/util/Iterator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;

    if-eqz v1, :cond_0

    .line 49
    invoke-virtual {v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->getElements()Ljava/util/Iterator;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/utils/collection/CollectionUtil;->getFirst(Ljava/util/Iterator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    :cond_0
    if-nez v0, :cond_1

    .line 52
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->newElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    return-object p0

    :cond_1
    return-object v0
.end method

.method public bridge synthetic getDocumentElement()Lcom/reandroid/xml/base/Element;
    .locals 0

    .line 33
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->getDocumentElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getElement(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlElement;
    .locals 0

    .line 33
    invoke-super {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->getElement(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getElements()Ljava/util/Iterator;
    .locals 0

    .line 33
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->getElements()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getElements(Ljava/lang/String;)Ljava/util/Iterator;
    .locals 0

    .line 33
    invoke-super {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->getElements(Ljava/lang/String;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getElements(Ljava/util/function/Predicate;)Ljava/util/Iterator;
    .locals 0

    .line 33
    invoke-super {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->getElements(Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getElementsCount()I
    .locals 0

    .line 33
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->getElementsCount()I

    move-result p0

    return p0
.end method

.method public bridge synthetic getElementsCount(Ljava/lang/String;)I
    .locals 0

    .line 33
    invoke-super {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->getElementsCount(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public bridge synthetic getElementsWithChild([Ljava/lang/String;)Ljava/util/Iterator;
    .locals 0

    .line 33
    invoke-super {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->getElementsWithChild([Ljava/lang/String;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getEncoding()Ljava/lang/String;
    .locals 1

    .line 244
    sget-boolean v0, Lcom/reandroid/xml/XMLUtil;->KEEP_CHARSET_ENCODING:Z

    if-eqz v0, :cond_0

    .line 245
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->getStringPool()Lcom/reandroid/arsc/pool/ResXmlStringPool;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/pool/ResXmlStringPool;->getEncoding()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 247
    :cond_0
    const-string p0, "utf-8"

    return-object p0
.end method

.method public getEndLineNumber()I
    .locals 2

    .line 274
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->getStartLineNumber()I

    move-result v0

    .line 275
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->get(I)Lcom/reandroid/arsc/chunk/xml/ResXmlNode;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 277
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNode;->getEndLineNumber()I

    move-result p0

    add-int/2addr v0, p0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public getLineNumber()I
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public getMainChunk()Lcom/reandroid/arsc/chunk/MainChunk;
    .locals 0

    return-object p0
.end method

.method getNodeList()Lcom/reandroid/arsc/chunk/xml/ResXmlNodeList;
    .locals 0

    .line 285
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->getChunk()Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentChunk;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentChunk;->getNodeList()Lcom/reandroid/arsc/chunk/xml/ResXmlNodeList;

    move-result-object p0

    return-object p0
.end method

.method public getOrCreateChildElement(Lcom/reandroid/xml/XMLPath;)Lcom/reandroid/arsc/chunk/xml/ResXmlElement;
    .locals 4

    .line 152
    invoke-virtual {p1}, Lcom/reandroid/xml/XMLPath;->containsAnyPathOrName()Z

    move-result v0

    if-nez v0, :cond_3

    .line 155
    invoke-virtual {p1}, Lcom/reandroid/xml/XMLPath;->isElement()Z

    move-result v0

    if-nez v0, :cond_0

    .line 156
    invoke-virtual {p1}, Lcom/reandroid/xml/XMLPath;->getParent()Lcom/reandroid/xml/XMLPath;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->newChildElement(Lcom/reandroid/xml/XMLPath;)Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    return-object p0

    .line 159
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/xml/XMLPath;->depth()I

    move-result v0

    const/4 v1, 0x0

    move v2, v0

    :goto_0
    if-ltz v2, :cond_2

    .line 162
    invoke-virtual {p1, v2}, Lcom/reandroid/xml/XMLPath;->getPath(I)Lcom/reandroid/xml/XMLPath;

    move-result-object v3

    .line 163
    invoke-virtual {v3}, Lcom/reandroid/xml/XMLPath;->getName()Ljava/lang/String;

    move-result-object v3

    if-ne v2, v0, :cond_1

    .line 165
    invoke-virtual {p0, v3}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->getOrCreateElement(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object v1

    goto :goto_1

    .line 167
    :cond_1
    invoke-virtual {v1, v3}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getOrCreateElement(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object v1

    :goto_1
    add-int/lit8 v2, v2, -0x1

    goto :goto_0

    :cond_2
    return-object v1

    .line 153
    :cond_3
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "invalid path: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public bridge synthetic getOrCreateElement(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlElement;
    .locals 0

    .line 33
    invoke-super {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->getOrCreateElement(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getOrCreateLastText()Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;
    .locals 0

    .line 33
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->getOrCreateLastText()Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;

    move-result-object p0

    return-object p0
.end method

.method public getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;
    .locals 1

    .line 88
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->getChunk()Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentChunk;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentChunk;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object v0

    if-nez v0, :cond_0

    .line 90
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->getParentDocument()Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 92
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object p0

    return-object p0

    :cond_0
    return-object v0
.end method

.method getParserEvents()Ljava/util/Iterator;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/chunk/xml/ResXmlEvent;",
            ">;"
        }
    .end annotation

    .line 290
    invoke-static {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEvent;->startDocument(Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;)Lcom/reandroid/arsc/chunk/xml/ResXmlEvent;

    move-result-object v0

    new-instance v1, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument$1;

    .line 291
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->iterator()Ljava/util/Iterator;

    move-result-object v2

    invoke-direct {v1, p0, v2}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument$1;-><init>(Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;Ljava/util/Iterator;)V

    .line 297
    invoke-static {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEvent;->endDocument(Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;)Lcom/reandroid/arsc/chunk/xml/ResXmlEvent;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/collection/SingleIterator;->of(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object p0

    .line 289
    invoke-static {v0, v1, p0}, Lcom/reandroid/utils/collection/CombiningIterator;->singleTwo(Ljava/lang/Object;Ljava/util/Iterator;Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getResXmlIDMap()Lcom/reandroid/arsc/chunk/xml/ResXmlIDMap;
    .locals 0

    .line 316
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->getChunk()Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentChunk;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentChunk;->getResXmlIDMap()Lcom/reandroid/arsc/chunk/xml/ResXmlIDMap;

    move-result-object p0

    return-object p0
.end method

.method public getSpecStringPool()Lcom/reandroid/arsc/pool/StringPool;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/arsc/pool/StringPool<",
            "*>;"
        }
    .end annotation

    const/4 p0, 0x0

    return-object p0
.end method

.method public getStartLineNumber()I
    .locals 1

    .line 266
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->getPrevious()Lcom/reandroid/arsc/chunk/xml/ResXmlNode;

    move-result-object p0

    const/4 v0, 0x1

    if-eqz p0, :cond_0

    .line 268
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNode;->getEndLineNumber()I

    move-result p0

    add-int/2addr p0, v0

    return p0

    :cond_0
    return v0
.end method

.method public getStringPool()Lcom/reandroid/arsc/pool/ResXmlStringPool;
    .locals 0

    .line 313
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->getChunk()Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentChunk;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentChunk;->getStringPool()Lcom/reandroid/arsc/pool/ResXmlStringPool;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getStringPool()Lcom/reandroid/arsc/pool/StringPool;
    .locals 0

    .line 33
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->getStringPool()Lcom/reandroid/arsc/pool/ResXmlStringPool;

    move-result-object p0

    return-object p0
.end method

.method public getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;
    .locals 0

    .line 75
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->getChunk()Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentChunk;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentChunk;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getTexts()Ljava/util/Iterator;
    .locals 0

    .line 33
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->getTexts()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getTextsCount()I
    .locals 0

    .line 33
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->getTextsCount()I

    move-result p0

    return p0
.end method

.method public bridge synthetic hasElement()Z
    .locals 0

    .line 33
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->hasElement()Z

    move-result p0

    return p0
.end method

.method public bridge synthetic hasText()Z
    .locals 0

    .line 33
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->hasText()Z

    move-result p0

    return p0
.end method

.method public isDocument()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public bridge synthetic lastIndexOf(Ljava/lang/String;)I
    .locals 0

    .line 33
    invoke-super {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->lastIndexOf(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public bridge synthetic listElements(Ljava/lang/String;)Ljava/util/List;
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 33
    invoke-super {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->listElements(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public newChildElement(Lcom/reandroid/xml/XMLPath;)Lcom/reandroid/arsc/chunk/xml/ResXmlElement;
    .locals 2

    .line 137
    invoke-virtual {p1}, Lcom/reandroid/xml/XMLPath;->containsAnyPathOrName()Z

    move-result v0

    if-nez v0, :cond_2

    .line 140
    invoke-virtual {p1}, Lcom/reandroid/xml/XMLPath;->isElement()Z

    move-result v0

    if-nez v0, :cond_0

    .line 141
    invoke-virtual {p1}, Lcom/reandroid/xml/XMLPath;->getParent()Lcom/reandroid/xml/XMLPath;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->newChildElement(Lcom/reandroid/xml/XMLPath;)Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    return-object p0

    .line 143
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/xml/XMLPath;->getName()Ljava/lang/String;

    move-result-object v0

    .line 144
    invoke-virtual {p1}, Lcom/reandroid/xml/XMLPath;->getParent()Lcom/reandroid/xml/XMLPath;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 146
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->getOrCreateChildElement(Lcom/reandroid/xml/XMLPath;)Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    .line 147
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->newElement(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    return-object p0

    .line 149
    :cond_1
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->newElement(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    return-object p0

    .line 138
    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "invalid path: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public bridge synthetic newDocument()Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;
    .locals 0

    .line 33
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->newDocument()Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic newElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;
    .locals 0

    .line 33
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->newElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic newElement(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlElement;
    .locals 0

    .line 33
    invoke-super {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->newElement(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic newElement()Lcom/reandroid/xml/base/Element;
    .locals 0

    .line 33
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->newElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic newElementAt(I)Lcom/reandroid/arsc/chunk/xml/ResXmlElement;
    .locals 0

    .line 33
    invoke-super {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->newElementAt(I)Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic newElementAt(ILjava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlElement;
    .locals 0

    .line 33
    invoke-super {p0, p1, p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->newElementAt(ILjava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic newText()Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;
    .locals 0

    .line 33
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->newText()Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic newText()Lcom/reandroid/xml/base/Text;
    .locals 0

    .line 33
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->newText()Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic newUnknown()Lcom/reandroid/arsc/chunk/xml/UnknownResXmlNode;
    .locals 0

    .line 33
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->newUnknown()Lcom/reandroid/arsc/chunk/xml/UnknownResXmlNode;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic newUnknown(Lcom/reandroid/arsc/chunk/ChunkType;)Lcom/reandroid/arsc/chunk/xml/UnknownResXmlNode;
    .locals 0

    .line 33
    invoke-super {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->newUnknown(Lcom/reandroid/arsc/chunk/ChunkType;)Lcom/reandroid/arsc/chunk/xml/UnknownResXmlNode;

    move-result-object p0

    return-object p0
.end method

.method nodeTypeName()Ljava/lang/String;
    .locals 0

    .line 226
    sget-object p0, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->JSON_node_type_document:Ljava/lang/String;

    return-object p0
.end method

.method public parse(Lorg/xmlpull/v1/XmlPullParser;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 340
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 344
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->setPackageBlock(Lcom/reandroid/arsc/chunk/PackageBlock;)V

    .line 345
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->removeNullElements()Z

    .line 346
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v0

    if-nez v0, :cond_0

    .line 348
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->nextToken()I

    .line 349
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getInputEncoding()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->setEncoding(Ljava/lang/String;)V

    .line 351
    :cond_0
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->parseInnerNodes(Lorg/xmlpull/v1/XmlPullParser;)V

    .line 352
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->refreshFull()V

    return-void

    .line 342
    :cond_1
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Can not decode without package"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public readBytes(Ljava/io/File;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 193
    new-instance v0, Lcom/reandroid/arsc/io/BlockReader;

    invoke-direct {v0, p1}, Lcom/reandroid/arsc/io/BlockReader;-><init>(Ljava/io/File;)V

    .line 194
    invoke-super {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->readBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    return-void
.end method

.method public readBytes(Ljava/io/InputStream;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 197
    new-instance v0, Lcom/reandroid/arsc/io/BlockReader;

    invoke-direct {v0, p1}, Lcom/reandroid/arsc/io/BlockReader;-><init>(Ljava/io/InputStream;)V

    .line 198
    invoke-super {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->readBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    return-void
.end method

.method public bridge synthetic recursiveAttributes()Ljava/util/Iterator;
    .locals 0

    .line 33
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->recursiveAttributes()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic recursiveAttributes(Ljava/util/function/Predicate;)Ljava/util/Iterator;
    .locals 0

    .line 33
    invoke-super {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->recursiveAttributes(Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic recursiveElements()Ljava/util/Iterator;
    .locals 0

    .line 33
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->recursiveElements()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic recursiveElements(Ljava/util/function/Predicate;)Ljava/util/Iterator;
    .locals 0

    .line 33
    invoke-super {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->recursiveElements(Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public refreshFull()V
    .locals 1

    .line 360
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->removeNullElements()Z

    .line 361
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->fixNamespaces()V

    .line 362
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->removeUnusedNamespaces()V

    .line 363
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->removeUndefinedAttributes()V

    .line 364
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->getChunk()Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentChunk;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentChunk;->refreshFull()V

    .line 365
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->refresh()V

    return-void
.end method

.method public removeAttributes(Lcom/reandroid/xml/XMLPath;)Z
    .locals 2

    .line 106
    invoke-virtual {p1}, Lcom/reandroid/xml/XMLPath;->isAttribute()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 109
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->getElements()Ljava/util/Iterator;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/reandroid/xml/XMLPath;->findAll(Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p0

    .line 110
    invoke-static {p0}, Lcom/reandroid/utils/collection/CollectionUtil;->copyOf(Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p0

    const/4 p1, 0x0

    .line 112
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 113
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    .line 114
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->removeSelf()Z

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    return p1

    .line 107
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Path is not a type of attribute: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public removeElements(Lcom/reandroid/xml/XMLPath;)Z
    .locals 1

    .line 121
    invoke-virtual {p1}, Lcom/reandroid/xml/XMLPath;->isAttribute()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 122
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->getElements()Ljava/util/Iterator;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/reandroid/xml/XMLPath;->findAll(Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p0

    .line 123
    new-instance p1, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument$$ExternalSyntheticLambda0;

    invoke-direct {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {p0, p1}, Lcom/reandroid/utils/collection/ComputeIterator;->of(Ljava/util/Iterator;Ljava/util/function/Function;)Ljava/util/Iterator;

    move-result-object p0

    goto :goto_0

    .line 125
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->getElements()Ljava/util/Iterator;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/reandroid/xml/XMLPath;->findAll(Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p0

    .line 127
    :goto_0
    invoke-static {p0}, Lcom/reandroid/utils/collection/CollectionUtil;->copyOf(Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p0

    const/4 p1, 0x0

    .line 129
    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 130
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    .line 131
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->removeSelf()Z

    const/4 p1, 0x1

    goto :goto_1

    :cond_1
    return p1
.end method

.method public bridge synthetic removeElementsIf(Ljava/util/function/Predicate;)Z
    .locals 0

    .line 33
    invoke-super {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->removeElementsIf(Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public bridge synthetic removeNullElements()Z
    .locals 0

    .line 33
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->removeNullElements()Z

    move-result p0

    return p0
.end method

.method public bridge synthetic removeUndefinedAttributes()V
    .locals 0

    .line 33
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->removeUndefinedAttributes()V

    return-void
.end method

.method public bridge synthetic removeUnusedNamespaces()V
    .locals 0

    .line 33
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->removeUnusedNamespaces()V

    return-void
.end method

.method selectPackageBlock(Lcom/reandroid/arsc/chunk/TableBlock;)Lcom/reandroid/arsc/chunk/PackageBlock;
    .locals 0

    .line 356
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->getChunk()Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentChunk;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentChunk;->selectPackageBlock(Lcom/reandroid/arsc/chunk/TableBlock;)Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object p0

    return-object p0
.end method

.method public serialize(Lorg/xmlpull/v1/XmlSerializer;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 320
    invoke-virtual {p0, p1, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->serialize(Lorg/xmlpull/v1/XmlSerializer;Z)V

    return-void
.end method

.method public serialize(Lorg/xmlpull/v1/XmlSerializer;Z)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 324
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object v0

    if-eqz p2, :cond_0

    if-nez v0, :cond_0

    .line 326
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Can not decode without package"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_0
    const/4 v0, 0x1

    .line 328
    invoke-static {p1, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->setIndent(Lorg/xmlpull/v1/XmlSerializer;Z)V

    .line 329
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->getEncoding()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    .line 330
    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->startDocument(Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 331
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->fixNamespaces()V

    .line 332
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->removeUnusedNamespaces()V

    .line 334
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->serializeNodes(Lorg/xmlpull/v1/XmlSerializer;Z)V

    .line 336
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlSerializer;->endDocument()V

    return-void
.end method

.method public serializeToXml()Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 210
    new-instance v0, Ljava/io/StringWriter;

    invoke-direct {v0}, Ljava/io/StringWriter;-><init>()V

    .line 211
    invoke-static {v0}, Lcom/reandroid/xml/XMLFactory;->newSerializer(Ljava/io/Writer;)Lorg/xmlpull/v1/XmlSerializer;

    move-result-object v1

    .line 212
    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->serialize(Lorg/xmlpull/v1/XmlSerializer;)V

    .line 213
    invoke-interface {v1}, Lorg/xmlpull/v1/XmlSerializer;->flush()V

    .line 214
    invoke-virtual {v0}, Ljava/io/StringWriter;->flush()V

    .line 215
    invoke-virtual {v0}, Ljava/io/StringWriter;->close()V

    .line 216
    invoke-virtual {v0}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public setApkFile(Lcom/reandroid/arsc/ApkFile;)V
    .locals 0

    .line 70
    iput-object p1, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->apkFile:Lcom/reandroid/arsc/ApkFile;

    return-void
.end method

.method public bridge synthetic setAttributesUnitSize(IZ)V
    .locals 0

    .line 33
    invoke-super {p0, p1, p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->setAttributesUnitSize(IZ)V

    return-void
.end method

.method public setEncoding(Ljava/lang/String;)V
    .locals 1

    .line 251
    sget-boolean v0, Lcom/reandroid/xml/XMLUtil;->KEEP_CHARSET_ENCODING:Z

    if-eqz v0, :cond_0

    .line 252
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->getStringPool()Lcom/reandroid/arsc/pool/ResXmlStringPool;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/pool/ResXmlStringPool;->setEncoding(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public setLineNumber(I)V
    .locals 0

    return-void
.end method

.method public setPackageBlock(Lcom/reandroid/arsc/chunk/PackageBlock;)V
    .locals 0

    .line 98
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->getChunk()Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentChunk;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentChunk;->setPackageBlock(Lcom/reandroid/arsc/chunk/PackageBlock;)V

    return-void
.end method

.method public bridge synthetic toJson()Lcom/reandroid/json/JSONItem;
    .locals 0

    .line 33
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->toJson()Lcom/reandroid/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method public toJson()Lcom/reandroid/json/JSONObject;
    .locals 3

    .line 230
    new-instance v0, Lcom/reandroid/json/JSONObject;

    invoke-direct {v0}, Lcom/reandroid/json/JSONObject;-><init>()V

    .line 231
    sget-object v1, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->JSON_encoding:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->getStringPool()Lcom/reandroid/arsc/pool/ResXmlStringPool;

    move-result-object v2

    invoke-virtual {v2}, Lcom/reandroid/arsc/pool/ResXmlStringPool;->getEncoding()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    .line 232
    sget-object v1, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->JSON_node_type:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->nodeTypeName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    .line 233
    sget-object v1, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->JSON_nodes:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->nodesToJson()Lcom/reandroid/json/JSONArray;

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    return-object v0
.end method

.method public toXml(Z)Lcom/reandroid/xml/XMLDocument;
    .locals 2

    .line 182
    new-instance v0, Lcom/reandroid/xml/XMLDocument;

    invoke-direct {v0}, Lcom/reandroid/xml/XMLDocument;-><init>()V

    .line 183
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->getEncoding()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/xml/XMLDocument;->setEncoding(Ljava/lang/String;)V

    .line 184
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->iterator()Ljava/util/Iterator;

    move-result-object p0

    .line 185
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 186
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/chunk/xml/ResXmlNode;

    .line 187
    invoke-virtual {v1, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlNode;->toXml(Z)Lcom/reandroid/xml/XMLNode;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/xml/XMLDocument;->add(Lcom/reandroid/xml/XMLNode;)Z

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public bridge synthetic toXml(Z)Lcom/reandroid/xml/XMLNode;
    .locals 0

    .line 33
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->toXml(Z)Lcom/reandroid/xml/XMLDocument;

    move-result-object p0

    return-object p0
.end method

.method public final writeBytes(Ljava/io/File;)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 201
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->isNull()Z

    move-result v0

    if-nez v0, :cond_0

    .line 204
    invoke-static {p1}, Lcom/reandroid/utils/io/FileUtil;->outputStream(Ljava/io/File;)Ljava/io/OutputStream;

    move-result-object p1

    .line 205
    invoke-super {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->writeBytes(Ljava/io/OutputStream;)I

    move-result p0

    .line 206
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V

    return p0

    .line 202
    :cond_0
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Can NOT save null block"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
