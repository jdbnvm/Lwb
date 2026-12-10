.class public Lcom/reandroid/arsc/chunk/PackageBlock;
.super Lcom/reandroid/arsc/chunk/Chunk;
.source "PackageBlock.java"

# interfaces
.implements Lcom/reandroid/arsc/chunk/ParentChunk;
.implements Lcom/reandroid/json/JSONConvert;
.implements Ljava/lang/Comparable;
.implements Lcom/reandroid/arsc/model/ResourceLibrary;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/reandroid/arsc/chunk/PackageBlock$PublicXmlParser;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/arsc/chunk/Chunk<",
        "Lcom/reandroid/arsc/header/PackageHeader;",
        ">;",
        "Lcom/reandroid/arsc/chunk/ParentChunk;",
        "Lcom/reandroid/json/JSONConvert<",
        "Lcom/reandroid/json/JSONObject;",
        ">;",
        "Ljava/lang/Comparable<",
        "Lcom/reandroid/arsc/chunk/PackageBlock;",
        ">;",
        "Lcom/reandroid/arsc/model/ResourceLibrary;"
    }
.end annotation


# static fields
.field public static final ATTR_id:Ljava/lang/String;

.field public static final ATTR_name:Ljava/lang/String;

.field public static final ATTR_package:Ljava/lang/String;

.field public static final ATTR_type:Ljava/lang/String;

.field public static final DIRECTORY_NAME_PREFIX:Ljava/lang/String;

.field public static final EMPTY_PACKAGE_NAME:Ljava/lang/String;

.field public static final JSON_FILE_NAME:Ljava/lang/String;

.field public static final NAME_libraries:Ljava/lang/String;

.field public static final NAME_overlaybles:Ljava/lang/String;

.field public static final NAME_package_id:Ljava/lang/String;

.field public static final NAME_package_name:Ljava/lang/String;

.field private static final NAME_specs:Ljava/lang/String;

.field public static final NAME_staged_aliases:Ljava/lang/String;

.field public static final PUBLIC_XML:Ljava/lang/String;

.field public static final RES_DIRECTORY_NAME:Ljava/lang/String;

.field public static final TAG_public:Ljava/lang/String;

.field public static final TAG_resources:Ljava/lang/String;

.field public static final VALUES_DIRECTORY_NAME:Ljava/lang/String;


# instance fields
.field private final mBody:Lcom/reandroid/arsc/container/PackageBody;

.field private mHasValidPrefix:Z

.field private mPrefix:Ljava/lang/String;

.field private final mSpecStringPool:Lcom/reandroid/arsc/pool/SpecStringPool;

.field private mTag:Ljava/lang/Object;

.field private final mTypeStringPool:Lcom/reandroid/arsc/pool/TypeStringPool;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1060
    const-string v0, "package_id"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/chunk/PackageBlock;->NAME_package_id:Ljava/lang/String;

    .line 1061
    const-string v0, "package_name"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/chunk/PackageBlock;->NAME_package_name:Ljava/lang/String;

    .line 1062
    const-string v0, "specs"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/chunk/PackageBlock;->NAME_specs:Ljava/lang/String;

    .line 1063
    const-string v0, "libraries"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/chunk/PackageBlock;->NAME_libraries:Ljava/lang/String;

    .line 1064
    const-string v0, "staged_aliases"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/chunk/PackageBlock;->NAME_staged_aliases:Ljava/lang/String;

    .line 1065
    const-string v0, "overlaybles"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/chunk/PackageBlock;->NAME_overlaybles:Ljava/lang/String;

    .line 1067
    const-string v0, "package.json"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/chunk/PackageBlock;->JSON_FILE_NAME:Ljava/lang/String;

    .line 1068
    const-string v0, "package_"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/chunk/PackageBlock;->DIRECTORY_NAME_PREFIX:Ljava/lang/String;

    .line 1069
    const-string v0, "res"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/chunk/PackageBlock;->RES_DIRECTORY_NAME:Ljava/lang/String;

    .line 1070
    const-string v0, "values"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/chunk/PackageBlock;->VALUES_DIRECTORY_NAME:Ljava/lang/String;

    .line 1072
    const-string v0, "public.xml"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/chunk/PackageBlock;->PUBLIC_XML:Ljava/lang/String;

    .line 1074
    const-string v0, "public"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/chunk/PackageBlock;->TAG_public:Ljava/lang/String;

    .line 1075
    const-string v0, "resources"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/chunk/PackageBlock;->TAG_resources:Ljava/lang/String;

    .line 1076
    const-string v0, "package"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/chunk/PackageBlock;->ATTR_package:Ljava/lang/String;

    .line 1077
    const-string v0, "id"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/chunk/PackageBlock;->ATTR_id:Ljava/lang/String;

    .line 1078
    const-string v0, "type"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/chunk/PackageBlock;->ATTR_type:Ljava/lang/String;

    .line 1079
    const-string v0, "name"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/chunk/PackageBlock;->ATTR_name:Ljava/lang/String;

    .line 1081
    const-string v0, "empty-package"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/chunk/PackageBlock;->EMPTY_PACKAGE_NAME:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 3

    .line 86
    new-instance v0, Lcom/reandroid/arsc/header/PackageHeader;

    invoke-direct {v0}, Lcom/reandroid/arsc/header/PackageHeader;-><init>()V

    const/4 v1, 0x3

    invoke-direct {p0, v0, v1}, Lcom/reandroid/arsc/chunk/Chunk;-><init>(Lcom/reandroid/arsc/header/HeaderBlock;I)V

    .line 87
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getHeaderBlock()Lcom/reandroid/arsc/header/HeaderBlock;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/header/PackageHeader;

    .line 89
    new-instance v1, Lcom/reandroid/arsc/pool/TypeStringPool;

    const/4 v2, 0x0

    invoke-virtual {v0}, Lcom/reandroid/arsc/header/PackageHeader;->getTypeIdOffsetItem()Lcom/reandroid/arsc/item/IntegerItem;

    move-result-object v0

    invoke-direct {v1, v2, v0}, Lcom/reandroid/arsc/pool/TypeStringPool;-><init>(ZLcom/reandroid/arsc/item/IntegerItem;)V

    iput-object v1, p0, Lcom/reandroid/arsc/chunk/PackageBlock;->mTypeStringPool:Lcom/reandroid/arsc/pool/TypeStringPool;

    .line 90
    new-instance v0, Lcom/reandroid/arsc/pool/SpecStringPool;

    const/4 v2, 0x1

    invoke-direct {v0, v2}, Lcom/reandroid/arsc/pool/SpecStringPool;-><init>(Z)V

    iput-object v0, p0, Lcom/reandroid/arsc/chunk/PackageBlock;->mSpecStringPool:Lcom/reandroid/arsc/pool/SpecStringPool;

    .line 92
    new-instance v2, Lcom/reandroid/arsc/container/PackageBody;

    invoke-direct {v2}, Lcom/reandroid/arsc/container/PackageBody;-><init>()V

    iput-object v2, p0, Lcom/reandroid/arsc/chunk/PackageBlock;->mBody:Lcom/reandroid/arsc/container/PackageBody;

    .line 94
    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/chunk/PackageBlock;->addChild(Lcom/reandroid/arsc/base/Block;)V

    .line 95
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/PackageBlock;->addChild(Lcom/reandroid/arsc/base/Block;)V

    .line 96
    invoke-virtual {p0, v2}, Lcom/reandroid/arsc/chunk/PackageBlock;->addChild(Lcom/reandroid/arsc/base/Block;)V

    return-void
.end method

.method public static changePackageId(Lcom/reandroid/arsc/value/ValueItem;II)V
    .locals 1

    .line 828
    instance-of v0, p0, Lcom/reandroid/arsc/value/AttributeValue;

    if-eqz v0, :cond_0

    .line 829
    move-object v0, p0

    check-cast v0, Lcom/reandroid/arsc/value/AttributeValue;

    invoke-static {p1, p2, v0}, Lcom/reandroid/arsc/chunk/PackageBlock;->changePackageIdName(IILcom/reandroid/arsc/value/AttributeValue;)V

    .line 831
    :cond_0
    invoke-static {p1, p2, p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->changePackageIdValue(IILcom/reandroid/arsc/value/ValueItem;)V

    return-void
.end method

.method private static changePackageIdName(IILcom/reandroid/arsc/value/AttributeValue;)V
    .locals 2

    .line 834
    invoke-virtual {p2}, Lcom/reandroid/arsc/value/AttributeValue;->getNameId()I

    move-result v0

    .line 835
    invoke-static {v0}, Lcom/reandroid/arsc/chunk/PackageBlock;->isResourceId(I)Z

    move-result v1

    if-eqz v1, :cond_0

    shr-int/lit8 v1, v0, 0x18

    and-int/lit16 v1, v1, 0xff

    if-eq v1, p0, :cond_1

    :cond_0
    return-void

    :cond_1
    const p0, 0xffffff

    and-int/2addr v0, p0

    shl-int/lit8 p1, p1, 0x18

    or-int/2addr p1, v0

    .line 845
    invoke-virtual {p2, p1}, Lcom/reandroid/arsc/value/AttributeValue;->setNameId(I)V

    return-void
.end method

.method private static changePackageIdValue(IILcom/reandroid/arsc/value/ValueItem;)V
    .locals 2

    .line 848
    invoke-virtual {p2}, Lcom/reandroid/arsc/value/ValueItem;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 849
    invoke-virtual {v0}, Lcom/reandroid/arsc/value/ValueType;->isReference()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 852
    invoke-virtual {p2}, Lcom/reandroid/arsc/value/ValueItem;->getData()I

    move-result v0

    .line 853
    invoke-static {v0}, Lcom/reandroid/arsc/chunk/PackageBlock;->isResourceId(I)Z

    move-result v1

    if-eqz v1, :cond_0

    shr-int/lit8 v1, v0, 0x18

    and-int/lit16 v1, v1, 0xff

    if-ne v1, p0, :cond_0

    const p0, 0xffffff

    and-int/2addr v0, p0

    shl-int/lit8 p1, p1, 0x18

    or-int/2addr p1, v0

    .line 863
    invoke-virtual {p2, p1}, Lcom/reandroid/arsc/value/ValueItem;->setData(I)V

    :cond_0
    return-void
.end method

.method public static createEmptyPackage(Lcom/reandroid/arsc/chunk/TableBlock;)Lcom/reandroid/arsc/chunk/PackageBlock;
    .locals 1

    .line 1002
    new-instance v0, Lcom/reandroid/arsc/chunk/PackageBlock$4;

    invoke-direct {v0, p0}, Lcom/reandroid/arsc/chunk/PackageBlock$4;-><init>(Lcom/reandroid/arsc/chunk/TableBlock;)V

    .line 1056
    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->setParent(Lcom/reandroid/arsc/base/Block;)V

    return-object v0
.end method

.method private getAttrSpecs()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/container/SpecTypePair;",
            ">;"
        }
    .end annotation

    .line 579
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getSpecTypePairArray()Lcom/reandroid/arsc/array/SpecTypePairArray;

    move-result-object v0

    new-instance v1, Lcom/reandroid/arsc/chunk/PackageBlock$3;

    invoke-direct {v1, p0}, Lcom/reandroid/arsc/chunk/PackageBlock$3;-><init>(Lcom/reandroid/arsc/chunk/PackageBlock;)V

    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/array/SpecTypePairArray;->iterator(Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method private getIdSpecs()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/container/SpecTypePair;",
            ">;"
        }
    .end annotation

    .line 587
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getSpecTypePairArray()Lcom/reandroid/arsc/array/SpecTypePairArray;

    move-result-object p0

    new-instance v0, Lcom/reandroid/arsc/chunk/PackageBlock$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/reandroid/arsc/chunk/PackageBlock$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/array/SpecTypePairArray;->iterator(Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method private isAndroid()Z
    .locals 2

    .line 478
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getId()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    sget-object v0, Lcom/reandroid/arsc/model/ResourceLibrary;->PREFIX_ANDROID:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    return v1

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static isPackageId(I)Z
    .locals 2

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    if-lez p0, :cond_1

    const/16 v1, 0xff

    if-gt p0, v1, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    return v0
.end method

.method public static isResourceId(I)Z
    .locals 2

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    const/high16 v1, 0xff0000

    and-int/2addr v1, p0

    if-eqz v1, :cond_1

    const/high16 v1, -0x1000000

    and-int/2addr p0, v1

    if-eqz p0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    return v0
.end method

.method static synthetic lambda$getIdSpecs$0(Lcom/reandroid/arsc/container/SpecTypePair;)Z
    .locals 0

    if-eqz p0, :cond_0

    .line 588
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/SpecTypePair;->isTypeId()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private mergeWithName(Lcom/reandroid/arsc/refactor/ResourceMergeOption;Lcom/reandroid/arsc/value/Entry;)Lcom/reandroid/arsc/value/Entry;
    .locals 3

    .line 779
    invoke-virtual {p2}, Lcom/reandroid/arsc/value/Entry;->getResConfig()Lcom/reandroid/arsc/value/ResConfig;

    move-result-object v0

    invoke-virtual {p2}, Lcom/reandroid/arsc/value/Entry;->getTypeName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2}, Lcom/reandroid/arsc/value/Entry;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/reandroid/arsc/chunk/PackageBlock;->getOrCreate(Lcom/reandroid/arsc/value/ResConfig;Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/value/Entry;

    move-result-object p0

    .line 780
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/value/Entry;->mergeWithName(Lcom/reandroid/arsc/refactor/ResourceMergeOption;Lcom/reandroid/arsc/value/Entry;)V

    return-object p0
.end method

.method private refreshSpecStringCount()V
    .locals 1

    .line 620
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getHeaderBlock()Lcom/reandroid/arsc/header/HeaderBlock;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/header/PackageHeader;

    invoke-virtual {v0}, Lcom/reandroid/arsc/header/PackageHeader;->getSpecStringPoolCount()Lcom/reandroid/arsc/item/IntegerItem;

    move-result-object v0

    iget-object p0, p0, Lcom/reandroid/arsc/chunk/PackageBlock;->mSpecStringPool:Lcom/reandroid/arsc/pool/SpecStringPool;

    invoke-virtual {p0}, Lcom/reandroid/arsc/pool/SpecStringPool;->size()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/item/IntegerItem;->set(I)V

    return-void
.end method

.method private refreshSpecStringPoolOffset()V
    .locals 1

    .line 616
    iget-object v0, p0, Lcom/reandroid/arsc/chunk/PackageBlock;->mSpecStringPool:Lcom/reandroid/arsc/pool/SpecStringPool;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/PackageBlock;->countUpTo(Lcom/reandroid/arsc/base/Block;)I

    move-result v0

    .line 617
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getHeaderBlock()Lcom/reandroid/arsc/header/HeaderBlock;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/header/PackageHeader;

    invoke-virtual {p0}, Lcom/reandroid/arsc/header/PackageHeader;->getSpecStringPoolOffset()Lcom/reandroid/arsc/item/IntegerItem;

    move-result-object p0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/item/IntegerItem;->set(I)V

    return-void
.end method

.method private refreshTypeStringPoolCount()V
    .locals 1

    .line 613
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getHeaderBlock()Lcom/reandroid/arsc/header/HeaderBlock;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/header/PackageHeader;

    invoke-virtual {v0}, Lcom/reandroid/arsc/header/PackageHeader;->getTypeStringPoolCount()Lcom/reandroid/arsc/item/IntegerItem;

    move-result-object v0

    iget-object p0, p0, Lcom/reandroid/arsc/chunk/PackageBlock;->mTypeStringPool:Lcom/reandroid/arsc/pool/TypeStringPool;

    invoke-virtual {p0}, Lcom/reandroid/arsc/pool/TypeStringPool;->size()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/item/IntegerItem;->set(I)V

    return-void
.end method

.method private refreshTypeStringPoolOffset()V
    .locals 1

    .line 609
    iget-object v0, p0, Lcom/reandroid/arsc/chunk/PackageBlock;->mTypeStringPool:Lcom/reandroid/arsc/pool/TypeStringPool;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/PackageBlock;->countUpTo(Lcom/reandroid/arsc/base/Block;)I

    move-result v0

    .line 610
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getHeaderBlock()Lcom/reandroid/arsc/header/HeaderBlock;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/header/PackageHeader;

    invoke-virtual {p0}, Lcom/reandroid/arsc/header/PackageHeader;->getTypeStringPoolOffset()Lcom/reandroid/arsc/item/IntegerItem;

    move-result-object p0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/item/IntegerItem;->set(I)V

    return-void
.end method

.method public static replacePackageId(III)I
    .locals 1

    .line 867
    invoke-static {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->isResourceId(I)Z

    move-result v0

    if-eqz v0, :cond_0

    shr-int/lit8 v0, p0, 0x18

    and-int/lit16 v0, v0, 0xff

    if-eq v0, p1, :cond_1

    :cond_0
    return p0

    :cond_1
    const p1, 0xffffff

    and-int/2addr p0, p1

    shl-int/lit8 p2, p2, 0x18

    or-int/2addr p2, p0

    return p2
.end method

.method private serializePublicXmlTypes(Lorg/xmlpull/v1/XmlSerializer;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 658
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getSpecTypePairs()Ljava/util/Iterator;

    move-result-object p0

    .line 659
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 660
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/container/SpecTypePair;

    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/container/SpecTypePair;->serializePublicXml(Lorg/xmlpull/v1/XmlSerializer;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private writePackageInfo(Lorg/xmlpull/v1/XmlSerializer;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 664
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getName()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 666
    sget-object v2, Lcom/reandroid/arsc/chunk/PackageBlock;->ATTR_package:Ljava/lang/String;

    invoke-interface {p1, v1, v2, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 668
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getId()I

    move-result v0

    if-eqz v0, :cond_1

    .line 670
    sget-object v2, Lcom/reandroid/arsc/chunk/PackageBlock;->ATTR_id:Ljava/lang/String;

    int-to-byte v0, v0

    invoke-static {v0}, Lcom/reandroid/utils/HexUtil;->toHex2(B)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v1, v2, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 672
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object p0

    if-eqz p0, :cond_2

    .line 673
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->isNull()Z

    move-result p0

    if-eqz p0, :cond_2

    .line 674
    sget-object p0, Lcom/reandroid/arsc/chunk/TableBlock;->ATTR_null_table:Ljava/lang/String;

    const-string v0, "true"

    invoke-interface {p1, v1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    :cond_2
    return-void
.end method


# virtual methods
.method public addLibrary(Lcom/reandroid/arsc/chunk/LibraryBlock;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 542
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/LibraryBlock;->getLibraryInfoArray()Lcom/reandroid/arsc/array/LibraryInfoArray;

    move-result-object p1

    invoke-virtual {p1}, Lcom/reandroid/arsc/array/LibraryInfoArray;->listItems()Ljava/lang/Iterable;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/value/LibraryInfo;

    .line 543
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/PackageBlock;->addLibraryInfo(Lcom/reandroid/arsc/value/LibraryInfo;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public addLibraryInfo(Lcom/reandroid/arsc/value/LibraryInfo;)V
    .locals 0

    .line 547
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getLibraryBlock()Lcom/reandroid/arsc/chunk/LibraryBlock;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/LibraryBlock;->addLibraryInfo(Lcom/reandroid/arsc/value/LibraryInfo;)V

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

    .line 109
    new-instance v0, Lcom/reandroid/utils/collection/MergingIterator;

    new-instance v1, Lcom/reandroid/utils/collection/ComputeIterator;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getSpecTypePairs()Ljava/util/Iterator;

    move-result-object p0

    new-instance v2, Lcom/reandroid/arsc/chunk/PackageBlock$$ExternalSyntheticLambda1;

    invoke-direct {v2}, Lcom/reandroid/arsc/chunk/PackageBlock$$ExternalSyntheticLambda1;-><init>()V

    invoke-direct {v1, p0, v2}, Lcom/reandroid/utils/collection/ComputeIterator;-><init>(Ljava/util/Iterator;Ljava/util/function/Function;)V

    invoke-direct {v0, v1}, Lcom/reandroid/utils/collection/MergingIterator;-><init>(Ljava/util/Iterator;)V

    return-object v0
.end method

.method public buildDecodeDirectoryName()Ljava/lang/String;
    .locals 6

    .line 221
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 223
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/TableBlock;->size()I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 225
    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lcom/reandroid/arsc/chunk/PackageBlock;->DIRECTORY_NAME_PREFIX:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getIndex()I

    move-result p0

    add-int/lit8 p0, p0, 0x1

    int-to-long v2, p0

    int-to-long v4, v0

    invoke-static {v2, v3, v4, v5}, Lcom/reandroid/utils/StringsUtil;->formatNumber(JJ)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public changePackageId(II)V
    .locals 2

    .line 99
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->allValues()Ljava/util/Iterator;

    move-result-object v0

    .line 100
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 101
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/value/ValueItem;

    .line 102
    invoke-static {v1, p1, p2}, Lcom/reandroid/arsc/chunk/PackageBlock;->changePackageId(Lcom/reandroid/arsc/value/ValueItem;II)V

    goto :goto_0

    .line 104
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getId()I

    move-result v0

    if-ne p1, v0, :cond_1

    .line 105
    invoke-virtual {p0, p2}, Lcom/reandroid/arsc/chunk/PackageBlock;->setId(I)V

    :cond_1
    return-void
.end method

.method public compareTo(Lcom/reandroid/arsc/chunk/PackageBlock;)I
    .locals 0

    .line 786
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getId()I

    move-result p0

    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/PackageBlock;->getId()I

    move-result p1

    invoke-static {p0, p1}, Ljava/lang/Integer;->compare(II)I

    move-result p0

    return p0
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 69
    check-cast p1, Lcom/reandroid/arsc/chunk/PackageBlock;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/PackageBlock;->compareTo(Lcom/reandroid/arsc/chunk/PackageBlock;)I

    move-result p0

    return p0
.end method

.method public destroy()V
    .locals 1

    .line 292
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getPackageBody()Lcom/reandroid/arsc/container/PackageBody;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/container/PackageBody;->destroy()V

    .line 293
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getTypeStringPool()Lcom/reandroid/arsc/pool/TypeStringPool;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/pool/TypeStringPool;->clear()V

    .line 294
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getSpecStringPool()Lcom/reandroid/arsc/pool/SpecStringPool;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/pool/SpecStringPool;->clear()V

    const/4 v0, 0x0

    .line 295
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/PackageBlock;->setId(I)V

    .line 296
    const-string v0, ""

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/PackageBlock;->setName(Ljava/lang/String;)V

    return-void
.end method

.method public bridge synthetic fromJson(Lcom/reandroid/json/JSONItem;)V
    .locals 0

    .line 69
    check-cast p1, Lcom/reandroid/json/JSONObject;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/PackageBlock;->fromJson(Lcom/reandroid/json/JSONObject;)V

    return-void
.end method

.method public fromJson(Lcom/reandroid/json/JSONObject;)V
    .locals 3

    .line 718
    sget-object v0, Lcom/reandroid/arsc/chunk/PackageBlock;->NAME_package_id:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Lcom/reandroid/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    if-eqz v0, :cond_0

    .line 720
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/PackageBlock;->setId(I)V

    .line 722
    :cond_0
    sget-object v0, Lcom/reandroid/arsc/chunk/PackageBlock;->NAME_package_name:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Lcom/reandroid/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 724
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/PackageBlock;->setName(Ljava/lang/String;)V

    .line 726
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getSpecTypePairArray()Lcom/reandroid/arsc/array/SpecTypePairArray;

    move-result-object v0

    sget-object v1, Lcom/reandroid/arsc/chunk/PackageBlock;->NAME_specs:Ljava/lang/String;

    invoke-virtual {p1, v1}, Lcom/reandroid/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lcom/reandroid/json/JSONArray;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/array/SpecTypePairArray;->fromJson(Lcom/reandroid/json/JSONArray;)V

    .line 727
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getLibraryBlock()Lcom/reandroid/arsc/chunk/LibraryBlock;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/LibraryBlock;->getLibraryInfoArray()Lcom/reandroid/arsc/array/LibraryInfoArray;

    move-result-object v0

    .line 728
    sget-object v1, Lcom/reandroid/arsc/chunk/PackageBlock;->NAME_libraries:Ljava/lang/String;

    invoke-virtual {p1, v1}, Lcom/reandroid/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lcom/reandroid/json/JSONArray;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/array/LibraryInfoArray;->fromJson(Lcom/reandroid/json/JSONArray;)V

    .line 729
    sget-object v0, Lcom/reandroid/arsc/chunk/PackageBlock;->NAME_staged_aliases:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/reandroid/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 730
    new-instance v1, Lcom/reandroid/arsc/chunk/StagedAlias;

    invoke-direct {v1}, Lcom/reandroid/arsc/chunk/StagedAlias;-><init>()V

    .line 731
    invoke-virtual {v1}, Lcom/reandroid/arsc/chunk/StagedAlias;->getStagedAliasEntryArray()Lcom/reandroid/arsc/array/StagedAliasEntryArray;

    move-result-object v2

    .line 732
    invoke-virtual {p1, v0}, Lcom/reandroid/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lcom/reandroid/json/JSONArray;

    move-result-object v0

    invoke-virtual {v2, v0}, Lcom/reandroid/arsc/array/StagedAliasEntryArray;->fromJson(Lcom/reandroid/json/JSONArray;)V

    .line 733
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getStagedAliasList()Lcom/reandroid/arsc/list/StagedAliasList;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/list/StagedAliasList;->add(Lcom/reandroid/arsc/base/Block;)Z

    .line 735
    :cond_2
    sget-object v0, Lcom/reandroid/arsc/chunk/PackageBlock;->NAME_overlaybles:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/reandroid/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 736
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getOverlayableList()Lcom/reandroid/arsc/list/OverlayableList;

    move-result-object p0

    invoke-virtual {p1, v0}, Lcom/reandroid/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lcom/reandroid/json/JSONArray;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/list/OverlayableList;->fromJson(Lcom/reandroid/json/JSONArray;)V

    :cond_3
    return-void
.end method

.method public getAnyEntry(I)Lcom/reandroid/arsc/value/Entry;
    .locals 2

    shr-int/lit8 v0, p1, 0x18

    and-int/lit16 v0, v0, 0xff

    .line 561
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getId()I

    move-result v1

    if-eq v0, v1, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    shr-int/lit8 v0, p1, 0x10

    and-int/lit16 v0, v0, 0xff

    int-to-byte v0, v0

    const v1, 0xffff

    and-int/2addr p1, v1

    int-to-short p1, p1

    .line 566
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getSpecTypePairArray()Lcom/reandroid/arsc/array/SpecTypePairArray;

    move-result-object p0

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/arsc/array/SpecTypePairArray;->getAnyEntry(BS)Lcom/reandroid/arsc/value/Entry;

    move-result-object p0

    return-object p0
.end method

.method public getAttrResource(Ljava/lang/String;)Lcom/reandroid/arsc/model/ResourceEntry;
    .locals 1

    .line 179
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getAttrSpecs()Ljava/util/Iterator;

    move-result-object p0

    .line 180
    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 181
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/container/SpecTypePair;

    .line 182
    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/container/SpecTypePair;->getResource(Ljava/lang/String;)Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    :cond_1
    const/4 p0, 0x0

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

    .line 325
    invoke-virtual {p0, p1, v0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getEntries(IZ)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getEntries(II)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/value/Entry;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x1

    .line 335
    invoke-virtual {p0, p1, p2, v0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getEntries(IIZ)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getEntries(IIZ)Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IIZ)",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/value/Entry;",
            ">;"
        }
    .end annotation

    .line 338
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/PackageBlock;->getSpecTypePair(I)Lcom/reandroid/arsc/container/SpecTypePair;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 340
    invoke-virtual {p0, p2, p3}, Lcom/reandroid/arsc/container/SpecTypePair;->getEntries(IZ)Ljava/util/Iterator;

    move-result-object p0

    return-object p0

    .line 342
    :cond_0
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0
.end method

.method public getEntries(ILjava/lang/String;)Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/value/Entry;",
            ">;"
        }
    .end annotation

    .line 322
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getSpecStringPool()Lcom/reandroid/arsc/pool/SpecStringPool;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/pool/SpecStringPool;->getEntries(ILjava/lang/String;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getEntries(IZ)Ljava/util/Iterator;
    .locals 2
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

    .line 329
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getId()I

    move-result v1

    if-eq v0, v1, :cond_0

    .line 330
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0

    :cond_0
    shr-int/lit8 v0, p1, 0x10

    and-int/lit16 v0, v0, 0xff

    const v1, 0xffff

    and-int/2addr p1, v1

    .line 332
    invoke-virtual {p0, v0, p1, p2}, Lcom/reandroid/arsc/chunk/PackageBlock;->getEntries(IIZ)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getEntries(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/value/Entry;",
            ">;"
        }
    .end annotation

    .line 319
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getSpecStringPool()Lcom/reandroid/arsc/pool/SpecStringPool;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/pool/SpecStringPool;->getEntries(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getEntry(BSLjava/lang/String;)Lcom/reandroid/arsc/value/Entry;
    .locals 0

    .line 569
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getSpecTypePairArray()Lcom/reandroid/arsc/array/SpecTypePairArray;

    move-result-object p0

    invoke-virtual {p0, p1, p2, p3}, Lcom/reandroid/arsc/array/SpecTypePairArray;->getEntry(BSLjava/lang/String;)Lcom/reandroid/arsc/value/Entry;

    move-result-object p0

    return-object p0
.end method

.method public getEntry(Lcom/reandroid/arsc/value/ResConfig;II)Lcom/reandroid/arsc/value/Entry;
    .locals 0

    .line 351
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getSpecTypePairArray()Lcom/reandroid/arsc/array/SpecTypePairArray;

    move-result-object p0

    invoke-virtual {p0, p1, p2, p3}, Lcom/reandroid/arsc/array/SpecTypePairArray;->getEntry(Lcom/reandroid/arsc/value/ResConfig;II)Lcom/reandroid/arsc/value/Entry;

    move-result-object p0

    return-object p0
.end method

.method public getEntry(Lcom/reandroid/arsc/value/ResConfig;Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/value/Entry;
    .locals 0

    .line 348
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getSpecTypePairArray()Lcom/reandroid/arsc/array/SpecTypePairArray;

    move-result-object p0

    invoke-virtual {p0, p1, p2, p3}, Lcom/reandroid/arsc/array/SpecTypePairArray;->getEntry(Lcom/reandroid/arsc/value/ResConfig;Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/value/Entry;

    move-result-object p0

    return-object p0
.end method

.method public getEntry(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/value/Entry;
    .locals 1

    .line 305
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/chunk/PackageBlock;->getEntries(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Iterator;

    move-result-object p0

    const/4 p1, 0x0

    .line 307
    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_2

    .line 308
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/reandroid/arsc/value/Entry;

    .line 309
    invoke-virtual {p2}, Lcom/reandroid/arsc/value/Entry;->isNull()Z

    move-result v0

    if-nez v0, :cond_1

    return-object p2

    :cond_1
    if-nez p1, :cond_0

    move-object p1, p2

    goto :goto_0

    :cond_2
    return-object p1
.end method

.method public getEntry(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/value/Entry;
    .locals 0

    .line 345
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getSpecTypePairArray()Lcom/reandroid/arsc/array/SpecTypePairArray;

    move-result-object p0

    invoke-virtual {p0, p1, p2, p3}, Lcom/reandroid/arsc/array/SpecTypePairArray;->getEntry(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/value/Entry;

    move-result-object p0

    return-object p0
.end method

.method public getId()I
    .locals 0

    .line 419
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getHeaderBlock()Lcom/reandroid/arsc/header/HeaderBlock;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/header/PackageHeader;

    invoke-virtual {p0}, Lcom/reandroid/arsc/header/PackageHeader;->getPackageId()Lcom/reandroid/arsc/item/IntegerItem;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/IntegerItem;->get()I

    move-result p0

    return p0
.end method

.method public getIdResource(Ljava/lang/String;)Lcom/reandroid/arsc/model/ResourceEntry;
    .locals 1

    .line 190
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getIdSpecs()Ljava/util/Iterator;

    move-result-object p0

    .line 191
    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 192
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/container/SpecTypePair;

    .line 193
    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/container/SpecTypePair;->getResource(Ljava/lang/String;)Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public getLibraryBlock()Lcom/reandroid/arsc/chunk/LibraryBlock;
    .locals 0

    .line 550
    iget-object p0, p0, Lcom/reandroid/arsc/chunk/PackageBlock;->mBody:Lcom/reandroid/arsc/container/PackageBody;

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/PackageBody;->getLibraryBlock()Lcom/reandroid/arsc/chunk/LibraryBlock;

    move-result-object p0

    return-object p0
.end method

.method public getLibraryInfo()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/value/LibraryInfo;",
            ">;"
        }
    .end annotation

    .line 535
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getLibraryBlock()Lcom/reandroid/arsc/chunk/LibraryBlock;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/LibraryBlock;->iterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getMainChunk()Lcom/reandroid/arsc/chunk/MainChunk;
    .locals 0

    .line 69
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getMainChunk()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object p0

    return-object p0
.end method

.method public getMainChunk()Lcom/reandroid/arsc/chunk/TableBlock;
    .locals 0

    .line 519
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object p0

    return-object p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    .line 428
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getHeaderBlock()Lcom/reandroid/arsc/header/HeaderBlock;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/header/PackageHeader;

    invoke-virtual {p0}, Lcom/reandroid/arsc/header/PackageHeader;->getPackageName()Lcom/reandroid/arsc/item/FixedLengthString;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/FixedLengthString;->get()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getOrCreate(Lcom/reandroid/arsc/value/ResConfig;Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/value/Entry;
    .locals 0

    .line 357
    invoke-virtual {p0, p2}, Lcom/reandroid/arsc/chunk/PackageBlock;->getOrCreateSpecTypePair(Ljava/lang/String;)Lcom/reandroid/arsc/container/SpecTypePair;

    move-result-object p0

    .line 358
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/container/SpecTypePair;->getOrCreateTypeBlock(Lcom/reandroid/arsc/value/ResConfig;)Lcom/reandroid/arsc/chunk/TypeBlock;

    move-result-object p0

    .line 359
    invoke-virtual {p0, p3}, Lcom/reandroid/arsc/chunk/TypeBlock;->getOrCreateEntry(Ljava/lang/String;)Lcom/reandroid/arsc/value/Entry;

    move-result-object p0

    return-object p0
.end method

.method public getOrCreate(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/value/Entry;
    .locals 0

    .line 354
    invoke-static {p1}, Lcom/reandroid/arsc/value/ResConfig;->parse(Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig;

    move-result-object p1

    invoke-virtual {p0, p1, p2, p3}, Lcom/reandroid/arsc/chunk/PackageBlock;->getOrCreate(Lcom/reandroid/arsc/value/ResConfig;Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/value/Entry;

    move-result-object p0

    return-object p0
.end method

.method public getOrCreateEntry(BSLcom/reandroid/arsc/value/ResConfig;)Lcom/reandroid/arsc/value/Entry;
    .locals 0

    .line 556
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getSpecTypePairArray()Lcom/reandroid/arsc/array/SpecTypePairArray;

    move-result-object p0

    invoke-virtual {p0, p1, p2, p3}, Lcom/reandroid/arsc/array/SpecTypePairArray;->getOrCreateEntry(BSLcom/reandroid/arsc/value/ResConfig;)Lcom/reandroid/arsc/value/Entry;

    move-result-object p0

    return-object p0
.end method

.method public getOrCreateEntry(BSLjava/lang/String;)Lcom/reandroid/arsc/value/Entry;
    .locals 0

    .line 553
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getSpecTypePairArray()Lcom/reandroid/arsc/array/SpecTypePairArray;

    move-result-object p0

    invoke-virtual {p0, p1, p2, p3}, Lcom/reandroid/arsc/array/SpecTypePairArray;->getOrCreateEntry(BSLjava/lang/String;)Lcom/reandroid/arsc/value/Entry;

    move-result-object p0

    return-object p0
.end method

.method public getOrCreateSpecTypePair(ILjava/lang/String;)Lcom/reandroid/arsc/container/SpecTypePair;
    .locals 0

    .line 370
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/chunk/PackageBlock;->getOrCreateTypeString(ILjava/lang/String;)Lcom/reandroid/arsc/item/TypeString;

    .line 371
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getSpecTypePairArray()Lcom/reandroid/arsc/array/SpecTypePairArray;

    move-result-object p0

    int-to-byte p1, p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/array/SpecTypePairArray;->getOrCreate(B)Lcom/reandroid/arsc/container/SpecTypePair;

    move-result-object p0

    return-object p0
.end method

.method public getOrCreateSpecTypePair(Ljava/lang/String;)Lcom/reandroid/arsc/container/SpecTypePair;
    .locals 0

    .line 374
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getSpecTypePairArray()Lcom/reandroid/arsc/array/SpecTypePairArray;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/array/SpecTypePairArray;->getOrCreate(Ljava/lang/String;)Lcom/reandroid/arsc/container/SpecTypePair;

    move-result-object p0

    return-object p0
.end method

.method public getOrCreateTypeBlock(BLjava/lang/String;)Lcom/reandroid/arsc/chunk/TypeBlock;
    .locals 0

    .line 572
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getSpecTypePairArray()Lcom/reandroid/arsc/array/SpecTypePairArray;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/array/SpecTypePairArray;->getOrCreateTypeBlock(BLjava/lang/String;)Lcom/reandroid/arsc/chunk/TypeBlock;

    move-result-object p0

    return-object p0
.end method

.method public getOrCreateTypeBlock(Lcom/reandroid/arsc/value/ResConfig;Ljava/lang/String;)Lcom/reandroid/arsc/chunk/TypeBlock;
    .locals 0

    .line 366
    invoke-virtual {p0, p2}, Lcom/reandroid/arsc/chunk/PackageBlock;->getOrCreateSpecTypePair(Ljava/lang/String;)Lcom/reandroid/arsc/container/SpecTypePair;

    move-result-object p0

    .line 367
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/container/SpecTypePair;->getOrCreateTypeBlock(Lcom/reandroid/arsc/value/ResConfig;)Lcom/reandroid/arsc/chunk/TypeBlock;

    move-result-object p0

    return-object p0
.end method

.method public getOrCreateTypeBlock(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/chunk/TypeBlock;
    .locals 0

    .line 362
    invoke-virtual {p0, p2}, Lcom/reandroid/arsc/chunk/PackageBlock;->getOrCreateSpecTypePair(Ljava/lang/String;)Lcom/reandroid/arsc/container/SpecTypePair;

    move-result-object p0

    .line 363
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/container/SpecTypePair;->getOrCreateTypeBlock(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/TypeBlock;

    move-result-object p0

    return-object p0
.end method

.method public getOrCreateTypeString(ILjava/lang/String;)Lcom/reandroid/arsc/item/TypeString;
    .locals 0

    .line 508
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getTypeStringPool()Lcom/reandroid/arsc/pool/TypeStringPool;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/pool/TypeStringPool;->getOrCreate(ILjava/lang/String;)Lcom/reandroid/arsc/item/TypeString;

    move-result-object p0

    return-object p0
.end method

.method public getOverlayableList()Lcom/reandroid/arsc/list/OverlayableList;
    .locals 0

    .line 399
    iget-object p0, p0, Lcom/reandroid/arsc/chunk/PackageBlock;->mBody:Lcom/reandroid/arsc/container/PackageBody;

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/PackageBody;->getOverlayableList()Lcom/reandroid/arsc/list/OverlayableList;

    move-result-object p0

    return-object p0
.end method

.method public getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;
    .locals 0

    return-object p0
.end method

.method public getPackageBody()Lcom/reandroid/arsc/container/PackageBody;
    .locals 0

    .line 526
    iget-object p0, p0, Lcom/reandroid/arsc/chunk/PackageBlock;->mBody:Lcom/reandroid/arsc/container/PackageBody;

    return-object p0
.end method

.method public getPrefix()Ljava/lang/String;
    .locals 3

    .line 437
    iget-object v0, p0, Lcom/reandroid/arsc/chunk/PackageBlock;->mPrefix:Ljava/lang/String;

    if-eqz v0, :cond_0

    return-object v0

    .line 442
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getId()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    .line 443
    sget-object v0, Lcom/reandroid/arsc/model/ResourceLibrary;->PREFIX_ANDROID:Ljava/lang/String;

    .line 444
    sget-object v1, Lcom/reandroid/arsc/model/ResourceLibrary;->PREFIX_ANDROID:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    goto :goto_0

    .line 446
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/arsc/model/ResourceLibrary;->toPrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 447
    invoke-static {v0}, Lcom/reandroid/common/Namespace;->isValidPrefix(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    sget-object v2, Lcom/reandroid/arsc/model/ResourceLibrary;->PREFIX_ANDROID:Ljava/lang/String;

    .line 448
    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    :cond_2
    const/4 v1, 0x0

    :cond_3
    if-nez v1, :cond_4

    .line 450
    sget-object v0, Lcom/reandroid/arsc/model/ResourceLibrary;->PREFIX_APP:Ljava/lang/String;

    .line 453
    :cond_4
    :goto_0
    iput-object v0, p0, Lcom/reandroid/arsc/chunk/PackageBlock;->mPrefix:Ljava/lang/String;

    .line 454
    iput-boolean v1, p0, Lcom/reandroid/arsc/chunk/PackageBlock;->mHasValidPrefix:Z

    return-object v0
.end method

.method public getPublicXmlParser()Lcom/reandroid/arsc/chunk/PackageBlock$PublicXmlParser;
    .locals 2

    .line 683
    new-instance v0, Lcom/reandroid/arsc/chunk/PackageBlock$PublicXmlParser;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/reandroid/arsc/chunk/PackageBlock$PublicXmlParser;-><init>(Lcom/reandroid/arsc/chunk/PackageBlock;Lcom/reandroid/arsc/chunk/PackageBlock$1;)V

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

    .line 601
    new-instance v0, Lcom/reandroid/utils/collection/MergingIterator;

    new-instance v1, Lcom/reandroid/utils/collection/ComputeIterator;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getSpecTypePairs()Ljava/util/Iterator;

    move-result-object p0

    new-instance v2, Lcom/reandroid/arsc/chunk/PackageBlock$$ExternalSyntheticLambda3;

    invoke-direct {v2}, Lcom/reandroid/arsc/chunk/PackageBlock$$ExternalSyntheticLambda3;-><init>()V

    invoke-direct {v1, p0, v2}, Lcom/reandroid/utils/collection/ComputeIterator;-><init>(Ljava/util/Iterator;Ljava/util/function/Function;)V

    invoke-direct {v0, v1}, Lcom/reandroid/utils/collection/MergingIterator;-><init>(Ljava/util/Iterator;)V

    return-object v0
.end method

.method public getResource(I)Lcom/reandroid/arsc/model/ResourceEntry;
    .locals 4

    shr-int/lit8 v0, p1, 0x18

    and-int/lit16 v0, v0, 0xff

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 128
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getId()I

    move-result v2

    const v3, 0xffff

    if-ne v0, v2, :cond_1

    shr-int/lit8 v0, p1, 0x10

    and-int/lit16 v0, v0, 0xff

    and-int v2, p1, v3

    .line 131
    invoke-virtual {p0, v0, v2}, Lcom/reandroid/arsc/chunk/PackageBlock;->getResource(II)Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object v0

    if-eqz v0, :cond_1

    return-object v0

    .line 136
    :cond_1
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/PackageBlock;->searchByStagedResId(I)Lcom/reandroid/arsc/value/StagedAliasEntry;

    move-result-object v0

    if-nez v0, :cond_2

    return-object v1

    .line 140
    :cond_2
    invoke-virtual {v0}, Lcom/reandroid/arsc/value/StagedAliasEntry;->getFinalizedResId()I

    move-result v0

    if-eqz v0, :cond_4

    if-eq v0, p1, :cond_4

    shr-int/lit8 p1, v0, 0x18

    and-int/lit16 p1, p1, 0xff

    .line 145
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getId()I

    move-result v2

    if-eq p1, v2, :cond_3

    return-object v1

    :cond_3
    shr-int/lit8 p1, v0, 0x10

    and-int/lit16 p1, p1, 0xff

    and-int/2addr v0, v3

    .line 150
    invoke-virtual {p0, p1, v0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getResource(II)Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object p0

    return-object p0

    :cond_4
    return-object v1
.end method

.method public getResource(II)Lcom/reandroid/arsc/model/ResourceEntry;
    .locals 1

    .line 154
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/PackageBlock;->getSpecTypePair(I)Lcom/reandroid/arsc/container/SpecTypePair;

    move-result-object p1

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    :cond_0
    int-to-short p2, p2

    .line 158
    invoke-virtual {p1, p2}, Lcom/reandroid/arsc/container/SpecTypePair;->getAnyEntry(S)Lcom/reandroid/arsc/value/Entry;

    move-result-object p1

    if-nez p1, :cond_1

    return-object v0

    .line 162
    :cond_1
    new-instance p2, Lcom/reandroid/arsc/model/ResourceEntry;

    invoke-virtual {p1}, Lcom/reandroid/arsc/value/Entry;->getResourceId()I

    move-result p1

    invoke-direct {p2, p0, p1}, Lcom/reandroid/arsc/model/ResourceEntry;-><init>(Lcom/reandroid/arsc/chunk/PackageBlock;I)V

    return-object p2
.end method

.method public getResource(Lcom/reandroid/arsc/model/ResourceName;)Lcom/reandroid/arsc/model/ResourceEntry;
    .locals 1

    if-eqz p1, :cond_0

    .line 165
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/reandroid/arsc/model/ResourceName;->matchesPackageName(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 168
    invoke-virtual {p1}, Lcom/reandroid/arsc/model/ResourceName;->getType()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/reandroid/arsc/model/ResourceName;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/arsc/chunk/PackageBlock;->getResource(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getResource(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/model/ResourceEntry;
    .locals 0

    .line 172
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/PackageBlock;->getSpecTypePair(Ljava/lang/String;)Lcom/reandroid/arsc/container/SpecTypePair;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 174
    invoke-virtual {p0, p2}, Lcom/reandroid/arsc/container/SpecTypePair;->getResource(Ljava/lang/String;)Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object p0

    return-object p0

    :cond_0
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

    .line 201
    new-instance v0, Lcom/reandroid/arsc/chunk/PackageBlock$1;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getSpecTypePairs()Ljava/util/Iterator;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/reandroid/arsc/chunk/PackageBlock$1;-><init>(Lcom/reandroid/arsc/chunk/PackageBlock;Ljava/util/Iterator;)V

    return-object v0
.end method

.method public getResources(Ljava/lang/String;)Ljava/util/Iterator;
    .locals 2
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

    .line 209
    new-instance v0, Lcom/reandroid/arsc/chunk/PackageBlock$2;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getSpecTypePairs()Ljava/util/Iterator;

    move-result-object v1

    invoke-direct {v0, p0, v1, p1}, Lcom/reandroid/arsc/chunk/PackageBlock$2;-><init>(Lcom/reandroid/arsc/chunk/PackageBlock;Ljava/util/Iterator;Ljava/lang/String;)V

    return-object v0
.end method

.method public getSpecStringPool()Lcom/reandroid/arsc/pool/SpecStringPool;
    .locals 0

    .line 515
    iget-object p0, p0, Lcom/reandroid/arsc/chunk/PackageBlock;->mSpecStringPool:Lcom/reandroid/arsc/pool/SpecStringPool;

    return-object p0
.end method

.method public bridge synthetic getSpecStringPool()Lcom/reandroid/arsc/pool/StringPool;
    .locals 0

    .line 69
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getSpecStringPool()Lcom/reandroid/arsc/pool/SpecStringPool;

    move-result-object p0

    return-object p0
.end method

.method public getSpecTypePair(I)Lcom/reandroid/arsc/container/SpecTypePair;
    .locals 0

    .line 594
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getSpecTypePairArray()Lcom/reandroid/arsc/array/SpecTypePairArray;

    move-result-object p0

    int-to-byte p1, p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/array/SpecTypePairArray;->getSpecTypePair(B)Lcom/reandroid/arsc/container/SpecTypePair;

    move-result-object p0

    return-object p0
.end method

.method public getSpecTypePair(Ljava/lang/String;)Lcom/reandroid/arsc/container/SpecTypePair;
    .locals 0

    .line 591
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/PackageBlock;->typeIdOf(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/PackageBlock;->getSpecTypePair(I)Lcom/reandroid/arsc/container/SpecTypePair;

    move-result-object p0

    return-object p0
.end method

.method public getSpecTypePairArray()Lcom/reandroid/arsc/array/SpecTypePairArray;
    .locals 0

    .line 529
    iget-object p0, p0, Lcom/reandroid/arsc/chunk/PackageBlock;->mBody:Lcom/reandroid/arsc/container/PackageBody;

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/PackageBody;->getSpecTypePairArray()Lcom/reandroid/arsc/array/SpecTypePairArray;

    move-result-object p0

    return-object p0
.end method

.method public getSpecTypePairs()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/container/SpecTypePair;",
            ">;"
        }
    .end annotation

    .line 605
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getSpecTypePairArray()Lcom/reandroid/arsc/array/SpecTypePairArray;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/array/SpecTypePairArray;->iterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getStagedAliasList()Lcom/reandroid/arsc/list/StagedAliasList;
    .locals 0

    .line 396
    iget-object p0, p0, Lcom/reandroid/arsc/chunk/PackageBlock;->mBody:Lcom/reandroid/arsc/container/PackageBody;

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/PackageBody;->getStagedAliasList()Lcom/reandroid/arsc/list/StagedAliasList;

    move-result-object p0

    return-object p0
.end method

.method public getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;
    .locals 1

    .line 481
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getParent()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    :goto_0
    if-eqz p0, :cond_1

    .line 483
    instance-of v0, p0, Lcom/reandroid/arsc/chunk/TableBlock;

    if-eqz v0, :cond_0

    .line 484
    check-cast p0, Lcom/reandroid/arsc/chunk/TableBlock;

    return-object p0

    .line 486
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/base/Block;->getParent()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public getTag()Ljava/lang/Object;
    .locals 0

    .line 114
    iget-object p0, p0, Lcom/reandroid/arsc/chunk/PackageBlock;->mTag:Ljava/lang/Object;

    return-object p0
.end method

.method public getTypeBlock(BLjava/lang/String;)Lcom/reandroid/arsc/chunk/TypeBlock;
    .locals 0

    .line 575
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getSpecTypePairArray()Lcom/reandroid/arsc/array/SpecTypePairArray;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/array/SpecTypePairArray;->getTypeBlock(BLjava/lang/String;)Lcom/reandroid/arsc/chunk/TypeBlock;

    move-result-object p0

    return-object p0
.end method

.method public getTypeIdOffset()I
    .locals 0

    .line 377
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getHeaderBlock()Lcom/reandroid/arsc/header/HeaderBlock;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/header/PackageHeader;

    invoke-virtual {p0}, Lcom/reandroid/arsc/header/PackageHeader;->getTypeIdOffset()I

    move-result p0

    return p0
.end method

.method public getTypeStringPool()Lcom/reandroid/arsc/pool/TypeStringPool;
    .locals 0

    .line 511
    iget-object p0, p0, Lcom/reandroid/arsc/chunk/PackageBlock;->mTypeStringPool:Lcom/reandroid/arsc/pool/TypeStringPool;

    return-object p0
.end method

.method public getTypes()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/model/ResourceType;",
            ">;"
        }
    .end annotation

    .line 121
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getSpecTypePairs()Ljava/util/Iterator;

    move-result-object p0

    new-instance v0, Lcom/reandroid/arsc/chunk/PackageBlock$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lcom/reandroid/arsc/chunk/PackageBlock$$ExternalSyntheticLambda2;-><init>()V

    invoke-static {p0, v0}, Lcom/reandroid/utils/collection/ComputeIterator;->of(Ljava/util/Iterator;Ljava/util/function/Function;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getUnknownChunkList()Lcom/reandroid/arsc/container/BlockList;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/arsc/container/BlockList<",
            "Lcom/reandroid/arsc/chunk/UnknownChunk;",
            ">;"
        }
    .end annotation

    .line 380
    iget-object p0, p0, Lcom/reandroid/arsc/chunk/PackageBlock;->mBody:Lcom/reandroid/arsc/container/PackageBody;

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/PackageBody;->getUnknownChunkList()Lcom/reandroid/arsc/container/BlockList;

    move-result-object p0

    return-object p0
.end method

.method public getUri()Ljava/lang/String;
    .locals 0

    .line 459
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->isAndroid()Z

    move-result p0

    if-eqz p0, :cond_0

    .line 460
    sget-object p0, Lcom/reandroid/arsc/model/ResourceLibrary;->URI_ANDROID:Ljava/lang/String;

    return-object p0

    .line 462
    :cond_0
    sget-object p0, Lcom/reandroid/arsc/model/ResourceLibrary;->URI_RES_AUTO:Ljava/lang/String;

    return-object p0
.end method

.method public hasValidTypeNames()Z
    .locals 3

    .line 228
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 229
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getSpecTypePairs()Ljava/util/Iterator;

    move-result-object p0

    .line 230
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 231
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/container/SpecTypePair;

    .line 232
    invoke-virtual {v1}, Lcom/reandroid/arsc/container/SpecTypePair;->getTypeName()Ljava/lang/String;

    move-result-object v1

    .line 233
    invoke-static {v1}, Lcom/reandroid/arsc/coder/CommonType;->isCommonTypeName(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 236
    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method public isEmpty()Z
    .locals 1

    .line 415
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getId()I

    move-result v0

    if-nez v0, :cond_0

    iget-object p0, p0, Lcom/reandroid/arsc/chunk/PackageBlock;->mBody:Lcom/reandroid/arsc/container/PackageBody;

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/PackageBody;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isMultiPackage()Z
    .locals 0

    .line 491
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 493
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->isMultiPackage()Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isSimilarTo(Lcom/reandroid/arsc/chunk/PackageBlock;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p1, p0, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_1

    .line 792
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getId()I

    move-result v2

    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/PackageBlock;->getId()I

    move-result v3

    if-ne v2, v3, :cond_1

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/PackageBlock;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 795
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getTypeStringPool()Lcom/reandroid/arsc/pool/TypeStringPool;

    move-result-object v2

    invoke-virtual {v2}, Lcom/reandroid/arsc/pool/TypeStringPool;->size()I

    move-result v2

    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/PackageBlock;->getTypeStringPool()Lcom/reandroid/arsc/pool/TypeStringPool;

    move-result-object v3

    invoke-virtual {v3}, Lcom/reandroid/arsc/pool/TypeStringPool;->size()I

    move-result v3

    if-ne v2, v3, :cond_1

    .line 796
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getSpecStringPool()Lcom/reandroid/arsc/pool/SpecStringPool;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/pool/SpecStringPool;->size()I

    move-result p0

    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/PackageBlock;->getSpecStringPool()Lcom/reandroid/arsc/pool/SpecStringPool;

    move-result-object p1

    invoke-virtual {p1}, Lcom/reandroid/arsc/pool/SpecStringPool;->size()I

    move-result p1

    if-ne p0, p1, :cond_1

    return v0

    :cond_1
    return v1
.end method

.method public linkSpecStringsInternal(Lcom/reandroid/arsc/pool/SpecStringPool;)V
    .locals 1

    .line 286
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getSpecTypePairs()Ljava/util/Iterator;

    move-result-object p0

    .line 287
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 288
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/container/SpecTypePair;

    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/container/SpecTypePair;->linkSpecStringsInternal(Lcom/reandroid/arsc/pool/SpecStringPool;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public linkTableStringsInternal(Lcom/reandroid/arsc/pool/TableStringPool;)V
    .locals 1

    .line 280
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getSpecTypePairs()Ljava/util/Iterator;

    move-result-object p0

    .line 281
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 282
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/container/SpecTypePair;

    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/container/SpecTypePair;->linkTableStringsInternal(Lcom/reandroid/arsc/pool/TableStringPool;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public listSpecTypePairs()Ljava/lang/Iterable;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Iterable<",
            "Lcom/reandroid/arsc/container/SpecTypePair;",
            ">;"
        }
    .end annotation

    .line 598
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getSpecTypePairArray()Lcom/reandroid/arsc/array/SpecTypePairArray;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/array/SpecTypePairArray;->listItems()Ljava/lang/Iterable;

    move-result-object p0

    return-object p0
.end method

.method public listStagedAlias()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/reandroid/arsc/chunk/StagedAlias;",
            ">;"
        }
    .end annotation

    .line 393
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getStagedAliasList()Lcom/reandroid/arsc/list/StagedAliasList;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/list/StagedAliasList;->getChildes()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public merge(Lcom/reandroid/arsc/chunk/PackageBlock;)V
    .locals 3

    if-eqz p1, :cond_1

    if-eq p1, p0, :cond_1

    .line 743
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getId()I

    move-result v0

    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/PackageBlock;->getId()I

    move-result v1

    if-ne v0, v1, :cond_0

    .line 747
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/PackageBlock;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/PackageBlock;->setName(Ljava/lang/String;)V

    .line 748
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getLibraryBlock()Lcom/reandroid/arsc/chunk/LibraryBlock;

    move-result-object v0

    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/PackageBlock;->getLibraryBlock()Lcom/reandroid/arsc/chunk/LibraryBlock;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/chunk/LibraryBlock;->merge(Lcom/reandroid/arsc/chunk/LibraryBlock;)V

    .line 749
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getSpecStringPool()Lcom/reandroid/arsc/pool/SpecStringPool;

    move-result-object v0

    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/PackageBlock;->getSpecStringPool()Lcom/reandroid/arsc/pool/SpecStringPool;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/pool/SpecStringPool;->merge(Lcom/reandroid/arsc/pool/StringPool;)V

    .line 750
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getSpecTypePairArray()Lcom/reandroid/arsc/array/SpecTypePairArray;

    move-result-object v0

    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/PackageBlock;->getSpecTypePairArray()Lcom/reandroid/arsc/array/SpecTypePairArray;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/array/SpecTypePairArray;->merge(Lcom/reandroid/arsc/array/SpecTypePairArray;)V

    .line 751
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getOverlayableList()Lcom/reandroid/arsc/list/OverlayableList;

    move-result-object v0

    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/PackageBlock;->getOverlayableList()Lcom/reandroid/arsc/list/OverlayableList;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/list/OverlayableList;->merge(Lcom/reandroid/arsc/list/OverlayableList;)V

    .line 752
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getStagedAliasList()Lcom/reandroid/arsc/list/StagedAliasList;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/PackageBlock;->getStagedAliasList()Lcom/reandroid/arsc/list/StagedAliasList;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/list/StagedAliasList;->merge(Lcom/reandroid/arsc/list/StagedAliasList;)V

    return-void

    .line 744
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Can not merge different id packages: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 745
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getId()I

    move-result p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "!="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/PackageBlock;->getId()I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    return-void
.end method

.method public mergeWithName(Lcom/reandroid/arsc/refactor/ResourceMergeOption;Lcom/reandroid/arsc/model/ResourceEntry;)Lcom/reandroid/arsc/model/ResourceEntry;
    .locals 3

    .line 756
    invoke-virtual {p2}, Lcom/reandroid/arsc/model/ResourceEntry;->getType()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2}, Lcom/reandroid/arsc/model/ResourceEntry;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/arsc/chunk/PackageBlock;->getResource(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 757
    invoke-virtual {v0}, Lcom/reandroid/arsc/model/ResourceEntry;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    return-object v0

    .line 761
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/arsc/refactor/ResourceMergeOption;->getKeepEntryConfigs()Ljava/util/function/Predicate;

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/reandroid/arsc/model/ResourceEntry;->iterator(Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p2

    const/4 v0, 0x0

    .line 762
    :cond_1
    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 763
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/value/Entry;

    .line 764
    invoke-virtual {v1}, Lcom/reandroid/arsc/value/Entry;->isNull()Z

    move-result v2

    if-nez v2, :cond_1

    .line 767
    invoke-direct {p0, p1, v1}, Lcom/reandroid/arsc/chunk/PackageBlock;->mergeWithName(Lcom/reandroid/arsc/refactor/ResourceMergeOption;Lcom/reandroid/arsc/value/Entry;)Lcom/reandroid/arsc/value/Entry;

    move-result-object v1

    if-nez v0, :cond_1

    .line 769
    invoke-virtual {v1}, Lcom/reandroid/arsc/value/Entry;->getResourceId()I

    move-result v0

    goto :goto_0

    .line 772
    :cond_2
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getResource(I)Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object p1

    if-nez p1, :cond_3

    .line 774
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object p0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/TableBlock;->getResource(I)Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object p0

    return-object p0

    :cond_3
    return-object p1
.end method

.method public onChunkLoaded()V
    .locals 0

    return-void
.end method

.method protected onChunkRefreshed()V
    .locals 0

    .line 628
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->refreshTypeStringPoolOffset()V

    .line 629
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->refreshTypeStringPoolCount()V

    .line 630
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->refreshSpecStringPoolOffset()V

    .line 631
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->refreshSpecStringCount()V

    return-void
.end method

.method protected onPreRefresh()V
    .locals 0

    .line 408
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->removeEmpty()V

    .line 409
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/Chunk;->onPreRefresh()V

    return-void
.end method

.method public packageNameMatches(Ljava/lang/String;)Z
    .locals 2

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return p0

    .line 469
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    return v1

    .line 472
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getPrefix()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lcom/reandroid/arsc/chunk/PackageBlock;->mHasValidPrefix:Z

    if-eqz v0, :cond_2

    return v1

    .line 475
    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getLibraryBlock()Lcom/reandroid/arsc/chunk/LibraryBlock;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/LibraryBlock;->containsLibraryInfo(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public parsePublicXml(Lorg/xmlpull/v1/XmlPullParser;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 679
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getPublicXmlParser()Lcom/reandroid/arsc/chunk/PackageBlock$PublicXmlParser;

    move-result-object p0

    .line 680
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/PackageBlock$PublicXmlParser;->parse(Lorg/xmlpull/v1/XmlPullParser;)Lcom/reandroid/arsc/chunk/PackageBlock$PublicXmlParser;

    return-void
.end method

.method public refreshFull()Ljava/lang/String;
    .locals 1

    const/4 v0, 0x1

    .line 244
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/PackageBlock;->refreshFull(Z)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public refreshFull(Z)Ljava/lang/String;
    .locals 5

    .line 247
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getHeaderBlock()Lcom/reandroid/arsc/header/HeaderBlock;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/header/PackageHeader;

    invoke-virtual {v0}, Lcom/reandroid/arsc/header/PackageHeader;->getChunkSize()I

    move-result v0

    .line 248
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 250
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->removeUnusedSpecs()Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_0

    .line 251
    const-string v2, "Removed unused spec strings"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move v2, v3

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    .line 254
    :goto_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getSpecStringPool()Lcom/reandroid/arsc/pool/SpecStringPool;

    move-result-object v4

    invoke-virtual {v4}, Lcom/reandroid/arsc/pool/SpecStringPool;->sort()V

    .line 255
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->sortTypes()V

    const/4 v4, 0x0

    if-nez p1, :cond_2

    if-eqz v2, :cond_1

    .line 258
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    return-object v4

    .line 262
    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->refresh()V

    .line 263
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getHeaderBlock()Lcom/reandroid/arsc/header/HeaderBlock;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/header/PackageHeader;

    invoke-virtual {p0}, Lcom/reandroid/arsc/header/PackageHeader;->getChunkSize()I

    move-result p0

    if-eq v0, p0, :cond_4

    if-eqz v2, :cond_3

    .line 266
    const-string p1, "\n"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 268
    :cond_3
    const-string p1, "Package size changed = "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 269
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 270
    const-string p1, ", "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 271
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    goto :goto_1

    :cond_4
    move v3, v2

    :goto_1
    if-eqz v3, :cond_5

    .line 275
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_5
    return-object v4
.end method

.method public removeEmpty()V
    .locals 0

    .line 412
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getSpecTypePairArray()Lcom/reandroid/arsc/array/SpecTypePairArray;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/array/SpecTypePairArray;->removeEmptyPairs()V

    return-void
.end method

.method public removeUnusedSpecs()Z
    .locals 0

    .line 241
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getSpecStringPool()Lcom/reandroid/arsc/pool/SpecStringPool;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/pool/SpecStringPool;->removeUnusedStrings()Z

    move-result p0

    return p0
.end method

.method public resolveResourceId(ILjava/lang/String;)I
    .locals 0

    .line 302
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getSpecStringPool()Lcom/reandroid/arsc/pool/SpecStringPool;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/pool/SpecStringPool;->resolveResourceId(ILjava/lang/String;)I

    move-result p0

    return p0
.end method

.method public resolveResourceId(Ljava/lang/String;Ljava/lang/String;)I
    .locals 0

    .line 299
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getSpecStringPool()Lcom/reandroid/arsc/pool/SpecStringPool;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/pool/SpecStringPool;->resolveResourceId(Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public searchByStagedResId(I)Lcom/reandroid/arsc/value/StagedAliasEntry;
    .locals 1

    .line 384
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->listStagedAlias()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/chunk/StagedAlias;

    .line 385
    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/chunk/StagedAlias;->searchByStagedResId(I)Lcom/reandroid/arsc/value/StagedAliasEntry;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public serializePublicXml(Ljava/io/File;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 635
    invoke-static {p1}, Lcom/reandroid/xml/XMLFactory;->newSerializer(Ljava/io/File;)Lorg/xmlpull/v1/XmlSerializer;

    move-result-object p1

    .line 636
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/PackageBlock;->serializePublicXml(Lorg/xmlpull/v1/XmlSerializer;)V

    .line 637
    invoke-static {p1}, Lcom/reandroid/utils/io/IOUtil;->close(Ljava/lang/Object;)V

    return-void
.end method

.method public serializePublicXml(Lorg/xmlpull/v1/XmlSerializer;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 640
    invoke-virtual {p0, p1, v0}, Lcom/reandroid/arsc/chunk/PackageBlock;->serializePublicXml(Lorg/xmlpull/v1/XmlSerializer;Z)V

    return-void
.end method

.method public serializePublicXml(Lorg/xmlpull/v1/XmlSerializer;Z)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 643
    const-string v0, "\n"

    const/4 v1, 0x0

    if-eqz p2, :cond_0

    .line 644
    const-string v2, "utf-8"

    invoke-interface {p1, v2, v1}, Lorg/xmlpull/v1/XmlSerializer;->startDocument(Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 645
    invoke-interface {p1, v0}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 646
    sget-object v2, Lcom/reandroid/arsc/chunk/PackageBlock;->TAG_resources:Ljava/lang/String;

    invoke-interface {p1, v1, v2}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 647
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/chunk/PackageBlock;->writePackageInfo(Lorg/xmlpull/v1/XmlSerializer;)V

    .line 649
    :cond_0
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/chunk/PackageBlock;->serializePublicXmlTypes(Lorg/xmlpull/v1/XmlSerializer;)V

    if-eqz p2, :cond_1

    .line 651
    invoke-interface {p1, v0}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 652
    sget-object p0, Lcom/reandroid/arsc/chunk/PackageBlock;->TAG_resources:Ljava/lang/String;

    invoke-interface {p1, v1, p0}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 653
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlSerializer;->endDocument()V

    .line 654
    invoke-static {p1}, Lcom/reandroid/utils/io/IOUtil;->close(Ljava/lang/Object;)V

    :cond_1
    return-void
.end method

.method public setId(I)V
    .locals 1

    .line 422
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getHeaderBlock()Lcom/reandroid/arsc/header/HeaderBlock;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/header/PackageHeader;

    invoke-virtual {v0}, Lcom/reandroid/arsc/header/PackageHeader;->getPackageId()Lcom/reandroid/arsc/item/IntegerItem;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/item/IntegerItem;->set(I)V

    const/4 p1, 0x0

    .line 423
    iput-object p1, p0, Lcom/reandroid/arsc/chunk/PackageBlock;->mPrefix:Ljava/lang/String;

    const/4 p1, 0x0

    .line 424
    iput-boolean p1, p0, Lcom/reandroid/arsc/chunk/PackageBlock;->mHasValidPrefix:Z

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 1

    .line 431
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getHeaderBlock()Lcom/reandroid/arsc/header/HeaderBlock;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/header/PackageHeader;

    invoke-virtual {v0}, Lcom/reandroid/arsc/header/PackageHeader;->getPackageName()Lcom/reandroid/arsc/item/FixedLengthString;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/item/FixedLengthString;->set(Ljava/lang/String;)V

    const/4 p1, 0x0

    .line 432
    iput-object p1, p0, Lcom/reandroid/arsc/chunk/PackageBlock;->mPrefix:Ljava/lang/String;

    const/4 p1, 0x0

    .line 433
    iput-boolean p1, p0, Lcom/reandroid/arsc/chunk/PackageBlock;->mHasValidPrefix:Z

    return-void
.end method

.method public setTag(Ljava/lang/Object;)V
    .locals 0

    .line 117
    iput-object p1, p0, Lcom/reandroid/arsc/chunk/PackageBlock;->mTag:Ljava/lang/Object;

    return-void
.end method

.method public sortTypes()V
    .locals 0

    .line 402
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getSpecTypePairArray()Lcom/reandroid/arsc/array/SpecTypePairArray;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/array/SpecTypePairArray;->sort()V

    return-void
.end method

.method public bridge synthetic toJson()Lcom/reandroid/json/JSONItem;
    .locals 0

    .line 69
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->toJson()Lcom/reandroid/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method public toJson()Lcom/reandroid/json/JSONObject;
    .locals 1

    const/4 v0, 0x1

    .line 688
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/PackageBlock;->toJson(Z)Lcom/reandroid/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method public toJson(Z)Lcom/reandroid/json/JSONObject;
    .locals 4

    .line 691
    new-instance v0, Lcom/reandroid/json/JSONObject;

    invoke-direct {v0}, Lcom/reandroid/json/JSONObject;-><init>()V

    .line 693
    const-string v1, "arsc_lib_version"

    invoke-static {}, Lcom/reandroid/arsc/ARSCLib;->getVersion()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    .line 695
    sget-object v1, Lcom/reandroid/arsc/chunk/PackageBlock;->NAME_package_id:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getId()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;I)Lcom/reandroid/json/JSONObject;

    .line 696
    sget-object v1, Lcom/reandroid/arsc/chunk/PackageBlock;->NAME_package_name:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    .line 697
    sget-object v1, Lcom/reandroid/arsc/chunk/PackageBlock;->NAME_specs:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getSpecTypePairArray()Lcom/reandroid/arsc/array/SpecTypePairArray;

    move-result-object v2

    xor-int/lit8 v3, p1, 0x1

    invoke-virtual {v2, v3}, Lcom/reandroid/arsc/array/SpecTypePairArray;->toJson(Z)Lcom/reandroid/json/JSONArray;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    .line 698
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getLibraryBlock()Lcom/reandroid/arsc/chunk/LibraryBlock;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/arsc/chunk/LibraryBlock;->getLibraryInfoArray()Lcom/reandroid/arsc/array/LibraryInfoArray;

    move-result-object v1

    .line 699
    invoke-virtual {v1}, Lcom/reandroid/arsc/array/LibraryInfoArray;->size()I

    move-result v2

    if-lez v2, :cond_0

    .line 700
    sget-object v2, Lcom/reandroid/arsc/chunk/PackageBlock;->NAME_libraries:Ljava/lang/String;

    invoke-virtual {v1}, Lcom/reandroid/arsc/array/LibraryInfoArray;->toJson()Lcom/reandroid/json/JSONArray;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    .line 703
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getStagedAliasList()Lcom/reandroid/arsc/list/StagedAliasList;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/arsc/list/StagedAliasList;->getChildes()Ljava/util/List;

    move-result-object v1

    invoke-static {v1}, Lcom/reandroid/arsc/chunk/StagedAlias;->mergeAll(Ljava/util/Collection;)Lcom/reandroid/arsc/chunk/StagedAlias;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 705
    sget-object v2, Lcom/reandroid/arsc/chunk/PackageBlock;->NAME_staged_aliases:Ljava/lang/String;

    .line 706
    invoke-virtual {v1}, Lcom/reandroid/arsc/chunk/StagedAlias;->getStagedAliasEntryArray()Lcom/reandroid/arsc/array/StagedAliasEntryArray;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/arsc/array/StagedAliasEntryArray;->toJson()Lcom/reandroid/json/JSONArray;

    move-result-object v1

    .line 705
    invoke-virtual {v0, v2, v1}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    :cond_1
    if-eqz p1, :cond_2

    .line 709
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getOverlayableList()Lcom/reandroid/arsc/list/OverlayableList;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/list/OverlayableList;->toJson()Lcom/reandroid/json/JSONArray;

    move-result-object p0

    if-eqz p0, :cond_2

    .line 711
    sget-object p1, Lcom/reandroid/arsc/chunk/PackageBlock;->NAME_overlaybles:Ljava/lang/String;

    invoke-virtual {v0, p1, p0}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    :cond_2
    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 800
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 801
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/Chunk;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 802
    const-string v1, ", id="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 803
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getId()I

    move-result v1

    int-to-byte v1, v1

    invoke-static {v1}, Lcom/reandroid/utils/HexUtil;->toHex2(B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 804
    const-string v1, ", name="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 805
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 806
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getLibraryBlock()Lcom/reandroid/arsc/chunk/LibraryBlock;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/LibraryBlock;->size()I

    move-result p0

    if-lez p0, :cond_0

    .line 808
    const-string v1, ", libraries="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 809
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 811
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public trimConfigSizes(I)V
    .locals 0

    .line 532
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getSpecTypePairArray()Lcom/reandroid/arsc/array/SpecTypePairArray;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/array/SpecTypePairArray;->trimConfigSizes(I)V

    return-void
.end method

.method public typeIdOf(Ljava/lang/String;)I
    .locals 0

    .line 505
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getTypeStringPool()Lcom/reandroid/arsc/pool/TypeStringPool;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/pool/TypeStringPool;->idOf(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public typeNameOf(I)Ljava/lang/String;
    .locals 0

    .line 498
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getTypeStringPool()Lcom/reandroid/arsc/pool/TypeStringPool;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/pool/TypeStringPool;->getById(I)Lcom/reandroid/arsc/item/TypeString;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 500
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/TypeString;->get()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method
