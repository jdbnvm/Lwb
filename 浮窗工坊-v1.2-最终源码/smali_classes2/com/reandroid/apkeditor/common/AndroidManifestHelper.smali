.class public Lcom/reandroid/apkeditor/common/AndroidManifestHelper;
.super Ljava/lang/Object;
.source "AndroidManifestHelper.java"


# static fields
.field static final NAME_FILTER:Ljava/util/function/Predicate;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Predicate<",
            "Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 128
    new-instance v0, Lcom/reandroid/apkeditor/common/AndroidManifestHelper$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/reandroid/apkeditor/common/AndroidManifestHelper$$ExternalSyntheticLambda0;-><init>()V

    sput-object v0, Lcom/reandroid/apkeditor/common/AndroidManifestHelper;->NAME_FILTER:Ljava/util/function/Predicate;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static isNameResourceId(Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;)Z
    .locals 1

    .line 125
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getNameId()I

    move-result p0

    .line 126
    sget v0, Lcom/reandroid/app/AndroidManifest;->ID_name:I

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method static synthetic lambda$listSplitRequired$0(Lcom/reandroid/arsc/chunk/xml/ResXmlElement;)Z
    .locals 4

    .line 39
    sget-object v0, Lcom/reandroid/app/AndroidManifest;->TAG_meta_data:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->equalsName(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 42
    :cond_0
    sget-object v0, Lcom/reandroid/apkeditor/common/AndroidManifestHelper;->NAME_FILTER:Ljava/util/function/Predicate;

    .line 43
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getAttributes(Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object v0

    .line 42
    invoke-static {v0}, Lcom/reandroid/utils/collection/CollectionUtil;->getFirst(Ljava/util/Iterator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    if-nez v0, :cond_1

    return v1

    .line 47
    :cond_1
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getValueAsString()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_2

    return v1

    .line 51
    :cond_2
    const-string v2, "com.android.dynamic.apk.fused.modules"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_3

    .line 52
    sget v2, Lcom/reandroid/app/AndroidManifest;->ID_value:I

    invoke-virtual {p0, v2}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->searchAttributeByResourceId(I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object p0

    if-eqz p0, :cond_3

    .line 54
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getValueAsString()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_3

    .line 55
    const-string v2, "base"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    return v3

    .line 60
    :cond_3
    const-string p0, "com.android.vending."

    invoke-virtual {v0, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_4

    const-string p0, "com.android.stamp."

    .line 61
    invoke-virtual {v0, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_4

    return v1

    :cond_4
    return v3
.end method

.method static synthetic lambda$static$1(Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;)Z
    .locals 2

    .line 129
    invoke-static {p0}, Lcom/reandroid/apkeditor/common/AndroidManifestHelper;->isNameResourceId(Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 133
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object p0

    sget-object v0, Lcom/reandroid/arsc/value/ValueType;->STRING:Lcom/reandroid/arsc/value/ValueType;

    if-ne p0, v0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    return v1
.end method

.method public static listSplitRequired(Lcom/reandroid/arsc/chunk/xml/ResXmlElement;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/arsc/chunk/xml/ResXmlElement;",
            ")",
            "Ljava/util/List<",
            "Lcom/reandroid/arsc/chunk/xml/ResXmlElement;",
            ">;"
        }
    .end annotation

    if-nez p0, :cond_0

    .line 36
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyList;->of()Lcom/reandroid/utils/collection/EmptyList;

    move-result-object p0

    return-object p0

    .line 38
    :cond_0
    new-instance v0, Lcom/reandroid/apkeditor/common/AndroidManifestHelper$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/reandroid/apkeditor/common/AndroidManifestHelper$$ExternalSyntheticLambda1;-><init>()V

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getElements(Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/collection/CollectionUtil;->toList(Ljava/util/Iterator;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static removeAttributeFromManifestAndApplication(Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;ILcom/reandroid/apk/APKLogger;Ljava/lang/String;)V
    .locals 5

    if-eqz p1, :cond_2

    .line 100
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getManifestElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    if-nez p0, :cond_0

    if-eqz p2, :cond_2

    .line 103
    const-string p0, "WARN: AndroidManifest don\'t have <manifest>"

    invoke-interface {p2, p0}, Lcom/reandroid/apk/APKLogger;->logMessage(Ljava/lang/String;)V

    return-void

    .line 107
    :cond_0
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->removeAttributesWithId(I)Z

    move-result v0

    .line 108
    sget-object v1, Lcom/reandroid/app/AndroidManifest;->TAG_application:Ljava/lang/String;

    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getElement(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    .line 111
    const-string v1, ")"

    const-string v2, " ("

    const-string v3, "0x"

    if-eqz v0, :cond_1

    if-eqz p2, :cond_1

    .line 112
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v4, "Attributes on <manifest> removed: "

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 113
    invoke-static {v3, p1}, Lcom/reandroid/utils/HexUtil;->toHex8(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 112
    invoke-interface {p2, v0}, Lcom/reandroid/apk/APKLogger;->logMessage(Ljava/lang/String;)V

    :cond_1
    if-eqz p0, :cond_2

    .line 118
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->removeAttributesWithId(I)Z

    move-result p0

    if-eqz p0, :cond_2

    if-eqz p2, :cond_2

    .line 120
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Attributes on <application> removed: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 121
    invoke-static {v3, p1}, Lcom/reandroid/utils/HexUtil;->toHex8(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 120
    invoke-interface {p2, p0}, Lcom/reandroid/apk/APKLogger;->logMessage(Ljava/lang/String;)V

    :cond_2
    return-void
.end method

.method public static removeAttributeFromManifestById(Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;ILcom/reandroid/apk/APKLogger;)V
    .locals 1

    .line 81
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getManifestElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    if-nez p0, :cond_0

    if-eqz p2, :cond_1

    .line 84
    const-string p0, "WARN: AndroidManifest don\'t have <manifest>"

    invoke-interface {p2, p0}, Lcom/reandroid/apk/APKLogger;->logMessage(Ljava/lang/String;)V

    return-void

    .line 88
    :cond_0
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->removeAttributesWithId(I)Z

    move-result p0

    if-eqz p0, :cond_1

    if-eqz p2, :cond_1

    .line 90
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Removed-attribute : "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v0, "@0x"

    invoke-static {v0, p1}, Lcom/reandroid/utils/HexUtil;->toHex8(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-interface {p2, p0}, Lcom/reandroid/apk/APKLogger;->logMessage(Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public static removeAttributeFromManifestByName(Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;Ljava/lang/String;Lcom/reandroid/apk/APKLogger;)V
    .locals 1

    .line 67
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getManifestElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    if-nez p0, :cond_0

    if-eqz p2, :cond_1

    .line 70
    const-string p0, "WARN: AndroidManifest don\'t have <manifest>"

    invoke-interface {p2, p0}, Lcom/reandroid/apk/APKLogger;->logMessage(Ljava/lang/String;)V

    return-void

    .line 74
    :cond_0
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->removeAttributesWithName(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1

    if-eqz p2, :cond_1

    .line 76
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Removed-attribute : "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-interface {p2, p0}, Lcom/reandroid/apk/APKLogger;->logMessage(Ljava/lang/String;)V

    :cond_1
    return-void
.end method
