.class public Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;
.super Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;

# interfaces
.implements Lcom/reandroid/app/AndroidManifest;


# static fields
.field public static final PREDICATE_FUSED_MODULES:Ljava/util/function/Predicate;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Predicate<",
            "Lcom/reandroid/arsc/chunk/xml/ResXmlElement;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private mGuessedPackageId:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock$$ExternalSyntheticLambda1;-><init>()V

    sput-object v0, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->PREDICATE_FUSED_MODULES:Ljava/util/function/Predicate;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;-><init>()V

    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->getStringPool()Lcom/reandroid/arsc/pool/ResXmlStringPool;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/pool/ResXmlStringPool;->setUtf8(Z)V

    return-void
.end method

.method public static empty()Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;
    .locals 2

    new-instance v0, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;

    invoke-direct {v0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;-><init>()V

    sget-object v1, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->EMPTY_MANIFEST_TAG:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getOrCreateElement(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    return-object v0
.end method

.method private ensureAboveApplication(Lcom/reandroid/arsc/chunk/xml/ResXmlElement;)V
    .locals 2

    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getParentElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object v0

    if-eqz v0, :cond_1

    sget-object v1, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->TAG_application:Ljava/lang/String;

    invoke-virtual {p1, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->equalsName(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    sget-object v1, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->TAG_manifest:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->equalsName(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->lastIndexOf(Ljava/lang/String;)I

    move-result p0

    if-gez p0, :cond_0

    sget-object p0, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->TAG_application:Ljava/lang/String;

    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->lastIndexOf(Ljava/lang/String;)I

    move-result p0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getIndex()I

    move-result v1

    if-eq p0, v1, :cond_1

    :goto_0
    if-ltz p0, :cond_1

    invoke-virtual {v0, p1, p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->moveTo(Lcom/reandroid/arsc/chunk/xml/ResXmlNode;I)V

    :cond_1
    return-void
.end method

.method public static getAndroidNameValue(Lcom/reandroid/arsc/chunk/xml/ResXmlElement;)Ljava/lang/String;
    .locals 1

    sget v0, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->ID_name:I

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->searchAttributeByResourceId(I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getValueAsString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private getManifestAttributeInt(I)Ljava/lang/Integer;
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getManifestElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->searchAttributeByResourceId(I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object p1

    sget-object v1, Lcom/reandroid/arsc/value/ValueType;->DEC:Lcom/reandroid/arsc/value/ValueType;

    if-ne p1, v1, :cond_1

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getData()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    :cond_1
    return-object v0
.end method

.method private getManifestAttributeString(I)Ljava/lang/String;
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getManifestElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->searchAttributeByResourceId(I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object p1

    sget-object v1, Lcom/reandroid/arsc/value/ValueType;->STRING:Lcom/reandroid/arsc/value/ValueType;

    if-ne p1, v1, :cond_1

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getValueAsString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    return-object v0
.end method

.method private getOrCreateManifestElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;
    .locals 1

    sget-object v0, Lcom/reandroid/app/AndroidManifest;->TAG_manifest:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getOrCreateElement(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    return-object p0
.end method

.method public static isAndroidManifestBlock(Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;)Z
    .locals 2

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    sget-object v1, Lcom/reandroid/app/AndroidManifest;->TAG_manifest:Ljava/lang/String;

    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->getElement(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    if-eqz p0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    return v0
.end method

.method static synthetic lambda$getAndroidNameElements$0(Ljava/lang/String;Ljava/lang/String;Lcom/reandroid/arsc/chunk/xml/ResXmlElement;)Z
    .locals 0

    invoke-virtual {p2, p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->equalsName(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    invoke-static {p2}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getAndroidNameValue(Lcom/reandroid/arsc/chunk/xml/ResXmlElement;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method static synthetic lambda$static$1(Lcom/reandroid/arsc/chunk/xml/ResXmlElement;)Z
    .locals 1

    sget-object v0, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->TAG_meta_data:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->equalsName(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->VALUE_com_android_dynamic_apk_fused_modules:Ljava/lang/String;

    invoke-static {p0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getAndroidNameValue(Lcom/reandroid/arsc/chunk/xml/ResXmlElement;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static load(Ljava/io/File;)Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;

    invoke-direct {v0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;-><init>()V

    new-instance v1, Lcom/reandroid/arsc/io/BlockReader;

    invoke-direct {v1, p0}, Lcom/reandroid/arsc/io/BlockReader;-><init>(Ljava/io/File;)V

    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->readBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    return-object v0
.end method

.method public static load(Ljava/io/InputStream;)Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;

    invoke-direct {v0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;-><init>()V

    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->readBytes(Ljava/io/InputStream;)V

    return-object v0
.end method

.method private setManifestAttributeInt(Ljava/lang/String;II)V
    .locals 0

    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getOrCreateManifestElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getOrCreateAndroidAttribute(Ljava/lang/String;I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object p0

    sget-object p1, Lcom/reandroid/arsc/value/ValueType;->DEC:Lcom/reandroid/arsc/value/ValueType;

    invoke-virtual {p0, p1, p3}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setTypeAndData(Lcom/reandroid/arsc/value/ValueType;I)V

    return-void
.end method

.method private setManifestAttributeString(Ljava/lang/String;ILjava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getOrCreateManifestElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getOrCreateAndroidAttribute(Ljava/lang/String;I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object p0

    invoke-virtual {p0, p3}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setValueAsString(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public varargs addFusedModuleNames([Ljava/lang/String;)V
    .locals 6

    if-eqz p1, :cond_3

    array-length v0, p1

    if-eqz v0, :cond_3

    sget-object v0, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->PATH_APPLICATION_META_DATA:Lcom/reandroid/xml/XMLPath;

    sget-object v1, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->VALUE_com_android_dynamic_apk_fused_modules:Ljava/lang/String;

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getOrCreateNamedElement(Lcom/reandroid/xml/XMLPath;Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    sget-object v0, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->NAME_value:Ljava/lang/String;

    sget v1, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->ID_value:I

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getOrCreateAndroidAttribute(Ljava/lang/String;I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object p0

    new-instance v0, Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-direct {v0}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getValueAsString()Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x2c

    if-eqz v1, :cond_0

    invoke-static {v1, v2}, Lcom/reandroid/utils/StringsUtil;->split(Ljava/lang/String;C)[Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/utils/collection/ArrayCollection;->addAll([Ljava/lang/Object;)V

    :cond_0
    array-length v1, p1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_2

    aget-object v4, p1, v3

    invoke-static {v4}, Lcom/reandroid/utils/StringsUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_1

    invoke-virtual {v0, v4}, Lcom/reandroid/utils/collection/ArrayCollection;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1

    invoke-virtual {v0, v4}, Lcom/reandroid/utils/collection/ArrayCollection;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    invoke-static {v2}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/reandroid/utils/StringsUtil;->join(Ljava/lang/Iterable;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setValueAsString(Ljava/lang/String;)V

    :cond_3
    return-void
.end method

.method public addUsesPermission(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlElement;
    .locals 2

    sget-object v0, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->PATH_MANIFEST:Lcom/reandroid/xml/XMLPath;

    sget-object v1, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->TAG_uses_permission:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/reandroid/xml/XMLPath;->element(Ljava/lang/String;)Lcom/reandroid/xml/XMLPath;

    move-result-object v0

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getOrCreateNamedElement(Lcom/reandroid/xml/XMLPath;Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    return-object p0
.end method

.method public clearFusedModuleNames()Z
    .locals 2

    sget-object v0, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->PATH_APPLICATION_META_DATA_NAME:Lcom/reandroid/xml/XMLPath;

    sget v1, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->ID_name:I

    invoke-virtual {v0, v1}, Lcom/reandroid/xml/XMLPath;->attribute(I)Lcom/reandroid/xml/XMLPath;

    move-result-object v0

    sget-object v1, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->VALUE_com_android_dynamic_apk_fused_modules:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/reandroid/xml/XMLPath;->value(Ljava/lang/Object;)Lcom/reandroid/xml/XMLPath;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->removeElements(Lcom/reandroid/xml/XMLPath;)Z

    move-result p0

    return p0
.end method

.method public ensureFullClassNames()V
    .locals 5

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getApplicationElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->recursiveAttributes()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    invoke-virtual {v2}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getNameId()I

    move-result v3

    sget v4, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->ID_name:I

    if-ne v3, v4, :cond_1

    invoke-virtual {v2}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object v3

    sget-object v4, Lcom/reandroid/arsc/value/ValueType;->STRING:Lcom/reandroid/arsc/value/ValueType;

    if-ne v3, v4, :cond_1

    invoke-virtual {v2}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getValueAsString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->fullClassName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setValueAsString(Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->refresh()V

    return-void
.end method

.method public fullClassName(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x2e

    if-ne v0, v1, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getPackageName()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    return-object p1
.end method

.method public getActivities(Z)Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z)",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/chunk/xml/ResXmlElement;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->PATH_APPLICATION:Lcom/reandroid/xml/XMLPath;

    sget-object v1, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->TAG_activity:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/reandroid/xml/XMLPath;->element(Ljava/lang/String;)Lcom/reandroid/xml/XMLPath;

    move-result-object v0

    if-eqz p1, :cond_0

    sget-object p1, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->TAG_activity_alias:Ljava/lang/String;

    invoke-virtual {v0, p1}, Lcom/reandroid/xml/XMLPath;->alternate(Ljava/lang/String;)Lcom/reandroid/xml/XMLPath;

    move-result-object v0

    :cond_0
    invoke-virtual {v0, p0}, Lcom/reandroid/xml/XMLPath;->find(Lcom/reandroid/xml/base/Document;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getActivity(Ljava/lang/String;Z)Lcom/reandroid/arsc/chunk/xml/ResXmlElement;
    .locals 2

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->fullClassName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p2}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getActivities(Z)Ljava/util/Iterator;

    move-result-object p2

    :cond_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    invoke-static {v0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getAndroidNameValue(Lcom/reandroid/arsc/chunk/xml/ResXmlElement;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->fullClassName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-object v0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public getAndroidNameElements(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/chunk/xml/ResXmlElement;",
            ">;"
        }
    .end annotation

    new-instance v0, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock$$ExternalSyntheticLambda2;

    invoke-direct {v0, p1, p2}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock$$ExternalSyntheticLambda2;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->recursiveElements(Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getApplicationClassName()Ljava/lang/String;
    .locals 2

    sget-object v0, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->PATH_APPLICATION:Lcom/reandroid/xml/XMLPath;

    sget v1, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->ID_name:I

    invoke-virtual {v0, v1}, Lcom/reandroid/xml/XMLPath;->attribute(I)Lcom/reandroid/xml/XMLPath;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/reandroid/xml/XMLPath;->findFirst(Lcom/reandroid/xml/base/Document;)Lcom/reandroid/xml/base/NamedNode;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getValueAsString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->fullClassName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getApplicationElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getManifestElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    sget-object v0, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->TAG_application:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getElement(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    return-object p0
.end method

.method public getApplicationLabelReference()Ljava/lang/Integer;
    .locals 3

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getApplicationElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    sget v1, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->ID_label:I

    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->searchAttributeByResourceId(I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object v1

    sget-object v2, Lcom/reandroid/arsc/value/ValueType;->REFERENCE:Lcom/reandroid/arsc/value/ValueType;

    if-ne v1, v2, :cond_1

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getData()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    :cond_1
    return-object v0
.end method

.method public getApplicationLabelString()Ljava/lang/String;
    .locals 3

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getApplicationElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    sget v1, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->ID_label:I

    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->searchAttributeByResourceId(I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object v1

    sget-object v2, Lcom/reandroid/arsc/value/ValueType;->STRING:Lcom/reandroid/arsc/value/ValueType;

    if-ne v1, v2, :cond_1

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getValueAsString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    return-object v0
.end method

.method public getCompileSdkVersion()Ljava/lang/Integer;
    .locals 1

    sget v0, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->ID_compileSdkVersion:I

    invoke-direct {p0, v0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getManifestAttributeInt(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public getCompileSdkVersionCodename()Ljava/lang/String;
    .locals 1

    sget v0, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->ID_compileSdkVersionCodename:I

    invoke-direct {p0, v0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getManifestAttributeString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getFusedModuleNames()[Ljava/lang/String;
    .locals 2

    sget-object v0, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->PATH_APPLICATION_META_DATA_NAME:Lcom/reandroid/xml/XMLPath;

    sget-object v1, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->VALUE_com_android_dynamic_apk_fused_modules:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/reandroid/xml/XMLPath;->value(Ljava/lang/Object;)Lcom/reandroid/xml/XMLPath;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/reandroid/xml/XMLPath;->findFirst(Lcom/reandroid/xml/base/Document;)Lcom/reandroid/xml/base/NamedNode;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object v0

    sget-object v1, Lcom/reandroid/arsc/value/ValueType;->STRING:Lcom/reandroid/arsc/value/ValueType;

    if-ne v0, v1, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getValueAsString()Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x2c

    invoke-static {p0, v0}, Lcom/reandroid/utils/StringsUtil;->split(Ljava/lang/String;C)[Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getIconResourceId()I
    .locals 3

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getApplicationElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    sget v1, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->ID_icon:I

    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->searchAttributeByResourceId(I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object v1

    sget-object v2, Lcom/reandroid/arsc/value/ValueType;->REFERENCE:Lcom/reandroid/arsc/value/ValueType;

    if-ne v1, v2, :cond_1

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getData()I

    move-result p0

    return p0

    :cond_1
    return v0
.end method

.method public getMainActivity()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;
    .locals 2

    sget-object v0, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->PATH_APPLICATION:Lcom/reandroid/xml/XMLPath;

    sget-object v1, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->TAG_activity:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/reandroid/xml/XMLPath;->element(Ljava/lang/String;)Lcom/reandroid/xml/XMLPath;

    move-result-object v0

    sget-object v1, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->TAG_activity_alias:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/reandroid/xml/XMLPath;->alternate(Ljava/lang/String;)Lcom/reandroid/xml/XMLPath;

    move-result-object v0

    sget-object v1, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->TAG_intent_filter:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/reandroid/xml/XMLPath;->element(Ljava/lang/String;)Lcom/reandroid/xml/XMLPath;

    move-result-object v0

    sget-object v1, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->TAG_action:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/reandroid/xml/XMLPath;->element(Ljava/lang/String;)Lcom/reandroid/xml/XMLPath;

    move-result-object v0

    sget-object v1, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->VALUE_android_intent_action_MAIN:Ljava/lang/String;

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getNamedElement(Lcom/reandroid/xml/XMLPath;Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getParentElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getParentElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getMainActivityClassName()Ljava/lang/String;
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getMainActivity()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object v0

    if-eqz v0, :cond_0

    sget v1, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->ID_name:I

    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->searchAttributeByResourceId(I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getValueAsString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->fullClassName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getManifestElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;
    .locals 1

    sget-object v0, Lcom/reandroid/app/AndroidManifest;->TAG_manifest:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getElement(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    return-object p0
.end method

.method public getMinSdkVersion()Ljava/lang/Integer;
    .locals 3

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getManifestElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    sget-object v1, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->TAG_uses_sdk:Ljava/lang/String;

    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getElement(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    if-nez p0, :cond_1

    return-object v0

    :cond_1
    sget v1, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->ID_minSdkVersion:I

    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->searchAttributeByResourceId(I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object p0

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object v1

    sget-object v2, Lcom/reandroid/arsc/value/ValueType;->DEC:Lcom/reandroid/arsc/value/ValueType;

    if-ne v1, v2, :cond_2

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getData()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    :cond_2
    return-object v0
.end method

.method public getNamedElement(Lcom/reandroid/xml/XMLPath;Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlElement;
    .locals 1

    sget v0, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->ID_name:I

    invoke-virtual {p1, v0}, Lcom/reandroid/xml/XMLPath;->attribute(I)Lcom/reandroid/xml/XMLPath;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/reandroid/xml/XMLPath;->value(Ljava/lang/Object;)Lcom/reandroid/xml/XMLPath;

    move-result-object p1

    const-string v0, "."

    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0, p2}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->fullClassName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    :cond_0
    invoke-virtual {p0, p2}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->relativeClassName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    :goto_0
    invoke-virtual {p1, p2}, Lcom/reandroid/xml/XMLPath;->alternateValue(Ljava/lang/Object;)Lcom/reandroid/xml/XMLPath;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/reandroid/xml/XMLPath;->findFirst(Lcom/reandroid/xml/base/Document;)Lcom/reandroid/xml/base/NamedNode;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getParentElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    return-object p0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public getOrCreateActivity(Ljava/lang/String;Z)Lcom/reandroid/arsc/chunk/xml/ResXmlElement;
    .locals 1

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getActivity(Ljava/lang/String;Z)Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getOrCreateApplicationElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    if-eqz p2, :cond_0

    sget-object p2, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->TAG_activity_alias:Ljava/lang/String;

    goto :goto_0

    :cond_0
    sget-object p2, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->TAG_activity:Ljava/lang/String;

    :goto_0
    invoke-virtual {p0, p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->newElement(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    sget-object p2, Lcom/reandroid/app/AndroidManifest;->NAME_name:Ljava/lang/String;

    sget v0, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->ID_name:I

    invoke-virtual {p0, p2, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->createAndroidAttribute(Ljava/lang/String;I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setValueAsString(Ljava/lang/String;)V

    return-object p0

    :cond_1
    return-object v0
.end method

.method public getOrCreateApplicationElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;
    .locals 1

    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getOrCreateManifestElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    sget-object v0, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->TAG_application:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getElement(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object v0

    if-nez v0, :cond_0

    sget-object v0, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->TAG_application:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->newElement(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    return-object p0

    :cond_0
    return-object v0
.end method

.method public getOrCreateMainActivity(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlElement;
    .locals 3

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getMainActivity()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object v0

    if-nez v0, :cond_0

    sget-object v0, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->PATH_APPLICATION:Lcom/reandroid/xml/XMLPath;

    sget-object v1, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->TAG_activity:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/reandroid/xml/XMLPath;->element(Ljava/lang/String;)Lcom/reandroid/xml/XMLPath;

    move-result-object v0

    sget-object v1, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->TAG_intent_filter:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/reandroid/xml/XMLPath;->element(Ljava/lang/String;)Lcom/reandroid/xml/XMLPath;

    move-result-object v0

    sget-object v1, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->TAG_action:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/reandroid/xml/XMLPath;->element(Ljava/lang/String;)Lcom/reandroid/xml/XMLPath;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->newChildElement(Lcom/reandroid/xml/XMLPath;)Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    sget-object v0, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->NAME_name:Ljava/lang/String;

    sget v1, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->ID_name:I

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getOrCreateAndroidAttribute(Ljava/lang/String;I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object v0

    sget-object v1, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->VALUE_android_intent_action_MAIN:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setValueAsString(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getParentElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    sget-object v0, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->TAG_category:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->newElement(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object v0

    sget-object v1, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->NAME_name:Ljava/lang/String;

    sget v2, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->ID_name:I

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getOrCreateAndroidAttribute(Ljava/lang/String;I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object v0

    const-string v1, "android.intent.category.DEFAULT"

    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setValueAsString(Ljava/lang/String;)V

    sget-object v0, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->TAG_category:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->newElement(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object v0

    sget-object v1, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->NAME_name:Ljava/lang/String;

    sget v2, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->ID_name:I

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getOrCreateAndroidAttribute(Ljava/lang/String;I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object v0

    const-string v1, "android.intent.category.LAUNCHER"

    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setValueAsString(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getParentElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object v0

    sget-object p0, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->NAME_exported:Ljava/lang/String;

    sget v1, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->ID_exported:I

    invoke-virtual {v0, p0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getOrCreateAndroidAttribute(Ljava/lang/String;I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object p0

    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setValueAsBoolean(Z)V

    :cond_0
    sget-object p0, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->NAME_name:Ljava/lang/String;

    sget v1, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->ID_name:I

    invoke-virtual {v0, p0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getOrCreateAndroidAttribute(Ljava/lang/String;I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setValueAsString(Ljava/lang/String;)V

    return-object v0
.end method

.method public getOrCreateNamedElement(Lcom/reandroid/xml/XMLPath;Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlElement;
    .locals 2

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getNamedElement(Lcom/reandroid/xml/XMLPath;Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object v0

    if-nez v0, :cond_0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->newChildElement(Lcom/reandroid/xml/XMLPath;)Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p1

    sget-object v0, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->NAME_name:Ljava/lang/String;

    sget v1, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->ID_name:I

    invoke-virtual {p1, v0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getOrCreateAndroidAttribute(Ljava/lang/String;I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object v0

    invoke-virtual {v0, p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setValueAsString(Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->ensureAboveApplication(Lcom/reandroid/arsc/chunk/xml/ResXmlElement;)V

    return-object p1

    :cond_0
    return-object v0
.end method

.method public getPackageName()Ljava/lang/String;
    .locals 3

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getManifestElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    sget-object v1, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->NAME_PACKAGE:Ljava/lang/String;

    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->searchAttributeByName(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object v1

    sget-object v2, Lcom/reandroid/arsc/value/ValueType;->STRING:Lcom/reandroid/arsc/value/ValueType;

    if-ne v1, v2, :cond_1

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getValueAsString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    return-object v0
.end method

.method public getPlatformBuildVersionCode()Ljava/lang/Integer;
    .locals 3

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getManifestElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    sget-object v1, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->NAME_platformBuildVersionCode:Ljava/lang/String;

    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->searchAttributeByName(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object v1

    sget-object v2, Lcom/reandroid/arsc/value/ValueType;->DEC:Lcom/reandroid/arsc/value/ValueType;

    if-ne v1, v2, :cond_1

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getData()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    :cond_1
    return-object v0
.end method

.method public getPlatformBuildVersionName()Ljava/lang/Object;
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getManifestElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    sget-object v1, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->NAME_platformBuildVersionName:Ljava/lang/String;

    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->searchAttributeByName(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object p0

    if-nez p0, :cond_1

    return-object v0

    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object v0

    sget-object v1, Lcom/reandroid/arsc/value/ValueType;->STRING:Lcom/reandroid/arsc/value/ValueType;

    if-ne v0, v1, :cond_2

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getValueAsString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getData()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public getRoundIconResourceId()I
    .locals 3

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getApplicationElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    sget v1, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->ID_roundIcon:I

    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->searchAttributeByResourceId(I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object v1

    sget-object v2, Lcom/reandroid/arsc/value/ValueType;->REFERENCE:Lcom/reandroid/arsc/value/ValueType;

    if-ne v1, v2, :cond_1

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getData()I

    move-result p0

    return p0

    :cond_1
    return v0
.end method

.method public getSplit()Ljava/lang/String;
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getManifestElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    sget-object v1, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->NAME_split:Ljava/lang/String;

    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->searchAttributeByName(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getValueAsString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    return-object v0
.end method

.method public getTargetSdkVersion()Ljava/lang/Integer;
    .locals 3

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getManifestElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    sget-object v1, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->TAG_uses_sdk:Ljava/lang/String;

    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getElement(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    if-nez p0, :cond_1

    return-object v0

    :cond_1
    sget v1, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->ID_targetSdkVersion:I

    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->searchAttributeByResourceId(I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object p0

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object v1

    sget-object v2, Lcom/reandroid/arsc/value/ValueType;->DEC:Lcom/reandroid/arsc/value/ValueType;

    if-ne v1, v2, :cond_2

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getData()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    :cond_2
    return-object v0
.end method

.method public getUsesPermission(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlElement;
    .locals 2

    sget-object v0, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->PATH_MANIFEST:Lcom/reandroid/xml/XMLPath;

    sget-object v1, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->TAG_uses_permission:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/reandroid/xml/XMLPath;->element(Ljava/lang/String;)Lcom/reandroid/xml/XMLPath;

    move-result-object v0

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getNamedElement(Lcom/reandroid/xml/XMLPath;Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    return-object p0
.end method

.method public getUsesPermissions()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->PATH_MANIFEST:Lcom/reandroid/xml/XMLPath;

    sget-object v1, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->TAG_uses_permission:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/reandroid/xml/XMLPath;->element(Ljava/lang/String;)Lcom/reandroid/xml/XMLPath;

    move-result-object v0

    sget v1, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->ID_name:I

    invoke-virtual {v0, v1}, Lcom/reandroid/xml/XMLPath;->attribute(I)Lcom/reandroid/xml/XMLPath;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/reandroid/xml/XMLPath;->find(Lcom/reandroid/xml/base/Document;)Ljava/util/Iterator;

    move-result-object p0

    new-instance v0, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {p0, v0}, Lcom/reandroid/utils/collection/ComputeIterator;->of(Ljava/util/Iterator;Ljava/util/function/Function;)Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/collection/CollectionUtil;->toList(Ljava/util/Iterator;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public getVersionCode()Ljava/lang/Integer;
    .locals 1

    sget v0, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->ID_versionCode:I

    invoke-direct {p0, v0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getManifestAttributeInt(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public getVersionName()Ljava/lang/String;
    .locals 1

    sget v0, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->ID_versionName:I

    invoke-direct {p0, v0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getManifestAttributeString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public guessApkType()Lcom/reandroid/arsc/ApkFile$ApkType;
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->isSplit()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object p0, Lcom/reandroid/arsc/ApkFile$ApkType;->SPLIT:Lcom/reandroid/arsc/ApkFile$ApkType;

    return-object p0

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->isCoreApp()Ljava/lang/Boolean;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object p0, Lcom/reandroid/arsc/ApkFile$ApkType;->CORE:Lcom/reandroid/arsc/ApkFile$ApkType;

    return-object p0

    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getMainActivity()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    if-eqz p0, :cond_2

    sget-object p0, Lcom/reandroid/arsc/ApkFile$ApkType;->BASE:Lcom/reandroid/arsc/ApkFile$ApkType;

    return-object p0

    :cond_2
    const/4 p0, 0x0

    return-object p0
.end method

.method public guessCurrentPackageId()I
    .locals 1

    iget v0, p0, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->mGuessedPackageId:I

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getIconResourceId()I

    move-result v0

    shr-int/lit8 v0, v0, 0x18

    and-int/lit16 v0, v0, 0xff

    iput v0, p0, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->mGuessedPackageId:I

    :cond_0
    return v0
.end method

.method public isCoreApp()Ljava/lang/Boolean;
    .locals 3

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getManifestElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    sget-object v1, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->NAME_coreApp:Ljava/lang/String;

    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->searchAttributeByName(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object p0

    if-nez p0, :cond_1

    return-object v0

    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object v1

    sget-object v2, Lcom/reandroid/arsc/value/ValueType;->BOOLEAN:Lcom/reandroid/arsc/value/ValueType;

    if-eq v1, v2, :cond_2

    return-object v0

    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getValueAsBoolean()Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public isDebuggable()Z
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getApplicationElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    if-eqz p0, :cond_0

    sget v0, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->ID_debuggable:I

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->searchAttributeByResourceId(I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getValueAsBoolean()Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isExtractNativeLibs()Ljava/lang/Boolean;
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getApplicationElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    if-eqz p0, :cond_0

    sget v0, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->ID_extractNativeLibs:I

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->searchAttributeByResourceId(I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object v0

    sget-object v1, Lcom/reandroid/arsc/value/ValueType;->BOOLEAN:Lcom/reandroid/arsc/value/ValueType;

    if-ne v0, v1, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getValueAsBoolean()Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public isFusingInclude()Z
    .locals 2

    sget-object v0, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->PATH_MANIFEST:Lcom/reandroid/xml/XMLPath;

    const-string v1, "/module/fusing;include=true"

    invoke-virtual {v0, v1}, Lcom/reandroid/xml/XMLPath;->parse(Ljava/lang/String;)Lcom/reandroid/xml/XMLPath;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/reandroid/xml/XMLPath;->findFirst(Lcom/reandroid/xml/base/Document;)Lcom/reandroid/xml/base/NamedNode;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object v0

    sget-object v1, Lcom/reandroid/arsc/value/ValueType;->BOOLEAN:Lcom/reandroid/arsc/value/ValueType;

    if-ne v0, v1, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getValueAsBoolean()Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isSplit()Z
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getManifestElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    sget-object v1, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->NAME_split:Ljava/lang/String;

    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->searchAttributeByName(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object p0

    if-eqz p0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    return v0
.end method

.method public listActivities()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/reandroid/arsc/chunk/xml/ResXmlElement;",
            ">;"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    new-instance v0, Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-direct {v0}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>()V

    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getActivities(Z)Ljava/util/Iterator;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/reandroid/utils/collection/ArrayCollection;->addAll(Ljava/util/Iterator;)V

    return-object v0
.end method

.method public listApplicationElementsByTag(Ljava/lang/String;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/reandroid/arsc/chunk/xml/ResXmlElement;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->PATH_APPLICATION:Lcom/reandroid/xml/XMLPath;

    invoke-virtual {v0, p1}, Lcom/reandroid/xml/XMLPath;->element(Ljava/lang/String;)Lcom/reandroid/xml/XMLPath;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/reandroid/xml/XMLPath;->list(Lcom/reandroid/xml/base/Document;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public relativeClassName(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x2e

    if-eq v0, v1, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getPackageName()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p1, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-eq v0, p0, :cond_0

    invoke-virtual {p1, p0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    if-ne v0, v1, :cond_0

    invoke-virtual {p1, p0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    return-object p1
.end method

.method selectPackageBlock(Lcom/reandroid/arsc/chunk/TableBlock;)Lcom/reandroid/arsc/chunk/PackageBlock;
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getIconResourceId()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/reandroid/arsc/chunk/TableBlock;->getResource(I)Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object v0

    if-nez v0, :cond_0

    invoke-super {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->selectPackageBlock(Lcom/reandroid/arsc/chunk/TableBlock;)Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object p0

    return-object p0

    :cond_0
    invoke-virtual {v0}, Lcom/reandroid/arsc/model/ResourceEntry;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object v1

    if-eq v1, p1, :cond_1

    invoke-super {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->selectPackageBlock(Lcom/reandroid/arsc/chunk/TableBlock;)Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object p0

    return-object p0

    :cond_1
    return-object v0
.end method

.method public setApplicationClassName(Ljava/lang/String;)V
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getOrCreateApplicationElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    sget-object v0, Lcom/reandroid/app/AndroidManifest;->NAME_name:Ljava/lang/String;

    sget v1, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->ID_name:I

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getOrCreateAndroidAttribute(Ljava/lang/String;I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setValueAsString(Ljava/lang/String;)V

    return-void
.end method

.method public setApplicationLabel(I)V
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getOrCreateApplicationElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    sget-object v0, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->NAME_label:Ljava/lang/String;

    sget v1, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->ID_label:I

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getOrCreateAndroidAttribute(Ljava/lang/String;I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object p0

    sget-object v0, Lcom/reandroid/arsc/value/ValueType;->REFERENCE:Lcom/reandroid/arsc/value/ValueType;

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setTypeAndData(Lcom/reandroid/arsc/value/ValueType;I)V

    return-void
.end method

.method public setApplicationLabel(Ljava/lang/String;)V
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getOrCreateApplicationElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    sget-object v0, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->NAME_label:Ljava/lang/String;

    sget v1, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->ID_label:I

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getOrCreateAndroidAttribute(Ljava/lang/String;I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setValueAsString(Ljava/lang/String;)V

    return-void
.end method

.method public setCompileSdkVersion(I)V
    .locals 2

    sget-object v0, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->NAME_compileSdkVersion:Ljava/lang/String;

    sget v1, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->ID_compileSdkVersion:I

    invoke-direct {p0, v0, v1, p1}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->setManifestAttributeInt(Ljava/lang/String;II)V

    return-void
.end method

.method public setCompileSdkVersionCodename(Ljava/lang/String;)V
    .locals 2

    sget-object v0, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->NAME_compileSdkVersionCodename:Ljava/lang/String;

    sget v1, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->ID_compileSdkVersionCodename:I

    invoke-direct {p0, v0, v1, p1}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->setManifestAttributeString(Ljava/lang/String;ILjava/lang/String;)V

    return-void
.end method

.method public setDebuggable(Z)V
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getApplicationElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    if-eqz p0, :cond_2

    sget v0, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->ID_debuggable:I

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->searchAttributeByResourceId(I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object v0

    if-eqz p1, :cond_1

    if-nez v0, :cond_0

    sget-object p1, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->NAME_debuggable:Ljava/lang/String;

    sget v0, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->ID_debuggable:I

    invoke-virtual {p0, p1, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->createAndroidAttribute(Ljava/lang/String;I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object v0

    :cond_0
    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setValueAsBoolean(Z)V

    return-void

    :cond_1
    if-eqz v0, :cond_2

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->removeAttribute(Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;)Z

    :cond_2
    return-void
.end method

.method public setExtractNativeLibs(Ljava/lang/Boolean;)V
    .locals 2

    if-nez p1, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getApplicationElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getOrCreateApplicationElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    :goto_0
    if-eqz p0, :cond_2

    if-nez p1, :cond_1

    sget p1, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->ID_extractNativeLibs:I

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->removeAttributesWithId(I)Z

    return-void

    :cond_1
    sget-object v0, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->NAME_extractNativeLibs:Ljava/lang/String;

    sget v1, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->ID_extractNativeLibs:I

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getOrCreateAndroidAttribute(Ljava/lang/String;I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object p0

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setValueAsBoolean(Z)V

    :cond_2
    return-void
.end method

.method public setIconResourceId(I)V
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getOrCreateApplicationElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    sget-object v0, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->NAME_icon:Ljava/lang/String;

    sget v1, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->ID_icon:I

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getOrCreateAndroidAttribute(Ljava/lang/String;I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object p0

    sget-object v0, Lcom/reandroid/arsc/value/ValueType;->REFERENCE:Lcom/reandroid/arsc/value/ValueType;

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setTypeAndData(Lcom/reandroid/arsc/value/ValueType;I)V

    return-void
.end method

.method public setMainActivityClassName(Ljava/lang/String;)V
    .locals 0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getOrCreateMainActivity(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    return-void
.end method

.method public setMinSdkVersion(I)V
    .locals 2

    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getOrCreateManifestElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    sget-object v0, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->TAG_uses_sdk:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getElement(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object v0

    if-nez v0, :cond_0

    sget-object v0, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->TAG_uses_sdk:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->newElement(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object v0

    :cond_0
    sget-object p0, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->NAME_minSdkVersion:Ljava/lang/String;

    sget v1, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->ID_minSdkVersion:I

    invoke-virtual {v0, p0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getOrCreateAndroidAttribute(Ljava/lang/String;I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object p0

    sget-object v0, Lcom/reandroid/arsc/value/ValueType;->DEC:Lcom/reandroid/arsc/value/ValueType;

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setTypeAndData(Lcom/reandroid/arsc/value/ValueType;I)V

    return-void
.end method

.method public setPackageName(Ljava/lang/String;)V
    .locals 2

    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getOrCreateManifestElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    sget-object v0, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->NAME_PACKAGE:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getOrCreateAttribute(Ljava/lang/String;I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setValueAsString(Ljava/lang/String;)V

    return-void
.end method

.method public setPlatformBuildVersionCode(I)V
    .locals 2

    sget-object v0, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->NAME_platformBuildVersionCode:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1, p1}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->setManifestAttributeInt(Ljava/lang/String;II)V

    return-void
.end method

.method public setPlatformBuildVersionName(Ljava/lang/Object;)V
    .locals 2

    instance-of v0, p1, Ljava/lang/Integer;

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Ljava/lang/Integer;

    goto :goto_0

    :cond_0
    :try_start_0
    move-object v0, p1

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x0

    if-eqz v0, :cond_1

    sget-object p1, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->NAME_platformBuildVersionName:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-direct {p0, p1, v1, v0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->setManifestAttributeInt(Ljava/lang/String;II)V

    goto :goto_1

    :cond_1
    sget-object v0, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->NAME_platformBuildVersionName:Ljava/lang/String;

    check-cast p1, Ljava/lang/String;

    invoke-direct {p0, v0, v1, p1}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->setManifestAttributeString(Ljava/lang/String;ILjava/lang/String;)V

    :goto_1
    return-void
.end method

.method public setRoundIconResourceId(I)V
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getOrCreateApplicationElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    sget-object v0, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->NAME_icon:Ljava/lang/String;

    sget v1, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->ID_roundIcon:I

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getOrCreateAndroidAttribute(Ljava/lang/String;I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object p0

    sget-object v0, Lcom/reandroid/arsc/value/ValueType;->REFERENCE:Lcom/reandroid/arsc/value/ValueType;

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setTypeAndData(Lcom/reandroid/arsc/value/ValueType;I)V

    return-void
.end method

.method public setSplit(Ljava/lang/String;Z)V
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getManifestElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    if-eqz p0, :cond_1

    if-eqz p2, :cond_0

    sget-object p2, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->NAME_split:Ljava/lang/String;

    const/4 v0, 0x0

    invoke-virtual {p0, p2, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getOrCreateAttribute(Ljava/lang/String;I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object p0

    goto :goto_0

    :cond_0
    sget-object p2, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->NAME_split:Ljava/lang/String;

    invoke-virtual {p0, p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->searchAttributeByName(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object p0

    if-nez p0, :cond_2

    :cond_1
    return-void

    :cond_2
    :goto_0
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setValueAsString(Ljava/lang/String;)V

    return-void
.end method

.method public setTargetSdkVersion(I)V
    .locals 2

    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getOrCreateManifestElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    sget-object v0, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->TAG_uses_sdk:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getElement(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object v0

    if-nez v0, :cond_0

    sget-object v0, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->TAG_uses_sdk:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->newElement(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object v0

    :cond_0
    sget-object p0, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->NAME_targetSdkVersion:Ljava/lang/String;

    sget v1, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->ID_targetSdkVersion:I

    invoke-virtual {v0, p0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getOrCreateAndroidAttribute(Ljava/lang/String;I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object p0

    sget-object v0, Lcom/reandroid/arsc/value/ValueType;->DEC:Lcom/reandroid/arsc/value/ValueType;

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setTypeAndData(Lcom/reandroid/arsc/value/ValueType;I)V

    return-void
.end method

.method public setVersionCode(I)V
    .locals 2

    sget-object v0, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->NAME_versionCode:Ljava/lang/String;

    sget v1, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->ID_versionCode:I

    invoke-direct {p0, v0, v1, p1}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->setManifestAttributeInt(Ljava/lang/String;II)V

    return-void
.end method

.method public setVersionName(Ljava/lang/String;)V
    .locals 2

    sget-object v0, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->NAME_versionName:Ljava/lang/String;

    sget v1, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->ID_versionName:I

    invoke-direct {p0, v0, v1, p1}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->setManifestAttributeString(Ljava/lang/String;ILjava/lang/String;)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 5

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->touchChildNodesForDebug()V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "{"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->NAME_PACKAGE:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-object v4, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->NAME_versionCode:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getVersionCode()Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-object v4, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->NAME_versionName:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getVersionName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-object v4, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->NAME_compileSdkVersion:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getCompileSdkVersion()Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-object v4, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->NAME_compileSdkVersionCodename:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getCompileSdkVersionCodename()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getUsesPermissions()Ljava/util/List;

    move-result-object p0

    const-string v2, ", PERMISSIONS["

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v2, 0x0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    if-eqz v2, :cond_0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_0
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x1

    goto :goto_0

    :cond_1
    const-string p0, "]}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
