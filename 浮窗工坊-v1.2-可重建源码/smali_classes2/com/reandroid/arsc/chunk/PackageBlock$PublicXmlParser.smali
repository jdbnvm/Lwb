.class public Lcom/reandroid/arsc/chunk/PackageBlock$PublicXmlParser;
.super Ljava/lang/Object;
.source "PackageBlock.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/arsc/chunk/PackageBlock;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "PublicXmlParser"
.end annotation


# instance fields
.field private mInitializeIds:Z

.field private final packageBlock:Lcom/reandroid/arsc/chunk/PackageBlock;


# direct methods
.method private constructor <init>(Lcom/reandroid/arsc/chunk/PackageBlock;)V
    .locals 1

    .line 882
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 881
    iput-boolean v0, p0, Lcom/reandroid/arsc/chunk/PackageBlock$PublicXmlParser;->mInitializeIds:Z

    .line 883
    iput-object p1, p0, Lcom/reandroid/arsc/chunk/PackageBlock$PublicXmlParser;->packageBlock:Lcom/reandroid/arsc/chunk/PackageBlock;

    return-void
.end method

.method synthetic constructor <init>(Lcom/reandroid/arsc/chunk/PackageBlock;Lcom/reandroid/arsc/chunk/PackageBlock$1;)V
    .locals 0

    .line 879
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/chunk/PackageBlock$PublicXmlParser;-><init>(Lcom/reandroid/arsc/chunk/PackageBlock;)V

    return-void
.end method

.method private isInitializeIds()Z
    .locals 0

    .line 896
    iget-boolean p0, p0, Lcom/reandroid/arsc/chunk/PackageBlock$PublicXmlParser;->mInitializeIds:Z

    return p0
.end method

.method private parseElements(Lorg/xmlpull/v1/XmlPullParser;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 899
    :goto_0
    invoke-static {p1}, Lcom/reandroid/xml/XMLUtil;->ensureStartTag(Lorg/xmlpull/v1/XmlPullParser;)I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    .line 900
    invoke-static {p1}, Lcom/reandroid/xml/XMLElement;->parseElement(Lorg/xmlpull/v1/XmlPullParser;)Lcom/reandroid/xml/XMLElement;

    move-result-object v0

    .line 901
    invoke-direct {p0, v0}, Lcom/reandroid/arsc/chunk/PackageBlock$PublicXmlParser;->parsePublicTag(Lcom/reandroid/xml/XMLElement;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private parsePublicTag(Lcom/reandroid/xml/XMLElement;)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/arsc/coder/xml/XmlEncodeException;
        }
    .end annotation

    .line 905
    sget-object v0, Lcom/reandroid/arsc/chunk/PackageBlock;->TAG_public:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/reandroid/xml/XMLElement;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 908
    sget-object v0, Lcom/reandroid/arsc/chunk/PackageBlock;->ATTR_id:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/reandroid/xml/XMLElement;->getAttributeValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 909
    sget-object v1, Lcom/reandroid/arsc/chunk/PackageBlock;->ATTR_type:Ljava/lang/String;

    invoke-virtual {p1, v1}, Lcom/reandroid/xml/XMLElement;->getAttributeValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 910
    sget-object v2, Lcom/reandroid/arsc/chunk/PackageBlock;->ATTR_name:Ljava/lang/String;

    invoke-virtual {p1, v2}, Lcom/reandroid/xml/XMLElement;->getAttributeValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 911
    const-string v3, "Missing attribute: \'"

    const-string v4, "\', "

    if-eqz v0, :cond_7

    if-eqz v1, :cond_6

    if-eqz v2, :cond_5

    .line 923
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/reandroid/arsc/coder/ValueCoder;->encodeHexOrInteger(Ljava/lang/String;)Lcom/reandroid/arsc/coder/EncodeResult;

    move-result-object v3

    if-eqz v3, :cond_4

    .line 927
    iget v3, v3, Lcom/reandroid/arsc/coder/EncodeResult;->value:I

    shr-int/lit8 v5, v3, 0x18

    and-int/lit16 v5, v5, 0xff

    .line 929
    iget-object v6, p0, Lcom/reandroid/arsc/chunk/PackageBlock$PublicXmlParser;->packageBlock:Lcom/reandroid/arsc/chunk/PackageBlock;

    .line 930
    invoke-virtual {v6}, Lcom/reandroid/arsc/chunk/PackageBlock;->getId()I

    move-result v7

    if-nez v7, :cond_0

    .line 932
    invoke-virtual {v6, v5}, Lcom/reandroid/arsc/chunk/PackageBlock;->setId(I)V

    goto :goto_0

    :cond_0
    if-ne v7, v5, :cond_2

    :goto_0
    shr-int/lit8 v5, v3, 0x10

    and-int/lit16 v5, v5, 0xff

    if-eqz v5, :cond_3

    .line 941
    invoke-virtual {v6, v5, v1}, Lcom/reandroid/arsc/chunk/PackageBlock;->getOrCreateTypeString(ILjava/lang/String;)Lcom/reandroid/arsc/item/TypeString;

    move-result-object p1

    .line 942
    invoke-virtual {p1}, Lcom/reandroid/arsc/item/TypeString;->getId()I

    move-result p1

    const v0, 0xffff

    and-int/2addr v3, v0

    .line 944
    invoke-virtual {v6, p1, v3}, Lcom/reandroid/arsc/chunk/PackageBlock;->getResource(II)Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 945
    invoke-virtual {v0}, Lcom/reandroid/arsc/model/ResourceEntry;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    .line 946
    invoke-virtual {v0, v2}, Lcom/reandroid/arsc/model/ResourceEntry;->setName(Ljava/lang/String;)V

    return-void

    :cond_1
    int-to-byte p1, p1

    .line 948
    const-string v0, ""

    invoke-virtual {v6, p1, v0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getOrCreateTypeBlock(BLjava/lang/String;)Lcom/reandroid/arsc/chunk/TypeBlock;

    move-result-object p1

    .line 949
    invoke-virtual {p1, v3}, Lcom/reandroid/arsc/chunk/TypeBlock;->getOrCreateEntry(I)Lcom/reandroid/arsc/value/Entry;

    move-result-object v0

    const/4 v1, 0x1

    .line 950
    invoke-virtual {v0, v2, v1}, Lcom/reandroid/arsc/value/Entry;->setName(Ljava/lang/String;Z)Lcom/reandroid/arsc/item/SpecString;

    .line 951
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/PackageBlock$PublicXmlParser;->isInitializeIds()Z

    move-result p0

    if-eqz p0, :cond_2

    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/TypeBlock;->isTypeId()Z

    move-result p0

    if-eqz p0, :cond_2

    const/4 p0, 0x0

    .line 952
    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/value/Entry;->setValueAsBoolean(Z)Lcom/reandroid/arsc/value/ResValue;

    .line 953
    invoke-virtual {v0}, Lcom/reandroid/arsc/value/Entry;->getHeader()Lcom/reandroid/arsc/value/ValueHeader;

    move-result-object p0

    .line 954
    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/value/ValueHeader;->setPublic(Z)V

    .line 955
    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/value/ValueHeader;->setWeak(Z)V

    :cond_2
    return-void

    .line 938
    :cond_3
    new-instance p0, Lcom/reandroid/arsc/coder/xml/XmlEncodeException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Type id is zero: \'"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 939
    invoke-virtual {p1}, Lcom/reandroid/xml/XMLElement;->getDebugText()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/reandroid/arsc/coder/xml/XmlEncodeException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 925
    :cond_4
    new-instance p0, Lcom/reandroid/arsc/coder/xml/XmlEncodeException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid id value: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/reandroid/xml/XMLElement;->getDebugText()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/reandroid/arsc/coder/xml/XmlEncodeException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 920
    :cond_5
    new-instance p0, Lcom/reandroid/arsc/coder/xml/XmlEncodeException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lcom/reandroid/arsc/chunk/PackageBlock;->ATTR_name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 921
    invoke-virtual {p1}, Lcom/reandroid/xml/XMLElement;->getDebugText()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/reandroid/arsc/coder/xml/XmlEncodeException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 916
    :cond_6
    new-instance p0, Lcom/reandroid/arsc/coder/xml/XmlEncodeException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lcom/reandroid/arsc/chunk/PackageBlock;->ATTR_type:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 917
    invoke-virtual {p1}, Lcom/reandroid/xml/XMLElement;->getDebugText()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/reandroid/arsc/coder/xml/XmlEncodeException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 912
    :cond_7
    new-instance p0, Lcom/reandroid/arsc/coder/xml/XmlEncodeException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lcom/reandroid/arsc/chunk/PackageBlock;->ATTR_id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 913
    invoke-virtual {p1}, Lcom/reandroid/xml/XMLElement;->getDebugText()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/reandroid/arsc/coder/xml/XmlEncodeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private parseResourcesAttributes(Lcom/reandroid/xml/XMLElement;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 981
    sget-object v0, Lcom/reandroid/arsc/chunk/PackageBlock;->ATTR_package:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/reandroid/xml/XMLElement;->getAttributeValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 982
    invoke-static {v0}, Lcom/reandroid/utils/StringsUtil;->isWhiteSpace(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    sget-object v1, Lcom/reandroid/arsc/chunk/PackageBlock;->EMPTY_PACKAGE_NAME:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 983
    iget-object v1, p0, Lcom/reandroid/arsc/chunk/PackageBlock$PublicXmlParser;->packageBlock:Lcom/reandroid/arsc/chunk/PackageBlock;

    invoke-virtual {v1, v0}, Lcom/reandroid/arsc/chunk/PackageBlock;->setName(Ljava/lang/String;)V

    .line 985
    :cond_0
    sget-object v0, Lcom/reandroid/arsc/chunk/PackageBlock;->ATTR_id:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/reandroid/xml/XMLElement;->getAttributeValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 986
    invoke-static {v0}, Lcom/reandroid/utils/StringsUtil;->isWhiteSpace(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    iget-object v1, p0, Lcom/reandroid/arsc/chunk/PackageBlock$PublicXmlParser;->packageBlock:Lcom/reandroid/arsc/chunk/PackageBlock;

    invoke-virtual {v1}, Lcom/reandroid/arsc/chunk/PackageBlock;->getId()I

    move-result v1

    if-nez v1, :cond_2

    .line 988
    invoke-static {v0}, Lcom/reandroid/arsc/coder/ValueCoder;->encodeHexOrInteger(Ljava/lang/String;)Lcom/reandroid/arsc/coder/EncodeResult;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 989
    iget v1, v0, Lcom/reandroid/arsc/coder/EncodeResult;->value:I

    invoke-static {v1}, Lcom/reandroid/arsc/chunk/PackageBlock;->isPackageId(I)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 992
    iget-object v1, p0, Lcom/reandroid/arsc/chunk/PackageBlock$PublicXmlParser;->packageBlock:Lcom/reandroid/arsc/chunk/PackageBlock;

    iget v0, v0, Lcom/reandroid/arsc/coder/EncodeResult;->value:I

    invoke-virtual {v1, v0}, Lcom/reandroid/arsc/chunk/PackageBlock;->setId(I)V

    goto :goto_0

    .line 990
    :cond_1
    new-instance p0, Lcom/reandroid/arsc/coder/xml/XmlEncodeException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid id value: \'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/reandroid/xml/XMLElement;->getDebugText()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\'"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/reandroid/arsc/coder/xml/XmlEncodeException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 994
    :cond_2
    :goto_0
    sget-object v0, Lcom/reandroid/arsc/chunk/TableBlock;->ATTR_null_table:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/reandroid/xml/XMLElement;->getAttributeValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 995
    const-string v0, "true"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 996
    iget-object p0, p0, Lcom/reandroid/arsc/chunk/PackageBlock$PublicXmlParser;->packageBlock:Lcom/reandroid/arsc/chunk/PackageBlock;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object p0

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/TableBlock;->setNull(Z)V

    :cond_3
    return-void
.end method

.method private parseResourcesAttributes(Lorg/xmlpull/v1/XmlPullParser;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 960
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v0

    if-nez v0, :cond_0

    .line 964
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 966
    :goto_0
    invoke-static {p1}, Lcom/reandroid/xml/XMLUtil;->ensureStartTag(Lorg/xmlpull/v1/XmlPullParser;)I

    move-result v1

    const/4 v2, 0x2

    if-ne v1, v2, :cond_3

    .line 971
    sget-object v1, Lcom/reandroid/arsc/chunk/PackageBlock;->TAG_resources:Ljava/lang/String;

    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 972
    new-instance v0, Lcom/reandroid/xml/XMLElement;

    sget-object v1, Lcom/reandroid/arsc/chunk/PackageBlock;->TAG_resources:Ljava/lang/String;

    invoke-direct {v0, v1}, Lcom/reandroid/xml/XMLElement;-><init>(Ljava/lang/String;)V

    .line 973
    invoke-virtual {v0, p1}, Lcom/reandroid/xml/XMLElement;->parseAttributes(Lorg/xmlpull/v1/XmlPullParser;)V

    .line 974
    invoke-direct {p0, v0}, Lcom/reandroid/arsc/chunk/PackageBlock$PublicXmlParser;->parseResourcesAttributes(Lcom/reandroid/xml/XMLElement;)V

    .line 975
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    return-void

    :cond_1
    if-nez v0, :cond_2

    return-void

    .line 977
    :cond_2
    new-instance p0, Lcom/reandroid/arsc/coder/xml/XmlEncodeException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Expecting <resources> tag but found: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/reandroid/arsc/coder/xml/XmlEncodeException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 968
    :cond_3
    new-instance p0, Lcom/reandroid/arsc/coder/xml/XmlEncodeException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Expecting xml state START_TAG but found: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 969
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result p1

    invoke-static {p1}, Lcom/reandroid/xml/XMLUtil;->toEventName(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/reandroid/arsc/coder/xml/XmlEncodeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public parse(Lorg/xmlpull/v1/XmlPullParser;)Lcom/reandroid/arsc/chunk/PackageBlock$PublicXmlParser;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 890
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/chunk/PackageBlock$PublicXmlParser;->parseResourcesAttributes(Lorg/xmlpull/v1/XmlPullParser;)V

    .line 891
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/chunk/PackageBlock$PublicXmlParser;->parseElements(Lorg/xmlpull/v1/XmlPullParser;)V

    .line 892
    invoke-static {p1}, Lcom/reandroid/utils/io/IOUtil;->close(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setInitializeIds(Z)Lcom/reandroid/arsc/chunk/PackageBlock$PublicXmlParser;
    .locals 0

    .line 886
    iput-boolean p1, p0, Lcom/reandroid/arsc/chunk/PackageBlock$PublicXmlParser;->mInitializeIds:Z

    return-object p0
.end method
