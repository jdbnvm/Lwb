.class public Lcom/reandroid/apkeditor/protect/ManifestConfuser;
.super Lcom/reandroid/apkeditor/protect/Confuser;
.source "ManifestConfuser.java"


# direct methods
.method public constructor <init>(Lcom/reandroid/apkeditor/protect/Protector;)V
    .locals 1

    .line 41
    const-string v0, "ManifestConfuser: "

    invoke-direct {p0, p1, v0}, Lcom/reandroid/apkeditor/protect/Confuser;-><init>(Lcom/reandroid/apkeditor/protect/Protector;Ljava/lang/String;)V

    return-void
.end method

.method private confuseAttributes(Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;)V
    .locals 6

    .line 59
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->recursiveElements()Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/collection/CollectionUtil;->toList(Ljava/util/Iterator;)Ljava/util/List;

    move-result-object p0

    .line 60
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    .line 61
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    const/4 v3, 0x6

    .line 62
    invoke-virtual {v0, v3}, Ljava/util/Random;->nextInt(I)I

    move-result v3

    add-int/lit8 v3, v3, 0x15

    .line 63
    invoke-virtual {v1, v3, v2}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->setAttributesUnitSize(IZ)V

    .line 64
    invoke-virtual {v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->newAttribute()Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object v3

    .line 65
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, " >\n  </"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, ">\n  android:name"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1, v2}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setName(Ljava/lang/String;I)V

    .line 66
    invoke-virtual {v3, v2}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setValueAsBoolean(Z)V

    goto :goto_0

    .line 68
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getManifestElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    const/16 p1, 0x14

    invoke-virtual {p0, p1, v2}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->setAttributesUnitSize(IZ)V

    return-void
.end method

.method private confuseOffset(Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;)V
    .locals 2

    .line 73
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getManifestElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p1

    .line 74
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getElements()Ljava/util/Iterator;

    move-result-object v0

    .line 75
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 76
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    invoke-direct {p0, v1}, Lcom/reandroid/apkeditor/protect/ManifestConfuser;->confuseOffset(Lcom/reandroid/arsc/chunk/xml/ResXmlElement;)V

    goto :goto_0

    .line 78
    :cond_0
    invoke-direct {p0, p1}, Lcom/reandroid/apkeditor/protect/ManifestConfuser;->confuseOffset(Lcom/reandroid/arsc/chunk/xml/ResXmlElement;)V

    return-void
.end method

.method private confuseOffset(Lcom/reandroid/arsc/chunk/xml/ResXmlElement;)V
    .locals 4

    .line 81
    new-instance p0, Lcom/reandroid/arsc/chunk/xml/ResXmlElementApi;

    invoke-direct {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElementApi;-><init>(Lcom/reandroid/arsc/chunk/xml/ResXmlElement;)V

    .line 83
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElementApi;->getAttributeArray()Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;->countBytes()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    .line 85
    new-instance v1, Lcom/reandroid/arsc/item/ByteArray;

    invoke-direct {v1}, Lcom/reandroid/arsc/item/ByteArray;-><init>()V

    .line 86
    invoke-virtual {v1, v0}, Lcom/reandroid/arsc/item/ByteArray;->setSize(I)V

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    const/4 v3, -0x1

    .line 88
    invoke-virtual {v1, v2, v3}, Lcom/reandroid/arsc/item/ByteArray;->putInteger(II)V

    add-int/lit8 v2, v2, 0x4

    goto :goto_0

    .line 90
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElementApi;->getStartElement()Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;

    move-result-object p0

    .line 91
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getFirstPlaceHolder()Lcom/reandroid/arsc/container/SingleBlockContainer;

    move-result-object p0

    .line 92
    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/container/SingleBlockContainer;->setItem(Lcom/reandroid/arsc/base/Block;)V

    .line 94
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->refresh()V

    return-void
.end method

.method private placeBadChunk(Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;)V
    .locals 1

    .line 97
    sget-object v0, Lcom/reandroid/arsc/chunk/ChunkType;->XML_END_NAMESPACE:Lcom/reandroid/arsc/chunk/ChunkType;

    invoke-direct {p0, p1, v0}, Lcom/reandroid/apkeditor/protect/ManifestConfuser;->placeBadChunk(Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;Lcom/reandroid/arsc/chunk/ChunkType;)V

    .line 98
    sget-object v0, Lcom/reandroid/arsc/chunk/ChunkType;->PACKAGE:Lcom/reandroid/arsc/chunk/ChunkType;

    invoke-direct {p0, p1, v0}, Lcom/reandroid/apkeditor/protect/ManifestConfuser;->placeBadChunk(Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;Lcom/reandroid/arsc/chunk/ChunkType;)V

    return-void
.end method

.method private placeBadChunk(Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;Lcom/reandroid/arsc/chunk/ChunkType;)V
    .locals 2

    .line 101
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->newUnknown()Lcom/reandroid/arsc/chunk/xml/UnknownResXmlNode;

    move-result-object v0

    .line 103
    :try_start_0
    new-instance v1, Lcom/reandroid/arsc/io/BlockReader;

    .line 104
    invoke-direct {p0, p2}, Lcom/reandroid/apkeditor/protect/ManifestConfuser;->randomStringPool(Lcom/reandroid/arsc/chunk/ChunkType;)[B

    move-result-object p0

    invoke-direct {v1, p0}, Lcom/reandroid/arsc/io/BlockReader;-><init>([B)V

    .line 103
    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/chunk/xml/UnknownResXmlNode;->readBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    const/4 p0, 0x0

    .line 107
    invoke-virtual {p1, v0, p0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->moveTo(Lcom/reandroid/arsc/chunk/xml/ResXmlNode;I)V

    return-void
.end method

.method private randomString()Ljava/lang/String;
    .locals 4

    .line 131
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    .line 132
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    const/16 v1, 0x5a

    .line 133
    invoke-virtual {v0, v1}, Ljava/util/Random;->nextInt(I)I

    move-result v1

    add-int/lit8 v1, v1, 0xf

    const/16 v2, 0x64

    invoke-static {v2, v1}, Lcom/reandroid/utils/NumbersUtil;->min(II)I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    const/16 v3, 0xf0

    .line 135
    invoke-virtual {v0, v3}, Ljava/util/Random;->nextInt(I)I

    move-result v3

    add-int/lit8 v3, v3, 0xa

    int-to-char v3, v3

    .line 136
    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 138
    :cond_0
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private randomStringPool(Lcom/reandroid/arsc/chunk/ChunkType;)[B
    .locals 5

    .line 110
    new-instance v0, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;

    invoke-direct {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;-><init>()V

    .line 111
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->getStringPool()Lcom/reandroid/arsc/pool/ResXmlStringPool;

    move-result-object v0

    .line 113
    new-instance v1, Ljava/util/Random;

    invoke-direct {v1}, Ljava/util/Random;-><init>()V

    const/16 v2, 0x15

    .line 115
    invoke-virtual {v1, v2}, Ljava/util/Random;->nextInt(I)I

    move-result v1

    add-int/lit8 v1, v1, 0x5

    const/16 v2, 0x14

    invoke-static {v2, v1}, Lcom/reandroid/utils/NumbersUtil;->min(II)I

    move-result v1

    .line 116
    rem-int/lit8 v2, v1, 0x2

    const/4 v3, 0x0

    if-nez v2, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    move v2, v3

    :goto_0
    invoke-virtual {v0, v2}, Lcom/reandroid/arsc/pool/ResXmlStringPool;->setUtf8(Z)V

    :goto_1
    if-ge v3, v1, :cond_1

    .line 119
    invoke-direct {p0}, Lcom/reandroid/apkeditor/protect/ManifestConfuser;->randomString()Ljava/lang/String;

    move-result-object v2

    .line 120
    invoke-virtual {v0, v2}, Lcom/reandroid/arsc/pool/ResXmlStringPool;->getOrCreate(Ljava/lang/String;)Lcom/reandroid/arsc/item/ResXmlString;

    move-result-object v2

    .line 121
    new-instance v4, Lcom/reandroid/arsc/item/IntegerItem;

    invoke-direct {v4}, Lcom/reandroid/arsc/item/IntegerItem;-><init>()V

    invoke-virtual {v2, v4}, Lcom/reandroid/arsc/item/ResXmlString;->addReference(Lcom/reandroid/arsc/item/ReferenceItem;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 124
    :cond_1
    invoke-virtual {v0}, Lcom/reandroid/arsc/pool/ResXmlStringPool;->refresh()V

    .line 125
    invoke-virtual {v0}, Lcom/reandroid/arsc/pool/ResXmlStringPool;->refresh()V

    .line 126
    invoke-virtual {v0}, Lcom/reandroid/arsc/pool/ResXmlStringPool;->getHeaderBlock()Lcom/reandroid/arsc/header/HeaderBlock;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/header/StringPoolHeader;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/header/StringPoolHeader;->setType(Lcom/reandroid/arsc/chunk/ChunkType;)V

    .line 128
    invoke-virtual {v0}, Lcom/reandroid/arsc/pool/ResXmlStringPool;->getBytes()[B

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public confuse()V
    .locals 1

    .line 46
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/protect/ManifestConfuser;->getOptions()Lcom/reandroid/apkeditor/protect/ProtectorOptions;

    move-result-object v0

    iget-boolean v0, v0, Lcom/reandroid/apkeditor/protect/ProtectorOptions;->skipManifest:Z

    if-eqz v0, :cond_0

    .line 47
    const-string v0, "Skip"

    invoke-virtual {p0, v0}, Lcom/reandroid/apkeditor/protect/ManifestConfuser;->logMessage(Ljava/lang/String;)V

    return-void

    .line 50
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/protect/ManifestConfuser;->getApkModule()Lcom/reandroid/apk/ApkModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/apk/ApkModule;->getAndroidManifest()Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;

    move-result-object v0

    .line 51
    invoke-direct {p0, v0}, Lcom/reandroid/apkeditor/protect/ManifestConfuser;->placeBadChunk(Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;)V

    .line 52
    invoke-direct {p0, v0}, Lcom/reandroid/apkeditor/protect/ManifestConfuser;->confuseAttributes(Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;)V

    .line 53
    invoke-direct {p0, v0}, Lcom/reandroid/apkeditor/protect/ManifestConfuser;->confuseOffset(Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;)V

    .line 54
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->refresh()V

    return-void
.end method
