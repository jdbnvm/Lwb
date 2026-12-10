.class public Lcom/reandroid/identifiers/TableIdentifier;
.super Ljava/lang/Object;
.source "TableIdentifier.java"


# instance fields
.field private mCaseInsensitive:Z

.field private final mNameMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/reandroid/identifiers/PackageIdentifier;",
            ">;"
        }
    .end annotation
.end field

.field private final mPackages:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/reandroid/identifiers/PackageIdentifier;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/reandroid/identifiers/TableIdentifier;->mPackages:Ljava/util/List;

    .line 33
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/reandroid/identifiers/TableIdentifier;->mNameMap:Ljava/util/Map;

    .line 34
    sget-boolean v0, Lcom/reandroid/identifiers/Identifier;->CASE_INSENSITIVE_FS:Z

    iput-boolean v0, p0, Lcom/reandroid/identifiers/TableIdentifier;->mCaseInsensitive:Z

    return-void
.end method

.method private toPublicXmlFile(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;
    .locals 0

    .line 80
    new-instance p0, Ljava/io/File;

    invoke-direct {p0, p1, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 81
    new-instance p1, Ljava/io/File;

    sget-object p2, Lcom/reandroid/arsc/chunk/PackageBlock;->RES_DIRECTORY_NAME:Ljava/lang/String;

    invoke-direct {p1, p0, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 82
    new-instance p0, Ljava/io/File;

    sget-object p2, Lcom/reandroid/arsc/chunk/PackageBlock;->VALUES_DIRECTORY_NAME:Ljava/lang/String;

    invoke-direct {p0, p1, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 83
    new-instance p1, Ljava/io/File;

    sget-object p2, Lcom/reandroid/arsc/chunk/PackageBlock;->PUBLIC_XML:Ljava/lang/String;

    invoke-direct {p1, p0, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object p1
.end method

.method private updateCaseInsensitive(Z)V
    .locals 1

    .line 249
    invoke-virtual {p0}, Lcom/reandroid/identifiers/TableIdentifier;->getPackages()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/identifiers/PackageIdentifier;

    .line 250
    invoke-virtual {v0, p1}, Lcom/reandroid/identifiers/PackageIdentifier;->setCaseInsensitive(Z)V

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method public add(Lcom/reandroid/identifiers/PackageIdentifier;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 151
    iget-object v0, p0, Lcom/reandroid/identifiers/TableIdentifier;->mPackages:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 152
    invoke-virtual {p0}, Lcom/reandroid/identifiers/TableIdentifier;->isCaseInsensitive()Z

    move-result p0

    invoke-virtual {p1, p0}, Lcom/reandroid/identifiers/PackageIdentifier;->setCaseInsensitive(Z)V

    :cond_0
    return-void
.end method

.method public clear()V
    .locals 2

    .line 201
    invoke-virtual {p0}, Lcom/reandroid/identifiers/TableIdentifier;->getPackages()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/identifiers/PackageIdentifier;

    .line 202
    invoke-virtual {v1}, Lcom/reandroid/identifiers/PackageIdentifier;->clear()V

    goto :goto_0

    .line 204
    :cond_0
    iget-object v0, p0, Lcom/reandroid/identifiers/TableIdentifier;->mPackages:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 205
    iget-object p0, p0, Lcom/reandroid/identifiers/TableIdentifier;->mNameMap:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->clear()V

    return-void
.end method

.method public countPackages()I
    .locals 0

    .line 147
    invoke-virtual {p0}, Lcom/reandroid/identifiers/TableIdentifier;->getPackages()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    return p0
.end method

.method public get(I)Lcom/reandroid/identifiers/PackageIdentifier;
    .locals 2

    .line 175
    invoke-virtual {p0}, Lcom/reandroid/identifiers/TableIdentifier;->getPackages()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/identifiers/PackageIdentifier;

    .line 176
    invoke-virtual {v0}, Lcom/reandroid/identifiers/PackageIdentifier;->getId()I

    move-result v1

    if-ne p1, v1, :cond_0

    return-object v0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public get(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/identifiers/ResourceIdentifier;
    .locals 1

    .line 138
    invoke-virtual {p0}, Lcom/reandroid/identifiers/TableIdentifier;->getPackages()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/identifiers/PackageIdentifier;

    .line 139
    invoke-virtual {v0, p1, p2}, Lcom/reandroid/identifiers/PackageIdentifier;->getResourceIdentifier(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/identifiers/ResourceIdentifier;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public get(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/identifiers/ResourceIdentifier;
    .locals 2

    .line 120
    iget-object v0, p0, Lcom/reandroid/identifiers/TableIdentifier;->mNameMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/identifiers/PackageIdentifier;

    if-eqz v0, :cond_0

    .line 122
    invoke-virtual {v0, p2, p3}, Lcom/reandroid/identifiers/PackageIdentifier;->getResourceIdentifier(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/identifiers/ResourceIdentifier;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    .line 127
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/identifiers/TableIdentifier;->getPackages()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/identifiers/PackageIdentifier;

    .line 128
    invoke-virtual {v0}, Lcom/reandroid/identifiers/PackageIdentifier;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 129
    invoke-virtual {v0, p2, p3}, Lcom/reandroid/identifiers/PackageIdentifier;->getResourceIdentifier(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/identifiers/ResourceIdentifier;

    move-result-object v0

    if-eqz v0, :cond_1

    return-object v0

    :cond_2
    const/4 p0, 0x0

    return-object p0
.end method

.method public getAll(I)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Lcom/reandroid/identifiers/PackageIdentifier;",
            ">;"
        }
    .end annotation

    .line 192
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 193
    invoke-virtual {p0}, Lcom/reandroid/identifiers/TableIdentifier;->getPackages()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/identifiers/PackageIdentifier;

    .line 194
    invoke-virtual {v1}, Lcom/reandroid/identifiers/PackageIdentifier;->getId()I

    move-result v2

    if-ne p1, v2, :cond_0

    .line 195
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public getAll(Ljava/lang/String;)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/reandroid/identifiers/PackageIdentifier;",
            ">;"
        }
    .end annotation

    .line 183
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 184
    invoke-virtual {p0}, Lcom/reandroid/identifiers/TableIdentifier;->getPackages()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/identifiers/PackageIdentifier;

    .line 185
    invoke-virtual {v1}, Lcom/reandroid/identifiers/PackageIdentifier;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 186
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public getByPackage(Lcom/reandroid/arsc/chunk/PackageBlock;)Lcom/reandroid/identifiers/PackageIdentifier;
    .locals 2

    .line 167
    invoke-virtual {p0}, Lcom/reandroid/identifiers/TableIdentifier;->getPackages()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/identifiers/PackageIdentifier;

    .line 168
    invoke-virtual {v0}, Lcom/reandroid/identifiers/PackageIdentifier;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object v1

    if-ne p1, v1, :cond_0

    return-object v0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public getByTag(Ljava/lang/Object;)Lcom/reandroid/identifiers/PackageIdentifier;
    .locals 2

    .line 159
    invoke-virtual {p0}, Lcom/reandroid/identifiers/TableIdentifier;->getPackages()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/identifiers/PackageIdentifier;

    .line 160
    invoke-virtual {v0}, Lcom/reandroid/identifiers/PackageIdentifier;->getTag()Ljava/lang/Object;

    move-result-object v1

    invoke-static {p1, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-object v0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public getPackages()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/reandroid/identifiers/PackageIdentifier;",
            ">;"
        }
    .end annotation

    .line 156
    iget-object p0, p0, Lcom/reandroid/identifiers/TableIdentifier;->mPackages:Ljava/util/List;

    return-object p0
.end method

.method public isCaseInsensitive()Z
    .locals 0

    .line 242
    iget-boolean p0, p0, Lcom/reandroid/identifiers/TableIdentifier;->mCaseInsensitive:Z

    return p0
.end method

.method public load(Lcom/reandroid/arsc/chunk/PackageBlock;)Lcom/reandroid/identifiers/PackageIdentifier;
    .locals 1

    .line 46
    new-instance v0, Lcom/reandroid/identifiers/PackageIdentifier;

    invoke-direct {v0}, Lcom/reandroid/identifiers/PackageIdentifier;-><init>()V

    .line 47
    invoke-virtual {v0, p1}, Lcom/reandroid/identifiers/PackageIdentifier;->load(Lcom/reandroid/arsc/chunk/PackageBlock;)V

    .line 48
    invoke-virtual {p0, v0}, Lcom/reandroid/identifiers/TableIdentifier;->add(Lcom/reandroid/identifiers/PackageIdentifier;)V

    .line 49
    iget-object p0, p0, Lcom/reandroid/identifiers/TableIdentifier;->mNameMap:Ljava/util/Map;

    invoke-virtual {v0}, Lcom/reandroid/identifiers/PackageIdentifier;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method public load(Lcom/reandroid/arsc/chunk/TableBlock;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 41
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/TableBlock;->listPackages()Ljava/lang/Iterable;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/chunk/PackageBlock;

    .line 42
    invoke-virtual {p0, v0}, Lcom/reandroid/identifiers/TableIdentifier;->load(Lcom/reandroid/arsc/chunk/PackageBlock;)Lcom/reandroid/identifiers/PackageIdentifier;

    goto :goto_0

    :cond_0
    return-void
.end method

.method public loadPublicXml(Ljava/io/File;)Lcom/reandroid/identifiers/PackageIdentifier;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 96
    new-instance v0, Lcom/reandroid/identifiers/PackageIdentifier;

    invoke-direct {v0}, Lcom/reandroid/identifiers/PackageIdentifier;-><init>()V

    .line 97
    invoke-virtual {v0, p1}, Lcom/reandroid/identifiers/PackageIdentifier;->loadPublicXml(Ljava/io/File;)V

    .line 98
    invoke-virtual {p0, v0}, Lcom/reandroid/identifiers/TableIdentifier;->add(Lcom/reandroid/identifiers/PackageIdentifier;)V

    .line 99
    invoke-virtual {v0, p1}, Lcom/reandroid/identifiers/PackageIdentifier;->setTag(Ljava/lang/Object;)V

    return-object v0
.end method

.method public loadPublicXml(Ljava/io/InputStream;)Lcom/reandroid/identifiers/PackageIdentifier;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 103
    new-instance v0, Lcom/reandroid/identifiers/PackageIdentifier;

    invoke-direct {v0}, Lcom/reandroid/identifiers/PackageIdentifier;-><init>()V

    .line 104
    invoke-virtual {v0, p1}, Lcom/reandroid/identifiers/PackageIdentifier;->loadPublicXml(Ljava/io/InputStream;)V

    .line 105
    invoke-virtual {p0, v0}, Lcom/reandroid/identifiers/TableIdentifier;->add(Lcom/reandroid/identifiers/PackageIdentifier;)V

    return-object v0
.end method

.method public loadPublicXml(Ljava/io/Reader;)Lcom/reandroid/identifiers/PackageIdentifier;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 108
    new-instance v0, Lcom/reandroid/identifiers/PackageIdentifier;

    invoke-direct {v0}, Lcom/reandroid/identifiers/PackageIdentifier;-><init>()V

    .line 109
    invoke-virtual {v0, p1}, Lcom/reandroid/identifiers/PackageIdentifier;->loadPublicXml(Ljava/io/Reader;)V

    .line 110
    invoke-virtual {p0, v0}, Lcom/reandroid/identifiers/TableIdentifier;->add(Lcom/reandroid/identifiers/PackageIdentifier;)V

    return-object v0
.end method

.method public loadPublicXml(Lorg/xmlpull/v1/XmlPullParser;)Lcom/reandroid/identifiers/PackageIdentifier;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 114
    new-instance v0, Lcom/reandroid/identifiers/PackageIdentifier;

    invoke-direct {v0}, Lcom/reandroid/identifiers/PackageIdentifier;-><init>()V

    .line 115
    invoke-virtual {v0, p1}, Lcom/reandroid/identifiers/PackageIdentifier;->loadPublicXml(Lorg/xmlpull/v1/XmlPullParser;)V

    .line 116
    invoke-virtual {p0, v0}, Lcom/reandroid/identifiers/TableIdentifier;->add(Lcom/reandroid/identifiers/PackageIdentifier;)V

    return-object v0
.end method

.method public loadPublicXml(Ljava/util/Collection;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Ljava/io/File;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 87
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/io/File;

    .line 89
    :try_start_0
    invoke-virtual {p0, v0}, Lcom/reandroid/identifiers/TableIdentifier;->loadPublicXml(Ljava/io/File;)Lcom/reandroid/identifiers/PackageIdentifier;
    :try_end_0
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 91
    new-instance p1, Ljava/io/IOException;

    invoke-direct {p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    throw p1

    :cond_0
    return-void
.end method

.method public renameBadSpecs()I
    .locals 2

    .line 226
    invoke-virtual {p0}, Lcom/reandroid/identifiers/TableIdentifier;->getPackages()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/identifiers/PackageIdentifier;

    .line 227
    invoke-virtual {v1}, Lcom/reandroid/identifiers/PackageIdentifier;->renameBadSpecs()I

    move-result v1

    add-int/2addr v0, v1

    goto :goto_0

    :cond_0
    return v0
.end method

.method public renameDuplicateSpecs()I
    .locals 2

    .line 216
    invoke-virtual {p0}, Lcom/reandroid/identifiers/TableIdentifier;->isCaseInsensitive()Z

    move-result v0

    invoke-direct {p0, v0}, Lcom/reandroid/identifiers/TableIdentifier;->updateCaseInsensitive(Z)V

    .line 218
    invoke-virtual {p0}, Lcom/reandroid/identifiers/TableIdentifier;->getPackages()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/identifiers/PackageIdentifier;

    .line 219
    invoke-virtual {v1}, Lcom/reandroid/identifiers/PackageIdentifier;->renameDuplicateSpecs()I

    move-result v1

    add-int/2addr v0, v1

    goto :goto_0

    :cond_0
    return v0
.end method

.method public renameSpecs()I
    .locals 2

    .line 209
    invoke-virtual {p0}, Lcom/reandroid/identifiers/TableIdentifier;->getPackages()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/identifiers/PackageIdentifier;

    .line 210
    invoke-virtual {v1}, Lcom/reandroid/identifiers/PackageIdentifier;->renameSpecs()I

    move-result v1

    add-int/2addr v0, v1

    goto :goto_0

    :cond_0
    return v0
.end method

.method public setCaseInsensitive(Z)V
    .locals 0

    .line 245
    iput-boolean p1, p0, Lcom/reandroid/identifiers/TableIdentifier;->mCaseInsensitive:Z

    .line 246
    invoke-direct {p0, p1}, Lcom/reandroid/identifiers/TableIdentifier;->updateCaseInsensitive(Z)V

    return-void
.end method

.method public setTableBlock(Lcom/reandroid/arsc/chunk/TableBlock;)V
    .locals 5

    .line 53
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/TableBlock;->listPackages()Ljava/lang/Iterable;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/chunk/PackageBlock;

    .line 54
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getId()I

    move-result v1

    .line 55
    invoke-virtual {p0}, Lcom/reandroid/identifiers/TableIdentifier;->getPackages()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/reandroid/identifiers/PackageIdentifier;

    .line 56
    invoke-virtual {v3}, Lcom/reandroid/identifiers/PackageIdentifier;->getId()I

    move-result v4

    if-ne v4, v1, :cond_1

    .line 57
    invoke-virtual {v3, v0}, Lcom/reandroid/identifiers/PackageIdentifier;->setPackageBlock(Lcom/reandroid/arsc/chunk/PackageBlock;)V

    goto :goto_0

    :cond_2
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 256
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ": packages = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 258
    invoke-virtual {p0}, Lcom/reandroid/identifiers/TableIdentifier;->countPackages()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public validateSpecNames()Ljava/lang/String;
    .locals 3

    .line 233
    invoke-virtual {p0}, Lcom/reandroid/identifiers/TableIdentifier;->renameDuplicateSpecs()I

    move-result v0

    .line 234
    invoke-virtual {p0}, Lcom/reandroid/identifiers/TableIdentifier;->renameBadSpecs()I

    move-result p0

    if-nez v0, :cond_0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 238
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

.method public writeAllPublicXml(Ljava/io/File;)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 63
    invoke-virtual {p0}, Lcom/reandroid/identifiers/TableIdentifier;->getPackages()Ljava/util/List;

    move-result-object v0

    .line 65
    invoke-virtual {p0}, Lcom/reandroid/identifiers/TableIdentifier;->getPackages()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/reandroid/identifiers/PackageIdentifier;

    add-int/lit8 v2, v2, 0x1

    .line 68
    invoke-virtual {v3}, Lcom/reandroid/identifiers/PackageIdentifier;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object v4

    if-eqz v4, :cond_0

    .line 70
    invoke-virtual {v4}, Lcom/reandroid/arsc/chunk/PackageBlock;->buildDecodeDirectoryName()Ljava/lang/String;

    move-result-object v4

    goto :goto_1

    .line 72
    :cond_0
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v5, Lcom/reandroid/arsc/chunk/PackageBlock;->DIRECTORY_NAME_PREFIX:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    int-to-long v5, v2

    .line 73
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v7

    int-to-long v7, v7

    invoke-static {v5, v6, v7, v8}, Lcom/reandroid/utils/StringsUtil;->formatNumber(JJ)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 75
    :goto_1
    invoke-direct {p0, p1, v4}, Lcom/reandroid/identifiers/TableIdentifier;->toPublicXmlFile(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v4

    .line 76
    invoke-virtual {v3, v4}, Lcom/reandroid/identifiers/PackageIdentifier;->writePublicXml(Ljava/io/File;)V

    goto :goto_0

    :cond_1
    return-void
.end method
