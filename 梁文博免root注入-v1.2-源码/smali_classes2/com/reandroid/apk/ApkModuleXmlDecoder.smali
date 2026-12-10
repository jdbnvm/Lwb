.class public Lcom/reandroid/apk/ApkModuleXmlDecoder;
.super Lcom/reandroid/apk/ApkModuleDecoder;

# interfaces
.implements Ljava/util/function/Predicate;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/apk/ApkModuleDecoder;",
        "Ljava/util/function/Predicate<",
        "Lcom/reandroid/arsc/value/Entry;",
        ">;"
    }
.end annotation


# instance fields
.field private final decodedEntries:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/util/Set<",
            "Lcom/reandroid/arsc/value/ResConfig;",
            ">;>;"
        }
    .end annotation
.end field

.field private keepResPath:Z


# direct methods
.method public constructor <init>(Lcom/reandroid/apk/ApkModule;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/reandroid/apk/ApkModuleDecoder;-><init>(Lcom/reandroid/apk/ApkModule;)V

    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/reandroid/apk/ApkModuleXmlDecoder;->decodedEntries:Ljava/util/Map;

    return-void
.end method

.method private addDecodedEntry(Lcom/reandroid/arsc/value/Entry;)V
    .locals 3

    invoke-virtual {p1}, Lcom/reandroid/arsc/value/Entry;->isNull()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/arsc/value/Entry;->getResourceId()I

    move-result v0

    iget-object v1, p0, Lcom/reandroid/apk/ApkModuleXmlDecoder;->decodedEntries:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Set;

    if-nez v1, :cond_1

    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    iget-object p0, p0, Lcom/reandroid/apk/ApkModuleXmlDecoder;->decodedEntries:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p0, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    invoke-virtual {p1}, Lcom/reandroid/arsc/value/Entry;->getResConfig()Lcom/reandroid/arsc/value/ResConfig;

    move-result-object p0

    invoke-interface {v1, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private containsDecodedEntry(Lcom/reandroid/arsc/value/Entry;)Z
    .locals 1

    iget-object p0, p0, Lcom/reandroid/apk/ApkModuleXmlDecoder;->decodedEntries:Ljava/util/Map;

    invoke-virtual {p1}, Lcom/reandroid/arsc/value/Entry;->getResourceId()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Set;

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/arsc/value/Entry;->getResConfig()Lcom/reandroid/arsc/value/ResConfig;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private decodeAndroidManifestBin(Ljava/io/File;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/reandroid/app/AndroidManifest;->FILE_NAME_BIN:Ljava/lang/String;

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "Decode manifest binary: "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->logMessage(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->getApkModule()Lcom/reandroid/apk/ApkModule;

    move-result-object p1

    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->getManifestOriginalSource()Lcom/reandroid/archive/InputSource;

    move-result-object v1

    if-nez v1, :cond_0

    sget-object v1, Lcom/reandroid/app/AndroidManifest;->FILE_NAME:Ljava/lang/String;

    invoke-virtual {p1, v1}, Lcom/reandroid/apk/ApkModule;->getInputSource(Ljava/lang/String;)Lcom/reandroid/archive/InputSource;

    move-result-object v1

    :cond_0
    invoke-virtual {v1, v0}, Lcom/reandroid/archive/InputSource;->write(Ljava/io/File;)V

    sget-object p1, Lcom/reandroid/app/AndroidManifest;->FILE_NAME:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->addDecodedPath(Ljava/lang/String;)V

    return-void
.end method

.method private decodeAndroidManifestXml(Ljava/io/File;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->getApkModule()Lcom/reandroid/apk/ApkModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/apk/ApkModule;->getAndroidManifest()Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;

    move-result-object v0

    new-instance v1, Ljava/io/File;

    sget-object v2, Lcom/reandroid/app/AndroidManifest;->FILE_NAME:Ljava/lang/String;

    invoke-direct {v1, p1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v2, "Decoding: "

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->logMessage(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object p1

    if-nez p1, :cond_0

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->guessCurrentPackageId()I

    move-result p1

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->getApkModule()Lcom/reandroid/apk/ApkModule;

    move-result-object v2

    invoke-virtual {v2}, Lcom/reandroid/apk/ApkModule;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object v2

    invoke-virtual {v2, p1}, Lcom/reandroid/arsc/chunk/TableBlock;->pickOne(I)Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object p1

    if-nez p1, :cond_0

    invoke-virtual {v2}, Lcom/reandroid/arsc/chunk/TableBlock;->pickOne()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object p1

    :cond_0
    invoke-direct {p0, p1, v0, v1}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->serializeXml(Lcom/reandroid/arsc/chunk/PackageBlock;Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;Ljava/io/File;)V

    sget-object p1, Lcom/reandroid/app/AndroidManifest;->FILE_NAME:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->addDecodedPath(Ljava/lang/String;)V

    return-void
.end method

.method private decodeEmptyAndroidManifestXml(Ljava/io/File;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "WARN: Missing "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lcom/reandroid/app/AndroidManifest;->FILE_NAME:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", could be framework apk or you are decompiling wrong apk file"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->logMessage(Ljava/lang/String;)V

    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/reandroid/app/AndroidManifest;->FILE_NAME:Ljava/lang/String;

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/reandroid/xml/XMLFactory;->newSerializer(Ljava/io/File;)Lorg/xmlpull/v1/XmlSerializer;

    move-result-object p1

    const-string v0, "utf-8"

    const/4 v1, 0x0

    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->startDocument(Ljava/lang/String;Ljava/lang/Boolean;)V

    const-string v0, "\n"

    invoke-interface {p1, v0}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    sget-object v0, Lcom/reandroid/app/AndroidManifest;->EMPTY_MANIFEST_TAG:Ljava/lang/String;

    invoke-interface {p1, v1, v0}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    sget-object v0, Lcom/reandroid/app/AndroidManifest;->EMPTY_MANIFEST_TAG:Ljava/lang/String;

    invoke-interface {p1, v1, v0}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    invoke-interface {p1}, Lorg/xmlpull/v1/XmlSerializer;->endDocument()V

    invoke-interface {p1}, Lorg/xmlpull/v1/XmlSerializer;->flush()V

    invoke-static {p1}, Lcom/reandroid/utils/io/IOUtil;->close(Ljava/lang/Object;)V

    sget-object p1, Lcom/reandroid/app/AndroidManifest;->FILE_NAME:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->addDecodedPath(Ljava/lang/String;)V

    return-void
.end method

.method private decodeEmptyTable(Ljava/io/File;Lcom/reandroid/arsc/chunk/TableBlock;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "Decoding empty table ..."

    invoke-virtual {p0, v0}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->logMessage(Ljava/lang/String;)V

    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/reandroid/arsc/chunk/TableBlock;->DIRECTORY_NAME:Ljava/lang/String;

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance p1, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lcom/reandroid/arsc/chunk/PackageBlock;->DIRECTORY_NAME_PREFIX:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "1"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p1, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Empty public.xml: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->logMessage(Ljava/lang/String;)V

    new-instance p0, Ljava/io/File;

    sget-object v0, Lcom/reandroid/arsc/chunk/PackageBlock;->RES_DIRECTORY_NAME:Ljava/lang/String;

    invoke-direct {p0, p1, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance p1, Ljava/io/File;

    sget-object v0, Lcom/reandroid/arsc/chunk/PackageBlock;->VALUES_DIRECTORY_NAME:Ljava/lang/String;

    invoke-direct {p1, p0, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance p0, Ljava/io/File;

    sget-object v0, Lcom/reandroid/arsc/chunk/PackageBlock;->PUBLIC_XML:Ljava/lang/String;

    invoke-direct {p0, p1, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/reandroid/arsc/chunk/TableBlock;->pickOrEmptyPackage()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->serializePublicXml(Ljava/io/File;)V

    return-void
.end method

.method private decodeOverlayable(Ljava/io/File;Lcom/reandroid/arsc/chunk/PackageBlock;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p2}, Lcom/reandroid/arsc/chunk/PackageBlock;->getOverlayableList()Lcom/reandroid/arsc/list/OverlayableList;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/list/OverlayableList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    :cond_0
    const-string v1, "Decode: overlayable"

    invoke-virtual {p0, v1}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->logMessage(Ljava/lang/String;)V

    invoke-static {p1, p2}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->toPackageDirectory(Ljava/io/File;Lcom/reandroid/arsc/chunk/PackageBlock;)Ljava/io/File;

    move-result-object p0

    new-instance p1, Ljava/io/File;

    sget-object p2, Lcom/reandroid/arsc/chunk/PackageBlock;->RES_DIRECTORY_NAME:Ljava/lang/String;

    invoke-direct {p1, p0, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance p0, Ljava/io/File;

    sget-object p2, Lcom/reandroid/arsc/chunk/PackageBlock;->VALUES_DIRECTORY_NAME:Ljava/lang/String;

    invoke-direct {p0, p1, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance p1, Ljava/io/File;

    sget-object p2, Lcom/reandroid/arsc/chunk/Overlayable;->FILE_NAME_XML:Ljava/lang/String;

    invoke-direct {p1, p0, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance p0, Lcom/reandroid/xml/XmlIndentingSerializer;

    invoke-static {p1}, Lcom/reandroid/xml/XMLFactory;->newSerializer(Ljava/io/File;)Lorg/xmlpull/v1/XmlSerializer;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/reandroid/xml/XmlIndentingSerializer;-><init>(Lorg/xmlpull/v1/XmlSerializer;)V

    const/4 p1, 0x0

    invoke-static {p0, p1}, Lcom/reandroid/xml/XMLFactory;->setEnableIndentAttributes(Lorg/xmlpull/v1/XmlSerializer;Z)V

    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/list/OverlayableList;->serialize(Lorg/xmlpull/v1/XmlSerializer;)V

    return-void
.end method

.method private decodeOverlayable(Ljava/io/File;Lcom/reandroid/arsc/chunk/TableBlock;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p2}, Lcom/reandroid/arsc/chunk/TableBlock;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/chunk/PackageBlock;

    invoke-direct {p0, p1, v0}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->decodeOverlayable(Ljava/io/File;Lcom/reandroid/arsc/chunk/PackageBlock;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private decodePackageInfo(Ljava/io/File;Lcom/reandroid/arsc/chunk/PackageBlock;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-static {p1, p2}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->toPackageDirectory(Ljava/io/File;Lcom/reandroid/arsc/chunk/PackageBlock;)Ljava/io/File;

    move-result-object p0

    new-instance p1, Ljava/io/File;

    sget-object v0, Lcom/reandroid/arsc/chunk/PackageBlock;->JSON_FILE_NAME:Ljava/lang/String;

    invoke-direct {p1, p0, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/4 p0, 0x0

    invoke-virtual {p2, p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->toJson(Z)Lcom/reandroid/json/JSONObject;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/json/JSONObject;->write(Ljava/io/File;)V

    return-void
.end method

.method private decodePackageInfo(Ljava/io/File;Lcom/reandroid/arsc/chunk/TableBlock;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p2}, Lcom/reandroid/arsc/chunk/TableBlock;->listPackages()Ljava/lang/Iterable;

    move-result-object p2

    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/chunk/PackageBlock;

    invoke-direct {p0, p1, v0}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->decodePackageInfo(Ljava/io/File;Lcom/reandroid/arsc/chunk/PackageBlock;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private decodePublicXml(Ljava/io/File;Lcom/reandroid/arsc/chunk/PackageBlock;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-static {p1, p2}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->toPackageDirectory(Ljava/io/File;Lcom/reandroid/arsc/chunk/PackageBlock;)Ljava/io/File;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "public.xml: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/reandroid/arsc/chunk/PackageBlock;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " -> "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->logMessage(Ljava/lang/String;)V

    new-instance p0, Ljava/io/File;

    sget-object v0, Lcom/reandroid/arsc/chunk/PackageBlock;->RES_DIRECTORY_NAME:Ljava/lang/String;

    invoke-direct {p0, p1, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance p1, Ljava/io/File;

    sget-object v0, Lcom/reandroid/arsc/chunk/PackageBlock;->VALUES_DIRECTORY_NAME:Ljava/lang/String;

    invoke-direct {p1, p0, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance p0, Ljava/io/File;

    sget-object v0, Lcom/reandroid/arsc/chunk/PackageBlock;->PUBLIC_XML:Ljava/lang/String;

    invoke-direct {p0, p1, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->serializePublicXml(Ljava/io/File;)V

    return-void
.end method

.method private decodePublicXml(Ljava/io/File;Lcom/reandroid/arsc/chunk/TableBlock;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p2}, Lcom/reandroid/arsc/chunk/TableBlock;->listPackages()Ljava/lang/Iterable;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/chunk/PackageBlock;

    invoke-direct {p0, p1, v1}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->decodePublicXml(Ljava/io/File;Lcom/reandroid/arsc/chunk/PackageBlock;)V

    goto :goto_0

    :cond_0
    invoke-virtual {p2}, Lcom/reandroid/arsc/chunk/TableBlock;->size()I

    move-result v0

    if-nez v0, :cond_1

    invoke-direct {p0, p1, p2}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->decodeEmptyTable(Ljava/io/File;Lcom/reandroid/arsc/chunk/TableBlock;)V

    :cond_1
    return-void
.end method

.method private decodeResFile(Ljava/io/File;Lcom/reandroid/apk/ResFile;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p2}, Lcom/reandroid/apk/ResFile;->isBinaryXml()Z

    move-result v0

    if-eqz v0, :cond_0

    :try_start_0
    invoke-direct {p0, p1, p2}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->decodeResXml(Ljava/io/File;Lcom/reandroid/apk/ResFile;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Failed to decode: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/reandroid/apk/ResFile;->getFilePath()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2, p1}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->logOrThrow(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void

    :cond_0
    invoke-virtual {p2}, Lcom/reandroid/apk/ResFile;->getFilePath()Ljava/lang/String;

    move-result-object v0

    const-string v1, ".xml"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Ignore non bin xml: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->logMessage(Ljava/lang/String;)V

    return-void

    :cond_1
    invoke-direct {p0, p1, p2}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->decodeResRaw(Ljava/io/File;Lcom/reandroid/apk/ResFile;)V

    return-void
.end method

.method private decodeResFiles(Ljava/io/File;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->keepResPath()Z

    move-result v0

    const-string v1, "Res files: "

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lcom/reandroid/arsc/chunk/TableBlock;->RES_FILES_DIRECTORY_NAME:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->logMessage(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lcom/reandroid/arsc/chunk/TableBlock;->DIRECTORY_NAME:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->logMessage(Ljava/lang/String;)V

    :goto_0
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->getApkModule()Lcom/reandroid/apk/ApkModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/apk/ApkModule;->listResFiles()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/apk/ResFile;

    invoke-direct {p0, p1, v1}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->decodeResFile(Ljava/io/File;Lcom/reandroid/apk/ResFile;)V

    goto :goto_1

    :cond_1
    return-void
.end method

.method private decodeResRaw(Ljava/io/File;Lcom/reandroid/apk/ResFile;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p2}, Lcom/reandroid/apk/ResFile;->pickOne()Lcom/reandroid/arsc/value/Entry;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/value/Entry;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object v1

    invoke-direct {p0, p1, p2, v1}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->toDecodeResFile(Ljava/io/File;Lcom/reandroid/apk/ResFile;Lcom/reandroid/arsc/chunk/PackageBlock;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p2}, Lcom/reandroid/apk/ResFile;->getInputSource()Lcom/reandroid/archive/InputSource;

    move-result-object p2

    invoke-virtual {p2}, Lcom/reandroid/archive/InputSource;->getAlias()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->logVerbose(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Lcom/reandroid/archive/InputSource;->write(Ljava/io/File;)V

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->keepResPath()Z

    move-result p1

    if-nez p1, :cond_0

    invoke-direct {p0, v0}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->addDecodedEntry(Lcom/reandroid/arsc/value/Entry;)V

    :cond_0
    invoke-virtual {p2}, Lcom/reandroid/archive/InputSource;->getAlias()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->addDecodedPath(Ljava/lang/String;)V

    return-void
.end method

.method private decodeResXml(Ljava/io/File;Lcom/reandroid/apk/ResFile;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p2}, Lcom/reandroid/apk/ResFile;->pickOne()Lcom/reandroid/arsc/value/Entry;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/value/Entry;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object v1

    invoke-direct {p0, p1, p2, v1}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->toDecodeResFile(Ljava/io/File;Lcom/reandroid/apk/ResFile;Lcom/reandroid/arsc/chunk/PackageBlock;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p2}, Lcom/reandroid/apk/ResFile;->getInputSource()Lcom/reandroid/archive/InputSource;

    move-result-object v2

    invoke-virtual {v2}, Lcom/reandroid/archive/InputSource;->getAlias()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->logVerbose(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/reandroid/apk/ResFile;->getInputSource()Lcom/reandroid/archive/InputSource;

    move-result-object p2

    invoke-direct {p0, v1, p2, p1}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->serializeXml(Lcom/reandroid/arsc/chunk/PackageBlock;Lcom/reandroid/archive/InputSource;Ljava/io/File;)V

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->keepResPath()Z

    move-result p1

    if-nez p1, :cond_0

    invoke-direct {p0, v0}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->addDecodedEntry(Lcom/reandroid/arsc/value/Entry;)V

    :cond_0
    invoke-virtual {v2}, Lcom/reandroid/archive/InputSource;->getAlias()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->addDecodedPath(Ljava/lang/String;)V

    return-void
.end method

.method private decodeTableBlock(Ljava/io/File;Lcom/reandroid/arsc/chunk/TableBlock;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    :try_start_0
    invoke-direct {p0, p1, p2}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->decodePackageInfo(Ljava/io/File;Lcom/reandroid/arsc/chunk/TableBlock;)V

    invoke-direct {p0, p1, p2}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->decodePublicXml(Ljava/io/File;Lcom/reandroid/arsc/chunk/TableBlock;)V

    sget-object p1, Lcom/reandroid/arsc/chunk/TableBlock;->FILE_NAME:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->addDecodedPath(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    const-string p2, "Error decoding resource table"

    invoke-virtual {p0, p2, p1}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->logOrThrow(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method private decodeValues(Ljava/io/File;Lcom/reandroid/arsc/chunk/TableBlock;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/reandroid/arsc/chunk/TableBlock;->DIRECTORY_NAME:Ljava/lang/String;

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {}, Lcom/reandroid/arsc/coder/xml/XmlCoder;->getInstance()Lcom/reandroid/arsc/coder/xml/XmlCoder;

    move-result-object p1

    iget-object p1, p1, Lcom/reandroid/arsc/coder/xml/XmlCoder;->VALUES_XML:Lcom/reandroid/arsc/coder/xml/XmlCoder$ValuesXml;

    invoke-virtual {p1, v0, p2, p0}, Lcom/reandroid/arsc/coder/xml/XmlCoder$ValuesXml;->decodeTable(Ljava/io/File;Lcom/reandroid/arsc/chunk/TableBlock;Ljava/util/function/Predicate;)V

    return-void
.end method

.method private serializeXml(Lcom/reandroid/arsc/chunk/PackageBlock;Lcom/reandroid/archive/InputSource;Ljava/io/File;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;

    invoke-direct {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;-><init>()V

    invoke-virtual {p2}, Lcom/reandroid/archive/InputSource;->openStream()Ljava/io/InputStream;

    move-result-object p2

    invoke-virtual {v0, p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->readBytes(Ljava/io/InputStream;)V

    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->setPackageBlock(Lcom/reandroid/arsc/chunk/PackageBlock;)V

    invoke-direct {p0, p1, v0, p3}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->serializeXml(Lcom/reandroid/arsc/chunk/PackageBlock;Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;Ljava/io/File;)V

    return-void
.end method

.method private serializeXml(Lcom/reandroid/arsc/chunk/PackageBlock;Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;Ljava/io/File;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p1, :cond_0

    invoke-virtual {p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object p0

    if-nez p0, :cond_0

    invoke-virtual {p2, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->setPackageBlock(Lcom/reandroid/arsc/chunk/PackageBlock;)V

    :cond_0
    invoke-virtual {p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->getEncoding()Ljava/lang/String;

    move-result-object p0

    invoke-static {p3, p0}, Lcom/reandroid/xml/XMLFactory;->newSerializer(Ljava/io/File;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    move-result-object p0

    invoke-virtual {p2, p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->serialize(Lorg/xmlpull/v1/XmlSerializer;)V

    invoke-static {p0}, Lcom/reandroid/utils/io/IOUtil;->close(Ljava/lang/Object;)V

    return-void
.end method

.method private toDecodeResFile(Ljava/io/File;Lcom/reandroid/apk/ResFile;Lcom/reandroid/arsc/chunk/PackageBlock;)Ljava/io/File;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->keepResPath()Z

    move-result p0

    if-eqz p0, :cond_0

    invoke-virtual {p2}, Lcom/reandroid/apk/ResFile;->getInputSource()Lcom/reandroid/archive/InputSource;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/archive/InputSource;->getAlias()Ljava/lang/String;

    move-result-object p0

    new-instance p2, Ljava/io/File;

    sget-object p3, Lcom/reandroid/arsc/chunk/TableBlock;->RES_FILES_DIRECTORY_NAME:Ljava/lang/String;

    invoke-direct {p2, p1, p3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    sget-object p0, Lcom/reandroid/arsc/chunk/PackageBlock;->RES_DIRECTORY_NAME:Ljava/lang/String;

    invoke-virtual {p2, p0}, Lcom/reandroid/apk/ResFile;->buildPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p3}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->toPackageDirectory(Ljava/io/File;Lcom/reandroid/arsc/chunk/PackageBlock;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p2, p0}, Lcom/reandroid/apk/ResFile;->setFilePath(Ljava/lang/String;)V

    move-object p2, p1

    :goto_0
    const/16 p1, 0x2f

    sget-char p3, Ljava/io/File;->separatorChar:C

    invoke-virtual {p0, p1, p3}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/io/File;

    invoke-direct {p1, p2, p0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object p1
.end method


# virtual methods
.method public decodeAndroidManifest(Ljava/io/File;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    sget-object v0, Lcom/reandroid/app/AndroidManifest;->FILE_NAME:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->containsDecodedPath(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->getApkModule()Lcom/reandroid/apk/ApkModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/apk/ApkModule;->hasAndroidManifest()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-direct {p0, p1}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->decodeEmptyAndroidManifestXml(Ljava/io/File;)V

    return-void

    :cond_1
    sget-object v0, Lcom/reandroid/app/AndroidManifest;->FILE_NAME:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->isExcluded(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-direct {p0, p1}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->decodeAndroidManifestBin(Ljava/io/File;)V

    return-void

    :cond_2
    invoke-direct {p0, p1}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->decodeAndroidManifestXml(Ljava/io/File;)V

    return-void
.end method

.method public decodeResourceTable(Ljava/io/File;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->getApkModule()Lcom/reandroid/apk/ApkModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/apk/ApkModule;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->decodeTableBlock(Ljava/io/File;Lcom/reandroid/arsc/chunk/TableBlock;)V

    invoke-direct {p0, p1}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->decodeResFiles(Ljava/io/File;)V

    invoke-direct {p0, p1, v0}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->decodeValues(Ljava/io/File;Lcom/reandroid/arsc/chunk/TableBlock;)V

    invoke-direct {p0, p1, v0}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->decodeOverlayable(Ljava/io/File;Lcom/reandroid/arsc/chunk/TableBlock;)V

    return-void
.end method

.method initialize()V
    .locals 0

    invoke-super {p0}, Lcom/reandroid/apk/ApkModuleDecoder;->initialize()V

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->validateResourceNames()V

    return-void
.end method

.method public keepResPath()Z
    .locals 0

    iget-boolean p0, p0, Lcom/reandroid/apk/ApkModuleXmlDecoder;->keepResPath:Z

    return p0
.end method

.method public setKeepResPath(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/reandroid/apk/ApkModuleXmlDecoder;->keepResPath:Z

    return-void
.end method

.method public test(Lcom/reandroid/arsc/value/Entry;)Z
    .locals 0

    invoke-direct {p0, p1}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->containsDecodedEntry(Lcom/reandroid/arsc/value/Entry;)Z

    move-result p0

    return p0
.end method

.method public bridge synthetic test(Ljava/lang/Object;)Z
    .locals 0

    check-cast p1, Lcom/reandroid/arsc/value/Entry;

    invoke-virtual {p0, p1}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->test(Lcom/reandroid/arsc/value/Entry;)Z

    move-result p0

    return p0
.end method
