.class public abstract Lcom/reandroid/arsc/value/AttributeValue;
.super Lcom/reandroid/arsc/value/ValueItem;
.source "AttributeValue.java"


# direct methods
.method public constructor <init>(II)V
    .locals 0

    .line 27
    invoke-direct {p0, p1, p2}, Lcom/reandroid/arsc/value/ValueItem;-><init>(II)V

    return-void
.end method

.method private decodeDataAsAttr()Ljava/lang/String;
    .locals 1

    .line 124
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/AttributeValue;->resolveName()Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 126
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/AttributeValue;->getData()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/model/ResourceEntry;->decodeAttributeData(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method allowNullPrefixEncode()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method decodeDataAsAttrFormats()Ljava/lang/String;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public decodeName()Ljava/lang/String;
    .locals 1

    const/4 v0, 0x1

    .line 35
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/AttributeValue;->decodeName(Z)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public abstract decodeName(Z)Ljava/lang/String;
.end method

.method public abstract decodePrefix()Ljava/lang/String;
.end method

.method public decodeValue(Z)Ljava/lang/String;
    .locals 2

    .line 112
    sget-object v0, Lcom/reandroid/arsc/value/AttributeDataFormat;->INTEGER:Lcom/reandroid/arsc/value/AttributeDataFormat;

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/AttributeValue;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/value/AttributeDataFormat;->contains(Lcom/reandroid/arsc/value/ValueType;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 113
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/AttributeValue;->decodeDataAsAttrFormats()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    .line 115
    invoke-direct {p0}, Lcom/reandroid/arsc/value/AttributeValue;->decodeDataAsAttr()Ljava/lang/String;

    move-result-object v0

    :cond_0
    if-eqz v0, :cond_1

    return-object v0

    .line 121
    :cond_1
    invoke-super {p0, p1}, Lcom/reandroid/arsc/value/ValueItem;->decodeValue(Z)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public encodeAttrName(Ljava/lang/String;)Lcom/reandroid/arsc/model/ResourceEntry;
    .locals 1

    .line 47
    invoke-static {p1}, Lcom/reandroid/xml/XMLUtil;->splitPrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1}, Lcom/reandroid/xml/XMLUtil;->splitName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/arsc/value/AttributeValue;->encodeAttrName(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object p0

    return-object p0
.end method

.method public encodeAttrName(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/model/ResourceEntry;
    .locals 2

    const/4 v0, 0x0

    if-nez p2, :cond_0

    return-object v0

    :cond_0
    if-nez p1, :cond_1

    .line 54
    invoke-static {p2}, Lcom/reandroid/xml/XMLUtil;->splitPrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 56
    :cond_1
    invoke-static {p2}, Lcom/reandroid/xml/XMLUtil;->splitName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 57
    invoke-static {p2}, Lcom/reandroid/arsc/coder/ValueCoder;->encodeUnknownNameId(Ljava/lang/String;)Lcom/reandroid/arsc/coder/EncodeResult;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 59
    iget p1, v1, Lcom/reandroid/arsc/coder/EncodeResult;->value:I

    invoke-virtual {p0, p2, p1}, Lcom/reandroid/arsc/value/AttributeValue;->setName(Ljava/lang/String;I)V

    .line 60
    new-instance p1, Lcom/reandroid/arsc/model/ResourceEntry;

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/AttributeValue;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object p0

    iget p2, v1, Lcom/reandroid/arsc/coder/EncodeResult;->value:I

    invoke-direct {p1, p0, p2}, Lcom/reandroid/arsc/model/ResourceEntry;-><init>(Lcom/reandroid/arsc/chunk/PackageBlock;I)V

    return-object p1

    :cond_2
    if-nez p1, :cond_3

    .line 63
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/AttributeValue;->allowNullPrefixEncode()Z

    move-result v1

    if-nez v1, :cond_3

    return-object v0

    .line 67
    :cond_3
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/AttributeValue;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object v0

    .line 68
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object v1

    .line 69
    invoke-virtual {v1, v0, p1, p2}, Lcom/reandroid/arsc/chunk/TableBlock;->getAttrResource(Lcom/reandroid/arsc/chunk/PackageBlock;Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object p1

    if-eqz p1, :cond_4

    .line 71
    invoke-virtual {p1}, Lcom/reandroid/arsc/model/ResourceEntry;->getResourceId()I

    move-result v0

    invoke-virtual {p0, p2, v0}, Lcom/reandroid/arsc/value/AttributeValue;->setName(Ljava/lang/String;I)V

    :cond_4
    return-object p1
.end method

.method public encodeIdName(Ljava/lang/String;)Lcom/reandroid/arsc/model/ResourceEntry;
    .locals 1

    .line 76
    invoke-static {p1}, Lcom/reandroid/xml/XMLUtil;->splitPrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1}, Lcom/reandroid/xml/XMLUtil;->splitName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/arsc/value/AttributeValue;->encodeIdName(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object p0

    return-object p0
.end method

.method public encodeIdName(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/model/ResourceEntry;
    .locals 2

    const/4 v0, 0x0

    if-nez p2, :cond_0

    return-object v0

    :cond_0
    if-nez p1, :cond_1

    .line 83
    invoke-static {p2}, Lcom/reandroid/xml/XMLUtil;->splitPrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 85
    :cond_1
    invoke-static {p2}, Lcom/reandroid/xml/XMLUtil;->splitName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 86
    invoke-static {p2}, Lcom/reandroid/arsc/coder/ValueCoder;->encodeUnknownNameId(Ljava/lang/String;)Lcom/reandroid/arsc/coder/EncodeResult;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 88
    iget p1, v1, Lcom/reandroid/arsc/coder/EncodeResult;->value:I

    invoke-virtual {p0, p2, p1}, Lcom/reandroid/arsc/value/AttributeValue;->setName(Ljava/lang/String;I)V

    .line 89
    new-instance p1, Lcom/reandroid/arsc/model/ResourceEntry;

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/AttributeValue;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object p0

    iget p2, v1, Lcom/reandroid/arsc/coder/EncodeResult;->value:I

    invoke-direct {p1, p0, p2}, Lcom/reandroid/arsc/model/ResourceEntry;-><init>(Lcom/reandroid/arsc/chunk/PackageBlock;I)V

    return-object p1

    :cond_2
    if-nez p1, :cond_3

    .line 92
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/AttributeValue;->allowNullPrefixEncode()Z

    move-result v1

    if-nez v1, :cond_3

    return-object v0

    .line 96
    :cond_3
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/AttributeValue;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object v0

    .line 97
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object v1

    .line 98
    invoke-virtual {v1, v0, p1, p2}, Lcom/reandroid/arsc/chunk/TableBlock;->getIdResource(Lcom/reandroid/arsc/chunk/PackageBlock;Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object p1

    if-eqz p1, :cond_4

    .line 100
    invoke-virtual {p1}, Lcom/reandroid/arsc/model/ResourceEntry;->getResourceId()I

    move-result v0

    invoke-virtual {p0, p2, v0}, Lcom/reandroid/arsc/value/AttributeValue;->setName(Ljava/lang/String;I)V

    :cond_4
    return-object p1
.end method

.method public encodeStyleValue(Lcom/reandroid/arsc/model/ResourceEntry;Ljava/lang/String;)Lcom/reandroid/arsc/coder/EncodeResult;
    .locals 1

    const/4 v0, 0x0

    .line 41
    invoke-virtual {p0, v0, p1, p2}, Lcom/reandroid/arsc/value/AttributeValue;->encodeStyleValue(ZLcom/reandroid/arsc/model/ResourceEntry;Ljava/lang/String;)Lcom/reandroid/arsc/coder/EncodeResult;

    move-result-object p0

    return-object p0
.end method

.method public encodeStyleValue(ZLcom/reandroid/arsc/model/ResourceEntry;Ljava/lang/String;)Lcom/reandroid/arsc/coder/EncodeResult;
    .locals 0

    .line 44
    invoke-static {p1, p0, p2, p3}, Lcom/reandroid/arsc/coder/ValueCoder;->encodeAttributeValue(ZLcom/reandroid/arsc/value/Value;Lcom/reandroid/arsc/model/ResourceEntry;Ljava/lang/String;)Lcom/reandroid/arsc/coder/EncodeResult;

    move-result-object p0

    return-object p0
.end method

.method public abstract getNameId()I
.end method

.method public mergeWithName(Lcom/reandroid/arsc/refactor/ResourceMergeOption;Lcom/reandroid/arsc/value/ValueItem;)V
    .locals 4

    if-eqz p2, :cond_4

    if-eq p2, p0, :cond_4

    .line 135
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    if-ne v0, v1, :cond_4

    .line 138
    check-cast p2, Lcom/reandroid/arsc/value/AttributeValue;

    .line 139
    invoke-super {p0, p1, p2}, Lcom/reandroid/arsc/value/ValueItem;->mergeWithName(Lcom/reandroid/arsc/refactor/ResourceMergeOption;Lcom/reandroid/arsc/value/ValueItem;)V

    const/4 v0, 0x0

    .line 141
    invoke-virtual {p2, v0}, Lcom/reandroid/arsc/value/AttributeValue;->decodeName(Z)Ljava/lang/String;

    move-result-object v0

    .line 142
    invoke-virtual {p2}, Lcom/reandroid/arsc/value/AttributeValue;->resolveName()Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object v1

    if-nez v1, :cond_0

    .line 144
    invoke-virtual {p2}, Lcom/reandroid/arsc/value/AttributeValue;->getNameId()I

    move-result p1

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/arsc/value/AttributeValue;->setName(Ljava/lang/String;I)V

    return-void

    .line 146
    :cond_0
    invoke-virtual {p2}, Lcom/reandroid/arsc/value/AttributeValue;->getNameId()I

    move-result v2

    .line 147
    invoke-virtual {p2}, Lcom/reandroid/arsc/value/AttributeValue;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object p2

    invoke-virtual {v1, p2}, Lcom/reandroid/arsc/model/ResourceEntry;->isContext(Lcom/reandroid/arsc/chunk/PackageBlock;)Z

    move-result p2

    if-eqz p2, :cond_2

    .line 149
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/AttributeValue;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object p2

    .line 150
    invoke-virtual {v1}, Lcom/reandroid/arsc/model/ResourceEntry;->isDeclared()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 151
    invoke-virtual {p2, p1, v1}, Lcom/reandroid/arsc/chunk/PackageBlock;->mergeWithName(Lcom/reandroid/arsc/refactor/ResourceMergeOption;Lcom/reandroid/arsc/model/ResourceEntry;)Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object p1

    goto :goto_0

    .line 153
    :cond_1
    invoke-virtual {p1, p2, v1}, Lcom/reandroid/arsc/refactor/ResourceMergeOption;->resolveUndeclared(Lcom/reandroid/arsc/chunk/PackageBlock;Lcom/reandroid/arsc/model/ResourceEntry;)Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object p1

    :goto_0
    if-eqz p1, :cond_3

    .line 156
    invoke-virtual {p1}, Lcom/reandroid/arsc/model/ResourceEntry;->getResourceId()I

    move-result v2

    .line 157
    invoke-virtual {p1}, Lcom/reandroid/arsc/model/ResourceEntry;->getName()Ljava/lang/String;

    move-result-object p1

    move-object v0, p1

    goto :goto_1

    .line 160
    :cond_2
    invoke-virtual {v1}, Lcom/reandroid/arsc/model/ResourceEntry;->getResourceId()I

    move-result v2

    .line 162
    :cond_3
    :goto_1
    invoke-virtual {p0, v0, v2}, Lcom/reandroid/arsc/value/AttributeValue;->setName(Ljava/lang/String;I)V

    :cond_4
    return-void
.end method

.method public resolveName()Lcom/reandroid/arsc/model/ResourceEntry;
    .locals 1

    .line 38
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/AttributeValue;->getNameId()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/AttributeValue;->resolve(I)Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object p0

    return-object p0
.end method

.method public setName(Ljava/lang/String;I)V
    .locals 0

    .line 108
    invoke-virtual {p0, p2}, Lcom/reandroid/arsc/value/AttributeValue;->setNameId(I)V

    return-void
.end method

.method public abstract setNameId(I)V
.end method
