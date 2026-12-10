.class public Lcom/reandroid/apk/ApkModuleXmlDecoder;
.super Lcom/reandroid/apk/ApkModuleDecoder;
.source "ApkModuleXmlDecoder.java"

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

    .line 44
    invoke-direct {p0, p1}, Lcom/reandroid/apk/ApkModuleDecoder;-><init>(Lcom/reandroid/apk/ApkModule;)V

    .line 45
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/reandroid/apk/ApkModuleXmlDecoder;->decodedEntries:Ljava/util/Map;

    return-void
.end method

.method private addDecodedEntry(Lcom/reandroid/arsc/value/Entry;)V
    .locals 3

    .line 265
    invoke-virtual {p1}, Lcom/reandroid/arsc/value/Entry;->isNull()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 268
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/arsc/value/Entry;->getResourceId()I

    move-result v0

    .line 269
    iget-object v1, p0, Lcom/reandroid/apk/ApkModuleXmlDecoder;->decodedEntries:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Set;

    if-nez v1, :cond_1

    .line 271
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 272
    iget-object p0, p0, Lcom/reandroid/apk/ApkModuleXmlDecoder;->decodedEntries:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p0, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 274
    :cond_1
    invoke-virtual {p1}, Lcom/reandroid/arsc/value/Entry;->getResConfig()Lcom/reandroid/arsc/value/ResConfig;

    move-result-object p0

    invoke-interface {v1, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private containsDecodedEntry(Lcom/reandroid/arsc/value/Entry;)Z
    .locals 1

    .line 277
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

    .line 281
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

    .line 238
    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/reandroid/app/AndroidManifest;->FILE_NAME_BIN:Ljava/lang/String;

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 239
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

    .line 240
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->getApkModule()Lcom/reandroid/apk/ApkModule;

    move-result-object p1

    .line 241
    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->getManifestOriginalSource()Lcom/reandroid/archive/InputSource;

    move-result-object v1

    if-nez v1, :cond_0

    .line 243
    sget-object v1, Lcom/reandroid/app/AndroidManifest;->FILE_NAME:Ljava/lang/String;

    invoke-virtual {p1, v1}, Lcom/reandroid/apk/ApkModule;->getInputSource(Ljava/lang/String;)Lcom/reandroid/archive/InputSource;

    move-result-object v1

    .line 245
    :cond_0
    invoke-virtual {v1, v0}, Lcom/reandroid/archive/InputSource;->write(Ljava/io/File;)V

    .line 246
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

    .line 221
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->getApkModule()Lcom/reandroid/apk/ApkModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/apk/ApkModule;->getAndroidManifest()Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;

    move-result-object v0

    .line 222
    new-instance v1, Ljava/io/File;

    sget-object v2, Lcom/reandroid/app/AndroidManifest;->FILE_NAME:Ljava/lang/String;

    invoke-direct {v1, p1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 223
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

    .line 224
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object p1

    if-nez p1, :cond_0

    .line 226
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->guessCurrentPackageId()I

    move-result p1

    .line 227
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->getApkModule()Lcom/reandroid/apk/ApkModule;

    move-result-object v2

    invoke-virtual {v2}, Lcom/reandroid/apk/ApkModule;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object v2

    .line 228
    invoke-virtual {v2, p1}, Lcom/reandroid/arsc/chunk/TableBlock;->pickOne(I)Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object p1

    if-nez p1, :cond_0

    .line 230
    invoke-virtual {v2}, Lcom/reandroid/arsc/chunk/TableBlock;->pickOne()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object p1

    .line 233
    :cond_0
    invoke-direct {p0, p1, v0, v1}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->serializeXml(Lcom/reandroid/arsc/chunk/PackageBlock;Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;Ljava/io/File;)V

    .line 234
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

    .line 206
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

    .line 208
    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/reandroid/app/AndroidManifest;->FILE_NAME:Ljava/lang/String;

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 209
    invoke-static {v0}, Lcom/reandroid/xml/XMLFactory;->newSerializer(Ljava/io/File;)Lorg/xmlpull/v1/XmlSerializer;

    move-result-object p1

    .line 210
    const-string v0, "utf-8"

    const/4 v1, 0x0

    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->startDocument(Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 211
    const-string v0, "\n"

    invoke-interface {p1, v0}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 212
    sget-object v0, Lcom/reandroid/app/AndroidManifest;->EMPTY_MANIFEST_TAG:Ljava/lang/String;

    invoke-interface {p1, v1, v0}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 213
    sget-object v0, Lcom/reandroid/app/AndroidManifest;->EMPTY_MANIFEST_TAG:Ljava/lang/String;

    invoke-interface {p1, v1, v0}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 214
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlSerializer;->endDocument()V

    .line 215
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlSerializer;->flush()V

    .line 216
    invoke-static {p1}, Lcom/reandroid/utils/io/IOUtil;->close(Ljava/lang/Object;)V

    .line 217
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

    .line 180
    const-string v0, "Decoding empty table ..."

    invoke-virtual {p0, v0}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->logMessage(Ljava/lang/String;)V

    .line 181
    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/reandroid/arsc/chunk/TableBlock;->DIRECTORY_NAME:Ljava/lang/String;

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 182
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

    .line 183
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Empty public.xml: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 184
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 183
    invoke-virtual {p0, v0}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->logMessage(Ljava/lang/String;)V

    .line 185
    new-instance p0, Ljava/io/File;

    sget-object v0, Lcom/reandroid/arsc/chunk/PackageBlock;->RES_DIRECTORY_NAME:Ljava/lang/String;

    invoke-direct {p0, p1, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 186
    new-instance p1, Ljava/io/File;

    sget-object v0, Lcom/reandroid/arsc/chunk/PackageBlock;->VALUES_DIRECTORY_NAME:Ljava/lang/String;

    invoke-direct {p1, p0, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 187
    new-instance p0, Ljava/io/File;

    sget-object v0, Lcom/reandroid/arsc/chunk/PackageBlock;->PUBLIC_XML:Ljava/lang/String;

    invoke-direct {p0, p1, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 188
    invoke-virtual {p2}, Lcom/reandroid/arsc/chunk/TableBlock;->pickOrEmptyPackage()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object p1

    .line 189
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

    .line 294
    invoke-virtual {p2}, Lcom/reandroid/arsc/chunk/PackageBlock;->getOverlayableList()Lcom/reandroid/arsc/list/OverlayableList;

    move-result-object v0

    .line 295
    invoke-virtual {v0}, Lcom/reandroid/arsc/list/OverlayableList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    .line 298
    :cond_0
    const-string v1, "Decode: overlayable"

    invoke-virtual {p0, v1}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->logMessage(Ljava/lang/String;)V

    .line 299
    invoke-static {p1, p2}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->toPackageDirectory(Ljava/io/File;Lcom/reandroid/arsc/chunk/PackageBlock;)Ljava/io/File;

    move-result-object p0

    .line 300
    new-instance p1, Ljava/io/File;

    sget-object p2, Lcom/reandroid/arsc/chunk/PackageBlock;->RES_DIRECTORY_NAME:Ljava/lang/String;

    invoke-direct {p1, p0, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 301
    new-instance p0, Ljava/io/File;

    sget-object p2, Lcom/reandroid/arsc/chunk/PackageBlock;->VALUES_DIRECTORY_NAME:Ljava/lang/String;

    invoke-direct {p0, p1, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 302
    new-instance p1, Ljava/io/File;

    sget-object p2, Lcom/reandroid/arsc/chunk/Overlayable;->FILE_NAME_XML:Ljava/lang/String;

    invoke-direct {p1, p0, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 303
    new-instance p0, Lcom/reandroid/xml/XmlIndentingSerializer;

    invoke-static {p1}, Lcom/reandroid/xml/XMLFactory;->newSerializer(Ljava/io/File;)Lorg/xmlpull/v1/XmlSerializer;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/reandroid/xml/XmlIndentingSerializer;-><init>(Lorg/xmlpull/v1/XmlSerializer;)V

    const/4 p1, 0x0

    .line 304
    invoke-static {p0, p1}, Lcom/reandroid/xml/XMLFactory;->setEnableIndentAttributes(Lorg/xmlpull/v1/XmlSerializer;Z)V

    .line 305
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

    .line 289
    invoke-virtual {p2}, Lcom/reandroid/arsc/chunk/TableBlock;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/chunk/PackageBlock;

    .line 290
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

    .line 82
    invoke-static {p1, p2}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->toPackageDirectory(Ljava/io/File;Lcom/reandroid/arsc/chunk/PackageBlock;)Ljava/io/File;

    move-result-object p0

    .line 83
    new-instance p1, Ljava/io/File;

    sget-object v0, Lcom/reandroid/arsc/chunk/PackageBlock;->JSON_FILE_NAME:Ljava/lang/String;

    invoke-direct {p1, p0, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/4 p0, 0x0

    .line 84
    invoke-virtual {p2, p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->toJson(Z)Lcom/reandroid/json/JSONObject;

    move-result-object p0

    .line 85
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

    .line 77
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

    .line 78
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

    .line 171
    invoke-static {p1, p2}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->toPackageDirectory(Ljava/io/File;Lcom/reandroid/arsc/chunk/PackageBlock;)Ljava/io/File;

    move-result-object p1

    .line 172
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "public.xml: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 173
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

    .line 172
    invoke-virtual {p0, v0}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->logMessage(Ljava/lang/String;)V

    .line 174
    new-instance p0, Ljava/io/File;

    sget-object v0, Lcom/reandroid/arsc/chunk/PackageBlock;->RES_DIRECTORY_NAME:Ljava/lang/String;

    invoke-direct {p0, p1, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 175
    new-instance p1, Ljava/io/File;

    sget-object v0, Lcom/reandroid/arsc/chunk/PackageBlock;->VALUES_DIRECTORY_NAME:Ljava/lang/String;

    invoke-direct {p1, p0, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 176
    new-instance p0, Ljava/io/File;

    sget-object v0, Lcom/reandroid/arsc/chunk/PackageBlock;->PUBLIC_XML:Ljava/lang/String;

    invoke-direct {p0, p1, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 177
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

    .line 162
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

    .line 163
    invoke-direct {p0, p1, v1}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->decodePublicXml(Ljava/io/File;Lcom/reandroid/arsc/chunk/PackageBlock;)V

    goto :goto_0

    .line 165
    :cond_0
    invoke-virtual {p2}, Lcom/reandroid/arsc/chunk/TableBlock;->size()I

    move-result v0

    if-nez v0, :cond_1

    .line 166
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

    .line 100
    invoke-virtual {p2}, Lcom/reandroid/apk/ResFile;->isBinaryXml()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 102
    :try_start_0
    invoke-direct {p0, p1, p2}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->decodeResXml(Ljava/io/File;Lcom/reandroid/apk/ResFile;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 104
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Failed to decode: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 105
    invoke-virtual {p2}, Lcom/reandroid/apk/ResFile;->getFilePath()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 104
    invoke-virtual {p0, p2, p1}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->logOrThrow(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void

    .line 109
    :cond_0
    invoke-virtual {p2}, Lcom/reandroid/apk/ResFile;->getFilePath()Ljava/lang/String;

    move-result-object v0

    .line 110
    const-string v1, ".xml"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 111
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Ignore non bin xml: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->logMessage(Ljava/lang/String;)V

    return-void

    .line 114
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

    .line 88
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->keepResPath()Z

    move-result v0

    const-string v1, "Res files: "

    if-eqz v0, :cond_0

    .line 89
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lcom/reandroid/arsc/chunk/TableBlock;->RES_FILES_DIRECTORY_NAME:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->logMessage(Ljava/lang/String;)V

    goto :goto_0

    .line 91
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lcom/reandroid/arsc/chunk/TableBlock;->DIRECTORY_NAME:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->logMessage(Ljava/lang/String;)V

    .line 93
    :goto_0
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->getApkModule()Lcom/reandroid/apk/ApkModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/apk/ApkModule;->listResFiles()Ljava/util/List;

    move-result-object v0

    .line 94
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/apk/ResFile;

    .line 95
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

    .line 118
    invoke-virtual {p2}, Lcom/reandroid/apk/ResFile;->pickOne()Lcom/reandroid/arsc/value/Entry;

    move-result-object v0

    .line 119
    invoke-virtual {v0}, Lcom/reandroid/arsc/value/Entry;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object v1

    .line 121
    invoke-direct {p0, p1, p2, v1}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->toDecodeResFile(Ljava/io/File;Lcom/reandroid/apk/ResFile;Lcom/reandroid/arsc/chunk/PackageBlock;)Ljava/io/File;

    move-result-object p1

    .line 122
    invoke-virtual {p2}, Lcom/reandroid/apk/ResFile;->getInputSource()Lcom/reandroid/archive/InputSource;

    move-result-object p2

    .line 123
    invoke-virtual {p2}, Lcom/reandroid/archive/InputSource;->getAlias()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->logVerbose(Ljava/lang/String;)V

    .line 124
    invoke-virtual {p2, p1}, Lcom/reandroid/archive/InputSource;->write(Ljava/io/File;)V

    .line 125
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->keepResPath()Z

    move-result p1

    if-nez p1, :cond_0

    .line 126
    invoke-direct {p0, v0}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->addDecodedEntry(Lcom/reandroid/arsc/value/Entry;)V

    .line 128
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

    .line 132
    invoke-virtual {p2}, Lcom/reandroid/apk/ResFile;->pickOne()Lcom/reandroid/arsc/value/Entry;

    move-result-object v0

    .line 133
    invoke-virtual {v0}, Lcom/reandroid/arsc/value/Entry;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object v1

    .line 135
    invoke-direct {p0, p1, p2, v1}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->toDecodeResFile(Ljava/io/File;Lcom/reandroid/apk/ResFile;Lcom/reandroid/arsc/chunk/PackageBlock;)Ljava/io/File;

    move-result-object p1

    .line 136
    invoke-virtual {p2}, Lcom/reandroid/apk/ResFile;->getInputSource()Lcom/reandroid/archive/InputSource;

    move-result-object v2

    .line 138
    invoke-virtual {v2}, Lcom/reandroid/archive/InputSource;->getAlias()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->logVerbose(Ljava/lang/String;)V

    .line 139
    invoke-virtual {p2}, Lcom/reandroid/apk/ResFile;->getInputSource()Lcom/reandroid/archive/InputSource;

    move-result-object p2

    invoke-direct {p0, v1, p2, p1}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->serializeXml(Lcom/reandroid/arsc/chunk/PackageBlock;Lcom/reandroid/archive/InputSource;Ljava/io/File;)V

    .line 141
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->keepResPath()Z

    move-result p1

    if-nez p1, :cond_0

    .line 142
    invoke-direct {p0, v0}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->addDecodedEntry(Lcom/reandroid/arsc/value/Entry;)V

    .line 144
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

    .line 69
    :try_start_0
    invoke-direct {p0, p1, p2}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->decodePackageInfo(Ljava/io/File;Lcom/reandroid/arsc/chunk/TableBlock;)V

    .line 70
    invoke-direct {p0, p1, p2}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->decodePublicXml(Ljava/io/File;Lcom/reandroid/arsc/chunk/TableBlock;)V

    .line 71
    sget-object p1, Lcom/reandroid/arsc/chunk/TableBlock;->FILE_NAME:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->addDecodedPath(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 73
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

    .line 284
    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/reandroid/arsc/chunk/TableBlock;->DIRECTORY_NAME:Ljava/lang/String;

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 285
    invoke-static {}, Lcom/reandroid/arsc/coder/xml/XmlCoder;->getInstance()Lcom/reandroid/arsc/coder/xml/XmlCoder;

    move-result-object p1

    .line 286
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

    .line 259
    new-instance v0, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;

    invoke-direct {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;-><init>()V

    .line 260
    invoke-virtual {p2}, Lcom/reandroid/archive/InputSource;->openStream()Ljava/io/InputStream;

    move-result-object p2

    invoke-virtual {v0, p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->readBytes(Ljava/io/InputStream;)V

    .line 261
    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->setPackageBlock(Lcom/reandroid/arsc/chunk/PackageBlock;)V

    .line 262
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

    .line 250
    invoke-virtual {p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object p0

    if-nez p0, :cond_0

    .line 251
    invoke-virtual {p2, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->setPackageBlock(Lcom/reandroid/arsc/chunk/PackageBlock;)V

    .line 253
    :cond_0
    invoke-virtual {p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->getEncoding()Ljava/lang/String;

    move-result-object p0

    invoke-static {p3, p0}, Lcom/reandroid/xml/XMLFactory;->newSerializer(Ljava/io/File;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    move-result-object p0

    .line 254
    invoke-virtual {p2, p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->serialize(Lorg/xmlpull/v1/XmlSerializer;)V

    .line 255
    invoke-static {p0}, Lcom/reandroid/utils/io/IOUtil;->close(Ljava/lang/Object;)V

    return-void
.end method

.method private toDecodeResFile(Ljava/io/File;Lcom/reandroid/apk/ResFile;Lcom/reandroid/arsc/chunk/PackageBlock;)Ljava/io/File;
    .locals 0

    .line 149
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->keepResPath()Z

    move-result p0

    if-eqz p0, :cond_0

    .line 150
    invoke-virtual {p2}, Lcom/reandroid/apk/ResFile;->getInputSource()Lcom/reandroid/archive/InputSource;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/archive/InputSource;->getAlias()Ljava/lang/String;

    move-result-object p0

    .line 151
    new-instance p2, Ljava/io/File;

    sget-object p3, Lcom/reandroid/arsc/chunk/TableBlock;->RES_FILES_DIRECTORY_NAME:Ljava/lang/String;

    invoke-direct {p2, p1, p3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    goto :goto_0

    .line 153
    :cond_0
    sget-object p0, Lcom/reandroid/arsc/chunk/PackageBlock;->RES_DIRECTORY_NAME:Ljava/lang/String;

    invoke-virtual {p2, p0}, Lcom/reandroid/apk/ResFile;->buildPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 154
    invoke-static {p1, p3}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->toPackageDirectory(Ljava/io/File;Lcom/reandroid/arsc/chunk/PackageBlock;)Ljava/io/File;

    move-result-object p1

    .line 155
    invoke-virtual {p2, p0}, Lcom/reandroid/apk/ResFile;->setFilePath(Ljava/lang/String;)V

    move-object p2, p1

    :goto_0
    const/16 p1, 0x2f

    .line 157
    sget-char p3, Ljava/io/File;->separatorChar:C

    invoke-virtual {p0, p1, p3}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    .line 158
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

    .line 194
    sget-object v0, Lcom/reandroid/app/AndroidManifest;->FILE_NAME:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->containsDecodedPath(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 197
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->getApkModule()Lcom/reandroid/apk/ApkModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/apk/ApkModule;->hasAndroidManifest()Z

    move-result v0

    if-nez v0, :cond_1

    .line 198
    invoke-direct {p0, p1}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->decodeEmptyAndroidManifestXml(Ljava/io/File;)V

    return-void

    .line 199
    :cond_1
    sget-object v0, Lcom/reandroid/app/AndroidManifest;->FILE_NAME:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->isExcluded(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 200
    invoke-direct {p0, p1}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->decodeAndroidManifestBin(Ljava/io/File;)V

    return-void

    .line 202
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

    .line 61
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->getApkModule()Lcom/reandroid/apk/ApkModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/apk/ApkModule;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object v0

    .line 62
    invoke-direct {p0, p1, v0}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->decodeTableBlock(Ljava/io/File;Lcom/reandroid/arsc/chunk/TableBlock;)V

    .line 63
    invoke-direct {p0, p1}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->decodeResFiles(Ljava/io/File;)V

    .line 64
    invoke-direct {p0, p1, v0}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->decodeValues(Ljava/io/File;Lcom/reandroid/arsc/chunk/TableBlock;)V

    .line 65
    invoke-direct {p0, p1, v0}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->decodeOverlayable(Ljava/io/File;Lcom/reandroid/arsc/chunk/TableBlock;)V

    return-void
.end method

.method initialize()V
    .locals 0

    .line 56
    invoke-super {p0}, Lcom/reandroid/apk/ApkModuleDecoder;->initialize()V

    .line 57
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->validateResourceNames()V

    return-void
.end method

.method public keepResPath()Z
    .locals 0

    .line 51
    iget-boolean p0, p0, Lcom/reandroid/apk/ApkModuleXmlDecoder;->keepResPath:Z

    return p0
.end method

.method public setKeepResPath(Z)V
    .locals 0

    .line 48
    iput-boolean p1, p0, Lcom/reandroid/apk/ApkModuleXmlDecoder;->keepResPath:Z

    return-void
.end method

.method public test(Lcom/reandroid/arsc/value/Entry;)Z
    .locals 0

    .line 309
    invoke-direct {p0, p1}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->containsDecodedEntry(Lcom/reandroid/arsc/value/Entry;)Z

    move-result p0

    return p0
.end method

.method public bridge synthetic test(Ljava/lang/Object;)Z
    .locals 0

    .line 39
    check-cast p1, Lcom/reandroid/arsc/value/Entry;

    invoke-virtual {p0, p1}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->test(Lcom/reandroid/arsc/value/Entry;)Z

    move-result p0

    return p0
.end method
