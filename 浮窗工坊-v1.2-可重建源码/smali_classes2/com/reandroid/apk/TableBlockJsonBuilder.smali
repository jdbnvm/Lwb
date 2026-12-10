.class public Lcom/reandroid/apk/TableBlockJsonBuilder;
.super Ljava/lang/Object;
.source "TableBlockJsonBuilder.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private loadType(Lcom/reandroid/arsc/chunk/PackageBlock;Ljava/io/File;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 73
    new-instance p0, Lcom/reandroid/json/JSONObject;

    invoke-direct {p0, p2}, Lcom/reandroid/json/JSONObject;-><init>(Ljava/io/File;)V

    .line 74
    new-instance p2, Lcom/reandroid/arsc/value/ResConfig;

    invoke-direct {p2}, Lcom/reandroid/arsc/value/ResConfig;-><init>()V

    .line 75
    const-string v0, "config"

    invoke-virtual {p0, v0}, Lcom/reandroid/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lcom/reandroid/json/JSONObject;

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/reandroid/arsc/value/ResConfig;->fromJson(Lcom/reandroid/json/JSONObject;)V

    .line 76
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/PackageBlock;->getSpecTypePairArray()Lcom/reandroid/arsc/array/SpecTypePairArray;

    move-result-object p1

    const-string v0, "id"

    .line 78
    invoke-virtual {p0, v0}, Lcom/reandroid/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    and-int/lit16 v0, v0, 0xff

    int-to-byte v0, v0

    .line 77
    invoke-virtual {p1, v0, p2}, Lcom/reandroid/arsc/array/SpecTypePairArray;->getOrCreate(BLcom/reandroid/arsc/value/ResConfig;)Lcom/reandroid/arsc/chunk/TypeBlock;

    move-result-object p1

    .line 80
    invoke-virtual {p1, p0}, Lcom/reandroid/arsc/chunk/TypeBlock;->fromJson(Lcom/reandroid/json/JSONObject;)V

    return-void
.end method

.method private scanPackageDirectory(Lcom/reandroid/arsc/chunk/TableBlock;Ljava/io/File;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 50
    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/reandroid/arsc/chunk/PackageBlock;->JSON_FILE_NAME:Ljava/lang/String;

    invoke-direct {v0, p2, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 51
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 55
    new-instance v1, Lcom/reandroid/json/JSONObject;

    invoke-direct {v1, v0}, Lcom/reandroid/json/JSONObject;-><init>(Ljava/io/File;)V

    .line 56
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/TableBlock;->getPackageArray()Lcom/reandroid/arsc/array/PackageArray;

    move-result-object p1

    sget-object v2, Lcom/reandroid/arsc/chunk/PackageBlock;->NAME_package_id:Ljava/lang/String;

    .line 57
    invoke-virtual {v1, v2}, Lcom/reandroid/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p1, v2}, Lcom/reandroid/arsc/array/PackageArray;->getOrCreate(I)Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object p1

    .line 58
    sget-object v2, Lcom/reandroid/arsc/chunk/PackageBlock;->NAME_package_name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/reandroid/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Lcom/reandroid/arsc/chunk/PackageBlock;->setName(Ljava/lang/String;)V

    .line 59
    sget-object v2, Lcom/reandroid/arsc/chunk/PackageBlock;->NAME_staged_aliases:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/reandroid/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 60
    sget-object v2, Lcom/reandroid/arsc/chunk/PackageBlock;->NAME_staged_aliases:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/reandroid/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lcom/reandroid/json/JSONArray;

    move-result-object v1

    .line 61
    new-instance v2, Lcom/reandroid/arsc/chunk/StagedAlias;

    invoke-direct {v2}, Lcom/reandroid/arsc/chunk/StagedAlias;-><init>()V

    .line 62
    invoke-virtual {v2}, Lcom/reandroid/arsc/chunk/StagedAlias;->getStagedAliasEntryArray()Lcom/reandroid/arsc/array/StagedAliasEntryArray;

    move-result-object v3

    invoke-virtual {v3, v1}, Lcom/reandroid/arsc/array/StagedAliasEntryArray;->fromJson(Lcom/reandroid/json/JSONArray;)V

    .line 63
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/PackageBlock;->getStagedAliasList()Lcom/reandroid/arsc/list/StagedAliasList;

    move-result-object v1

    invoke-virtual {v1, v2}, Lcom/reandroid/arsc/list/StagedAliasList;->add(Lcom/reandroid/arsc/base/Block;)Z

    .line 65
    :cond_0
    const-string v1, ".json"

    invoke-static {p2, v1}, Lcom/reandroid/apk/ApkUtil;->listFiles(Ljava/io/File;Ljava/lang/String;)Ljava/util/List;

    move-result-object p2

    .line 66
    invoke-interface {p2, v0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 67
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/io/File;

    .line 68
    invoke-direct {p0, p1, v0}, Lcom/reandroid/apk/TableBlockJsonBuilder;->loadType(Lcom/reandroid/arsc/chunk/PackageBlock;Ljava/io/File;)V

    goto :goto_0

    .line 70
    :cond_1
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/PackageBlock;->sortTypes()V

    return-void

    .line 52
    :cond_2
    new-instance p0, Ljava/io/IOException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Invalid package directory! Package file missing: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public scanDirectory(Ljava/io/File;)Lcom/reandroid/arsc/chunk/TableBlock;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 34
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 37
    invoke-static {p1}, Lcom/reandroid/apk/ApkUtil;->listPackageDirectories(Ljava/io/File;)Ljava/util/List;

    move-result-object v0

    .line 38
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-eqz v1, :cond_1

    .line 41
    new-instance p1, Lcom/reandroid/arsc/chunk/TableBlock;

    invoke-direct {p1}, Lcom/reandroid/arsc/chunk/TableBlock;-><init>()V

    .line 42
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/io/File;

    .line 43
    invoke-direct {p0, p1, v1}, Lcom/reandroid/apk/TableBlockJsonBuilder;->scanPackageDirectory(Lcom/reandroid/arsc/chunk/TableBlock;Ljava/io/File;)V

    goto :goto_0

    .line 45
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/TableBlock;->sortPackages()V

    .line 46
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/TableBlock;->refresh()V

    return-object p1

    .line 39
    :cond_1
    new-instance p0, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "No package sub directory found in : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 35
    :cond_2
    new-instance p0, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "No such directory: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
