.class public Lcom/reandroid/dex/model/DexDirectory;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Iterable;
.implements Ljava/io/Closeable;
.implements Lcom/reandroid/dex/model/DexClassRepository;
.implements Lcom/reandroid/dex/common/FullRefresh;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Iterable<",
        "Lcom/reandroid/dex/model/DexFile;",
        ">;",
        "Ljava/io/Closeable;",
        "Lcom/reandroid/dex/model/DexClassRepository;",
        "Lcom/reandroid/dex/common/FullRefresh;"
    }
.end annotation


# instance fields
.field private final dexSourceSet:Lcom/reandroid/dex/model/DexFileSourceSet;

.field private final externalKeyReferenceList:Lcom/reandroid/utils/collection/ArrayCollection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/utils/collection/ArrayCollection<",
            "Lcom/reandroid/dex/key/KeyReference;",
            ">;"
        }
    .end annotation
.end field

.field private mTag:Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/reandroid/dex/model/DexFileSourceSet;

    invoke-direct {v0}, Lcom/reandroid/dex/model/DexFileSourceSet;-><init>()V

    iput-object v0, p0, Lcom/reandroid/dex/model/DexDirectory;->dexSourceSet:Lcom/reandroid/dex/model/DexFileSourceSet;

    new-instance v0, Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-direct {v0}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>()V

    iput-object v0, p0, Lcom/reandroid/dex/model/DexDirectory;->externalKeyReferenceList:Lcom/reandroid/utils/collection/ArrayCollection;

    return-void
.end method

.method private distributeClasses(Lcom/reandroid/dex/model/DexFile;I)I
    .locals 5

    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexFile;->getDexDirectory()Lcom/reandroid/dex/model/DexDirectory;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    invoke-virtual {v0}, Lcom/reandroid/dex/model/DexDirectory;->size()I

    move-result v3

    if-ge v1, v3, :cond_1

    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexFile;->getFirst()Lcom/reandroid/dex/model/DexLayout;

    move-result-object v3

    if-eqz v3, :cond_0

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/model/DexDirectory;->get(I)Lcom/reandroid/dex/model/DexFile;

    move-result-object v4

    invoke-virtual {v4}, Lcom/reandroid/dex/model/DexFile;->getOrCreateFirst()Lcom/reandroid/dex/model/DexLayout;

    move-result-object v4

    invoke-direct {p0, v3, v4, p2}, Lcom/reandroid/dex/model/DexDirectory;->distributeClasses(Lcom/reandroid/dex/model/DexLayout;Lcom/reandroid/dex/model/DexLayout;I)I

    move-result v3

    add-int/2addr v2, v3

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return v2
.end method

.method private distributeClasses(Lcom/reandroid/dex/model/DexLayout;Lcom/reandroid/dex/model/DexLayout;I)I
    .locals 3

    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexLayout;->getDexLayoutBlock()Lcom/reandroid/dex/sections/DexLayoutBlock;

    move-result-object p0

    invoke-virtual {p2}, Lcom/reandroid/dex/model/DexLayout;->getDexLayoutBlock()Lcom/reandroid/dex/sections/DexLayoutBlock;

    move-result-object v0

    const/4 v1, 0x0

    if-ne p0, v0, :cond_0

    return v1

    :cond_0
    sget-object p0, Lcom/reandroid/dex/sections/SectionType;->CLASS_ID:Lcom/reandroid/dex/sections/SectionType;

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/model/DexLayout;->getSection(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/Section;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/sections/Section;->getItemArray()Lcom/reandroid/dex/sections/SectionArray;

    move-result-object p0

    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexLayout;->getDexClassesCount()I

    move-result v2

    if-le v2, p3, :cond_1

    invoke-virtual {p2}, Lcom/reandroid/dex/model/DexLayout;->getDexClassesCount()I

    move-result v2

    if-ge v2, p3, :cond_1

    invoke-virtual {p0}, Lcom/reandroid/dex/sections/SectionArray;->getLast()Lcom/reandroid/arsc/base/Block;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/id/ClassId;

    if-eq v2, v0, :cond_1

    invoke-virtual {p2, v2}, Lcom/reandroid/dex/model/DexLayout;->merge(Lcom/reandroid/dex/id/ClassId;)Z

    add-int/lit8 v1, v1, 0x1

    move-object v0, v2

    goto :goto_0

    :cond_1
    return v1
.end method

.method public static fromDexFilesDirectory(Ljava/io/File;Ljava/util/function/Predicate;)Lcom/reandroid/dex/model/DexDirectory;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/util/function/Predicate<",
            "Lcom/reandroid/dex/sections/SectionType<",
            "*>;>;)",
            "Lcom/reandroid/dex/model/DexDirectory;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Lcom/reandroid/dex/model/DexDirectory;

    invoke-direct {v0}, Lcom/reandroid/dex/model/DexDirectory;-><init>()V

    invoke-virtual {v0}, Lcom/reandroid/dex/model/DexDirectory;->getDexSourceSet()Lcom/reandroid/dex/model/DexFileSourceSet;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/reandroid/dex/model/DexFileSourceSet;->setReadFilter(Ljava/util/function/Predicate;)V

    invoke-virtual {v1, p0}, Lcom/reandroid/dex/model/DexFileSourceSet;->addAll(Ljava/io/File;)V

    invoke-virtual {v0}, Lcom/reandroid/dex/model/DexDirectory;->updateDexFileList()V

    return-object v0
.end method

.method public static fromZip(Lcom/reandroid/archive/ZipEntryMap;)Lcom/reandroid/dex/model/DexDirectory;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/reandroid/dex/model/DexDirectory;->fromZip(Lcom/reandroid/archive/ZipEntryMap;Ljava/util/function/Predicate;)Lcom/reandroid/dex/model/DexDirectory;

    move-result-object p0

    return-object p0
.end method

.method public static fromZip(Lcom/reandroid/archive/ZipEntryMap;Ljava/util/function/Predicate;)Lcom/reandroid/dex/model/DexDirectory;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/archive/ZipEntryMap;",
            "Ljava/util/function/Predicate<",
            "Lcom/reandroid/dex/sections/SectionType<",
            "*>;>;)",
            "Lcom/reandroid/dex/model/DexDirectory;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Lcom/reandroid/dex/model/DexDirectory;

    invoke-direct {v0}, Lcom/reandroid/dex/model/DexDirectory;-><init>()V

    invoke-virtual {v0}, Lcom/reandroid/dex/model/DexDirectory;->getDexSourceSet()Lcom/reandroid/dex/model/DexFileSourceSet;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/reandroid/dex/model/DexFileSourceSet;->setReadFilter(Ljava/util/function/Predicate;)V

    invoke-virtual {v1, p0}, Lcom/reandroid/dex/model/DexFileSourceSet;->addAll(Lcom/reandroid/archive/ZipEntryMap;)V

    invoke-virtual {v0}, Lcom/reandroid/dex/model/DexDirectory;->updateDexFileList()V

    return-object v0
.end method

.method private getLastNonEmpty(Lcom/reandroid/dex/sections/MergeOptions;I)Lcom/reandroid/dex/model/DexFile;
    .locals 3

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexDirectory;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_0
    if-lt v0, p2, :cond_1

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/model/DexDirectory;->get(I)Lcom/reandroid/dex/model/DexFile;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/dex/model/DexFile;->getContainerBlock()Lcom/reandroid/dex/sections/DexContainerBlock;

    move-result-object v2

    invoke-interface {p1, v2}, Lcom/reandroid/dex/sections/MergeOptions;->isEmptyDexFile(Lcom/reandroid/dex/sections/DexContainerBlock;)Z

    move-result v2

    if-nez v2, :cond_0

    return-object v1

    :cond_0
    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method static synthetic lambda$readStrings$2(Lcom/reandroid/dex/sections/SectionType;)Z
    .locals 1

    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->STRING_ID:Lcom/reandroid/dex/sections/SectionType;

    if-eq p0, v0, :cond_0

    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->STRING_DATA:Lcom/reandroid/dex/sections/SectionType;

    if-eq p0, v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public static readMapList(Lcom/reandroid/archive/ZipEntryMap;)Lcom/reandroid/dex/model/DexDirectory;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-static {}, Lcom/reandroid/utils/collection/CollectionUtil;->getRejectAll()Ljava/util/function/Predicate;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/reandroid/dex/model/DexDirectory;->fromZip(Lcom/reandroid/archive/ZipEntryMap;Ljava/util/function/Predicate;)Lcom/reandroid/dex/model/DexDirectory;

    move-result-object p0

    return-object p0
.end method

.method public static readStrings(Lcom/reandroid/archive/ZipEntryMap;)Lcom/reandroid/dex/model/DexDirectory;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Lcom/reandroid/dex/model/DexDirectory$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/reandroid/dex/model/DexDirectory$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {p0, v0}, Lcom/reandroid/dex/model/DexDirectory;->fromZip(Lcom/reandroid/archive/ZipEntryMap;Ljava/util/function/Predicate;)Lcom/reandroid/dex/model/DexDirectory;

    move-result-object p0

    return-object p0
.end method

.method private renameTypeString(Lcom/reandroid/dex/id/StringId;Lcom/reandroid/dex/key/KeyPair;ZZ)Z
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/id/StringId;",
            "Lcom/reandroid/dex/key/KeyPair<",
            "Lcom/reandroid/dex/key/TypeKey;",
            "Lcom/reandroid/dex/key/TypeKey;",
            ">;ZZ)Z"
        }
    .end annotation

    invoke-virtual {p1}, Lcom/reandroid/dex/id/StringId;->getString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2}, Lcom/reandroid/dex/key/KeyPair;->getFirst()Lcom/reandroid/dex/key/Key;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {p2}, Lcom/reandroid/dex/key/KeyPair;->getSecond()Lcom/reandroid/dex/key/Key;

    move-result-object p2

    check-cast p2, Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {v0}, Lcom/reandroid/dex/key/TypeKey;->getTypeName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2}, Lcom/reandroid/dex/key/TypeKey;->getTypeName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_0

    invoke-virtual {p1, v2}, Lcom/reandroid/dex/id/StringId;->setString(Ljava/lang/String;)V

    return v4

    :cond_0
    const/16 v2, 0x24

    const/16 v3, 0x3b

    if-eqz p3, :cond_1

    invoke-virtual {v1, v3, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-virtual {p2}, Lcom/reandroid/dex/key/TypeKey;->getTypeName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2, v3, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result p3

    invoke-virtual {p0, p3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/id/StringId;->setString(Ljava/lang/String;)V

    return v4

    :cond_1
    invoke-virtual {v0}, Lcom/reandroid/dex/key/TypeKey;->getSignatureTypeName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {p2}, Lcom/reandroid/dex/key/TypeKey;->getSignatureTypeName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/id/StringId;->setString(Ljava/lang/String;)V

    return v4

    :cond_2
    invoke-virtual {v0, v4}, Lcom/reandroid/dex/key/TypeKey;->getArrayType(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-virtual {p2, v4}, Lcom/reandroid/dex/key/TypeKey;->getArrayType(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/id/StringId;->setString(Ljava/lang/String;)V

    return v4

    :cond_3
    if-eqz p3, :cond_4

    invoke-virtual {v1, v3, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_4

    invoke-virtual {p2, v4}, Lcom/reandroid/dex/key/TypeKey;->getArrayType(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2, v3, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result p3

    invoke-virtual {p0, p3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/id/StringId;->setString(Ljava/lang/String;)V

    return v4

    :cond_4
    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/key/TypeKey;->getArrayType(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_5

    invoke-virtual {p2, v1}, Lcom/reandroid/dex/key/TypeKey;->getArrayType(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/id/StringId;->setString(Ljava/lang/String;)V

    return v4

    :cond_5
    if-eqz p3, :cond_6

    invoke-virtual {v5, v3, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_6

    invoke-virtual {p2, v1}, Lcom/reandroid/dex/key/TypeKey;->getArrayType(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2, v3, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result p3

    invoke-virtual {p0, p3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/id/StringId;->setString(Ljava/lang/String;)V

    return v4

    :cond_6
    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/key/TypeKey;->getArrayType(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_7

    invoke-virtual {p2, v1}, Lcom/reandroid/dex/key/TypeKey;->getArrayType(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/id/StringId;->setString(Ljava/lang/String;)V

    return v4

    :cond_7
    if-eqz p3, :cond_8

    invoke-virtual {v5, v3, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_8

    invoke-virtual {p2, v1}, Lcom/reandroid/dex/key/TypeKey;->getArrayType(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2, v3, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result p3

    invoke-virtual {p0, p3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/id/StringId;->setString(Ljava/lang/String;)V

    return v4

    :cond_8
    if-eqz p4, :cond_b

    invoke-virtual {v0}, Lcom/reandroid/dex/key/TypeKey;->getSourceName()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    invoke-virtual {p2}, Lcom/reandroid/dex/key/TypeKey;->getSourceName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/id/StringId;->setString(Ljava/lang/String;)V

    return v4

    :cond_9
    if-eqz p3, :cond_b

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string p4, "$"

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p0, p3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_a

    invoke-virtual {p2}, Lcom/reandroid/dex/key/TypeKey;->getSourceName()Ljava/lang/String;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result p3

    invoke-virtual {p0, p3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/id/StringId;->setString(Ljava/lang/String;)V

    return v4

    :cond_a
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string p4, "."

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p0, p3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_b

    invoke-virtual {p2}, Lcom/reandroid/dex/key/TypeKey;->getSourceName()Ljava/lang/String;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result p3

    invoke-virtual {p0, p3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/id/StringId;->setString(Ljava/lang/String;)V

    return v4

    :cond_b
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public addApk(Lcom/reandroid/archive/ZipEntryMap;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, ""

    invoke-virtual {p0, p1, v0}, Lcom/reandroid/dex/model/DexDirectory;->addZip(Lcom/reandroid/archive/ZipEntryMap;Ljava/lang/String;)V

    return-void
.end method

.method public addDirectory(Ljava/io/File;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexDirectory;->getDexSourceSet()Lcom/reandroid/dex/model/DexFileSourceSet;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/model/DexFileSourceSet;->addAll(Ljava/io/File;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexDirectory;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/model/DexFile;

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/model/DexFile;->setDexDirectory(Lcom/reandroid/dex/model/DexDirectory;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public addExternalKeyReference(Lcom/reandroid/dex/key/KeyReference;)V
    .locals 1

    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/reandroid/dex/model/DexDirectory;->externalKeyReferenceList:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {v0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object p0, p0, Lcom/reandroid/dex/model/DexDirectory;->externalKeyReferenceList:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {p0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method public addFile(Ljava/io/File;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexDirectory;->getDexSourceSet()Lcom/reandroid/dex/model/DexFileSourceSet;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/model/DexFileSourceSet;->add(Ljava/io/File;)Lcom/reandroid/dex/model/DexSource;

    move-result-object v0

    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-interface {v0}, Lcom/reandroid/dex/model/DexSource;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/reandroid/dex/model/DexFile;

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/model/DexFile;->setDexDirectory(Lcom/reandroid/dex/model/DexDirectory;)V

    :cond_0
    return-void
.end method

.method public addZip(Lcom/reandroid/archive/ZipEntryMap;Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexDirectory;->getDexSourceSet()Lcom/reandroid/dex/model/DexFileSourceSet;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/reandroid/dex/model/DexFileSourceSet;->addAll(Lcom/reandroid/archive/ZipEntryMap;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexDirectory;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/reandroid/dex/model/DexFile;

    invoke-virtual {p2, p0}, Lcom/reandroid/dex/model/DexFile;->setDexDirectory(Lcom/reandroid/dex/model/DexDirectory;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public clearDuplicateData()I
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexDirectory;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/model/DexFile;

    invoke-virtual {v1}, Lcom/reandroid/dex/model/DexFile;->clearDuplicateData()I

    move-result v1

    add-int/2addr v0, v1

    goto :goto_0

    :cond_0
    return v0
.end method

.method public clearExternalTypeKeyReferences()V
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/model/DexDirectory;->externalKeyReferenceList:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->clear()V

    return-void
.end method

.method public clearUnused()I
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexDirectory;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/model/DexFile;

    invoke-virtual {v1}, Lcom/reandroid/dex/model/DexFile;->clearUnused()I

    move-result v1

    add-int/2addr v0, v1

    goto :goto_0

    :cond_0
    return v0
.end method

.method public clonedIterator()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexFile;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/reandroid/dex/model/DexDirectory;->dexSourceSet:Lcom/reandroid/dex/model/DexFileSourceSet;

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexFileSourceSet;->getClonedDexFiles()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/reandroid/dex/model/DexDirectory;->dexSourceSet:Lcom/reandroid/dex/model/DexFileSourceSet;

    invoke-virtual {v0}, Lcom/reandroid/dex/model/DexFileSourceSet;->close()V

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexDirectory;->clearExternalTypeKeyReferences()V

    return-void
.end method

.method public containsDeepSearch(Lcom/reandroid/dex/key/FieldKey;)Z
    .locals 2

    invoke-virtual {p1}, Lcom/reandroid/dex/key/FieldKey;->getDeclaring()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/model/DexDirectory;->getDexClass(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/model/DexClass;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->getOverridingAndSuperTypes()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/model/DexClass;

    invoke-virtual {v1}, Lcom/reandroid/dex/model/DexClass;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/reandroid/dex/key/FieldKey;->changeDeclaring(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/FieldKey;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/reandroid/dex/key/FieldKey;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_2
    return v0
.end method

.method public containsDeepSearch(Lcom/reandroid/dex/key/MethodKey;)Z
    .locals 3

    invoke-virtual {p1}, Lcom/reandroid/dex/key/MethodKey;->getDeclaring()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/model/DexDirectory;->getDexClass(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/model/DexClass;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/DexClass;->containsDeclaredMethod(Lcom/reandroid/dex/key/MethodKey;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    return v2

    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->getOverridingAndSuperTypes()Ljava/util/Iterator;

    move-result-object p0

    :cond_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/model/DexClass;

    invoke-virtual {v1, p1}, Lcom/reandroid/dex/model/DexClass;->containsDeclaredMethod(Lcom/reandroid/dex/key/MethodKey;)Z

    move-result v1

    if-eqz v1, :cond_2

    return v2

    :cond_3
    return v0
.end method

.method public createDefault()Lcom/reandroid/dex/model/DexFile;
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexDirectory;->getDexSourceSet()Lcom/reandroid/dex/model/DexFileSourceSet;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexDirectory;->size()I

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {v0}, Lcom/reandroid/dex/model/DexFileSourceSet;->getZipEntryMap()Lcom/reandroid/archive/ZipEntryMap;

    move-result-object v1

    if-nez v1, :cond_0

    new-instance v1, Lcom/reandroid/archive/ZipEntryMap;

    invoke-direct {v1}, Lcom/reandroid/archive/ZipEntryMap;-><init>()V

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/model/DexFileSourceSet;->setZipEntryMap(Lcom/reandroid/archive/ZipEntryMap;)V

    :cond_0
    invoke-virtual {v0}, Lcom/reandroid/dex/model/DexFileSourceSet;->createNext()Lcom/reandroid/dex/model/DexSource;

    move-result-object v0

    invoke-static {}, Lcom/reandroid/dex/model/DexFile;->createDefault()Lcom/reandroid/dex/model/DexFile;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/reandroid/dex/model/DexSource;->set(Ljava/lang/Object;)V

    invoke-virtual {v1, p0}, Lcom/reandroid/dex/model/DexFile;->setDexDirectory(Lcom/reandroid/dex/model/DexDirectory;)V

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/reandroid/dex/model/DexFile;->setSimpleName(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexDirectory;->getVersion()I

    move-result p0

    if-eqz p0, :cond_1

    invoke-virtual {v1, p0}, Lcom/reandroid/dex/model/DexFile;->setVersion(I)V

    :cond_1
    return-object v1
.end method

.method public distributeClasses(I)I
    .locals 5

    if-lez p1, :cond_4

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexDirectory;->size()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexDirectory;->getDexClassesCount()I

    move-result v2

    div-int v3, v2, v0

    :goto_0
    if-le v3, p1, :cond_2

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexDirectory;->createDefault()Lcom/reandroid/dex/model/DexFile;

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexDirectory;->size()I

    move-result v3

    if-le v3, v0, :cond_1

    div-int v0, v2, v3

    move v4, v3

    move v3, v0

    move v0, v4

    goto :goto_0

    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Failed to create next dex"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    move p1, v1

    :goto_1
    if-ge v1, v0, :cond_3

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/model/DexDirectory;->get(I)Lcom/reandroid/dex/model/DexFile;

    move-result-object v2

    invoke-direct {p0, v2, v3}, Lcom/reandroid/dex/model/DexDirectory;->distributeClasses(Lcom/reandroid/dex/model/DexFile;I)I

    move-result v2

    add-int/2addr p1, v2

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_3
    return p1

    :cond_4
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Classes per dex must be greater than zero: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public get(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/common/SectionItem;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Lcom/reandroid/dex/common/SectionItem;",
            ">(",
            "Lcom/reandroid/dex/sections/SectionType<",
            "TT1;>;",
            "Lcom/reandroid/dex/key/Key;",
            ")TT1;"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexDirectory;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/model/DexFile;

    invoke-virtual {v0, p1, p2}, Lcom/reandroid/dex/model/DexFile;->getItem(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/common/SectionItem;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public get(I)Lcom/reandroid/dex/model/DexFile;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/model/DexDirectory;->dexSourceSet:Lcom/reandroid/dex/model/DexFileSourceSet;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/DexFileSourceSet;->getDexFile(I)Lcom/reandroid/dex/model/DexFile;

    move-result-object p0

    return-object p0
.end method

.method public getClassIds()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/id/ClassId;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->CLASS_ID:Lcom/reandroid/dex/sections/SectionType;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/model/DexDirectory;->getItems(Lcom/reandroid/dex/sections/SectionType;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getDexInstructions()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexInstruction;",
            ">;"
        }
    .end annotation

    new-instance v0, Lcom/reandroid/dex/model/DexDirectory$1;

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexDirectory;->iterator()Ljava/util/Iterator;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/reandroid/dex/model/DexDirectory$1;-><init>(Lcom/reandroid/dex/model/DexDirectory;Ljava/util/Iterator;)V

    return-object v0
.end method

.method public getDexInstructionsCloned()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexInstruction;",
            ">;"
        }
    .end annotation

    new-instance v0, Lcom/reandroid/dex/model/DexDirectory$2;

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexDirectory;->clonedIterator()Ljava/util/Iterator;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/reandroid/dex/model/DexDirectory$2;-><init>(Lcom/reandroid/dex/model/DexDirectory;Ljava/util/Iterator;)V

    return-object v0
.end method

.method public getDexSourceSet()Lcom/reandroid/dex/model/DexFileSourceSet;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/model/DexDirectory;->dexSourceSet:Lcom/reandroid/dex/model/DexFileSourceSet;

    return-object p0
.end method

.method public getExternalReferences()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "+",
            "Lcom/reandroid/dex/key/KeyReference;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/reandroid/dex/model/DexDirectory;->externalKeyReferenceList:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getFirst()Lcom/reandroid/dex/model/DexFile;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/model/DexDirectory;->dexSourceSet:Lcom/reandroid/dex/model/DexFileSourceSet;

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexFileSourceSet;->getFirst()Lcom/reandroid/dex/model/DexSource;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lcom/reandroid/dex/model/DexSource;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/model/DexFile;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getLast()Lcom/reandroid/dex/model/DexFile;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/model/DexDirectory;->dexSourceSet:Lcom/reandroid/dex/model/DexFileSourceSet;

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexFileSourceSet;->getLast()Lcom/reandroid/dex/model/DexSource;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lcom/reandroid/dex/model/DexSource;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/model/DexFile;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getRootRepository()Lcom/reandroid/dex/model/DexClassRepository;
    .locals 0

    return-object p0
.end method

.method public getTag()Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/model/DexDirectory;->mTag:Ljava/lang/Object;

    return-object p0
.end method

.method public getZipEntryMap()Lcom/reandroid/archive/ZipEntryMap;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexDirectory;->getDexSourceSet()Lcom/reandroid/dex/model/DexFileSourceSet;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexFileSourceSet;->getZipEntryMap()Lcom/reandroid/archive/ZipEntryMap;

    move-result-object p0

    return-object p0
.end method

.method public indexOf(Lcom/reandroid/dex/model/DexFile;)I
    .locals 3

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexDirectory;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/model/DexDirectory;->get(I)Lcom/reandroid/dex/model/DexFile;

    move-result-object v2

    if-ne p1, v2, :cond_0

    return v1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, -0x1

    return p0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexFile;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/reandroid/dex/model/DexDirectory;->dexSourceSet:Lcom/reandroid/dex/model/DexFileSourceSet;

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexFileSourceSet;->getDexFiles()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method synthetic lambda$renameTypes$0$com-reandroid-dex-model-DexDirectory(Lcom/reandroid/dex/key/KeyPair;ZZLcom/reandroid/dex/id/StringId;)Z
    .locals 0

    invoke-virtual {p0, p4, p1, p2, p3}, Lcom/reandroid/dex/model/DexDirectory;->renameTypes(Lcom/reandroid/dex/id/StringId;Lcom/reandroid/dex/key/KeyPair;ZZ)Z

    move-result p0

    return p0
.end method

.method synthetic lambda$renameTypes$1$com-reandroid-dex-model-DexDirectory(Ljava/lang/Iterable;ZZLcom/reandroid/dex/id/StringId;)Z
    .locals 0

    invoke-virtual {p0, p4, p1, p2, p3}, Lcom/reandroid/dex/model/DexDirectory;->renameTypes(Lcom/reandroid/dex/id/StringId;Ljava/lang/Iterable;ZZ)Z

    move-result p0

    return p0
.end method

.method public merge()V
    .locals 1

    new-instance v0, Lcom/reandroid/dex/model/DexMergeOptions;

    invoke-direct {v0}, Lcom/reandroid/dex/model/DexMergeOptions;-><init>()V

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/model/DexDirectory;->merge(Lcom/reandroid/dex/sections/MergeOptions;)V

    return-void
.end method

.method public merge(Lcom/reandroid/dex/model/DexDirectory;)V
    .locals 2

    new-instance v0, Lcom/reandroid/dex/model/DexMergeOptions;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/reandroid/dex/model/DexMergeOptions;-><init>(Z)V

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/dex/model/DexDirectory;->merge(Lcom/reandroid/dex/sections/MergeOptions;Lcom/reandroid/dex/model/DexDirectory;)V

    return-void
.end method

.method public merge(Lcom/reandroid/dex/sections/MergeOptions;)V
    .locals 4

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexDirectory;->size()I

    move-result v0

    const/4 v1, 0x2

    if-ge v0, v1, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    :cond_1
    :goto_0
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/model/DexDirectory;->get(I)Lcom/reandroid/dex/model/DexFile;

    move-result-object v1

    add-int/lit8 v2, v0, 0x1

    invoke-direct {p0, p1, v2}, Lcom/reandroid/dex/model/DexDirectory;->getLastNonEmpty(Lcom/reandroid/dex/sections/MergeOptions;I)Lcom/reandroid/dex/model/DexFile;

    move-result-object v3

    if-eqz v1, :cond_2

    if-eqz v3, :cond_2

    invoke-virtual {v1, p1, v3}, Lcom/reandroid/dex/model/DexFile;->merge(Lcom/reandroid/dex/sections/MergeOptions;Lcom/reandroid/dex/model/DexFile;)Z

    move-result v1

    if-nez v1, :cond_1

    move v0, v2

    goto :goto_0

    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexDirectory;->shrink()I

    return-void
.end method

.method public merge(Lcom/reandroid/dex/sections/MergeOptions;Lcom/reandroid/dex/model/DexDirectory;)V
    .locals 4

    if-eq p2, p0, :cond_3

    invoke-interface {p1}, Lcom/reandroid/dex/sections/MergeOptions;->getMergeStartDexFile()I

    move-result v0

    move v1, v0

    :cond_0
    :goto_0
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/model/DexDirectory;->get(I)Lcom/reandroid/dex/model/DexFile;

    move-result-object v2

    const/4 v3, 0x0

    invoke-direct {p2, p1, v3}, Lcom/reandroid/dex/model/DexDirectory;->getLastNonEmpty(Lcom/reandroid/dex/sections/MergeOptions;I)Lcom/reandroid/dex/model/DexFile;

    move-result-object v3

    if-eqz v2, :cond_1

    if-eqz v3, :cond_1

    invoke-virtual {v2, p1, v3}, Lcom/reandroid/dex/model/DexFile;->merge(Lcom/reandroid/dex/sections/MergeOptions;Lcom/reandroid/dex/model/DexFile;)Z

    move-result v2

    if-nez v2, :cond_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    if-eq v1, v0, :cond_2

    invoke-interface {p1, v1}, Lcom/reandroid/dex/sections/MergeOptions;->setMergeStartDexFile(I)V

    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexDirectory;->shrink()I

    invoke-virtual {p2, p1}, Lcom/reandroid/dex/model/DexDirectory;->merge(Lcom/reandroid/dex/sections/MergeOptions;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexDirectory;->getDexSourceSet()Lcom/reandroid/dex/model/DexFileSourceSet;

    move-result-object p0

    invoke-virtual {p2}, Lcom/reandroid/dex/model/DexDirectory;->getDexSourceSet()Lcom/reandroid/dex/model/DexFileSourceSet;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/DexFileSourceSet;->merge(Lcom/reandroid/dex/model/DexFileSourceSet;)V

    return-void

    :cond_3
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Cyclic merge"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public merge(Lcom/reandroid/dex/model/DexClass;)Z
    .locals 1

    new-instance v0, Lcom/reandroid/dex/model/DexMergeOptions;

    invoke-direct {v0}, Lcom/reandroid/dex/model/DexMergeOptions;-><init>()V

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/dex/model/DexDirectory;->merge(Lcom/reandroid/dex/sections/MergeOptions;Lcom/reandroid/dex/model/DexClass;)Z

    move-result p0

    return p0
.end method

.method public merge(Lcom/reandroid/dex/sections/MergeOptions;Lcom/reandroid/dex/model/DexClass;)Z
    .locals 5

    invoke-virtual {p2, p0}, Lcom/reandroid/dex/model/DexClass;->isInSameDirectory(Lcom/reandroid/dex/model/DexDirectory;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    :cond_0
    invoke-virtual {p2}, Lcom/reandroid/dex/model/DexClass;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/model/DexDirectory;->containsClass(Lcom/reandroid/dex/key/TypeKey;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p2}, Lcom/reandroid/dex/model/DexClass;->getId()Lcom/reandroid/dex/id/ClassId;

    move-result-object p0

    invoke-interface {p1, p0}, Lcom/reandroid/dex/sections/MergeOptions;->onDuplicate(Lcom/reandroid/dex/id/ClassId;)V

    return v1

    :cond_1
    invoke-interface {p1}, Lcom/reandroid/dex/sections/MergeOptions;->getMergeStartDexFile()I

    move-result v0

    move v2, v1

    :goto_0
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexDirectory;->size()I

    move-result v3

    if-ge v0, v3, :cond_4

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/model/DexDirectory;->get(I)Lcom/reandroid/dex/model/DexFile;

    move-result-object v3

    invoke-virtual {v3, p1, p2}, Lcom/reandroid/dex/model/DexFile;->merge(Lcom/reandroid/dex/sections/MergeOptions;Lcom/reandroid/dex/model/DexClass;)Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_3

    if-eqz v2, :cond_2

    invoke-interface {p1, v0}, Lcom/reandroid/dex/sections/MergeOptions;->setMergeStartDexFile(I)V

    :cond_2
    return v4

    :cond_3
    add-int/lit8 v0, v0, 0x1

    move v2, v4

    goto :goto_0

    :cond_4
    return v1
.end method

.method public mergeAll(Lcom/reandroid/dex/sections/MergeOptions;Ljava/lang/Iterable;)I
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/sections/MergeOptions;",
            "Ljava/lang/Iterable<",
            "Lcom/reandroid/dex/model/DexClass;",
            ">;)I"
        }
    .end annotation

    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/model/DexDirectory;->mergeAll(Lcom/reandroid/dex/sections/MergeOptions;Ljava/util/Iterator;)I

    move-result p0

    return p0
.end method

.method public mergeAll(Lcom/reandroid/dex/sections/MergeOptions;Ljava/util/Iterator;)I
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/sections/MergeOptions;",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexClass;",
            ">;)I"
        }
    .end annotation

    const/4 v0, 0x0

    :cond_0
    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/model/DexClass;

    invoke-virtual {p0, p1, v1}, Lcom/reandroid/dex/model/DexDirectory;->merge(Lcom/reandroid/dex/sections/MergeOptions;Lcom/reandroid/dex/model/DexClass;)Z

    move-result v1

    if-eqz v1, :cond_0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method public modules()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexClassModule;",
            ">;"
        }
    .end annotation

    new-instance v0, Lcom/reandroid/dex/model/DexDirectory$3;

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexDirectory;->iterator()Ljava/util/Iterator;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/reandroid/dex/model/DexDirectory$3;-><init>(Lcom/reandroid/dex/model/DexDirectory;Ljava/util/Iterator;)V

    return-object v0
.end method

.method public refresh()V
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexDirectory;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/model/DexFile;

    invoke-virtual {v1, p0}, Lcom/reandroid/dex/model/DexFile;->setDexDirectory(Lcom/reandroid/dex/model/DexDirectory;)V

    invoke-virtual {v1}, Lcom/reandroid/dex/model/DexFile;->refresh()V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public refreshFull()V
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexDirectory;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/model/DexFile;

    invoke-virtual {v1, p0}, Lcom/reandroid/dex/model/DexFile;->setDexDirectory(Lcom/reandroid/dex/model/DexDirectory;)V

    invoke-virtual {v1}, Lcom/reandroid/dex/model/DexFile;->refreshFull()V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public rename(Lcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/key/TypeKey;)I
    .locals 2

    invoke-virtual {p0, p2}, Lcom/reandroid/dex/model/DexDirectory;->containsClass(Lcom/reandroid/dex/key/TypeKey;)Z

    move-result v0

    if-nez v0, :cond_1

    const/4 v0, 0x1

    invoke-virtual {p0, p1, p2, v0, v0}, Lcom/reandroid/dex/model/DexDirectory;->renameTypes(Lcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/key/TypeKey;ZZ)Ljava/util/Iterator;

    move-result-object p0

    const/4 p1, 0x0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_0
    return p1

    :cond_1
    new-instance p0, Ljava/lang/RuntimeException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Duplicate: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " --> "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public rename(Lcom/reandroid/dex/key/FieldKey;Ljava/lang/String;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/FieldKey;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/reandroid/dex/key/FieldKey;",
            ">;"
        }
    .end annotation

    invoke-virtual {p1, p2}, Lcom/reandroid/dex/key/FieldKey;->changeName(Ljava/lang/String;)Lcom/reandroid/dex/key/FieldKey;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/model/DexDirectory;->findEquivalentFields(Lcom/reandroid/dex/key/FieldKey;)Ljava/util/Iterator;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/utils/collection/ArrayCollection;->of(Ljava/util/Iterator;)Lcom/reandroid/utils/collection/ArrayCollection;

    move-result-object v0

    sget-object v1, Lcom/reandroid/dex/sections/SectionType;->FIELD_ID:Lcom/reandroid/dex/sections/SectionType;

    invoke-virtual {p0, v1, p1}, Lcom/reandroid/dex/model/DexDirectory;->getItems(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/key/Key;)Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->of(Ljava/util/Iterator;)Lcom/reandroid/utils/collection/ArrayCollection;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {}, Lcom/reandroid/utils/collection/EmptyList;->of()Lcom/reandroid/utils/collection/EmptyList;

    move-result-object p0

    return-object p0

    :cond_0
    invoke-virtual {v0}, Lcom/reandroid/utils/collection/ArrayCollection;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-virtual {p1, p2}, Lcom/reandroid/dex/key/FieldKey;->changeName(Ljava/lang/String;)Lcom/reandroid/dex/key/FieldKey;

    move-result-object p1

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/id/FieldId;

    invoke-virtual {v1}, Lcom/reandroid/dex/id/FieldId;->getKey()Lcom/reandroid/dex/key/FieldKey;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/reandroid/dex/key/FieldKey;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Duplicate: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    new-instance p1, Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->size()I

    move-result v0

    invoke-direct {p1, v0}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>(I)V

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/id/FieldId;

    invoke-virtual {v0, p2}, Lcom/reandroid/dex/id/FieldId;->setName(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/reandroid/dex/id/FieldId;->getKey()Lcom/reandroid/dex/key/FieldKey;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_3
    return-object p1

    :cond_4
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Conflicting fields: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/reandroid/utils/collection/ArrayCollection;->getFirst()Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public rename(Lcom/reandroid/dex/key/MethodKey;Ljava/lang/String;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/MethodKey;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/reandroid/dex/key/MethodKey;",
            ">;"
        }
    .end annotation

    invoke-virtual {p1, p2}, Lcom/reandroid/dex/key/MethodKey;->changeName(Ljava/lang/String;)Lcom/reandroid/dex/key/MethodKey;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/model/DexDirectory;->containsDeepSearch(Lcom/reandroid/dex/key/MethodKey;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/reandroid/utils/collection/EmptyList;->of()Lcom/reandroid/utils/collection/EmptyList;

    move-result-object p0

    return-object p0

    :cond_0
    new-instance v0, Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-direct {v0}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>()V

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/DexDirectory;->getMethodIds(Lcom/reandroid/dex/key/MethodKey;)Ljava/util/Iterator;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/reandroid/utils/collection/ArrayCollection;->addAll(Ljava/util/Iterator;)V

    invoke-virtual {v0}, Lcom/reandroid/utils/collection/ArrayCollection;->size()I

    move-result p0

    if-nez p0, :cond_1

    invoke-static {}, Lcom/reandroid/utils/collection/EmptyList;->of()Lcom/reandroid/utils/collection/EmptyList;

    move-result-object p0

    return-object p0

    :cond_1
    invoke-virtual {p1, p2}, Lcom/reandroid/dex/key/MethodKey;->changeName(Ljava/lang/String;)Lcom/reandroid/dex/key/MethodKey;

    move-result-object p0

    invoke-virtual {v0}, Lcom/reandroid/utils/collection/ArrayCollection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/id/MethodId;

    invoke-virtual {v1}, Lcom/reandroid/dex/id/MethodId;->getKey()Lcom/reandroid/dex/key/MethodKey;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/key/MethodKey;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Duplicate: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_3
    new-instance p0, Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {v0}, Lcom/reandroid/utils/collection/ArrayCollection;->size()I

    move-result p1

    invoke-direct {p0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>(I)V

    invoke-virtual {v0}, Lcom/reandroid/utils/collection/ArrayCollection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/id/MethodId;

    invoke-virtual {v0, p2}, Lcom/reandroid/dex/id/MethodId;->setName(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/reandroid/dex/id/MethodId;->getKey()Lcom/reandroid/dex/key/MethodKey;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_4
    return-object p0
.end method

.method public renameTypes(Lcom/reandroid/dex/key/KeyPair;ZZ)Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/KeyPair<",
            "Lcom/reandroid/dex/key/TypeKey;",
            "Lcom/reandroid/dex/key/TypeKey;",
            ">;ZZ)",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/id/StringId;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->STRING_ID:Lcom/reandroid/dex/sections/SectionType;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/model/DexDirectory;->getClonedItems(Lcom/reandroid/dex/sections/SectionType;)Ljava/util/Iterator;

    move-result-object v0

    new-instance v1, Lcom/reandroid/dex/model/DexDirectory$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/reandroid/dex/model/DexDirectory$$ExternalSyntheticLambda1;-><init>(Lcom/reandroid/dex/model/DexDirectory;Lcom/reandroid/dex/key/KeyPair;ZZ)V

    invoke-static {v0, v1}, Lcom/reandroid/utils/collection/FilterIterator;->of(Ljava/util/Iterator;Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public renameTypes(Lcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/key/TypeKey;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/TypeKey;",
            "Lcom/reandroid/dex/key/TypeKey;",
            ")",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/id/StringId;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x1

    invoke-virtual {p0, p1, p2, v0, v0}, Lcom/reandroid/dex/model/DexDirectory;->renameTypes(Lcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/key/TypeKey;ZZ)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public renameTypes(Lcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/key/TypeKey;ZZ)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/TypeKey;",
            "Lcom/reandroid/dex/key/TypeKey;",
            "ZZ)",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/id/StringId;",
            ">;"
        }
    .end annotation

    new-instance v0, Lcom/reandroid/dex/key/KeyPair;

    invoke-direct {v0, p1, p2}, Lcom/reandroid/dex/key/KeyPair;-><init>(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)V

    invoke-virtual {p0, v0, p3, p4}, Lcom/reandroid/dex/model/DexDirectory;->renameTypes(Lcom/reandroid/dex/key/KeyPair;ZZ)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public renameTypes(Ljava/lang/Iterable;ZZ)Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable<",
            "Lcom/reandroid/dex/key/KeyPair<",
            "Lcom/reandroid/dex/key/TypeKey;",
            "Lcom/reandroid/dex/key/TypeKey;",
            ">;>;ZZ)",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/id/StringId;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->STRING_ID:Lcom/reandroid/dex/sections/SectionType;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/model/DexDirectory;->getClonedItems(Lcom/reandroid/dex/sections/SectionType;)Ljava/util/Iterator;

    move-result-object v0

    new-instance v1, Lcom/reandroid/dex/model/DexDirectory$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/reandroid/dex/model/DexDirectory$$ExternalSyntheticLambda2;-><init>(Lcom/reandroid/dex/model/DexDirectory;Ljava/lang/Iterable;ZZ)V

    invoke-static {v0, v1}, Lcom/reandroid/utils/collection/FilterIterator;->of(Ljava/util/Iterator;Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method renameTypes(Lcom/reandroid/dex/id/StringId;Lcom/reandroid/dex/key/KeyPair;ZZ)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/id/StringId;",
            "Lcom/reandroid/dex/key/KeyPair<",
            "Lcom/reandroid/dex/key/TypeKey;",
            "Lcom/reandroid/dex/key/TypeKey;",
            ">;ZZ)Z"
        }
    .end annotation

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/reandroid/dex/model/DexDirectory;->renameTypeString(Lcom/reandroid/dex/id/StringId;Lcom/reandroid/dex/key/KeyPair;ZZ)Z

    move-result p2

    if-eqz p2, :cond_0

    invoke-virtual {p1}, Lcom/reandroid/dex/id/StringId;->getString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/reandroid/dex/key/TypeKey;->create(Ljava/lang/String;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/DexDirectory;->getDexClass(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/model/DexClass;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->fixDalvikInnerClassName()V

    :cond_0
    return p2
.end method

.method renameTypes(Lcom/reandroid/dex/id/StringId;Ljava/lang/Iterable;ZZ)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/id/StringId;",
            "Ljava/lang/Iterable<",
            "Lcom/reandroid/dex/key/KeyPair<",
            "Lcom/reandroid/dex/key/TypeKey;",
            "Lcom/reandroid/dex/key/TypeKey;",
            ">;>;ZZ)Z"
        }
    .end annotation

    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/key/KeyPair;

    invoke-virtual {p0, p1, v0, p3, p4}, Lcom/reandroid/dex/model/DexDirectory;->renameTypes(Lcom/reandroid/dex/id/StringId;Lcom/reandroid/dex/key/KeyPair;ZZ)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public replace(Lcom/reandroid/dex/key/FieldKey;Ljava/lang/String;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/FieldKey;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/reandroid/dex/key/FieldKey;",
            ">;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/model/DexDirectory;->rename(Lcom/reandroid/dex/key/FieldKey;Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    return-object v0

    :cond_0
    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->FIELD_ID:Lcom/reandroid/dex/sections/SectionType;

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/dex/model/DexDirectory;->getItems(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/key/Key;)Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/collection/CollectionUtil;->toList(Ljava/util/Iterator;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p1

    if-nez p1, :cond_1

    invoke-static {}, Lcom/reandroid/utils/collection/EmptyList;->of()Lcom/reandroid/utils/collection/EmptyList;

    move-result-object p0

    return-object p0

    :cond_1
    new-instance v0, Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-direct {v0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>(I)V

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/reandroid/dex/id/FieldId;

    invoke-virtual {p1, p2}, Lcom/reandroid/dex/id/FieldId;->setName(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/reandroid/dex/id/FieldId;->getKey()Lcom/reandroid/dex/key/FieldKey;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method public replace(Lcom/reandroid/dex/key/MethodKey;Ljava/lang/String;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/MethodKey;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/reandroid/dex/key/MethodKey;",
            ">;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/model/DexDirectory;->rename(Lcom/reandroid/dex/key/MethodKey;Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    return-object v0

    :cond_0
    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->METHOD_ID:Lcom/reandroid/dex/sections/SectionType;

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/dex/model/DexDirectory;->getItems(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/key/Key;)Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/collection/CollectionUtil;->toList(Ljava/util/Iterator;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p1

    if-nez p1, :cond_1

    invoke-static {}, Lcom/reandroid/utils/collection/EmptyList;->of()Lcom/reandroid/utils/collection/EmptyList;

    move-result-object p0

    return-object p0

    :cond_1
    new-instance v0, Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-direct {v0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>(I)V

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/reandroid/dex/id/MethodId;

    invoke-virtual {p1, p2}, Lcom/reandroid/dex/id/MethodId;->setName(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/reandroid/dex/id/MethodId;->getKey()Lcom/reandroid/dex/key/MethodKey;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method public save()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object p0, p0, Lcom/reandroid/dex/model/DexDirectory;->dexSourceSet:Lcom/reandroid/dex/model/DexFileSourceSet;

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexFileSourceSet;->saveAll()V

    return-void
.end method

.method public save(Ljava/io/File;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object p0, p0, Lcom/reandroid/dex/model/DexDirectory;->dexSourceSet:Lcom/reandroid/dex/model/DexFileSourceSet;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/DexFileSourceSet;->saveAll(Ljava/io/File;)V

    return-void
.end method

.method public setTag(Ljava/lang/Object;)V
    .locals 0

    iput-object p1, p0, Lcom/reandroid/dex/model/DexDirectory;->mTag:Ljava/lang/Object;

    return-void
.end method

.method public setZipEntryMap(Lcom/reandroid/archive/ZipEntryMap;)V
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexDirectory;->getDexSourceSet()Lcom/reandroid/dex/model/DexFileSourceSet;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/DexFileSourceSet;->setZipEntryMap(Lcom/reandroid/archive/ZipEntryMap;)V

    return-void
.end method

.method public size()I
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/model/DexDirectory;->dexSourceSet:Lcom/reandroid/dex/model/DexFileSourceSet;

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexFileSourceSet;->size()I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "DexFiles = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexDirectory;->size()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public updateDexFileList()V
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexDirectory;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/model/DexFile;

    invoke-virtual {v1, p0}, Lcom/reandroid/dex/model/DexFile;->setDexDirectory(Lcom/reandroid/dex/model/DexDirectory;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public writeSmali(Lcom/reandroid/dex/smali/SmaliWriter;Ljava/io/File;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->getWriterSetting()Lcom/reandroid/dex/smali/SmaliWriterSetting;

    move-result-object p1

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexDirectory;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/model/DexFile;

    new-instance v1, Ljava/io/File;

    invoke-virtual {v0}, Lcom/reandroid/dex/model/DexFile;->buildSmaliDirectoryName()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, p2, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0, p1, v1}, Lcom/reandroid/dex/model/DexFile;->writeSmali(Lcom/reandroid/dex/smali/SmaliWriterSetting;Ljava/io/File;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public writeSmali(Lcom/reandroid/dex/smali/SmaliWriterSetting;Ljava/io/File;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0}, Lcom/reandroid/dex/model/DexDirectory;->writeSmali(Lcom/reandroid/dex/smali/SmaliWriterSetting;Ljava/io/File;Ljava/util/function/Predicate;)V

    return-void
.end method

.method public writeSmali(Lcom/reandroid/dex/smali/SmaliWriterSetting;Ljava/io/File;Ljava/util/function/Predicate;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/smali/SmaliWriterSetting;",
            "Ljava/io/File;",
            "Ljava/util/function/Predicate<",
            "-",
            "Lcom/reandroid/dex/model/DexFile;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexDirectory;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/model/DexFile;

    if-eqz p3, :cond_1

    invoke-interface {p3, v0}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    :cond_1
    new-instance v1, Ljava/io/File;

    invoke-virtual {v0}, Lcom/reandroid/dex/model/DexFile;->buildSmaliDirectoryName()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, p2, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0, p1, v1}, Lcom/reandroid/dex/model/DexFile;->writeSmali(Lcom/reandroid/dex/smali/SmaliWriterSetting;Ljava/io/File;)V

    goto :goto_0

    :cond_2
    return-void
.end method
