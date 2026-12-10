.class public Lcom/reandroid/apk/SplitJsonResourceDecoder;
.super Ljava/lang/Object;
.source "SplitJsonResourceDecoder.java"


# instance fields
.field private final tableBlock:Lcom/reandroid/arsc/chunk/TableBlock;


# direct methods
.method public constructor <init>(Lcom/reandroid/arsc/chunk/TableBlock;)V
    .locals 0

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    iput-object p1, p0, Lcom/reandroid/apk/SplitJsonResourceDecoder;->tableBlock:Lcom/reandroid/arsc/chunk/TableBlock;

    return-void
.end method

.method private decodeSplitPackageJson(Ljava/io/File;Lcom/reandroid/arsc/chunk/PackageBlock;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 40
    new-instance v0, Ljava/io/File;

    invoke-virtual {p2}, Lcom/reandroid/arsc/chunk/PackageBlock;->buildDecodeDirectoryName()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 42
    invoke-direct {p0, v0, p2}, Lcom/reandroid/apk/SplitJsonResourceDecoder;->writeSplitPackageInfoJson(Ljava/io/File;Lcom/reandroid/arsc/chunk/PackageBlock;)V

    .line 44
    invoke-virtual {p2}, Lcom/reandroid/arsc/chunk/PackageBlock;->listSpecTypePairs()Ljava/lang/Iterable;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/reandroid/arsc/container/SpecTypePair;

    .line 45
    invoke-virtual {p2}, Lcom/reandroid/arsc/container/SpecTypePair;->getTypeBlockArray()Lcom/reandroid/arsc/array/TypeBlockArray;

    move-result-object p2

    invoke-virtual {p2}, Lcom/reandroid/arsc/array/TypeBlockArray;->listItems()Ljava/lang/Iterable;

    move-result-object p2

    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/chunk/TypeBlock;

    .line 46
    invoke-direct {p0, v0, v1}, Lcom/reandroid/apk/SplitJsonResourceDecoder;->writeSplitTypeJsonFiles(Ljava/io/File;Lcom/reandroid/arsc/chunk/TypeBlock;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method private writeSplitPackageInfoJson(Ljava/io/File;Lcom/reandroid/arsc/chunk/PackageBlock;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 51
    new-instance p0, Lcom/reandroid/json/JSONObject;

    invoke-direct {p0}, Lcom/reandroid/json/JSONObject;-><init>()V

    .line 53
    const-string v0, "arsc_lib_version"

    invoke-static {}, Lcom/reandroid/arsc/ARSCLib;->getVersion()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    .line 55
    sget-object v0, Lcom/reandroid/arsc/chunk/PackageBlock;->NAME_package_id:Ljava/lang/String;

    invoke-virtual {p2}, Lcom/reandroid/arsc/chunk/PackageBlock;->getId()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;I)Lcom/reandroid/json/JSONObject;

    .line 56
    sget-object v0, Lcom/reandroid/arsc/chunk/PackageBlock;->NAME_package_name:Ljava/lang/String;

    invoke-virtual {p2}, Lcom/reandroid/arsc/chunk/PackageBlock;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    .line 58
    invoke-virtual {p2}, Lcom/reandroid/arsc/chunk/PackageBlock;->getStagedAliasList()Lcom/reandroid/arsc/list/StagedAliasList;

    move-result-object p2

    invoke-virtual {p2}, Lcom/reandroid/arsc/list/StagedAliasList;->getChildes()Ljava/util/List;

    move-result-object p2

    invoke-static {p2}, Lcom/reandroid/arsc/chunk/StagedAlias;->mergeAll(Ljava/util/Collection;)Lcom/reandroid/arsc/chunk/StagedAlias;

    move-result-object p2

    if-eqz p2, :cond_0

    .line 60
    sget-object v0, Lcom/reandroid/arsc/chunk/PackageBlock;->NAME_staged_aliases:Ljava/lang/String;

    .line 61
    invoke-virtual {p2}, Lcom/reandroid/arsc/chunk/StagedAlias;->getStagedAliasEntryArray()Lcom/reandroid/arsc/array/StagedAliasEntryArray;

    move-result-object p2

    invoke-virtual {p2}, Lcom/reandroid/arsc/array/StagedAliasEntryArray;->toJson()Lcom/reandroid/json/JSONArray;

    move-result-object p2

    .line 60
    invoke-virtual {p0, v0, p2}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    .line 64
    :cond_0
    new-instance p2, Ljava/io/File;

    sget-object v0, Lcom/reandroid/arsc/chunk/PackageBlock;->JSON_FILE_NAME:Ljava/lang/String;

    invoke-direct {p2, p1, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 65
    invoke-virtual {p0, p2}, Lcom/reandroid/json/JSONObject;->write(Ljava/io/File;)V

    return-void
.end method

.method private writeSplitTypeJsonFiles(Ljava/io/File;Lcom/reandroid/arsc/chunk/TypeBlock;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 68
    new-instance p0, Ljava/io/File;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 69
    invoke-virtual {p2}, Lcom/reandroid/arsc/chunk/TypeBlock;->buildUniqueDirectoryName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ".json"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 70
    invoke-virtual {p2}, Lcom/reandroid/arsc/chunk/TypeBlock;->toJson()Lcom/reandroid/json/JSONObject;

    move-result-object p1

    .line 71
    invoke-virtual {p1, p0}, Lcom/reandroid/json/JSONObject;->write(Ljava/io/File;)V

    return-void
.end method


# virtual methods
.method public decodeSplitJsonFiles(Ljava/io/File;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 35
    iget-object v0, p0, Lcom/reandroid/apk/SplitJsonResourceDecoder;->tableBlock:Lcom/reandroid/arsc/chunk/TableBlock;

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/TableBlock;->listPackages()Ljava/lang/Iterable;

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

    .line 36
    invoke-direct {p0, p1, v1}, Lcom/reandroid/apk/SplitJsonResourceDecoder;->decodeSplitPackageJson(Ljava/io/File;Lcom/reandroid/arsc/chunk/PackageBlock;)V

    goto :goto_0

    :cond_0
    return-void
.end method
