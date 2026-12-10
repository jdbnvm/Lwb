.class public Lcom/reandroid/arsc/value/ResValueMap;
.super Lcom/reandroid/arsc/value/AttributeValue;
.source "ResValueMap.java"

# interfaces
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/arsc/value/AttributeValue;",
        "Ljava/lang/Comparable<",
        "Lcom/reandroid/arsc/value/ResValueMap;",
        ">;"
    }
.end annotation


# static fields
.field public static final NAME_name:Ljava/lang/String; = "name"

.field private static final OFFSET_NAME:I = 0x0

.field private static final OFFSET_SIZE:I = 0x4


# direct methods
.method public constructor <init>()V
    .locals 2

    const/16 v0, 0xc

    const/4 v1, 0x4

    .line 31
    invoke-direct {p0, v0, v1}, Lcom/reandroid/arsc/value/AttributeValue;-><init>(II)V

    return-void
.end method


# virtual methods
.method public addAttributeTypeFormat(Lcom/reandroid/arsc/value/AttributeDataFormat;)V
    .locals 1

    if-nez p1, :cond_0

    return-void

    .line 153
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResValueMap;->getData()I

    move-result v0

    invoke-virtual {p1}, Lcom/reandroid/arsc/value/AttributeDataFormat;->getMask()I

    move-result p1

    or-int/2addr v0, p1

    .line 154
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/ResValueMap;->setData(I)V

    return-void
.end method

.method public varargs addAttributeTypeFormats([Lcom/reandroid/arsc/value/AttributeDataFormat;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 143
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResValueMap;->getData()I

    move-result v0

    invoke-static {p1}, Lcom/reandroid/arsc/value/AttributeDataFormat;->sum([Lcom/reandroid/arsc/value/AttributeDataFormat;)I

    move-result p1

    or-int/2addr v0, p1

    .line 144
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/ResValueMap;->setData(I)V

    .line 145
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResValueMap;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object p1

    sget-object v0, Lcom/reandroid/arsc/value/ValueType;->NULL:Lcom/reandroid/arsc/value/ValueType;

    if-ne p1, v0, :cond_0

    .line 146
    sget-object p1, Lcom/reandroid/arsc/value/ValueType;->DEC:Lcom/reandroid/arsc/value/ValueType;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ResValueMap;->setValueType(Lcom/reandroid/arsc/value/ValueType;)V

    :cond_0
    return-void
.end method

.method allowNullPrefixEncode()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public compareTo(Lcom/reandroid/arsc/value/ResValueMap;)I
    .locals 2

    const/4 v0, -0x1

    if-nez p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-ne p1, p0, :cond_1

    return v1

    .line 236
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResValueMap;->getNameId()I

    move-result p0

    .line 237
    invoke-virtual {p1}, Lcom/reandroid/arsc/value/ResValueMap;->getNameId()I

    move-result p1

    if-ne p0, p1, :cond_2

    return v1

    :cond_2
    if-nez p0, :cond_3

    const/4 p0, 0x1

    return p0

    :cond_3
    if-nez p1, :cond_4

    return v0

    .line 247
    :cond_4
    invoke-static {p0, p1}, Ljava/lang/Integer;->compare(II)I

    move-result p0

    return p0
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 28
    check-cast p1, Lcom/reandroid/arsc/value/ResValueMap;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ResValueMap;->compareTo(Lcom/reandroid/arsc/value/ResValueMap;)I

    move-result p0

    return p0
.end method

.method decodeDataAsAttrFormats()Ljava/lang/String;
    .locals 2

    .line 104
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResValueMap;->getAttributeType()Lcom/reandroid/arsc/value/AttributeType;

    move-result-object v0

    .line 105
    sget-object v1, Lcom/reandroid/arsc/value/AttributeType;->FORMATS:Lcom/reandroid/arsc/value/AttributeType;

    if-eq v0, v1, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 108
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResValueMap;->getData()I

    move-result p0

    and-int/lit16 p0, p0, 0xff

    if-nez p0, :cond_1

    .line 110
    const-string p0, ""

    return-object p0

    .line 113
    :cond_1
    invoke-static {p0}, Lcom/reandroid/arsc/value/AttributeDataFormat;->decodeValueTypes(I)[Lcom/reandroid/arsc/value/AttributeDataFormat;

    move-result-object p0

    .line 112
    invoke-static {p0}, Lcom/reandroid/arsc/value/AttributeDataFormat;->toString([Lcom/reandroid/arsc/value/AttributeDataFormat;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public decodeName(Z)Ljava/lang/String;
    .locals 3

    .line 82
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResValueMap;->getNameId()I

    move-result v0

    .line 83
    invoke-static {v0}, Lcom/reandroid/arsc/chunk/PackageBlock;->isResourceId(I)Z

    move-result v1

    if-nez v1, :cond_1

    if-eqz v0, :cond_0

    .line 84
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResValueMap;->getAttributeType()Lcom/reandroid/arsc/value/AttributeType;

    move-result-object p0

    if-nez p0, :cond_0

    .line 85
    invoke-static {v0}, Lcom/reandroid/arsc/coder/ValueCoder;->decodeUnknownNameId(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0

    .line 89
    :cond_1
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/ResValueMap;->resolve(I)Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object v1

    if-eqz v1, :cond_3

    .line 90
    invoke-virtual {v1}, Lcom/reandroid/arsc/model/ResourceEntry;->isDeclared()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 93
    invoke-virtual {v1}, Lcom/reandroid/arsc/model/ResourceEntry;->getName()Ljava/lang/String;

    move-result-object v0

    if-eqz p1, :cond_2

    .line 94
    invoke-virtual {v1}, Lcom/reandroid/arsc/model/ResourceEntry;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object p1

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResValueMap;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object p0

    if-eq p1, p0, :cond_2

    .line 95
    invoke-virtual {v1}, Lcom/reandroid/arsc/model/ResourceEntry;->getPackageName()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_2

    .line 97
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ":"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2
    return-object v0

    .line 91
    :cond_3
    invoke-static {v0}, Lcom/reandroid/arsc/coder/ValueCoder;->decodeUnknownNameId(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public decodePrefix()Ljava/lang/String;
    .locals 2

    .line 117
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResValueMap;->resolveName()Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 118
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResValueMap;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object p0

    invoke-virtual {v0}, Lcom/reandroid/arsc/model/ResourceEntry;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object v1

    if-eq p0, v1, :cond_0

    .line 121
    invoke-virtual {v0}, Lcom/reandroid/arsc/model/ResourceEntry;->getPackageName()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public encodeStyle(Lcom/reandroid/xml/XMLElement;)Lcom/reandroid/arsc/coder/EncodeResult;
    .locals 1

    const/4 v0, 0x0

    .line 49
    invoke-virtual {p0, v0, p1}, Lcom/reandroid/arsc/value/ResValueMap;->encodeStyle(ZLcom/reandroid/xml/XMLElement;)Lcom/reandroid/arsc/coder/EncodeResult;

    move-result-object p0

    return-object p0
.end method

.method public encodeStyle(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/coder/EncodeResult;
    .locals 2

    .line 64
    invoke-static {p1}, Lcom/reandroid/xml/XMLUtil;->splitPrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1}, Lcom/reandroid/xml/XMLUtil;->splitName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0, p1, p2}, Lcom/reandroid/arsc/value/ResValueMap;->encodeStyle(ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/coder/EncodeResult;

    move-result-object p0

    return-object p0
.end method

.method public encodeStyle(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/coder/EncodeResult;
    .locals 1

    const/4 v0, 0x0

    .line 67
    invoke-virtual {p0, v0, p1, p2, p3}, Lcom/reandroid/arsc/value/ResValueMap;->encodeStyle(ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/coder/EncodeResult;

    move-result-object p0

    return-object p0
.end method

.method public encodeStyle(ZLcom/reandroid/xml/XMLElement;)Lcom/reandroid/arsc/coder/EncodeResult;
    .locals 2

    .line 52
    const-string v0, "name"

    invoke-virtual {p2, v0}, Lcom/reandroid/xml/XMLElement;->getAttribute(Ljava/lang/String;)Lcom/reandroid/xml/XMLAttribute;

    move-result-object v0

    if-nez v0, :cond_0

    .line 54
    new-instance p0, Lcom/reandroid/arsc/coder/EncodeResult;

    const-string p1, "Missing attribute name"

    invoke-direct {p0, p1}, Lcom/reandroid/arsc/coder/EncodeResult;-><init>(Ljava/lang/String;)V

    return-object p0

    .line 56
    :cond_0
    invoke-virtual {v0}, Lcom/reandroid/xml/XMLAttribute;->getPrefix()Ljava/lang/String;

    move-result-object v1

    .line 57
    invoke-virtual {v0}, Lcom/reandroid/xml/XMLAttribute;->getValueAsString()Ljava/lang/String;

    move-result-object v0

    .line 58
    invoke-virtual {p2}, Lcom/reandroid/xml/XMLElement;->getTextContent()Ljava/lang/String;

    move-result-object p2

    .line 56
    invoke-virtual {p0, p1, v1, v0, p2}, Lcom/reandroid/arsc/value/ResValueMap;->encodeStyle(ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/coder/EncodeResult;

    move-result-object p0

    return-object p0
.end method

.method public encodeStyle(ZLjava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/coder/EncodeResult;
    .locals 1

    .line 61
    invoke-static {p2}, Lcom/reandroid/xml/XMLUtil;->splitPrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p2}, Lcom/reandroid/xml/XMLUtil;->splitName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, v0, p2, p3}, Lcom/reandroid/arsc/value/ResValueMap;->encodeStyle(ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/coder/EncodeResult;

    move-result-object p0

    return-object p0
.end method

.method public encodeStyle(ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/coder/EncodeResult;
    .locals 0

    .line 70
    invoke-super {p0, p2, p3}, Lcom/reandroid/arsc/value/AttributeValue;->encodeAttrName(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object p2

    if-nez p2, :cond_0

    .line 72
    new-instance p0, Lcom/reandroid/arsc/coder/EncodeResult;

    const-string p1, "Unknown attribute name"

    invoke-direct {p0, p1}, Lcom/reandroid/arsc/coder/EncodeResult;-><init>(Ljava/lang/String;)V

    return-object p0

    .line 74
    :cond_0
    invoke-super {p0, p1, p2, p4}, Lcom/reandroid/arsc/value/AttributeValue;->encodeStyleValue(ZLcom/reandroid/arsc/model/ResourceEntry;Ljava/lang/String;)Lcom/reandroid/arsc/coder/EncodeResult;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic fromJson(Lcom/reandroid/json/JSONItem;)V
    .locals 0

    .line 28
    check-cast p1, Lcom/reandroid/json/JSONObject;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ResValueMap;->fromJson(Lcom/reandroid/json/JSONObject;)V

    return-void
.end method

.method public fromJson(Lcom/reandroid/json/JSONObject;)V
    .locals 1

    .line 195
    invoke-super {p0, p1}, Lcom/reandroid/arsc/value/AttributeValue;->fromJson(Lcom/reandroid/json/JSONObject;)V

    .line 196
    const-string v0, "name"

    invoke-virtual {p1, v0}, Lcom/reandroid/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ResValueMap;->setNameId(I)V

    return-void
.end method

.method public getArrayIndex()I
    .locals 2

    .line 41
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResValueMap;->getNameId()I

    move-result p0

    const/high16 v0, -0x10000

    and-int/2addr v0, p0

    const/high16 v1, 0x1000000

    if-eq v0, v1, :cond_0

    const/high16 v1, 0x2000000

    if-eq v0, v1, :cond_0

    const/4 p0, -0x1

    return p0

    :cond_0
    const v0, 0xffff

    and-int/2addr p0, v0

    return p0
.end method

.method public getAttributeType()Lcom/reandroid/arsc/value/AttributeType;
    .locals 0

    .line 124
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResValueMap;->getNameId()I

    move-result p0

    invoke-static {p0}, Lcom/reandroid/arsc/value/AttributeType;->valueOf(I)Lcom/reandroid/arsc/value/AttributeType;

    move-result-object p0

    return-object p0
.end method

.method public getAttributeTypeFormats()[Lcom/reandroid/arsc/value/AttributeDataFormat;
    .locals 2

    .line 133
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResValueMap;->getAttributeType()Lcom/reandroid/arsc/value/AttributeType;

    move-result-object v0

    .line 134
    sget-object v1, Lcom/reandroid/arsc/value/AttributeType;->FORMATS:Lcom/reandroid/arsc/value/AttributeType;

    if-eq v0, v1, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 137
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResValueMap;->getData()I

    move-result p0

    invoke-static {p0}, Lcom/reandroid/arsc/value/AttributeDataFormat;->decodeValueTypes(I)[Lcom/reandroid/arsc/value/AttributeDataFormat;

    move-result-object p0

    return-object p0
.end method

.method public getEntry()Lcom/reandroid/arsc/value/Entry;
    .locals 1

    .line 157
    const-class v0, Lcom/reandroid/arsc/value/Entry;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/ResValueMap;->getParent(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/value/Entry;

    return-object p0
.end method

.method public getNameId()I
    .locals 1

    .line 177
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResValueMap;->getBytesInternal()[B

    move-result-object p0

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/reandroid/arsc/value/ResValueMap;->getInteger([BI)I

    move-result p0

    return p0
.end method

.method public getParentChunk()Lcom/reandroid/arsc/chunk/PackageBlock;
    .locals 0

    .line 161
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResValueMap;->getEntry()Lcom/reandroid/arsc/value/Entry;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 163
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public bridge synthetic getParentChunk()Lcom/reandroid/arsc/chunk/ParentChunk;
    .locals 0

    .line 28
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResValueMap;->getParentChunk()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object p0

    return-object p0
.end method

.method public getParentEntry()Lcom/reandroid/arsc/value/Entry;
    .locals 1

    .line 172
    const-class v0, Lcom/reandroid/arsc/value/Entry;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/ResValueMap;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/value/Entry;

    return-object p0
.end method

.method public getParentMapEntry()Lcom/reandroid/arsc/value/ResTableMapEntry;
    .locals 1

    .line 169
    const-class v0, Lcom/reandroid/arsc/value/ResTableMapEntry;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/ResValueMap;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/value/ResTableMapEntry;

    return-object p0
.end method

.method public merge(Lcom/reandroid/arsc/value/ValueItem;)V
    .locals 1

    if-eq p1, p0, :cond_0

    .line 221
    instance-of v0, p1, Lcom/reandroid/arsc/value/ResValueMap;

    if-eqz v0, :cond_0

    .line 224
    check-cast p1, Lcom/reandroid/arsc/value/ResValueMap;

    .line 225
    invoke-super {p0, p1}, Lcom/reandroid/arsc/value/AttributeValue;->merge(Lcom/reandroid/arsc/value/ValueItem;)V

    .line 226
    invoke-virtual {p1}, Lcom/reandroid/arsc/value/ResValueMap;->getNameId()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ResValueMap;->setNameId(I)V

    :cond_0
    return-void
.end method

.method public setArrayIndex()V
    .locals 1

    .line 35
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResValueMap;->getIndex()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/ResValueMap;->setArrayIndex(I)V

    return-void
.end method

.method public setArrayIndex(I)V
    .locals 1

    const/high16 v0, 0x1000000

    or-int/2addr p1, v0

    .line 38
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ResValueMap;->setNameId(I)V

    return-void
.end method

.method public setAttributeType(Lcom/reandroid/arsc/value/AttributeType;)V
    .locals 1

    .line 127
    invoke-virtual {p1}, Lcom/reandroid/arsc/value/AttributeType;->getId()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/ResValueMap;->setNameId(I)V

    .line 128
    sget-object v0, Lcom/reandroid/arsc/value/AttributeType;->FORMATS:Lcom/reandroid/arsc/value/AttributeType;

    if-ne p1, v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResValueMap;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object p1

    sget-object v0, Lcom/reandroid/arsc/value/ValueType;->NULL:Lcom/reandroid/arsc/value/ValueType;

    if-ne p1, v0, :cond_0

    .line 129
    sget-object p1, Lcom/reandroid/arsc/value/ValueType;->DEC:Lcom/reandroid/arsc/value/ValueType;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ResValueMap;->setValueType(Lcom/reandroid/arsc/value/ValueType;)V

    :cond_0
    return-void
.end method

.method public setDataHigh(S)V
    .locals 2

    .line 210
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResValueMap;->getData()I

    move-result v0

    const v1, 0xffff

    and-int/2addr v0, v1

    and-int/2addr p1, v1

    shl-int/lit8 p1, p1, 0x10

    or-int/2addr p1, v0

    .line 212
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ResValueMap;->setData(I)V

    return-void
.end method

.method public setDataLow(S)V
    .locals 2

    .line 215
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResValueMap;->getData()I

    move-result v0

    const/high16 v1, -0x10000

    and-int/2addr v0, v1

    const v1, 0xffff

    and-int/2addr p1, v1

    or-int/2addr p1, v0

    .line 217
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ResValueMap;->setData(I)V

    return-void
.end method

.method public setNameHigh(S)V
    .locals 2

    .line 200
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResValueMap;->getNameId()I

    move-result v0

    const v1, 0xffff

    and-int/2addr v0, v1

    and-int/2addr p1, v1

    shl-int/lit8 p1, p1, 0x10

    or-int/2addr p1, v0

    .line 202
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ResValueMap;->setNameId(I)V

    return-void
.end method

.method public setNameId(I)V
    .locals 1

    .line 181
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResValueMap;->getBytesInternal()[B

    move-result-object p0

    const/4 v0, 0x0

    invoke-static {p0, v0, p1}, Lcom/reandroid/arsc/value/ResValueMap;->putInteger([BII)V

    return-void
.end method

.method public setNameLow(S)V
    .locals 2

    .line 205
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResValueMap;->getNameId()I

    move-result v0

    const/high16 v1, -0x10000

    and-int/2addr v0, v1

    const v1, 0xffff

    and-int/2addr p1, v1

    or-int/2addr p1, v0

    .line 207
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ResValueMap;->setNameId(I)V

    return-void
.end method

.method public bridge synthetic toJson()Lcom/reandroid/json/JSONItem;
    .locals 0

    .line 28
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResValueMap;->toJson()Lcom/reandroid/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method public toJson()Lcom/reandroid/json/JSONObject;
    .locals 2

    .line 186
    invoke-super {p0}, Lcom/reandroid/arsc/value/AttributeValue;->toJson()Lcom/reandroid/json/JSONObject;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 190
    :cond_0
    const-string v1, "name"

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResValueMap;->getNameId()I

    move-result p0

    invoke-virtual {v0, v1, p0}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;I)Lcom/reandroid/json/JSONObject;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 251
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResValueMap;->decodeName()Ljava/lang/String;

    move-result-object v0

    .line 252
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResValueMap;->decodeValue()Ljava/lang/String;

    move-result-object v1

    if-eqz v0, :cond_0

    if-eqz v1, :cond_0

    .line 254
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "=\""

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "\""

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 256
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "name="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResValueMap;->getNameId()I

    move-result v1

    invoke-static {v1}, Lcom/reandroid/utils/HexUtil;->toHex8(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 257
    invoke-super {p0}, Lcom/reandroid/arsc/value/AttributeValue;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
