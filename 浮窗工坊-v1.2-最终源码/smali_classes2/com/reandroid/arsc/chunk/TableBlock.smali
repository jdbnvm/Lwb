.class public Lcom/reandroid/arsc/chunk/TableBlock;
.super Lcom/reandroid/arsc/chunk/Chunk;
.source "TableBlock.java"

# interfaces
.implements Lcom/reandroid/arsc/chunk/MainChunk;
.implements Ljava/lang/Iterable;
.implements Lcom/reandroid/json/JSONConvert;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/arsc/chunk/Chunk<",
        "Lcom/reandroid/arsc/header/TableHeader;",
        ">;",
        "Lcom/reandroid/arsc/chunk/MainChunk;",
        "Ljava/lang/Iterable<",
        "Lcom/reandroid/arsc/chunk/PackageBlock;",
        ">;",
        "Lcom/reandroid/json/JSONConvert<",
        "Lcom/reandroid/json/JSONObject;",
        ">;"
    }
.end annotation


# static fields
.field public static final ATTR_null_table:Ljava/lang/String;

.field public static final DIRECTORY_NAME:Ljava/lang/String;

.field public static final FILE_NAME:Ljava/lang/String;

.field public static final FILE_NAME_JSON:Ljava/lang/String;

.field public static final JSON_FILE_NAME:Ljava/lang/String;

.field private static final NAME_packages:Ljava/lang/String;

.field public static final NAME_styled_strings:Ljava/lang/String;

.field public static final RES_FILES_DIRECTORY_NAME:Ljava/lang/String;

.field public static final RES_JSON_DIRECTORY_NAME:Ljava/lang/String;


# instance fields
.field private mApkFile:Lcom/reandroid/arsc/ApkFile;

.field private mCurrentPackage:Lcom/reandroid/arsc/chunk/PackageBlock;

.field private mEmptyTablePackage:Lcom/reandroid/arsc/chunk/PackageBlock;

.field private final mFrameWorks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/reandroid/arsc/chunk/TableBlock;",
            ">;"
        }
    .end annotation
.end field

.field private final mPackageArray:Lcom/reandroid/arsc/array/PackageArray;

.field private final mTableStringPool:Lcom/reandroid/arsc/pool/TableStringPool;

.field private referenceResolver:Lcom/reandroid/common/ReferenceResolver;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 886
    const-string v0, "resources.arsc"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/chunk/TableBlock;->FILE_NAME:Ljava/lang/String;

    .line 887
    const-string v0, "resources.arsc.json"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/reandroid/arsc/chunk/TableBlock;->FILE_NAME_JSON:Ljava/lang/String;

    .line 889
    const-string v1, "packages"

    invoke-static {v1}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/reandroid/arsc/chunk/TableBlock;->NAME_packages:Ljava/lang/String;

    .line 890
    const-string v1, "styled_strings"

    invoke-static {v1}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/reandroid/arsc/chunk/TableBlock;->NAME_styled_strings:Ljava/lang/String;

    .line 892
    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/chunk/TableBlock;->JSON_FILE_NAME:Ljava/lang/String;

    .line 893
    const-string v0, "resources"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/chunk/TableBlock;->DIRECTORY_NAME:Ljava/lang/String;

    .line 895
    const-string v0, "res-json"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/chunk/TableBlock;->RES_JSON_DIRECTORY_NAME:Ljava/lang/String;

    .line 896
    const-string v0, "res-files"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/chunk/TableBlock;->RES_FILES_DIRECTORY_NAME:Ljava/lang/String;

    .line 898
    const-string v0, "null-table"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/chunk/TableBlock;->ATTR_null_table:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 3

    .line 59
    new-instance v0, Lcom/reandroid/arsc/header/TableHeader;

    invoke-direct {v0}, Lcom/reandroid/arsc/header/TableHeader;-><init>()V

    const/4 v1, 0x2

    invoke-direct {p0, v0, v1}, Lcom/reandroid/arsc/chunk/Chunk;-><init>(Lcom/reandroid/arsc/header/HeaderBlock;I)V

    .line 60
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->getHeaderBlock()Lcom/reandroid/arsc/header/HeaderBlock;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/header/TableHeader;

    .line 61
    new-instance v1, Lcom/reandroid/arsc/pool/TableStringPool;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Lcom/reandroid/arsc/pool/TableStringPool;-><init>(Z)V

    iput-object v1, p0, Lcom/reandroid/arsc/chunk/TableBlock;->mTableStringPool:Lcom/reandroid/arsc/pool/TableStringPool;

    .line 62
    new-instance v2, Lcom/reandroid/arsc/array/PackageArray;

    invoke-virtual {v0}, Lcom/reandroid/arsc/header/TableHeader;->getPackageCount()Lcom/reandroid/arsc/item/IntegerItem;

    move-result-object v0

    invoke-direct {v2, v0}, Lcom/reandroid/arsc/array/PackageArray;-><init>(Lcom/reandroid/arsc/item/IntegerItem;)V

    iput-object v2, p0, Lcom/reandroid/arsc/chunk/TableBlock;->mPackageArray:Lcom/reandroid/arsc/array/PackageArray;

    .line 63
    new-instance v0, Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-direct {v0}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>()V

    iput-object v0, p0, Lcom/reandroid/arsc/chunk/TableBlock;->mFrameWorks:Ljava/util/List;

    .line 64
    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/chunk/TableBlock;->addChild(Lcom/reandroid/arsc/base/Block;)V

    .line 65
    invoke-virtual {p0, v2}, Lcom/reandroid/arsc/chunk/TableBlock;->addChild(Lcom/reandroid/arsc/base/Block;)V

    return-void
.end method

.method public static createEmpty()Lcom/reandroid/arsc/chunk/TableBlock;
    .locals 1

    .line 855
    new-instance v0, Lcom/reandroid/arsc/chunk/TableBlock;

    invoke-direct {v0}, Lcom/reandroid/arsc/chunk/TableBlock;-><init>()V

    .line 856
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/TableBlock;->initializeAsEmpty()Z

    return-object v0
.end method

.method public static isResTableBlock(Lcom/reandroid/arsc/header/HeaderBlock;)Z
    .locals 2

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 883
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/header/HeaderBlock;->getChunkType()Lcom/reandroid/arsc/chunk/ChunkType;

    move-result-object p0

    .line 884
    sget-object v1, Lcom/reandroid/arsc/chunk/ChunkType;->TABLE:Lcom/reandroid/arsc/chunk/ChunkType;

    if-ne p0, v1, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    return v0
.end method

.method public static isResTableBlock(Lcom/reandroid/arsc/io/BlockReader;)Z
    .locals 1

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 873
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/io/BlockReader;->readHeaderBlock()Lcom/reandroid/arsc/header/InfoHeader;

    move-result-object p0

    .line 874
    invoke-static {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->isResTableBlock(Lcom/reandroid/arsc/header/HeaderBlock;)Z

    move-result p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    return v0
.end method

.method public static isResTableBlock(Ljava/io/InputStream;)Z
    .locals 0

    .line 862
    :try_start_0
    invoke-static {p0}, Lcom/reandroid/arsc/io/BlockReader;->readHeaderBlock(Ljava/io/InputStream;)Lcom/reandroid/arsc/header/InfoHeader;

    move-result-object p0

    .line 863
    invoke-static {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->isResTableBlock(Lcom/reandroid/arsc/header/HeaderBlock;)Z

    move-result p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    const/4 p0, 0x0

    return p0
.end method

.method private linkStringsInternal()V
    .locals 2

    .line 476
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->getTableStringPool()Lcom/reandroid/arsc/pool/TableStringPool;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/TableBlock;->linkTableStringsInternal(Lcom/reandroid/arsc/pool/TableStringPool;)V

    .line 477
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/chunk/PackageBlock;

    .line 478
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getSpecStringPool()Lcom/reandroid/arsc/pool/SpecStringPool;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/chunk/PackageBlock;->linkSpecStringsInternal(Lcom/reandroid/arsc/pool/SpecStringPool;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static load(Ljava/io/File;)Lcom/reandroid/arsc/chunk/TableBlock;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 847
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-static {v0}, Lcom/reandroid/arsc/chunk/TableBlock;->load(Ljava/io/InputStream;)Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object p0

    return-object p0
.end method

.method public static load(Ljava/io/InputStream;)Lcom/reandroid/arsc/chunk/TableBlock;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 850
    new-instance v0, Lcom/reandroid/arsc/chunk/TableBlock;

    invoke-direct {v0}, Lcom/reandroid/arsc/chunk/TableBlock;-><init>()V

    .line 851
    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/chunk/TableBlock;->readBytes(Ljava/io/InputStream;)V

    return-object v0
.end method

.method private refreshPackageCount()V
    .locals 1

    .line 633
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->getPackageArray()Lcom/reandroid/arsc/array/PackageArray;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/array/PackageArray;->size()I

    move-result v0

    .line 634
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->getHeaderBlock()Lcom/reandroid/arsc/header/HeaderBlock;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/header/TableHeader;

    invoke-virtual {p0}, Lcom/reandroid/arsc/header/TableHeader;->getPackageCount()Lcom/reandroid/arsc/item/IntegerItem;

    move-result-object p0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/item/IntegerItem;->set(I)V

    return-void
.end method


# virtual methods
.method public addFramework(Lcom/reandroid/arsc/chunk/TableBlock;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 753
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/TableBlock;->containsFramework(Lcom/reandroid/arsc/chunk/TableBlock;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 754
    iget-object p0, p0, Lcom/reandroid/arsc/chunk/TableBlock;->mFrameWorks:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method public addFrameworks(Ljava/util/Iterator;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/chunk/TableBlock;",
            ">;)V"
        }
    .end annotation

    .line 747
    invoke-static {p1}, Lcom/reandroid/utils/collection/CollectionUtil;->toList(Ljava/util/Iterator;)Ljava/util/List;

    move-result-object p1

    .line 748
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/chunk/TableBlock;

    .line 749
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/TableBlock;->addFramework(Lcom/reandroid/arsc/chunk/TableBlock;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public allValues()Ljava/util/Iterator;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/value/ValueItem;",
            ">;"
        }
    .end annotation

    .line 75
    new-instance v0, Lcom/reandroid/utils/collection/MergingIterator;

    new-instance v1, Lcom/reandroid/utils/collection/ComputeIterator;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->getPackages()Ljava/util/Iterator;

    move-result-object p0

    new-instance v2, Lcom/reandroid/arsc/chunk/TableBlock$$ExternalSyntheticLambda2;

    invoke-direct {v2}, Lcom/reandroid/arsc/chunk/TableBlock$$ExternalSyntheticLambda2;-><init>()V

    invoke-direct {v1, p0, v2}, Lcom/reandroid/utils/collection/ComputeIterator;-><init>(Ljava/util/Iterator;Ljava/util/function/Function;)V

    invoke-direct {v0, v1}, Lcom/reandroid/utils/collection/MergingIterator;-><init>(Ljava/util/Iterator;)V

    return-object v0
.end method

.method public changePackageId(II)V
    .locals 1

    .line 69
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/chunk/PackageBlock;

    .line 70
    invoke-virtual {v0, p1, p2}, Lcom/reandroid/arsc/chunk/PackageBlock;->changePackageId(II)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public clear()V
    .locals 1

    .line 512
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->getPackageArray()Lcom/reandroid/arsc/array/PackageArray;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/array/PackageArray;->destroy()V

    .line 513
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->getStringPool()Lcom/reandroid/arsc/pool/TableStringPool;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/pool/TableStringPool;->clear()V

    .line 514
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->clearFrameworks()V

    .line 515
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->refresh()V

    return-void
.end method

.method public clearFrameworks()V
    .locals 0

    .line 775
    iget-object p0, p0, Lcom/reandroid/arsc/chunk/TableBlock;->mFrameWorks:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->clear()V

    return-void
.end method

.method public containsFramework(Lcom/reandroid/arsc/chunk/TableBlock;)Z
    .locals 3

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 761
    :cond_0
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/TableBlock;->isSimilarTo(Lcom/reandroid/arsc/chunk/TableBlock;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    return v2

    .line 764
    :cond_1
    iget-object p0, p0, Lcom/reandroid/arsc/chunk/TableBlock;->mFrameWorks:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/chunk/TableBlock;

    .line 765
    invoke-virtual {v1, p1}, Lcom/reandroid/arsc/chunk/TableBlock;->containsFramework(Lcom/reandroid/arsc/chunk/TableBlock;)Z

    move-result v1

    if-eqz v1, :cond_2

    return v2

    :cond_3
    return v0
.end method

.method public frameworks()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/chunk/TableBlock;",
            ">;"
        }
    .end annotation

    .line 729
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->getFrameWorks()Ljava/util/List;

    move-result-object p0

    .line 730
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_0

    .line 731
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0

    .line 733
    :cond_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic fromJson(Lcom/reandroid/json/JSONItem;)V
    .locals 0

    .line 47
    check-cast p1, Lcom/reandroid/json/JSONObject;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/TableBlock;->fromJson(Lcom/reandroid/json/JSONObject;)V

    return-void
.end method

.method public fromJson(Lcom/reandroid/json/JSONObject;)V
    .locals 2

    .line 794
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->getPackageArray()Lcom/reandroid/arsc/array/PackageArray;

    move-result-object v0

    sget-object v1, Lcom/reandroid/arsc/chunk/TableBlock;->NAME_packages:Ljava/lang/String;

    invoke-virtual {p1, v1}, Lcom/reandroid/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lcom/reandroid/json/JSONArray;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/array/PackageArray;->fromJson(Lcom/reandroid/json/JSONArray;)V

    .line 795
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->refresh()V

    return-void
.end method

.method public get(I)Lcom/reandroid/arsc/chunk/PackageBlock;
    .locals 0

    .line 509
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->getPackageArray()Lcom/reandroid/arsc/array/PackageArray;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/array/PackageArray;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/chunk/PackageBlock;

    return-object p0
.end method

.method public getAllPackages()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/chunk/PackageBlock;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 385
    move-object v1, v0

    check-cast v1, Lcom/reandroid/arsc/chunk/PackageBlock;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/TableBlock;->getAllPackages(Lcom/reandroid/arsc/chunk/PackageBlock;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getAllPackages(I)Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/chunk/PackageBlock;",
            ">;"
        }
    .end annotation

    .line 408
    new-instance v0, Lcom/reandroid/arsc/chunk/TableBlock$9;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->getAllPackages()Ljava/util/Iterator;

    move-result-object v1

    invoke-direct {v0, p0, v1, p1}, Lcom/reandroid/arsc/chunk/TableBlock$9;-><init>(Lcom/reandroid/arsc/chunk/TableBlock;Ljava/util/Iterator;I)V

    return-object v0
.end method

.method public getAllPackages(Lcom/reandroid/arsc/chunk/PackageBlock;)Ljava/util/Iterator;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/arsc/chunk/PackageBlock;",
            ")",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/chunk/PackageBlock;",
            ">;"
        }
    .end annotation

    .line 399
    new-instance v0, Lcom/reandroid/utils/collection/CombiningIterator;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/TableBlock;->getPackages(Lcom/reandroid/arsc/chunk/PackageBlock;)Ljava/util/Iterator;

    move-result-object p1

    new-instance v1, Lcom/reandroid/arsc/chunk/TableBlock$8;

    .line 400
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->frameworks()Ljava/util/Iterator;

    move-result-object v2

    invoke-direct {v1, p0, v2}, Lcom/reandroid/arsc/chunk/TableBlock$8;-><init>(Lcom/reandroid/arsc/chunk/TableBlock;Ljava/util/Iterator;)V

    invoke-direct {v0, p1, v1}, Lcom/reandroid/utils/collection/CombiningIterator;-><init>(Ljava/util/Iterator;Ljava/util/Iterator;)V

    return-object v0
.end method

.method public getAllPackages(Lcom/reandroid/arsc/chunk/PackageBlock;Ljava/lang/String;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/arsc/chunk/PackageBlock;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/chunk/PackageBlock;",
            ">;"
        }
    .end annotation

    .line 388
    new-instance v0, Lcom/reandroid/arsc/chunk/TableBlock$7;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/TableBlock;->getAllPackages(Lcom/reandroid/arsc/chunk/PackageBlock;)Ljava/util/Iterator;

    move-result-object p1

    invoke-direct {v0, p0, p1, p2}, Lcom/reandroid/arsc/chunk/TableBlock$7;-><init>(Lcom/reandroid/arsc/chunk/TableBlock;Ljava/util/Iterator;Ljava/lang/String;)V

    return-object v0
.end method

.method public getAllPackages(Ljava/lang/String;)Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/chunk/PackageBlock;",
            ">;"
        }
    .end annotation

    .line 416
    new-instance v0, Lcom/reandroid/arsc/chunk/TableBlock$10;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->getAllPackages()Ljava/util/Iterator;

    move-result-object v1

    invoke-direct {v0, p0, v1, p1}, Lcom/reandroid/arsc/chunk/TableBlock$10;-><init>(Lcom/reandroid/arsc/chunk/TableBlock;Ljava/util/Iterator;Ljava/lang/String;)V

    return-object v0
.end method

.method public getApkFile()Lcom/reandroid/arsc/ApkFile;
    .locals 0

    .line 582
    iget-object p0, p0, Lcom/reandroid/arsc/chunk/TableBlock;->mApkFile:Lcom/reandroid/arsc/ApkFile;

    return-object p0
.end method

.method public getAttrResource(Lcom/reandroid/arsc/chunk/PackageBlock;Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/model/ResourceEntry;
    .locals 1

    .line 256
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/chunk/TableBlock;->getAllPackages(Lcom/reandroid/arsc/chunk/PackageBlock;Ljava/lang/String;)Ljava/util/Iterator;

    move-result-object p1

    .line 257
    :cond_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 258
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/chunk/PackageBlock;

    .line 260
    invoke-virtual {v0, p3}, Lcom/reandroid/arsc/chunk/PackageBlock;->getAttrResource(Ljava/lang/String;)Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    :cond_1
    const/4 p1, 0x0

    if-eqz p2, :cond_2

    .line 266
    invoke-virtual {p0, p1, p3}, Lcom/reandroid/arsc/chunk/TableBlock;->getAttrResource(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object p0

    return-object p0

    :cond_2
    return-object p1
.end method

.method public getAttrResource(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/model/ResourceEntry;
    .locals 2

    .line 241
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/TableBlock;->getAllPackages(Ljava/lang/String;)Ljava/util/Iterator;

    move-result-object v0

    .line 242
    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 243
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/chunk/PackageBlock;

    .line 245
    invoke-virtual {v1, p2}, Lcom/reandroid/arsc/chunk/PackageBlock;->getAttrResource(Ljava/lang/String;)Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object v1

    if-eqz v1, :cond_0

    return-object v1

    :cond_1
    const/4 v0, 0x0

    if-eqz p1, :cond_2

    .line 251
    invoke-virtual {p0, v0, p2}, Lcom/reandroid/arsc/chunk/TableBlock;->getAttrResource(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object p0

    return-object p0

    :cond_2
    return-object v0
.end method

.method public getBytes()[B
    .locals 2

    .line 807
    new-instance v0, Lcom/reandroid/common/BytesOutputStream;

    .line 808
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->getHeaderBlock()Lcom/reandroid/arsc/header/HeaderBlock;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/header/TableHeader;

    invoke-virtual {v1}, Lcom/reandroid/arsc/header/TableHeader;->getChunkSize()I

    move-result v1

    invoke-direct {v0, v1}, Lcom/reandroid/common/BytesOutputStream;-><init>(I)V

    .line 810
    :try_start_0
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/TableBlock;->writeBytes(Ljava/io/OutputStream;)I

    .line 811
    invoke-virtual {v0}, Lcom/reandroid/common/BytesOutputStream;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 814
    :catch_0
    invoke-virtual {v0}, Lcom/reandroid/common/BytesOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0
.end method

.method public getCurrentPackage()Lcom/reandroid/arsc/chunk/PackageBlock;
    .locals 0

    .line 80
    iget-object p0, p0, Lcom/reandroid/arsc/chunk/TableBlock;->mCurrentPackage:Lcom/reandroid/arsc/chunk/PackageBlock;

    return-object p0
.end method

.method public getEntries(I)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/value/Entry;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x1

    .line 310
    invoke-virtual {p0, p1, v0}, Lcom/reandroid/arsc/chunk/TableBlock;->getEntries(IZ)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getEntries(IZ)Ljava/util/Iterator;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IZ)",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/value/Entry;",
            ">;"
        }
    .end annotation

    shr-int/lit8 v0, p1, 0x18

    and-int/lit16 v0, v0, 0xff

    shr-int/lit8 v1, p1, 0x10

    and-int/lit16 v5, v1, 0xff

    const v1, 0xffff

    and-int v6, p1, v1

    .line 317
    new-instance v2, Lcom/reandroid/arsc/chunk/TableBlock$3;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/TableBlock;->getAllPackages(I)Ljava/util/Iterator;

    move-result-object v4

    move-object v3, p0

    move v7, p2

    invoke-direct/range {v2 .. v7}, Lcom/reandroid/arsc/chunk/TableBlock$3;-><init>(Lcom/reandroid/arsc/chunk/TableBlock;Ljava/util/Iterator;IIZ)V

    return-object v2
.end method

.method public getEntries(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/value/Entry;",
            ">;"
        }
    .end annotation

    .line 329
    new-instance v0, Lcom/reandroid/arsc/chunk/TableBlock$4;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/TableBlock;->getAllPackages(Ljava/lang/String;)Ljava/util/Iterator;

    move-result-object p1

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/reandroid/arsc/chunk/TableBlock$4;-><init>(Lcom/reandroid/arsc/chunk/TableBlock;Ljava/util/Iterator;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public getEntry(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/value/Entry;
    .locals 2

    .line 293
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/TableBlock;->getAllPackages(Ljava/lang/String;)Ljava/util/Iterator;

    move-result-object p0

    const/4 p1, 0x0

    .line 295
    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 296
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/chunk/PackageBlock;

    invoke-virtual {v0, p2, p3}, Lcom/reandroid/arsc/chunk/PackageBlock;->getEntry(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/value/Entry;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 300
    invoke-virtual {v0}, Lcom/reandroid/arsc/value/Entry;->isNull()Z

    move-result v1

    if-nez v1, :cond_1

    return-object v0

    :cond_1
    if-nez p1, :cond_0

    move-object p1, v0

    goto :goto_0

    :cond_2
    return-object p1
.end method

.method public getFrameWorks()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/reandroid/arsc/chunk/TableBlock;",
            ">;"
        }
    .end annotation

    .line 726
    iget-object p0, p0, Lcom/reandroid/arsc/chunk/TableBlock;->mFrameWorks:Ljava/util/List;

    return-object p0
.end method

.method public getIdResource(Lcom/reandroid/arsc/chunk/PackageBlock;Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/model/ResourceEntry;
    .locals 1

    .line 271
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/chunk/TableBlock;->getAllPackages(Lcom/reandroid/arsc/chunk/PackageBlock;Ljava/lang/String;)Ljava/util/Iterator;

    move-result-object p1

    .line 272
    :cond_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 273
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/chunk/PackageBlock;

    .line 275
    invoke-virtual {v0, p3}, Lcom/reandroid/arsc/chunk/PackageBlock;->getIdResource(Ljava/lang/String;)Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    :cond_1
    const/4 p1, 0x0

    if-eqz p2, :cond_2

    .line 281
    invoke-virtual {p0, p1, p3}, Lcom/reandroid/arsc/chunk/TableBlock;->getAttrResource(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object p0

    return-object p0

    :cond_2
    return-object p1
.end method

.method public getLocalResource(I)Lcom/reandroid/arsc/model/ResourceEntry;
    .locals 1

    const/4 v0, 0x0

    .line 194
    invoke-virtual {p0, v0, p1}, Lcom/reandroid/arsc/chunk/TableBlock;->getLocalResource(Lcom/reandroid/arsc/chunk/PackageBlock;I)Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object p0

    return-object p0
.end method

.method public getLocalResource(Lcom/reandroid/arsc/chunk/PackageBlock;I)Lcom/reandroid/arsc/model/ResourceEntry;
    .locals 0

    .line 197
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/TableBlock;->getPackages(Lcom/reandroid/arsc/chunk/PackageBlock;)Ljava/util/Iterator;

    move-result-object p0

    .line 198
    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 199
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/reandroid/arsc/chunk/PackageBlock;

    .line 200
    invoke-virtual {p1, p2}, Lcom/reandroid/arsc/chunk/PackageBlock;->getResource(I)Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object p1

    if-eqz p1, :cond_0

    return-object p1

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public getLocalResource(Lcom/reandroid/arsc/chunk/PackageBlock;Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/model/ResourceEntry;
    .locals 0

    .line 208
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/TableBlock;->getPackages(Lcom/reandroid/arsc/chunk/PackageBlock;)Ljava/util/Iterator;

    move-result-object p0

    .line 209
    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 210
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/reandroid/arsc/chunk/PackageBlock;

    .line 211
    invoke-virtual {p1, p2, p3}, Lcom/reandroid/arsc/chunk/PackageBlock;->getResource(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object p1

    if-eqz p1, :cond_0

    return-object p1

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public getLocalResource(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/model/ResourceEntry;
    .locals 2

    const/4 v0, 0x0

    .line 219
    move-object v1, v0

    check-cast v1, Ljava/lang/String;

    invoke-virtual {p0, v0, p1, p2}, Lcom/reandroid/arsc/chunk/TableBlock;->getLocalResource(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object p0

    return-object p0
.end method

.method public getLocalResource(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/model/ResourceEntry;
    .locals 0

    .line 222
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/TableBlock;->getPackages(Ljava/lang/String;)Ljava/util/Iterator;

    move-result-object p0

    .line 223
    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 224
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/reandroid/arsc/chunk/PackageBlock;

    .line 225
    invoke-virtual {p1, p2, p3}, Lcom/reandroid/arsc/chunk/PackageBlock;->getResource(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object p1

    if-eqz p1, :cond_0

    return-object p1

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public getLocalResources(Ljava/lang/String;)Ljava/util/Iterator;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/model/ResourceEntry;",
            ">;"
        }
    .end annotation

    .line 233
    new-instance v0, Lcom/reandroid/arsc/chunk/TableBlock$2;

    const/4 v1, 0x0

    move-object v2, v1

    check-cast v2, Ljava/lang/String;

    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/chunk/TableBlock;->getPackages(Ljava/lang/String;)Ljava/util/Iterator;

    move-result-object v1

    invoke-direct {v0, p0, v1, p1}, Lcom/reandroid/arsc/chunk/TableBlock$2;-><init>(Lcom/reandroid/arsc/chunk/TableBlock;Ljava/util/Iterator;Ljava/lang/String;)V

    return-object v0
.end method

.method public getOrCreatePackage(ILjava/lang/String;)Lcom/reandroid/arsc/chunk/PackageBlock;
    .locals 2

    .line 608
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->getPackageArray()Lcom/reandroid/arsc/array/PackageArray;

    move-result-object v0

    .line 609
    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/array/PackageArray;->getPackageBlockById(I)Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object v0

    if-nez v0, :cond_0

    .line 611
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/chunk/TableBlock;->newPackage(ILjava/lang/String;)Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object p0

    return-object p0

    :cond_0
    if-eqz p2, :cond_1

    .line 616
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->getPackageArray()Lcom/reandroid/arsc/array/PackageArray;

    move-result-object v1

    .line 617
    invoke-virtual {v1, p2}, Lcom/reandroid/arsc/array/PackageArray;->getPackageBlockByName(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object v1

    if-ne v0, v1, :cond_2

    :cond_1
    return-object v0

    .line 621
    :cond_2
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/chunk/TableBlock;->newPackage(ILjava/lang/String;)Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object p0

    return-object p0
.end method

.method public getPackageArray()Lcom/reandroid/arsc/array/PackageArray;
    .locals 0

    .line 624
    iget-object p0, p0, Lcom/reandroid/arsc/chunk/TableBlock;->mPackageArray:Lcom/reandroid/arsc/array/PackageArray;

    return-object p0
.end method

.method public getPackageBlockById(I)Lcom/reandroid/arsc/chunk/PackageBlock;
    .locals 0

    .line 597
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->getPackageArray()Lcom/reandroid/arsc/array/PackageArray;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/array/PackageArray;->getPackageBlockById(I)Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object p0

    return-object p0
.end method

.method public getPackageBlockByTag(Ljava/lang/Object;)Lcom/reandroid/arsc/chunk/PackageBlock;
    .locals 2

    .line 86
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/chunk/PackageBlock;

    .line 87
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getTag()Ljava/lang/Object;

    move-result-object v1

    invoke-static {p1, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-object v0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public getPackages()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/chunk/PackageBlock;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 363
    move-object v1, v0

    check-cast v1, Lcom/reandroid/arsc/chunk/PackageBlock;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/TableBlock;->getPackages(Lcom/reandroid/arsc/chunk/PackageBlock;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getPackages(I)Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/chunk/PackageBlock;",
            ">;"
        }
    .end annotation

    if-nez p1, :cond_0

    .line 353
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0

    .line 355
    :cond_0
    new-instance v0, Lcom/reandroid/arsc/chunk/TableBlock$6;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->getPackages()Ljava/util/Iterator;

    move-result-object v1

    invoke-direct {v0, p0, v1, p1}, Lcom/reandroid/arsc/chunk/TableBlock$6;-><init>(Lcom/reandroid/arsc/chunk/TableBlock;Ljava/util/Iterator;I)V

    return-object v0
.end method

.method public getPackages(Lcom/reandroid/arsc/chunk/PackageBlock;)Ljava/util/Iterator;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/arsc/chunk/PackageBlock;",
            ")",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/chunk/PackageBlock;",
            ">;"
        }
    .end annotation

    if-nez p1, :cond_0

    .line 368
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->getCurrentPackage()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object p1

    .line 372
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->iterator()Ljava/util/Iterator;

    move-result-object p0

    if-nez p1, :cond_1

    return-object p0

    .line 376
    :cond_1
    new-instance v0, Lcom/reandroid/utils/collection/CombiningIterator;

    .line 377
    invoke-static {p1}, Lcom/reandroid/utils/collection/SingleIterator;->of(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object v1

    new-instance v2, Lcom/reandroid/utils/collection/FilterIterator$Except;

    invoke-direct {v2, p0, p1}, Lcom/reandroid/utils/collection/FilterIterator$Except;-><init>(Ljava/util/Iterator;Ljava/lang/Object;)V

    invoke-direct {v0, v1, v2}, Lcom/reandroid/utils/collection/CombiningIterator;-><init>(Ljava/util/Iterator;Ljava/util/Iterator;)V

    return-object v0
.end method

.method public getPackages(Ljava/lang/String;)Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/chunk/PackageBlock;",
            ">;"
        }
    .end annotation

    .line 341
    new-instance v0, Lcom/reandroid/arsc/chunk/TableBlock$5;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->getPackages()Ljava/util/Iterator;

    move-result-object v1

    invoke-direct {v0, p0, v1, p1}, Lcom/reandroid/arsc/chunk/TableBlock$5;-><init>(Lcom/reandroid/arsc/chunk/TableBlock;Ljava/util/Iterator;Ljava/lang/String;)V

    return-object v0
.end method

.method public getResConfigs()Ljava/util/Iterator;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/value/ResConfig;",
            ">;"
        }
    .end annotation

    .line 573
    new-instance v0, Lcom/reandroid/utils/collection/MergingIterator;

    new-instance v1, Lcom/reandroid/utils/collection/ComputeIterator;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->iterator()Ljava/util/Iterator;

    move-result-object p0

    new-instance v2, Lcom/reandroid/arsc/chunk/TableBlock$$ExternalSyntheticLambda0;

    invoke-direct {v2}, Lcom/reandroid/arsc/chunk/TableBlock$$ExternalSyntheticLambda0;-><init>()V

    invoke-direct {v1, p0, v2}, Lcom/reandroid/utils/collection/ComputeIterator;-><init>(Ljava/util/Iterator;Ljava/util/function/Function;)V

    invoke-direct {v0, v1}, Lcom/reandroid/utils/collection/MergingIterator;-><init>(Ljava/util/Iterator;)V

    return-object v0
.end method

.method public getResource(I)Lcom/reandroid/arsc/model/ResourceEntry;
    .locals 3

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 105
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->getAllPackages()Ljava/util/Iterator;

    move-result-object v1

    .line 106
    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 107
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/arsc/chunk/PackageBlock;

    .line 108
    invoke-virtual {v2, p1}, Lcom/reandroid/arsc/chunk/PackageBlock;->getResource(I)Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object v2

    if-eqz v2, :cond_1

    return-object v2

    :cond_2
    const/4 v1, 0x0

    .line 113
    invoke-virtual {p0, p1, v1}, Lcom/reandroid/arsc/chunk/TableBlock;->resolveStagedAlias(II)I

    move-result v1

    if-eqz v1, :cond_4

    if-eq v1, p1, :cond_4

    .line 117
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->getAllPackages()Ljava/util/Iterator;

    move-result-object p0

    .line 118
    :cond_3
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_4

    .line 119
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/reandroid/arsc/chunk/PackageBlock;

    .line 120
    invoke-virtual {p1, v1}, Lcom/reandroid/arsc/chunk/PackageBlock;->getResource(I)Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object p1

    if-eqz p1, :cond_3

    return-object p1

    :cond_4
    return-object v0
.end method

.method public getResource(Lcom/reandroid/arsc/chunk/PackageBlock;I)Lcom/reandroid/arsc/model/ResourceEntry;
    .locals 3

    const/4 v0, 0x0

    if-nez p2, :cond_0

    return-object v0

    .line 131
    :cond_0
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/TableBlock;->getAllPackages(Lcom/reandroid/arsc/chunk/PackageBlock;)Ljava/util/Iterator;

    move-result-object v1

    .line 132
    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 133
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/arsc/chunk/PackageBlock;

    .line 134
    invoke-virtual {v2, p2}, Lcom/reandroid/arsc/chunk/PackageBlock;->getResource(I)Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object v2

    if-eqz v2, :cond_1

    return-object v2

    :cond_2
    const/4 v1, 0x0

    .line 139
    invoke-virtual {p0, p2, v1}, Lcom/reandroid/arsc/chunk/TableBlock;->resolveStagedAlias(II)I

    move-result v1

    if-eqz v1, :cond_4

    if-eq v1, p2, :cond_4

    .line 143
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/TableBlock;->getAllPackages(Lcom/reandroid/arsc/chunk/PackageBlock;)Ljava/util/Iterator;

    move-result-object p0

    .line 144
    :cond_3
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_4

    .line 145
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/reandroid/arsc/chunk/PackageBlock;

    .line 146
    invoke-virtual {p1, v1}, Lcom/reandroid/arsc/chunk/PackageBlock;->getResource(I)Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object p1

    if-eqz p1, :cond_3

    return-object p1

    :cond_4
    return-object v0
.end method

.method public getResource(Lcom/reandroid/arsc/chunk/PackageBlock;Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/model/ResourceEntry;
    .locals 0

    .line 172
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/TableBlock;->getAllPackages(Lcom/reandroid/arsc/chunk/PackageBlock;)Ljava/util/Iterator;

    move-result-object p0

    .line 173
    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 174
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/reandroid/arsc/chunk/PackageBlock;

    .line 175
    invoke-virtual {p1, p2, p3}, Lcom/reandroid/arsc/chunk/PackageBlock;->getResource(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object p1

    if-eqz p1, :cond_0

    return-object p1

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public getResource(Lcom/reandroid/arsc/chunk/PackageBlock;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/model/ResourceEntry;
    .locals 0

    .line 183
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/chunk/TableBlock;->getAllPackages(Lcom/reandroid/arsc/chunk/PackageBlock;Ljava/lang/String;)Ljava/util/Iterator;

    move-result-object p0

    .line 184
    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 185
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/reandroid/arsc/chunk/PackageBlock;

    .line 186
    invoke-virtual {p1, p3, p4}, Lcom/reandroid/arsc/chunk/PackageBlock;->getResource(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object p1

    if-eqz p1, :cond_0

    return-object p1

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public getResource(Lcom/reandroid/arsc/model/ResourceName;)Lcom/reandroid/arsc/model/ResourceEntry;
    .locals 2

    if-eqz p1, :cond_0

    .line 155
    invoke-virtual {p1}, Lcom/reandroid/arsc/model/ResourceName;->getPackageName()Ljava/lang/String;

    move-result-object v0

    .line 156
    invoke-virtual {p1}, Lcom/reandroid/arsc/model/ResourceName;->getType()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lcom/reandroid/arsc/model/ResourceName;->getName()Ljava/lang/String;

    move-result-object p1

    .line 155
    invoke-virtual {p0, v0, v1, p1}, Lcom/reandroid/arsc/chunk/TableBlock;->getResource(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getResource(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/model/ResourceEntry;
    .locals 0

    .line 161
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/TableBlock;->getAllPackages(Ljava/lang/String;)Ljava/util/Iterator;

    move-result-object p0

    .line 162
    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 163
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/reandroid/arsc/chunk/PackageBlock;

    .line 164
    invoke-virtual {p1, p2, p3}, Lcom/reandroid/arsc/chunk/PackageBlock;->getResource(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object p1

    if-eqz p1, :cond_0

    return-object p1

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public getResources()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/model/ResourceEntry;",
            ">;"
        }
    .end annotation

    .line 94
    new-instance v0, Lcom/reandroid/arsc/chunk/TableBlock$1;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->getPackages()Ljava/util/Iterator;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/reandroid/arsc/chunk/TableBlock$1;-><init>(Lcom/reandroid/arsc/chunk/TableBlock;Ljava/util/Iterator;)V

    return-object v0
.end method

.method public getStagedAlias(I)Lcom/reandroid/arsc/value/StagedAliasEntry;
    .locals 1

    .line 714
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->getAllPackages()Ljava/util/Iterator;

    move-result-object p0

    .line 715
    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 716
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/chunk/PackageBlock;

    .line 718
    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/chunk/PackageBlock;->searchByStagedResId(I)Lcom/reandroid/arsc/value/StagedAliasEntry;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public bridge synthetic getStringPool()Lcom/reandroid/arsc/pool/StringPool;
    .locals 0

    .line 47
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->getStringPool()Lcom/reandroid/arsc/pool/TableStringPool;

    move-result-object p0

    return-object p0
.end method

.method public getStringPool()Lcom/reandroid/arsc/pool/TableStringPool;
    .locals 0

    .line 578
    iget-object p0, p0, Lcom/reandroid/arsc/chunk/TableBlock;->mTableStringPool:Lcom/reandroid/arsc/pool/TableStringPool;

    return-object p0
.end method

.method public getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;
    .locals 0

    return-object p0
.end method

.method public getTableStringPool()Lcom/reandroid/arsc/pool/TableStringPool;
    .locals 0

    .line 594
    iget-object p0, p0, Lcom/reandroid/arsc/chunk/TableBlock;->mTableStringPool:Lcom/reandroid/arsc/pool/TableStringPool;

    return-object p0
.end method

.method public hasFramework()Z
    .locals 0

    .line 744
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->getFrameWorks()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public initializeAsEmpty()Z
    .locals 2

    .line 534
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    .line 535
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/TableBlock;->setNull(Z)V

    .line 536
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->pickOrEmptyPackage()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/chunk/TableBlock;->setCurrentPackage(Lcom/reandroid/arsc/chunk/PackageBlock;)V

    return v0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isAndroid()Z
    .locals 3

    .line 736
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->pickOne()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 740
    :cond_0
    const-string v1, "android"

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 741
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getId()I

    move-result p0

    const/4 v1, 0x1

    if-ne p0, v1, :cond_1

    return v1

    :cond_1
    return v0
.end method

.method public isEmpty()Z
    .locals 2

    .line 521
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->size()I

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    return v1

    .line 524
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->getPackages()Ljava/util/Iterator;

    move-result-object p0

    .line 525
    :cond_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 526
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/chunk/PackageBlock;

    .line 527
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/PackageBlock;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    const/4 p0, 0x0

    return p0

    :cond_2
    return v1
.end method

.method public isMultiPackage()Z
    .locals 1

    .line 542
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->size()I

    move-result p0

    const/4 v0, 0x1

    if-le p0, v0, :cond_0

    return v0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isSimilarTo(Lcom/reandroid/arsc/chunk/TableBlock;)Z
    .locals 6

    const/4 v0, 0x1

    if-ne p1, p0, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-nez p1, :cond_1

    return v1

    .line 823
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->size()I

    move-result v2

    .line 824
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/TableBlock;->size()I

    move-result v3

    if-eq v2, v3, :cond_2

    return v1

    :cond_2
    move v3, v1

    :goto_0
    if-ge v3, v2, :cond_4

    .line 828
    invoke-virtual {p0, v3}, Lcom/reandroid/arsc/chunk/TableBlock;->get(I)Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object v4

    invoke-virtual {p1, v3}, Lcom/reandroid/arsc/chunk/TableBlock;->get(I)Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/reandroid/arsc/chunk/PackageBlock;->isSimilarTo(Lcom/reandroid/arsc/chunk/PackageBlock;)Z

    move-result v4

    if-nez v4, :cond_3

    return v1

    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_4
    return v0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/chunk/PackageBlock;",
            ">;"
        }
    .end annotation

    .line 506
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->getPackageArray()Lcom/reandroid/arsc/array/PackageArray;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/array/PackageArray;->iterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public linkTableStringsInternal(Lcom/reandroid/arsc/pool/TableStringPool;)V
    .locals 1

    .line 482
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/chunk/PackageBlock;

    .line 483
    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/chunk/PackageBlock;->linkTableStringsInternal(Lcom/reandroid/arsc/pool/TableStringPool;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public listPackages()Ljava/lang/Iterable;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Iterable<",
            "Lcom/reandroid/arsc/chunk/PackageBlock;",
            ">;"
        }
    .end annotation

    .line 570
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->getPackageArray()Lcom/reandroid/arsc/array/PackageArray;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/array/PackageArray;->listItems()Ljava/lang/Iterable;

    move-result-object p0

    return-object p0
.end method

.method public merge(Lcom/reandroid/arsc/chunk/TableBlock;)V
    .locals 2

    if-eqz p1, :cond_0

    if-eq p1, p0, :cond_0

    .line 801
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->getStringPool()Lcom/reandroid/arsc/pool/TableStringPool;

    move-result-object v0

    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/TableBlock;->getStringPool()Lcom/reandroid/arsc/pool/TableStringPool;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/pool/TableStringPool;->merge(Lcom/reandroid/arsc/pool/StringPool;)V

    .line 802
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->getPackageArray()Lcom/reandroid/arsc/array/PackageArray;

    move-result-object v0

    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/TableBlock;->getPackageArray()Lcom/reandroid/arsc/array/PackageArray;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/array/PackageArray;->merge(Lcom/reandroid/arsc/array/PackageArray;)V

    .line 803
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->refresh()V

    :cond_0
    return-void
.end method

.method public newPackage(ILjava/lang/String;)Lcom/reandroid/arsc/chunk/PackageBlock;
    .locals 0

    .line 600
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->getPackageArray()Lcom/reandroid/arsc/array/PackageArray;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/array/PackageArray;->createNext()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/chunk/PackageBlock;

    .line 601
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/PackageBlock;->setId(I)V

    if-eqz p2, :cond_0

    .line 603
    invoke-virtual {p0, p2}, Lcom/reandroid/arsc/chunk/PackageBlock;->setName(Ljava/lang/String;)V

    :cond_0
    return-object p0
.end method

.method protected onChunkRefreshed()V
    .locals 0

    .line 638
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->refreshPackageCount()V

    return-void
.end method

.method protected onPreRefresh()V
    .locals 2

    .line 642
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->getPackageArray()Lcom/reandroid/arsc/array/PackageArray;

    move-result-object v0

    new-instance v1, Lcom/reandroid/arsc/chunk/TableBlock$$ExternalSyntheticLambda1;

    invoke-direct {v1}, Lcom/reandroid/arsc/chunk/TableBlock$$ExternalSyntheticLambda1;-><init>()V

    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/array/PackageArray;->removeIf(Ljava/util/function/Predicate;)Z

    .line 643
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/Chunk;->onPreRefresh()V

    return-void
.end method

.method public onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 648
    invoke-virtual {p1}, Lcom/reandroid/arsc/io/BlockReader;->available()I

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    .line 649
    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/chunk/TableBlock;->setNull(Z)V

    return-void

    .line 652
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->getHeaderBlock()Lcom/reandroid/arsc/header/HeaderBlock;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/header/TableHeader;

    .line 653
    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/header/TableHeader;->readBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    .line 654
    invoke-virtual {v0}, Lcom/reandroid/arsc/header/TableHeader;->getChunkType()Lcom/reandroid/arsc/chunk/ChunkType;

    move-result-object v2

    sget-object v3, Lcom/reandroid/arsc/chunk/ChunkType;->TABLE:Lcom/reandroid/arsc/chunk/ChunkType;

    if-ne v2, v3, :cond_5

    .line 658
    invoke-static {p1}, Lcom/reandroid/arsc/header/InfoHeader;->read(Lcom/reandroid/arsc/io/BlockReader;)Lcom/reandroid/arsc/header/InfoHeader;

    move-result-object v0

    .line 659
    iget-object v2, p0, Lcom/reandroid/arsc/chunk/TableBlock;->mPackageArray:Lcom/reandroid/arsc/array/PackageArray;

    .line 660
    invoke-virtual {v2}, Lcom/reandroid/arsc/array/PackageArray;->clear()V

    const/4 v3, 0x0

    :goto_0
    if-eqz v0, :cond_4

    .line 661
    invoke-virtual {p1}, Lcom/reandroid/arsc/io/BlockReader;->isAvailable()Z

    move-result v4

    if-eqz v4, :cond_4

    .line 662
    invoke-virtual {v0}, Lcom/reandroid/arsc/header/InfoHeader;->getChunkType()Lcom/reandroid/arsc/chunk/ChunkType;

    move-result-object v0

    .line 663
    sget-object v4, Lcom/reandroid/arsc/chunk/ChunkType;->STRING:Lcom/reandroid/arsc/chunk/ChunkType;

    if-ne v0, v4, :cond_1

    if-nez v3, :cond_3

    .line 665
    iget-object v0, p0, Lcom/reandroid/arsc/chunk/TableBlock;->mTableStringPool:Lcom/reandroid/arsc/pool/TableStringPool;

    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/pool/TableStringPool;->readBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    move v3, v1

    goto :goto_1

    .line 668
    :cond_1
    sget-object v4, Lcom/reandroid/arsc/chunk/ChunkType;->PACKAGE:Lcom/reandroid/arsc/chunk/ChunkType;

    if-ne v0, v4, :cond_2

    .line 669
    invoke-virtual {v2}, Lcom/reandroid/arsc/array/PackageArray;->createNext()Lcom/reandroid/arsc/base/Block;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/chunk/PackageBlock;

    .line 670
    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/chunk/PackageBlock;->readBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    goto :goto_1

    .line 672
    :cond_2
    new-instance v0, Lcom/reandroid/arsc/chunk/UnknownChunk;

    invoke-direct {v0}, Lcom/reandroid/arsc/chunk/UnknownChunk;-><init>()V

    .line 673
    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/chunk/UnknownChunk;->readBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    .line 674
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/TableBlock;->addChild(Lcom/reandroid/arsc/base/Block;)V

    .line 676
    :cond_3
    :goto_1
    invoke-virtual {p1}, Lcom/reandroid/arsc/io/BlockReader;->readHeaderBlock()Lcom/reandroid/arsc/header/InfoHeader;

    move-result-object v0

    goto :goto_0

    .line 678
    :cond_4
    invoke-virtual {p1}, Lcom/reandroid/arsc/io/BlockReader;->close()V

    .line 679
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->linkStringsInternal()V

    return-void

    .line 655
    :cond_5
    new-instance p0, Ljava/io/IOException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "Not resource table: "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public parsePublicXml(Lorg/xmlpull/v1/XmlPullParser;)Lcom/reandroid/arsc/chunk/PackageBlock;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 779
    invoke-virtual {p0, v0, v1}, Lcom/reandroid/arsc/chunk/TableBlock;->newPackage(ILjava/lang/String;)Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object p0

    .line 780
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/PackageBlock;->parsePublicXml(Lorg/xmlpull/v1/XmlPullParser;)V

    return-object p0
.end method

.method public pickOne()Lcom/reandroid/arsc/chunk/PackageBlock;
    .locals 2

    .line 546
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->getCurrentPackage()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 547
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object v1

    if-ne v1, p0, :cond_0

    return-object v0

    .line 550
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->getPackageArray()Lcom/reandroid/arsc/array/PackageArray;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/array/PackageArray;->pickOne()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object p0

    return-object p0
.end method

.method public pickOne(I)Lcom/reandroid/arsc/chunk/PackageBlock;
    .locals 0

    .line 553
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->getPackageArray()Lcom/reandroid/arsc/array/PackageArray;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/array/PackageArray;->pickOne(I)Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object p0

    return-object p0
.end method

.method public pickOrEmptyPackage()Lcom/reandroid/arsc/chunk/PackageBlock;
    .locals 1

    .line 556
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->pickOne()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object v0

    if-nez v0, :cond_0

    .line 558
    iget-object v0, p0, Lcom/reandroid/arsc/chunk/TableBlock;->mEmptyTablePackage:Lcom/reandroid/arsc/chunk/PackageBlock;

    if-nez v0, :cond_0

    .line 560
    invoke-static {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->createEmptyPackage(Lcom/reandroid/arsc/chunk/TableBlock;)Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object v0

    .line 561
    iput-object v0, p0, Lcom/reandroid/arsc/chunk/TableBlock;->mEmptyTablePackage:Lcom/reandroid/arsc/chunk/PackageBlock;

    :cond_0
    return-object v0
.end method

.method public readBytes(Ljava/io/File;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 683
    new-instance v0, Lcom/reandroid/arsc/io/BlockReader;

    invoke-direct {v0, p1}, Lcom/reandroid/arsc/io/BlockReader;-><init>(Ljava/io/File;)V

    .line 684
    invoke-super {p0, v0}, Lcom/reandroid/arsc/chunk/Chunk;->readBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    return-void
.end method

.method public readBytes(Ljava/io/InputStream;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 687
    new-instance v0, Lcom/reandroid/arsc/io/BlockReader;

    invoke-direct {v0, p1}, Lcom/reandroid/arsc/io/BlockReader;-><init>(Ljava/io/InputStream;)V

    .line 688
    invoke-super {p0, v0}, Lcom/reandroid/arsc/chunk/Chunk;->readBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    return-void
.end method

.method public refreshFull()Ljava/lang/String;
    .locals 9

    .line 436
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->getHeaderBlock()Lcom/reandroid/arsc/header/HeaderBlock;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/header/TableHeader;

    invoke-virtual {v0}, Lcom/reandroid/arsc/header/TableHeader;->getChunkSize()I

    move-result v0

    .line 437
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 439
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->getTableStringPool()Lcom/reandroid/arsc/pool/TableStringPool;

    move-result-object v2

    invoke-virtual {v2}, Lcom/reandroid/arsc/pool/TableStringPool;->removeUnusedStrings()Z

    move-result v2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v2, :cond_0

    .line 440
    const-string v2, "Removed unused table strings"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move v2, v3

    goto :goto_0

    :cond_0
    move v2, v4

    .line 443
    :goto_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_1
    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    const-string v7, "\n"

    if-eqz v6, :cond_3

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/reandroid/arsc/chunk/PackageBlock;

    .line 444
    invoke-virtual {v6, v4}, Lcom/reandroid/arsc/chunk/PackageBlock;->refreshFull(Z)Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_1

    if-eqz v2, :cond_2

    .line 449
    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 451
    :cond_2
    const-string v2, "Package: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 452
    invoke-virtual {v6}, Lcom/reandroid/arsc/chunk/PackageBlock;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 453
    const-string v2, "\n  "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 454
    invoke-virtual {v8, v7, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 455
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move v2, v3

    goto :goto_1

    .line 458
    :cond_3
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->refresh()V

    .line 459
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->getHeaderBlock()Lcom/reandroid/arsc/header/HeaderBlock;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/header/TableHeader;

    invoke-virtual {p0}, Lcom/reandroid/arsc/header/TableHeader;->getChunkSize()I

    move-result p0

    if-eq v0, p0, :cond_5

    if-eqz v2, :cond_4

    .line 462
    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 464
    :cond_4
    const-string v2, "Table size changed = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 465
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 466
    const-string v0, ", "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 467
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    goto :goto_2

    :cond_5
    move v3, v2

    :goto_2
    if-eqz v3, :cond_6

    .line 471
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_6
    const/4 p0, 0x0

    return-object p0
.end method

.method public removeFramework(Lcom/reandroid/arsc/chunk/TableBlock;)V
    .locals 0

    .line 772
    iget-object p0, p0, Lcom/reandroid/arsc/chunk/TableBlock;->mFrameWorks:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public removePackage(Lcom/reandroid/arsc/chunk/PackageBlock;)V
    .locals 0

    .line 382
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->getPackageArray()Lcom/reandroid/arsc/array/PackageArray;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/array/PackageArray;->remove(Lcom/reandroid/arsc/base/Block;)Z

    return-void
.end method

.method public removeUnusedSpecs()Z
    .locals 2

    .line 428
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/chunk/PackageBlock;

    .line 429
    invoke-virtual {v1}, Lcom/reandroid/arsc/chunk/PackageBlock;->removeUnusedSpecs()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method public resolveReference(I)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Lcom/reandroid/arsc/value/Entry;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 487
    invoke-virtual {p0, p1, v0}, Lcom/reandroid/arsc/chunk/TableBlock;->resolveReference(ILjava/util/function/Predicate;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public resolveReference(ILjava/util/function/Predicate;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/function/Predicate<",
            "Lcom/reandroid/arsc/value/Entry;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/reandroid/arsc/value/Entry;",
            ">;"
        }
    .end annotation

    .line 498
    iget-object v0, p0, Lcom/reandroid/arsc/chunk/TableBlock;->referenceResolver:Lcom/reandroid/common/ReferenceResolver;

    if-nez v0, :cond_0

    .line 500
    new-instance v0, Lcom/reandroid/common/ReferenceResolver;

    invoke-direct {v0, p0}, Lcom/reandroid/common/ReferenceResolver;-><init>(Lcom/reandroid/arsc/chunk/TableBlock;)V

    .line 501
    iput-object v0, p0, Lcom/reandroid/arsc/chunk/TableBlock;->referenceResolver:Lcom/reandroid/common/ReferenceResolver;

    .line 503
    :cond_0
    invoke-virtual {v0, p1, p2}, Lcom/reandroid/common/ReferenceResolver;->resolveAll(ILjava/util/function/Predicate;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public resolveReferenceWithConfig(ILcom/reandroid/arsc/value/ResConfig;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Lcom/reandroid/arsc/value/ResConfig;",
            ")",
            "Ljava/util/List<",
            "Lcom/reandroid/arsc/value/Entry;",
            ">;"
        }
    .end annotation

    .line 490
    iget-object v0, p0, Lcom/reandroid/arsc/chunk/TableBlock;->referenceResolver:Lcom/reandroid/common/ReferenceResolver;

    if-nez v0, :cond_0

    .line 492
    new-instance v0, Lcom/reandroid/common/ReferenceResolver;

    invoke-direct {v0, p0}, Lcom/reandroid/common/ReferenceResolver;-><init>(Lcom/reandroid/arsc/chunk/TableBlock;)V

    .line 493
    iput-object v0, p0, Lcom/reandroid/arsc/chunk/TableBlock;->referenceResolver:Lcom/reandroid/common/ReferenceResolver;

    .line 495
    :cond_0
    invoke-virtual {v0, p1, p2}, Lcom/reandroid/common/ReferenceResolver;->resolveWithConfig(ILcom/reandroid/arsc/value/ResConfig;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public resolveResourceId(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    .locals 0

    .line 286
    invoke-virtual {p0, p1, p2, p3}, Lcom/reandroid/arsc/chunk/TableBlock;->getEntries(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Iterator;

    move-result-object p0

    .line 287
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 288
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/value/Entry;

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->getResourceId()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public resolveStagedAlias(II)I
    .locals 0

    .line 707
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/TableBlock;->getStagedAlias(I)Lcom/reandroid/arsc/value/StagedAliasEntry;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 709
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/StagedAliasEntry;->getFinalizedResId()I

    move-result p0

    return p0

    :cond_0
    return p2
.end method

.method public searchResourceIdAlias(I)I
    .locals 1

    const/4 v0, 0x0

    .line 704
    invoke-virtual {p0, p1, v0}, Lcom/reandroid/arsc/chunk/TableBlock;->resolveStagedAlias(II)I

    move-result p0

    return p0
.end method

.method public setApkFile(Lcom/reandroid/arsc/ApkFile;)V
    .locals 0

    .line 586
    iput-object p1, p0, Lcom/reandroid/arsc/chunk/TableBlock;->mApkFile:Lcom/reandroid/arsc/ApkFile;

    return-void
.end method

.method public setCurrentPackage(Lcom/reandroid/arsc/chunk/PackageBlock;)V
    .locals 0

    .line 83
    iput-object p1, p0, Lcom/reandroid/arsc/chunk/TableBlock;->mCurrentPackage:Lcom/reandroid/arsc/chunk/PackageBlock;

    return-void
.end method

.method public size()I
    .locals 0

    .line 518
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->getPackageArray()Lcom/reandroid/arsc/array/PackageArray;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/array/PackageArray;->size()I

    move-result p0

    return p0
.end method

.method public sortPackages()V
    .locals 0

    .line 567
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->getPackageArray()Lcom/reandroid/arsc/array/PackageArray;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/array/PackageArray;->sort()V

    return-void
.end method

.method public bridge synthetic toJson()Lcom/reandroid/json/JSONItem;
    .locals 0

    .line 47
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->toJson()Lcom/reandroid/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method public toJson()Lcom/reandroid/json/JSONObject;
    .locals 3

    .line 785
    new-instance v0, Lcom/reandroid/json/JSONObject;

    invoke-direct {v0}, Lcom/reandroid/json/JSONObject;-><init>()V

    .line 787
    const-string v1, "arsc_lib_version"

    invoke-static {}, Lcom/reandroid/arsc/ARSCLib;->getVersion()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    .line 789
    sget-object v1, Lcom/reandroid/arsc/chunk/TableBlock;->NAME_packages:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->getPackageArray()Lcom/reandroid/arsc/array/PackageArray;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/array/PackageArray;->toJson()Lcom/reandroid/json/JSONArray;

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 836
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 837
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 838
    const-string v1, ": packages = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 839
    iget-object v1, p0, Lcom/reandroid/arsc/chunk/TableBlock;->mPackageArray:Lcom/reandroid/arsc/array/PackageArray;

    invoke-virtual {v1}, Lcom/reandroid/arsc/array/PackageArray;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 840
    const-string v1, ", size = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 841
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->getHeaderBlock()Lcom/reandroid/arsc/header/HeaderBlock;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/header/TableHeader;

    invoke-virtual {p0}, Lcom/reandroid/arsc/header/TableHeader;->getChunkSize()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 842
    const-string p0, " bytes"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 843
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public trimConfigSizes(I)V
    .locals 1

    .line 627
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/chunk/PackageBlock;

    .line 628
    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/chunk/PackageBlock;->trimConfigSizes(I)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public final writeBytes(Ljava/io/File;)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 691
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->isNull()Z

    move-result v0

    if-nez v0, :cond_1

    .line 694
    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 695
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    .line 696
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 698
    :cond_0
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 699
    invoke-super {p0, v0}, Lcom/reandroid/arsc/chunk/Chunk;->writeBytes(Ljava/io/OutputStream;)I

    move-result p0

    .line 700
    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V

    return p0

    .line 692
    :cond_1
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Can NOT save null block"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
