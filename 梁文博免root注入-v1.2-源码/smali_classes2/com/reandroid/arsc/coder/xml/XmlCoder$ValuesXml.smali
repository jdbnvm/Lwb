.class public Lcom/reandroid/arsc/coder/xml/XmlCoder$ValuesXml;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/arsc/coder/xml/XmlCoder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ValuesXml"
.end annotation


# instance fields
.field private final BAG_CHILD:Lcom/reandroid/arsc/coder/xml/XmlCoder$BagChild;

.field private final BAG_ROOT_ATTRIBUTE:Lcom/reandroid/arsc/coder/xml/XmlCoder$BagRootAttribute;

.field private final xmlCoder:Lcom/reandroid/arsc/coder/xml/XmlCoder;


# direct methods
.method public constructor <init>(Lcom/reandroid/arsc/coder/xml/XmlCoder;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/reandroid/arsc/coder/xml/XmlCoder$BagRootAttribute;

    invoke-direct {v0}, Lcom/reandroid/arsc/coder/xml/XmlCoder$BagRootAttribute;-><init>()V

    iput-object v0, p0, Lcom/reandroid/arsc/coder/xml/XmlCoder$ValuesXml;->BAG_ROOT_ATTRIBUTE:Lcom/reandroid/arsc/coder/xml/XmlCoder$BagRootAttribute;

    iput-object p1, p0, Lcom/reandroid/arsc/coder/xml/XmlCoder$ValuesXml;->xmlCoder:Lcom/reandroid/arsc/coder/xml/XmlCoder;

    new-instance p1, Lcom/reandroid/arsc/coder/xml/XmlCoder$BagChild;

    invoke-direct {p1, p0}, Lcom/reandroid/arsc/coder/xml/XmlCoder$BagChild;-><init>(Lcom/reandroid/arsc/coder/xml/XmlCoder$ValuesXml;)V

    iput-object p1, p0, Lcom/reandroid/arsc/coder/xml/XmlCoder$ValuesXml;->BAG_CHILD:Lcom/reandroid/arsc/coder/xml/XmlCoder$BagChild;

    return-void
.end method

.method private checkVisibility(Lcom/reandroid/arsc/value/Entry;)V
    .locals 1

    invoke-virtual {p1}, Lcom/reandroid/arsc/value/Entry;->getHeader()Lcom/reandroid/arsc/value/ValueHeader;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p1}, Lcom/reandroid/arsc/value/Entry;->getTypeBlock()Lcom/reandroid/arsc/chunk/TypeBlock;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/TypeBlock;->isTypeAttr()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/TypeBlock;->isTypeId()Z

    move-result p1

    if-nez p1, :cond_1

    :cond_0
    return-void

    :cond_1
    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ValueHeader;->setPublic(Z)V

    return-void
.end method

.method private decodeBag(Lorg/xmlpull/v1/XmlSerializer;Lcom/reandroid/arsc/value/Entry;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Lcom/reandroid/arsc/coder/xml/XmlCoder$ValuesXml;->startEntry(Lorg/xmlpull/v1/XmlSerializer;Lcom/reandroid/arsc/value/Entry;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/reandroid/arsc/coder/xml/XmlCoder$ValuesXml;->BAG_ROOT_ATTRIBUTE:Lcom/reandroid/arsc/coder/xml/XmlCoder$BagRootAttribute;

    invoke-virtual {v1, p1, p2}, Lcom/reandroid/arsc/coder/xml/XmlCoder$BagRootAttribute;->decode(Lorg/xmlpull/v1/XmlSerializer;Lcom/reandroid/arsc/value/Entry;)V

    iget-object v1, p0, Lcom/reandroid/arsc/coder/xml/XmlCoder$ValuesXml;->BAG_CHILD:Lcom/reandroid/arsc/coder/xml/XmlCoder$BagChild;

    invoke-virtual {v1, p1, p2}, Lcom/reandroid/arsc/coder/xml/XmlCoder$BagChild;->decode(Lorg/xmlpull/v1/XmlSerializer;Lcom/reandroid/arsc/value/Entry;)I

    move-result p2

    if-eqz p2, :cond_0

    const/4 p2, 0x1

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    invoke-direct {p0, p1, v0, p2}, Lcom/reandroid/arsc/coder/xml/XmlCoder$ValuesXml;->endEntry(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Z)V

    return-void
.end method

.method private decodeScalar(Lorg/xmlpull/v1/XmlSerializer;Lcom/reandroid/arsc/value/Entry;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Lcom/reandroid/arsc/coder/xml/XmlCoder$ValuesXml;->startEntry(Lorg/xmlpull/v1/XmlSerializer;Lcom/reandroid/arsc/value/Entry;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p2}, Lcom/reandroid/arsc/coder/xml/XmlCoder$ValuesXml;->ignoreIdValue(Lcom/reandroid/arsc/value/Entry;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-direct {p0, p1, v0}, Lcom/reandroid/arsc/coder/xml/XmlCoder$ValuesXml;->endEntry(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    return-void

    :cond_0
    invoke-virtual {p2}, Lcom/reandroid/arsc/value/Entry;->getResValue()Lcom/reandroid/arsc/value/ResValue;

    move-result-object p2

    invoke-virtual {p2}, Lcom/reandroid/arsc/value/ResValue;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object v1

    sget-object v2, Lcom/reandroid/arsc/value/ValueType;->STRING:Lcom/reandroid/arsc/value/ValueType;

    if-ne v1, v2, :cond_1

    invoke-virtual {p0}, Lcom/reandroid/arsc/coder/xml/XmlCoder$ValuesXml;->getStringDecoder()Lcom/reandroid/arsc/coder/xml/XmlStringDecoder;

    move-result-object v1

    invoke-virtual {p2}, Lcom/reandroid/arsc/value/ResValue;->getDataAsPoolString()Lcom/reandroid/arsc/item/StringItem;

    move-result-object p2

    invoke-interface {v1, p2, p1}, Lcom/reandroid/arsc/coder/xml/XmlStringDecoder;->serializeText(Lcom/reandroid/arsc/item/StringItem;Lorg/xmlpull/v1/XmlSerializer;)V

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    invoke-virtual {p2, p1, v1}, Lcom/reandroid/arsc/value/ResValue;->serializeText(Lorg/xmlpull/v1/XmlSerializer;Z)V

    :goto_0
    invoke-direct {p0, p1, v0}, Lcom/reandroid/arsc/coder/xml/XmlCoder$ValuesXml;->endEntry(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    return-void
.end method

.method private encodeScalarAny(Lcom/reandroid/xml/XMLElement;Lcom/reandroid/arsc/value/Entry;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p2}, Lcom/reandroid/arsc/value/Entry;->getResValue()Lcom/reandroid/arsc/value/ResValue;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/xml/XMLElement;->hasChildElements()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p1}, Lcom/reandroid/xml/StyleDocument;->copyInner(Lcom/reandroid/xml/XMLElement;)Lcom/reandroid/xml/StyleDocument;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ResValue;->setValueAsString(Lcom/reandroid/xml/StyleDocument;)V

    return-void

    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/xml/XMLElement;->getTextContent()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2}, Lcom/reandroid/arsc/value/Entry;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object p2

    invoke-static {p2, v0}, Lcom/reandroid/arsc/coder/ValueCoder;->encodeReference(Lcom/reandroid/arsc/chunk/PackageBlock;Ljava/lang/String;)Lcom/reandroid/arsc/coder/EncodeResult;

    move-result-object p2

    if-nez p2, :cond_3

    const-string p2, "type"

    invoke-virtual {p1, p2}, Lcom/reandroid/xml/XMLElement;->getAttributeValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/reandroid/arsc/value/AttributeDataFormat;->fromValueTypeName(Ljava/lang/String;)Lcom/reandroid/arsc/value/AttributeDataFormat;

    move-result-object p2

    if-nez p2, :cond_1

    invoke-virtual {p1}, Lcom/reandroid/xml/XMLElement;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/reandroid/arsc/value/AttributeDataFormat;->fromValueTypeName(Ljava/lang/String;)Lcom/reandroid/arsc/value/AttributeDataFormat;

    move-result-object p2

    sget-object v1, Lcom/reandroid/arsc/value/AttributeDataFormat;->STRING:Lcom/reandroid/arsc/value/AttributeDataFormat;

    if-eq p2, v1, :cond_1

    const/4 p2, 0x0

    :cond_1
    const/4 v1, 0x1

    new-array v1, v1, [Lcom/reandroid/arsc/value/AttributeDataFormat;

    const/4 v2, 0x0

    aput-object p2, v1, v2

    invoke-static {v0, v1}, Lcom/reandroid/arsc/coder/ValueCoder;->encode(Ljava/lang/String;[Lcom/reandroid/arsc/value/AttributeDataFormat;)Lcom/reandroid/arsc/coder/EncodeResult;

    move-result-object v0

    if-nez v0, :cond_2

    if-eqz p2, :cond_2

    sget-object v1, Lcom/reandroid/arsc/value/ValueType;->STRING:Lcom/reandroid/arsc/value/ValueType;

    invoke-virtual {p2, v1}, Lcom/reandroid/arsc/value/AttributeDataFormat;->contains(Lcom/reandroid/arsc/value/ValueType;)Z

    move-result p2

    if-nez p2, :cond_2

    new-instance p0, Lcom/reandroid/arsc/coder/xml/XmlEncodeException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Invalid value: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/reandroid/arsc/coder/xml/XmlEncodeException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    move-object p2, v0

    :cond_3
    if-eqz p2, :cond_5

    invoke-virtual {p2}, Lcom/reandroid/arsc/coder/EncodeResult;->isError()Z

    move-result v0

    if-nez v0, :cond_4

    invoke-virtual {p0, p2}, Lcom/reandroid/arsc/value/ResValue;->setValue(Lcom/reandroid/arsc/coder/EncodeResult;)V

    return-void

    :cond_4
    new-instance p0, Lcom/reandroid/arsc/coder/xml/XmlEncodeException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2}, Lcom/reandroid/arsc/coder/EncodeResult;->getError()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, ": "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p1}, Lcom/reandroid/xml/XMLElement;->getDebugText()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/reandroid/arsc/coder/xml/XmlEncodeException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_5
    invoke-static {p1}, Lcom/reandroid/xml/StyleDocument;->copyInner(Lcom/reandroid/xml/XMLElement;)Lcom/reandroid/xml/StyleDocument;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ResValue;->setValueAsString(Lcom/reandroid/xml/StyleDocument;)V

    return-void
.end method

.method private encodeScalarId(Lcom/reandroid/xml/XMLElement;Lcom/reandroid/arsc/value/Entry;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p1}, Lcom/reandroid/xml/XMLElement;->hasTextNode()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    invoke-virtual {p2, p0}, Lcom/reandroid/arsc/value/Entry;->setValueAsBoolean(Z)Lcom/reandroid/arsc/value/ResValue;

    goto :goto_0

    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/reandroid/arsc/coder/xml/XmlCoder$ValuesXml;->encodeScalarAny(Lcom/reandroid/xml/XMLElement;Lcom/reandroid/arsc/value/Entry;)V

    :goto_0
    invoke-virtual {p2}, Lcom/reandroid/arsc/value/Entry;->getHeader()Lcom/reandroid/arsc/value/ValueHeader;

    move-result-object p0

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ValueHeader;->setPublic(Z)V

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ValueHeader;->setWeak(Z)V

    return-void
.end method

.method private endEntry(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcom/reandroid/arsc/coder/xml/XmlCoder$ValuesXml;->endEntry(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Z)V

    return-void
.end method

.method private endEntry(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p3, :cond_0

    invoke-static {p1}, Lcom/reandroid/arsc/coder/xml/XmlDecodeUtil;->entryIndent(Lorg/xmlpull/v1/XmlSerializer;)V

    :cond_0
    const/4 p0, 0x0

    invoke-interface {p1, p0, p2}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    return-void
.end method

.method private ignoreIdValue(Lcom/reandroid/arsc/value/Entry;)Z
    .locals 3

    invoke-virtual {p1}, Lcom/reandroid/arsc/value/Entry;->getTypeName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/arsc/item/TypeString;->isTypeId(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/coder/xml/XmlCoder$ValuesXml;->isAapt()Z

    move-result p0

    const/4 v0, 0x1

    if-eqz p0, :cond_1

    return v0

    :cond_1
    invoke-virtual {p1}, Lcom/reandroid/arsc/value/Entry;->getResValue()Lcom/reandroid/arsc/value/ResValue;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResValue;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object p1

    sget-object v2, Lcom/reandroid/arsc/value/ValueType;->BOOLEAN:Lcom/reandroid/arsc/value/ValueType;

    if-ne p1, v2, :cond_2

    return v0

    :cond_2
    sget-object v2, Lcom/reandroid/arsc/value/ValueType;->STRING:Lcom/reandroid/arsc/value/ValueType;

    if-ne p1, v2, :cond_4

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResValue;->getValueAsString()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    if-eqz p0, :cond_3

    return v1

    :cond_3
    return v0

    :cond_4
    return v1
.end method

.method private isBag(Lcom/reandroid/xml/XMLElement;)Z
    .locals 3

    invoke-virtual {p1}, Lcom/reandroid/xml/XMLElement;->getName()Ljava/lang/String;

    move-result-object p0

    const-string v0, "string"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/xml/XMLElement;->hasChildElements()Z

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    return v2

    :cond_1
    invoke-virtual {p1}, Lcom/reandroid/xml/XMLElement;->hasTextNode()Z

    move-result v0

    if-eqz v0, :cond_2

    return v1

    :cond_2
    const-string v0, "parent"

    invoke-virtual {p1, v0}, Lcom/reandroid/xml/XMLElement;->hasAttribute(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "formats"

    invoke-virtual {p1, v0}, Lcom/reandroid/xml/XMLElement;->hasAttribute(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_3

    invoke-static {p0}, Lcom/reandroid/arsc/item/TypeString;->isTypeArray(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_3

    return v1

    :cond_3
    return v2
.end method

.method private isTypeId(Lcom/reandroid/xml/XMLElement;)Z
    .locals 0

    invoke-virtual {p1}, Lcom/reandroid/xml/XMLElement;->hasChildElements()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/xml/XMLElement;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/arsc/item/TypeString;->isTypeId(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private logMessage(Ljava/lang/String;)V
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/arsc/coder/xml/XmlCoder$ValuesXml;->getLogger()Lcom/reandroid/arsc/coder/xml/XmlCoderLogger;

    move-result-object p0

    if-eqz p0, :cond_0

    const-string v0, "Decoding"

    invoke-interface {p0, v0, p1}, Lcom/reandroid/arsc/coder/xml/XmlCoderLogger;->logMessage(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private logVerbose(Ljava/lang/String;)V
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/arsc/coder/xml/XmlCoder$ValuesXml;->getLogger()Lcom/reandroid/arsc/coder/xml/XmlCoderLogger;

    move-result-object p0

    if-eqz p0, :cond_0

    const-string v0, "Decoding"

    invoke-interface {p0, v0, p1}, Lcom/reandroid/arsc/coder/xml/XmlCoderLogger;->logMessage(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private startEntry(Lorg/xmlpull/v1/XmlSerializer;Lcom/reandroid/arsc/value/Entry;)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p2}, Lcom/reandroid/arsc/value/Entry;->getXmlTag()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1}, Lcom/reandroid/arsc/coder/xml/XmlDecodeUtil;->entryIndent(Lorg/xmlpull/v1/XmlSerializer;)V

    const/4 v0, 0x0

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    const-string v1, "name"

    invoke-virtual {p2}, Lcom/reandroid/arsc/value/Entry;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, v0, v1, p2}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    return-object p0
.end method


# virtual methods
.method public decode(Lorg/xmlpull/v1/XmlSerializer;Lcom/reandroid/arsc/container/SpecTypePair;Lcom/reandroid/arsc/value/ResConfig;Ljava/util/function/Predicate;)I
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/xmlpull/v1/XmlSerializer;",
            "Lcom/reandroid/arsc/container/SpecTypePair;",
            "Lcom/reandroid/arsc/value/ResConfig;",
            "Ljava/util/function/Predicate<",
            "Lcom/reandroid/arsc/value/Entry;",
            ">;)I"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p2}, Lcom/reandroid/arsc/container/SpecTypePair;->getResources()Ljava/util/Iterator;

    move-result-object p2

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/reandroid/arsc/coder/xml/XmlCoder$ValuesXml;->decode(Lorg/xmlpull/v1/XmlSerializer;Ljava/util/Iterator;Lcom/reandroid/arsc/value/ResConfig;Ljava/util/function/Predicate;)I

    move-result p0

    return p0
.end method

.method public decode(Lorg/xmlpull/v1/XmlSerializer;Ljava/util/Iterator;Lcom/reandroid/arsc/value/ResConfig;Ljava/util/function/Predicate;)I
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/xmlpull/v1/XmlSerializer;",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/model/ResourceEntry;",
            ">;",
            "Lcom/reandroid/arsc/value/ResConfig;",
            "Ljava/util/function/Predicate<",
            "Lcom/reandroid/arsc/value/Entry;",
            ">;)I"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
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

    check-cast v1, Lcom/reandroid/arsc/model/ResourceEntry;

    invoke-virtual {p0, p1, v1, p3, p4}, Lcom/reandroid/arsc/coder/xml/XmlCoder$ValuesXml;->decode(Lorg/xmlpull/v1/XmlSerializer;Lcom/reandroid/arsc/model/ResourceEntry;Lcom/reandroid/arsc/value/ResConfig;Ljava/util/function/Predicate;)Z

    move-result v1

    if-eqz v1, :cond_0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method public decode(Lorg/xmlpull/v1/XmlSerializer;Lcom/reandroid/arsc/model/ResourceEntry;Lcom/reandroid/arsc/value/ResConfig;Ljava/util/function/Predicate;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/xmlpull/v1/XmlSerializer;",
            "Lcom/reandroid/arsc/model/ResourceEntry;",
            "Lcom/reandroid/arsc/value/ResConfig;",
            "Ljava/util/function/Predicate<",
            "Lcom/reandroid/arsc/value/Entry;",
            ">;)Z"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p2, p3}, Lcom/reandroid/arsc/model/ResourceEntry;->get(Lcom/reandroid/arsc/value/ResConfig;)Lcom/reandroid/arsc/value/Entry;

    move-result-object p2

    const/4 p3, 0x0

    if-eqz p2, :cond_1

    invoke-interface {p4, p2}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result p4

    if-nez p4, :cond_1

    invoke-virtual {p2}, Lcom/reandroid/arsc/value/Entry;->isComplex()Z

    move-result p4

    if-eqz p4, :cond_0

    invoke-direct {p0, p1, p2}, Lcom/reandroid/arsc/coder/xml/XmlCoder$ValuesXml;->decodeBag(Lorg/xmlpull/v1/XmlSerializer;Lcom/reandroid/arsc/value/Entry;)V

    goto :goto_0

    :cond_0
    invoke-virtual {p2}, Lcom/reandroid/arsc/value/Entry;->isNull()Z

    move-result p4

    if-nez p4, :cond_1

    invoke-direct {p0, p1, p2}, Lcom/reandroid/arsc/coder/xml/XmlCoder$ValuesXml;->decodeScalar(Lorg/xmlpull/v1/XmlSerializer;Lcom/reandroid/arsc/value/Entry;)V

    :goto_0
    const/4 p0, 0x1

    return p0

    :cond_1
    return p3
.end method

.method public decodePackage(Lcom/reandroid/arsc/coder/xml/ValuesSerializerFactory;Lcom/reandroid/arsc/chunk/PackageBlock;Ljava/util/function/Predicate;)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/arsc/coder/xml/ValuesSerializerFactory;",
            "Lcom/reandroid/arsc/chunk/PackageBlock;",
            "Ljava/util/function/Predicate<",
            "Lcom/reandroid/arsc/value/Entry;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p2}, Lcom/reandroid/arsc/chunk/PackageBlock;->sortTypes()V

    invoke-virtual {p2}, Lcom/reandroid/arsc/chunk/PackageBlock;->listSpecTypePairs()Ljava/lang/Iterable;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/container/SpecTypePair;

    invoke-virtual {v1}, Lcom/reandroid/arsc/container/SpecTypePair;->listResConfig()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->size()I

    move-result v3

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v4, 0x0

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/reandroid/arsc/value/ResConfig;

    add-int/lit8 v4, v4, 0x1

    invoke-virtual {v1, v5}, Lcom/reandroid/arsc/container/SpecTypePair;->getTypeBlock(Lcom/reandroid/arsc/value/ResConfig;)Lcom/reandroid/arsc/chunk/TypeBlock;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "/"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {p2}, Lcom/reandroid/arsc/chunk/PackageBlock;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, ":"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v6}, Lcom/reandroid/arsc/chunk/TypeBlock;->getTypeName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v5}, Lcom/reandroid/arsc/value/ResConfig;->getQualifiers()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {p0, v7}, Lcom/reandroid/arsc/coder/xml/XmlCoder$ValuesXml;->logVerbose(Ljava/lang/String;)V

    invoke-interface {p1, v6}, Lcom/reandroid/arsc/coder/xml/ValuesSerializerFactory;->createSerializer(Lcom/reandroid/arsc/chunk/TypeBlock;)Lorg/xmlpull/v1/XmlSerializer;

    move-result-object v6

    invoke-virtual {p0, v6, v1, v5, p3}, Lcom/reandroid/arsc/coder/xml/XmlCoder$ValuesXml;->decode(Lorg/xmlpull/v1/XmlSerializer;Lcom/reandroid/arsc/container/SpecTypePair;Lcom/reandroid/arsc/value/ResConfig;Ljava/util/function/Predicate;)I

    move-result v5

    invoke-interface {p1, v6, v5}, Lcom/reandroid/arsc/coder/xml/ValuesSerializerFactory;->onFinish(Lorg/xmlpull/v1/XmlSerializer;I)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public decodeTable(Lcom/reandroid/arsc/coder/xml/ValuesSerializerFactory;Lcom/reandroid/arsc/chunk/TableBlock;Ljava/util/function/Predicate;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/arsc/coder/xml/ValuesSerializerFactory;",
            "Lcom/reandroid/arsc/chunk/TableBlock;",
            "Ljava/util/function/Predicate<",
            "Lcom/reandroid/arsc/value/Entry;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p2}, Lcom/reandroid/arsc/chunk/TableBlock;->listPackages()Ljava/lang/Iterable;

    move-result-object p2

    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/chunk/PackageBlock;

    invoke-virtual {p0, p1, v0, p3}, Lcom/reandroid/arsc/coder/xml/XmlCoder$ValuesXml;->decodePackage(Lcom/reandroid/arsc/coder/xml/ValuesSerializerFactory;Lcom/reandroid/arsc/chunk/PackageBlock;Ljava/util/function/Predicate;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public decodeTable(Ljava/io/File;Lcom/reandroid/arsc/chunk/TableBlock;Ljava/util/function/Predicate;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Lcom/reandroid/arsc/chunk/TableBlock;",
            "Ljava/util/function/Predicate<",
            "Lcom/reandroid/arsc/value/Entry;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "Resource table ..."

    invoke-direct {p0, v0}, Lcom/reandroid/arsc/coder/xml/XmlCoder$ValuesXml;->logMessage(Ljava/lang/String;)V

    new-instance v0, Lcom/reandroid/arsc/coder/xml/ValuesDirectorySerializer;

    invoke-direct {v0, p1}, Lcom/reandroid/arsc/coder/xml/ValuesDirectorySerializer;-><init>(Ljava/io/File;)V

    invoke-virtual {p0, v0, p2, p3}, Lcom/reandroid/arsc/coder/xml/XmlCoder$ValuesXml;->decodeTable(Lcom/reandroid/arsc/coder/xml/ValuesSerializerFactory;Lcom/reandroid/arsc/chunk/TableBlock;Ljava/util/function/Predicate;)V

    const-string p1, "Finished resource table"

    invoke-direct {p0, p1}, Lcom/reandroid/arsc/coder/xml/XmlCoder$ValuesXml;->logMessage(Ljava/lang/String;)V

    return-void
.end method

.method public encode(Ljava/io/File;Lcom/reandroid/arsc/chunk/PackageBlock;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    invoke-static {p1}, Lcom/reandroid/xml/XMLFactory;->newPullParser(Ljava/io/File;)Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v0

    invoke-static {p1}, Lcom/reandroid/arsc/coder/xml/XmlEncodeUtil;->getQualifiersFromValuesXml(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p1}, Lcom/reandroid/arsc/coder/xml/XmlEncodeUtil;->getTypeFromValuesXml(Ljava/io/File;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, v1, p1}, Lcom/reandroid/arsc/chunk/PackageBlock;->getOrCreateTypeBlock(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/chunk/TypeBlock;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/arsc/coder/xml/XmlCoder$ValuesXml;->encode(Lorg/xmlpull/v1/XmlPullParser;Lcom/reandroid/arsc/chunk/TypeBlock;)V

    return-void
.end method

.method public encode(Lorg/xmlpull/v1/XmlPullParser;Lcom/reandroid/arsc/chunk/TypeBlock;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v0

    if-nez v0, :cond_0

    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {p1}, Lcom/reandroid/xml/XMLUtil;->ensureStartTag(Lorg/xmlpull/v1/XmlPullParser;)I

    move-result v1

    const/4 v2, 0x2

    if-ne v1, v2, :cond_4

    sget-object v1, Lcom/reandroid/arsc/chunk/PackageBlock;->TAG_resources:Ljava/lang/String;

    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    goto :goto_1

    :cond_1
    if-nez v0, :cond_3

    :goto_1
    :try_start_0
    invoke-static {p1}, Lcom/reandroid/xml/XMLUtil;->ensureStartTag(Lorg/xmlpull/v1/XmlPullParser;)I

    move-result v0

    if-ne v0, v2, :cond_2

    invoke-static {p1}, Lcom/reandroid/xml/XMLElement;->parseElement(Lorg/xmlpull/v1/XmlPullParser;)Lcom/reandroid/xml/XMLElement;

    move-result-object v0

    invoke-virtual {p0, v0, p2}, Lcom/reandroid/arsc/coder/xml/XmlCoder$ValuesXml;->encodeEntry(Lcom/reandroid/xml/XMLElement;Lcom/reandroid/arsc/chunk/TypeBlock;)V
    :try_end_0
    .catch Lcom/reandroid/arsc/coder/xml/XmlEncodeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :cond_2
    invoke-static {p1}, Lcom/reandroid/utils/io/IOUtil;->close(Ljava/lang/Object;)V

    return-void

    :catch_0
    move-exception p0

    new-instance p2, Lcom/reandroid/arsc/coder/xml/XmlEncodeException;

    invoke-virtual {p0}, Lcom/reandroid/arsc/coder/xml/XmlEncodeException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p2, p1, p0}, Lcom/reandroid/arsc/coder/xml/XmlEncodeException;-><init>(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)V

    throw p2

    :cond_3
    new-instance p0, Lcom/reandroid/arsc/coder/xml/XmlEncodeException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Expecting <resources> tag but found: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/reandroid/arsc/coder/xml/XmlEncodeException;-><init>(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)V

    throw p0

    :cond_4
    new-instance p0, Lcom/reandroid/arsc/coder/xml/XmlEncodeException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Expecting xml state START_TAG but found: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v0

    invoke-static {v0}, Lcom/reandroid/xml/XMLUtil;->toEventName(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/reandroid/arsc/coder/xml/XmlEncodeException;-><init>(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)V

    throw p0
.end method

.method public encodeBag(Lcom/reandroid/xml/XMLElement;Lcom/reandroid/arsc/value/Entry;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    invoke-virtual {p2, v0}, Lcom/reandroid/arsc/value/Entry;->ensureComplex(Z)V

    iget-object v0, p0, Lcom/reandroid/arsc/coder/xml/XmlCoder$ValuesXml;->BAG_ROOT_ATTRIBUTE:Lcom/reandroid/arsc/coder/xml/XmlCoder$BagRootAttribute;

    invoke-virtual {v0, p1, p2}, Lcom/reandroid/arsc/coder/xml/XmlCoder$BagRootAttribute;->encode(Lcom/reandroid/xml/XMLElement;Lcom/reandroid/arsc/value/Entry;)V

    invoke-virtual {p1}, Lcom/reandroid/xml/XMLElement;->getElements()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/reandroid/arsc/coder/xml/XmlCoder$ValuesXml;->BAG_CHILD:Lcom/reandroid/arsc/coder/xml/XmlCoder$BagChild;

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/xml/XMLElement;

    invoke-virtual {v0, v1, p2}, Lcom/reandroid/arsc/coder/xml/XmlCoder$BagChild;->encode(Lcom/reandroid/xml/XMLElement;Lcom/reandroid/arsc/value/Entry;)V

    goto :goto_0

    :cond_0
    invoke-virtual {p2}, Lcom/reandroid/arsc/value/Entry;->getResTableMapEntry()Lcom/reandroid/arsc/value/ResTableMapEntry;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lcom/reandroid/arsc/value/ResTableMapEntry;->sortIfStyle()V

    :cond_1
    invoke-direct {p0, p2}, Lcom/reandroid/arsc/coder/xml/XmlCoder$ValuesXml;->checkVisibility(Lcom/reandroid/arsc/value/Entry;)V

    return-void
.end method

.method public encodeEntry(Lcom/reandroid/xml/XMLElement;Lcom/reandroid/arsc/chunk/TypeBlock;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "name"

    invoke-virtual {p1, v0}, Lcom/reandroid/xml/XMLElement;->getAttributeValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/reandroid/arsc/chunk/TypeBlock;->getOrCreateDefinedEntry(Ljava/lang/String;)Lcom/reandroid/arsc/value/Entry;

    move-result-object p2

    if-eqz p2, :cond_1

    invoke-direct {p0, p1}, Lcom/reandroid/arsc/coder/xml/XmlCoder$ValuesXml;->isBag(Lcom/reandroid/xml/XMLElement;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/coder/xml/XmlCoder$ValuesXml;->encodeBag(Lcom/reandroid/xml/XMLElement;Lcom/reandroid/arsc/value/Entry;)V

    return-void

    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/coder/xml/XmlCoder$ValuesXml;->encodeScalar(Lcom/reandroid/xml/XMLElement;Lcom/reandroid/arsc/value/Entry;)V

    return-void

    :cond_1
    new-instance p0, Lcom/reandroid/arsc/coder/xml/XmlEncodeException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Undefined entry name: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/reandroid/xml/XMLElement;->getDebugText()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/reandroid/arsc/coder/xml/XmlEncodeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public encodeScalar(Lcom/reandroid/xml/XMLElement;Lcom/reandroid/arsc/value/Entry;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Lcom/reandroid/arsc/value/Entry;->ensureComplex(Z)V

    invoke-direct {p0, p1}, Lcom/reandroid/arsc/coder/xml/XmlCoder$ValuesXml;->isTypeId(Lcom/reandroid/xml/XMLElement;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0, p1, p2}, Lcom/reandroid/arsc/coder/xml/XmlCoder$ValuesXml;->encodeScalarId(Lcom/reandroid/xml/XMLElement;Lcom/reandroid/arsc/value/Entry;)V

    goto :goto_0

    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/reandroid/arsc/coder/xml/XmlCoder$ValuesXml;->encodeScalarAny(Lcom/reandroid/xml/XMLElement;Lcom/reandroid/arsc/value/Entry;)V

    :goto_0
    invoke-direct {p0, p2}, Lcom/reandroid/arsc/coder/xml/XmlCoder$ValuesXml;->checkVisibility(Lcom/reandroid/arsc/value/Entry;)V

    return-void
.end method

.method public getLogger()Lcom/reandroid/arsc/coder/xml/XmlCoderLogger;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/arsc/coder/xml/XmlCoder$ValuesXml;->xmlCoder:Lcom/reandroid/arsc/coder/xml/XmlCoder;

    invoke-virtual {p0}, Lcom/reandroid/arsc/coder/xml/XmlCoder;->getSetting()Lcom/reandroid/arsc/coder/CoderSetting;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/coder/CoderSetting;->getLogger()Lcom/reandroid/arsc/coder/xml/XmlCoderLogger;

    move-result-object p0

    return-object p0
.end method

.method public getStringDecoder()Lcom/reandroid/arsc/coder/xml/XmlStringDecoder;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/arsc/coder/xml/XmlCoder$ValuesXml;->xmlCoder:Lcom/reandroid/arsc/coder/xml/XmlCoder;

    invoke-virtual {p0}, Lcom/reandroid/arsc/coder/xml/XmlCoder;->getStringDecoder()Lcom/reandroid/arsc/coder/xml/XmlStringDecoder;

    move-result-object p0

    return-object p0
.end method

.method public isAapt()Z
    .locals 0

    iget-object p0, p0, Lcom/reandroid/arsc/coder/xml/XmlCoder$ValuesXml;->xmlCoder:Lcom/reandroid/arsc/coder/xml/XmlCoder;

    invoke-virtual {p0}, Lcom/reandroid/arsc/coder/xml/XmlCoder;->getSetting()Lcom/reandroid/arsc/coder/CoderSetting;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/coder/CoderSetting;->isAapt()Z

    move-result p0

    return p0
.end method
