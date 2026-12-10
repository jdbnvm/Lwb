.class public Lcom/reandroid/identifiers/PackageIdentifier;
.super Lcom/reandroid/identifiers/IdentifierMap;
.source "PackageIdentifier.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/identifiers/IdentifierMap<",
        "Lcom/reandroid/identifiers/TypeIdentifier;",
        ">;"
    }
.end annotation


# instance fields
.field private mPackageBlock:Lcom/reandroid/arsc/chunk/PackageBlock;


# direct methods
.method public constructor <init>()V
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 50
    invoke-direct {p0, v0, v1}, Lcom/reandroid/identifiers/PackageIdentifier;-><init>(ILjava/lang/String;)V

    return-void
.end method

.method public constructor <init>(ILjava/lang/String;)V
    .locals 0

    .line 47
    invoke-direct {p0, p1, p2}, Lcom/reandroid/identifiers/IdentifierMap;-><init>(ILjava/lang/String;)V

    return-void
.end method

.method private closeParser(Lorg/xmlpull/v1/XmlPullParser;)V
    .locals 0

    .line 198
    instance-of p0, p1, Ljava/io/Closeable;

    if-nez p0, :cond_0

    return-void

    .line 201
    :cond_0
    check-cast p1, Ljava/io/Closeable;

    .line 203
    :try_start_0
    invoke-interface {p1}, Ljava/io/Closeable;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method private closeSerializer(Lorg/xmlpull/v1/XmlSerializer;)V
    .locals 0

    .line 208
    instance-of p0, p1, Ljava/io/Closeable;

    if-nez p0, :cond_0

    return-void

    .line 211
    :cond_0
    check-cast p1, Ljava/io/Closeable;

    .line 213
    :try_start_0
    invoke-interface {p1}, Ljava/io/Closeable;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method private getOrCreate(ILjava/lang/String;)Lcom/reandroid/identifiers/TypeIdentifier;
    .locals 1

    .line 296
    invoke-virtual {p0, p1}, Lcom/reandroid/identifiers/PackageIdentifier;->get(I)Lcom/reandroid/identifiers/Identifier;

    move-result-object v0

    check-cast v0, Lcom/reandroid/identifiers/TypeIdentifier;

    if-nez v0, :cond_0

    .line 298
    new-instance v0, Lcom/reandroid/identifiers/TypeIdentifier;

    invoke-direct {v0, p1, p2}, Lcom/reandroid/identifiers/TypeIdentifier;-><init>(ILjava/lang/String;)V

    invoke-super {p0, v0}, Lcom/reandroid/identifiers/IdentifierMap;->add(Lcom/reandroid/identifiers/Identifier;)Lcom/reandroid/identifiers/Identifier;

    move-result-object p0

    check-cast p0, Lcom/reandroid/identifiers/TypeIdentifier;

    return-object p0

    :cond_0
    if-eqz p2, :cond_1

    .line 300
    invoke-virtual {v0}, Lcom/reandroid/identifiers/TypeIdentifier;->getName()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_1

    .line 301
    invoke-virtual {v0, p2}, Lcom/reandroid/identifiers/TypeIdentifier;->setName(Ljava/lang/String;)V

    .line 302
    invoke-super {p0, v0}, Lcom/reandroid/identifiers/IdentifierMap;->add(Lcom/reandroid/identifiers/Identifier;)Lcom/reandroid/identifiers/Identifier;

    move-result-object p0

    check-cast p0, Lcom/reandroid/identifiers/TypeIdentifier;

    return-object p0

    :cond_1
    return-object v0
.end method

.method private loadEntryGroups(Lcom/reandroid/arsc/chunk/PackageBlock;)V
    .locals 2

    .line 161
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/PackageBlock;->listSpecTypePairs()Ljava/lang/Iterable;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/container/SpecTypePair;

    .line 162
    invoke-virtual {v0}, Lcom/reandroid/arsc/container/SpecTypePair;->getResources()Ljava/util/Iterator;

    move-result-object v0

    .line 163
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 164
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/model/ResourceEntry;

    invoke-virtual {p0, v1}, Lcom/reandroid/identifiers/PackageIdentifier;->add(Lcom/reandroid/arsc/model/ResourceEntry;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method private loadPackageInfo(Lorg/xmlpull/v1/XmlPullParser;)V
    .locals 4

    .line 218
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    .line 220
    const-string v2, "package"

    invoke-interface {p1, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 221
    invoke-interface {p1, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/reandroid/identifiers/PackageIdentifier;->setName(Ljava/lang/String;)V

    goto :goto_1

    .line 222
    :cond_0
    const-string v2, "id"

    invoke-interface {p1, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 223
    invoke-interface {p1, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->decode(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-eqz v2, :cond_1

    .line 225
    invoke-virtual {p0, v2}, Lcom/reandroid/identifiers/PackageIdentifier;->setId(I)V

    :cond_1
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method private parseEntry(Lorg/xmlpull/v1/XmlPullParser;)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 231
    const-string v0, "public"

    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 238
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeCount()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    move-object v3, v1

    move v4, v2

    move-object v2, v3

    :goto_0
    if-ge v4, v0, :cond_3

    .line 240
    invoke-interface {p1, v4}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object v5

    .line 241
    invoke-interface {p1, v4}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v6

    .line 242
    const-string v7, "id"

    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_0

    move-object v2, v6

    goto :goto_1

    .line 244
    :cond_0
    const-string v7, "type"

    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1

    move-object v1, v6

    goto :goto_1

    .line 246
    :cond_1
    const-string v7, "name"

    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    move-object v3, v6

    :cond_2
    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_3
    if-eqz v1, :cond_7

    if-eqz v2, :cond_6

    if-eqz v3, :cond_5

    .line 263
    invoke-static {v2}, Ljava/lang/Long;->decode(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    long-to-int p1, v4

    shr-int/lit8 v0, p1, 0x18

    and-int/lit16 v0, v0, 0xff

    shr-int/lit8 v2, p1, 0x10

    and-int/lit16 v2, v2, 0xff

    const v4, 0xffff

    and-int/2addr p1, v4

    .line 268
    invoke-direct {p0, v2, v1}, Lcom/reandroid/identifiers/PackageIdentifier;->getOrCreate(ILjava/lang/String;)Lcom/reandroid/identifiers/TypeIdentifier;

    move-result-object v1

    .line 269
    new-instance v2, Lcom/reandroid/identifiers/ResourceIdentifier;

    invoke-direct {v2, p1, v3}, Lcom/reandroid/identifiers/ResourceIdentifier;-><init>(ILjava/lang/String;)V

    .line 270
    invoke-virtual {v1, v2}, Lcom/reandroid/identifiers/TypeIdentifier;->add(Lcom/reandroid/identifiers/Identifier;)Lcom/reandroid/identifiers/Identifier;

    .line 271
    invoke-virtual {p0}, Lcom/reandroid/identifiers/PackageIdentifier;->getId()I

    move-result p1

    if-nez p1, :cond_4

    .line 272
    invoke-virtual {p0, v0}, Lcom/reandroid/identifiers/PackageIdentifier;->setId(I)V

    :cond_4
    return-void

    .line 259
    :cond_5
    new-instance p0, Lorg/xmlpull/v1/XmlPullParserException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p1}, Lcom/reandroid/xml/XMLUtil;->getSimplePositionDescription(Lorg/xmlpull/v1/XmlPullParser;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\nMissing attribute \'name\'"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 255
    :cond_6
    new-instance p0, Lorg/xmlpull/v1/XmlPullParserException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p1}, Lcom/reandroid/xml/XMLUtil;->getSimplePositionDescription(Lorg/xmlpull/v1/XmlPullParser;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\nMissing attribute \'id\'"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 251
    :cond_7
    new-instance p0, Lorg/xmlpull/v1/XmlPullParserException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p1}, Lcom/reandroid/xml/XMLUtil;->getSimplePositionDescription(Lorg/xmlpull/v1/XmlPullParser;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\nMissing attribute \'type\'"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 232
    :cond_8
    new-instance p0, Lorg/xmlpull/v1/XmlPullParserException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p1}, Lcom/reandroid/xml/XMLUtil;->getSimplePositionDescription(Lorg/xmlpull/v1/XmlPullParser;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\nInvalid tag, expecting \'public\'"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private writePackageInfo(Lorg/xmlpull/v1/XmlSerializer;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 140
    invoke-virtual {p0}, Lcom/reandroid/identifiers/PackageIdentifier;->getName()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 142
    const-string v2, "package"

    invoke-interface {p1, v1, v2, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 144
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/identifiers/PackageIdentifier;->getId()I

    move-result p0

    if-eqz p0, :cond_1

    int-to-byte p0, p0

    .line 146
    invoke-static {p0}, Lcom/reandroid/utils/HexUtil;->toHex2(B)Ljava/lang/String;

    move-result-object p0

    const-string v0, "id"

    invoke-interface {p1, v1, v0, p0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    :cond_1
    return-void
.end method

.method private writeTypes(Lorg/xmlpull/v1/XmlSerializer;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 150
    invoke-virtual {p0}, Lcom/reandroid/identifiers/PackageIdentifier;->list()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/identifiers/TypeIdentifier;

    .line 151
    invoke-virtual {v0, p1}, Lcom/reandroid/identifiers/TypeIdentifier;->write(Lorg/xmlpull/v1/XmlSerializer;)V

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method public add(Lcom/reandroid/arsc/model/ResourceEntry;)V
    .locals 0

    .line 284
    invoke-virtual {p1}, Lcom/reandroid/arsc/model/ResourceEntry;->get()Lcom/reandroid/arsc/value/Entry;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/identifiers/PackageIdentifier;->add(Lcom/reandroid/arsc/value/Entry;)V

    return-void
.end method

.method public add(Lcom/reandroid/arsc/value/Entry;)V
    .locals 2

    if-eqz p1, :cond_0

    .line 287
    invoke-virtual {p1}, Lcom/reandroid/arsc/value/Entry;->isNull()Z

    move-result v0

    if-nez v0, :cond_0

    .line 290
    invoke-virtual {p1}, Lcom/reandroid/arsc/value/Entry;->getTypeBlock()Lcom/reandroid/arsc/chunk/TypeBlock;

    move-result-object v0

    .line 291
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/TypeBlock;->getId()I

    move-result v1

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/TypeBlock;->getTypeName()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v1, v0}, Lcom/reandroid/identifiers/PackageIdentifier;->getOrCreate(ILjava/lang/String;)Lcom/reandroid/identifiers/TypeIdentifier;

    move-result-object p0

    .line 292
    new-instance v0, Lcom/reandroid/identifiers/ResourceIdentifier;

    invoke-virtual {p1}, Lcom/reandroid/arsc/value/Entry;->getId()I

    move-result v1

    invoke-virtual {p1}, Lcom/reandroid/arsc/value/Entry;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Lcom/reandroid/identifiers/ResourceIdentifier;-><init>(ILjava/lang/String;)V

    .line 293
    invoke-virtual {p0, v0}, Lcom/reandroid/identifiers/TypeIdentifier;->add(Lcom/reandroid/identifiers/Identifier;)Lcom/reandroid/identifiers/Identifier;

    :cond_0
    return-void
.end method

.method public clear()V
    .locals 2

    .line 308
    invoke-virtual {p0}, Lcom/reandroid/identifiers/PackageIdentifier;->getItems()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/identifiers/TypeIdentifier;

    .line 309
    invoke-virtual {v1}, Lcom/reandroid/identifiers/TypeIdentifier;->clear()V

    goto :goto_0

    .line 311
    :cond_0
    invoke-super {p0}, Lcom/reandroid/identifiers/IdentifierMap;->clear()V

    return-void
.end method

.method public ensureUniqueResourceNames()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/reandroid/identifiers/ResourceIdentifier;",
            ">;"
        }
    .end annotation

    .line 69
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 70
    invoke-virtual {p0}, Lcom/reandroid/identifiers/PackageIdentifier;->list()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/identifiers/TypeIdentifier;

    .line 71
    invoke-virtual {v1}, Lcom/reandroid/identifiers/TypeIdentifier;->ensureUniqueResourceNames()Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public bridge synthetic getItems()Ljava/util/Collection;
    .locals 0

    .line 42
    invoke-super {p0}, Lcom/reandroid/identifiers/IdentifierMap;->getItems()Ljava/util/Collection;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getMaxId()I
    .locals 0

    .line 42
    invoke-super {p0}, Lcom/reandroid/identifiers/IdentifierMap;->getMaxId()I

    move-result p0

    return p0
.end method

.method public getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;
    .locals 0

    .line 277
    iget-object p0, p0, Lcom/reandroid/identifiers/PackageIdentifier;->mPackageBlock:Lcom/reandroid/arsc/chunk/PackageBlock;

    return-object p0
.end method

.method public getResourceIdentifier(I)Lcom/reandroid/identifiers/ResourceIdentifier;
    .locals 1

    shr-int/lit8 v0, p1, 0x10

    and-int/lit16 v0, v0, 0xff

    .line 97
    invoke-virtual {p0, v0}, Lcom/reandroid/identifiers/PackageIdentifier;->get(I)Lcom/reandroid/identifiers/Identifier;

    move-result-object p0

    check-cast p0, Lcom/reandroid/identifiers/TypeIdentifier;

    if-eqz p0, :cond_0

    const v0, 0xffff

    and-int/2addr p1, v0

    .line 99
    invoke-virtual {p0, p1}, Lcom/reandroid/identifiers/TypeIdentifier;->get(I)Lcom/reandroid/identifiers/Identifier;

    move-result-object p0

    check-cast p0, Lcom/reandroid/identifiers/ResourceIdentifier;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getResourceIdentifier(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/identifiers/ResourceIdentifier;
    .locals 0

    .line 104
    invoke-virtual {p0, p1}, Lcom/reandroid/identifiers/PackageIdentifier;->get(Ljava/lang/String;)Lcom/reandroid/identifiers/Identifier;

    move-result-object p0

    check-cast p0, Lcom/reandroid/identifiers/TypeIdentifier;

    if-eqz p0, :cond_0

    .line 106
    invoke-virtual {p0, p2}, Lcom/reandroid/identifiers/TypeIdentifier;->get(Ljava/lang/String;)Lcom/reandroid/identifiers/Identifier;

    move-result-object p0

    check-cast p0, Lcom/reandroid/identifiers/ResourceIdentifier;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getResourcesCount()I
    .locals 2

    .line 112
    invoke-virtual {p0}, Lcom/reandroid/identifiers/PackageIdentifier;->getItems()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/identifiers/TypeIdentifier;

    .line 113
    invoke-virtual {v1}, Lcom/reandroid/identifiers/TypeIdentifier;->size()I

    move-result v1

    add-int/2addr v0, v1

    goto :goto_0

    :cond_0
    return v0
.end method

.method public hasDuplicateResources()Z
    .locals 1

    .line 61
    invoke-virtual {p0}, Lcom/reandroid/identifiers/PackageIdentifier;->getItems()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/identifiers/TypeIdentifier;

    .line 62
    invoke-virtual {v0}, Lcom/reandroid/identifiers/TypeIdentifier;->hasDuplicates()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public bridge synthetic hasDuplicates()Z
    .locals 0

    .line 42
    invoke-super {p0}, Lcom/reandroid/identifiers/IdentifierMap;->hasDuplicates()Z

    move-result p0

    return p0
.end method

.method public bridge synthetic list()Ljava/util/List;
    .locals 0

    .line 42
    invoke-super {p0}, Lcom/reandroid/identifiers/IdentifierMap;->list()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public listDuplicateResources()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/reandroid/identifiers/ResourceIdentifier;",
            ">;"
        }
    .end annotation

    .line 54
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 55
    invoke-virtual {p0}, Lcom/reandroid/identifiers/PackageIdentifier;->list()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/identifiers/TypeIdentifier;

    .line 56
    invoke-virtual {v1}, Lcom/reandroid/identifiers/TypeIdentifier;->listDuplicates()Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public bridge synthetic listDuplicates()Ljava/util/List;
    .locals 0

    .line 42
    invoke-super {p0}, Lcom/reandroid/identifiers/IdentifierMap;->listDuplicates()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic listNames()Ljava/util/List;
    .locals 0

    .line 42
    invoke-super {p0}, Lcom/reandroid/identifiers/IdentifierMap;->listNames()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public load(Lcom/reandroid/arsc/chunk/PackageBlock;)V
    .locals 1

    .line 155
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/PackageBlock;->getId()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/identifiers/PackageIdentifier;->setId(I)V

    .line 156
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/PackageBlock;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/identifiers/PackageIdentifier;->setName(Ljava/lang/String;)V

    .line 157
    invoke-direct {p0, p1}, Lcom/reandroid/identifiers/PackageIdentifier;->loadEntryGroups(Lcom/reandroid/arsc/chunk/PackageBlock;)V

    .line 158
    invoke-virtual {p0, p1}, Lcom/reandroid/identifiers/PackageIdentifier;->setPackageBlock(Lcom/reandroid/arsc/chunk/PackageBlock;)V

    return-void
.end method

.method public loadPublicXml(Ljava/io/File;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 169
    invoke-static {p1}, Lcom/reandroid/xml/XMLFactory;->newPullParser(Ljava/io/File;)Lorg/xmlpull/v1/XmlPullParser;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/identifiers/PackageIdentifier;->loadPublicXml(Lorg/xmlpull/v1/XmlPullParser;)V

    return-void
.end method

.method public loadPublicXml(Ljava/io/InputStream;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 172
    invoke-static {p1}, Lcom/reandroid/xml/XMLFactory;->newPullParser(Ljava/io/InputStream;)Lorg/xmlpull/v1/XmlPullParser;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/identifiers/PackageIdentifier;->loadPublicXml(Lorg/xmlpull/v1/XmlPullParser;)V

    return-void
.end method

.method public loadPublicXml(Ljava/io/Reader;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 175
    invoke-static {p1}, Lcom/reandroid/xml/XMLFactory;->newPullParser(Ljava/io/Reader;)Lorg/xmlpull/v1/XmlPullParser;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/identifiers/PackageIdentifier;->loadPublicXml(Lorg/xmlpull/v1/XmlPullParser;)V

    return-void
.end method

.method public loadPublicXml(Lorg/xmlpull/v1/XmlPullParser;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 180
    :cond_0
    :goto_0
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->nextToken()I

    move-result v1

    const/4 v2, 0x1

    if-eq v1, v2, :cond_3

    const/4 v2, 0x2

    if-ne v1, v2, :cond_0

    if-nez v0, :cond_2

    .line 185
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "resources"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 190
    invoke-direct {p0, p1}, Lcom/reandroid/identifiers/PackageIdentifier;->loadPackageInfo(Lorg/xmlpull/v1/XmlPullParser;)V

    goto :goto_0

    .line 187
    :cond_1
    new-instance v0, Lorg/xmlpull/v1/XmlPullParserException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p1}, Lcom/reandroid/xml/XMLUtil;->getSimplePositionDescription(Lorg/xmlpull/v1/XmlPullParser;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "\nInvalid public.xml, expecting first tag \'"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 188
    invoke-virtual {p0}, Lcom/reandroid/identifiers/PackageIdentifier;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "\'"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 193
    :cond_2
    invoke-direct {p0, p1}, Lcom/reandroid/identifiers/PackageIdentifier;->parseEntry(Lorg/xmlpull/v1/XmlPullParser;)V

    goto :goto_0

    .line 195
    :cond_3
    invoke-direct {p0, p1}, Lcom/reandroid/identifiers/PackageIdentifier;->closeParser(Lorg/xmlpull/v1/XmlPullParser;)V

    return-void
.end method

.method public bridge synthetic reloadNameMap()V
    .locals 0

    .line 42
    invoke-super {p0}, Lcom/reandroid/identifiers/IdentifierMap;->reloadNameMap()V

    return-void
.end method

.method public renameBadSpecs()I
    .locals 2

    .line 332
    invoke-virtual {p0}, Lcom/reandroid/identifiers/PackageIdentifier;->getItems()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/identifiers/TypeIdentifier;

    .line 333
    invoke-virtual {v1}, Lcom/reandroid/identifiers/TypeIdentifier;->renameBadSpecs()I

    move-result v1

    add-int/2addr v0, v1

    goto :goto_0

    :cond_0
    return v0
.end method

.method public renameDuplicateSpecs()I
    .locals 2

    .line 324
    invoke-virtual {p0}, Lcom/reandroid/identifiers/PackageIdentifier;->getItems()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/identifiers/TypeIdentifier;

    .line 325
    invoke-virtual {v1}, Lcom/reandroid/identifiers/TypeIdentifier;->renameDuplicateSpecs()I

    move-result v1

    add-int/2addr v0, v1

    goto :goto_0

    :cond_0
    return v0
.end method

.method public renameSpecs()I
    .locals 2

    .line 316
    invoke-virtual {p0}, Lcom/reandroid/identifiers/PackageIdentifier;->getItems()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/identifiers/TypeIdentifier;

    .line 317
    invoke-virtual {v1}, Lcom/reandroid/identifiers/TypeIdentifier;->renameSpecs()I

    move-result v1

    add-int/2addr v0, v1

    goto :goto_0

    :cond_0
    return v0
.end method

.method setCaseInsensitive(Z)V
    .locals 1

    .line 349
    invoke-super {p0, p1}, Lcom/reandroid/identifiers/IdentifierMap;->setCaseInsensitive(Z)V

    .line 350
    invoke-virtual {p0}, Lcom/reandroid/identifiers/PackageIdentifier;->getItems()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/identifiers/TypeIdentifier;

    .line 351
    invoke-virtual {v0, p1}, Lcom/reandroid/identifiers/TypeIdentifier;->setCaseInsensitive(Z)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public setPackageBlock(Lcom/reandroid/arsc/chunk/PackageBlock;)V
    .locals 0

    .line 280
    iput-object p1, p0, Lcom/reandroid/identifiers/PackageIdentifier;->mPackageBlock:Lcom/reandroid/arsc/chunk/PackageBlock;

    return-void
.end method

.method public setResourceNamesToEntry(Lcom/reandroid/arsc/model/ResourceEntry;)V
    .locals 1

    .line 90
    invoke-virtual {p1}, Lcom/reandroid/arsc/model/ResourceEntry;->getResourceId()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/identifiers/PackageIdentifier;->getResourceIdentifier(I)Lcom/reandroid/identifiers/ResourceIdentifier;

    move-result-object p0

    if-nez p0, :cond_0

    return-void

    .line 94
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/identifiers/ResourceIdentifier;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/reandroid/arsc/model/ResourceEntry;->setName(Ljava/lang/String;)V

    return-void
.end method

.method public setResourceNamesToPackage()V
    .locals 1

    .line 76
    invoke-virtual {p0}, Lcom/reandroid/identifiers/PackageIdentifier;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/identifiers/PackageIdentifier;->setResourceNamesToPackage(Lcom/reandroid/arsc/chunk/PackageBlock;)V

    return-void
.end method

.method public setResourceNamesToPackage(Lcom/reandroid/arsc/chunk/PackageBlock;)V
    .locals 2

    if-eqz p1, :cond_1

    .line 82
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/PackageBlock;->listSpecTypePairs()Ljava/lang/Iterable;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/container/SpecTypePair;

    .line 83
    invoke-virtual {v0}, Lcom/reandroid/arsc/container/SpecTypePair;->getResources()Ljava/util/Iterator;

    move-result-object v0

    .line 84
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 85
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/model/ResourceEntry;

    invoke-virtual {p0, v1}, Lcom/reandroid/identifiers/PackageIdentifier;->setResourceNamesToEntry(Lcom/reandroid/arsc/model/ResourceEntry;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public bridge synthetic size()I
    .locals 0

    .line 42
    invoke-super {p0}, Lcom/reandroid/identifiers/IdentifierMap;->size()I

    move-result p0

    return p0
.end method

.method public bridge synthetic toString()Ljava/lang/String;
    .locals 0

    .line 42
    invoke-super {p0}, Lcom/reandroid/identifiers/IdentifierMap;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public validateSpecNames()Ljava/lang/String;
    .locals 3

    .line 339
    invoke-virtual {p0}, Lcom/reandroid/identifiers/PackageIdentifier;->renameDuplicateSpecs()I

    move-result v0

    .line 340
    invoke-virtual {p0}, Lcom/reandroid/identifiers/PackageIdentifier;->renameBadSpecs()I

    move-result p0

    if-nez v0, :cond_0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 344
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Spec names validated, duplicates = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", bad = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public write(Lorg/xmlpull/v1/XmlSerializer;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 129
    const-string v0, "utf-8"

    const/4 v1, 0x0

    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->startDocument(Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 130
    const-string v0, "\n"

    invoke-interface {p1, v0}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 131
    const-string v2, "resources"

    invoke-interface {p1, v1, v2}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 132
    invoke-direct {p0, p1}, Lcom/reandroid/identifiers/PackageIdentifier;->writePackageInfo(Lorg/xmlpull/v1/XmlSerializer;)V

    .line 133
    invoke-direct {p0, p1}, Lcom/reandroid/identifiers/PackageIdentifier;->writeTypes(Lorg/xmlpull/v1/XmlSerializer;)V

    .line 134
    invoke-interface {p1, v0}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 135
    invoke-interface {p1, v1, v2}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 136
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlSerializer;->endDocument()V

    .line 137
    invoke-direct {p0, p1}, Lcom/reandroid/identifiers/PackageIdentifier;->closeSerializer(Lorg/xmlpull/v1/XmlSerializer;)V

    return-void
.end method

.method public writePublicXml(Ljava/io/File;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 119
    invoke-static {p1}, Lcom/reandroid/xml/XMLFactory;->newSerializer(Ljava/io/File;)Lorg/xmlpull/v1/XmlSerializer;

    move-result-object p1

    .line 120
    invoke-virtual {p0, p1}, Lcom/reandroid/identifiers/PackageIdentifier;->write(Lorg/xmlpull/v1/XmlSerializer;)V

    .line 121
    invoke-static {p1}, Lcom/reandroid/utils/io/IOUtil;->close(Ljava/lang/Object;)V

    return-void
.end method

.method public writePublicXml(Ljava/io/OutputStream;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 124
    invoke-static {p1}, Lcom/reandroid/xml/XMLFactory;->newSerializer(Ljava/io/OutputStream;)Lorg/xmlpull/v1/XmlSerializer;

    move-result-object v0

    .line 125
    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v1}, Ljava/nio/charset/Charset;->name()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, p1, v1}, Lorg/xmlpull/v1/XmlSerializer;->setOutput(Ljava/io/OutputStream;Ljava/lang/String;)V

    .line 126
    invoke-virtual {p0, v0}, Lcom/reandroid/identifiers/PackageIdentifier;->write(Lorg/xmlpull/v1/XmlSerializer;)V

    return-void
.end method
