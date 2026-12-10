.class public Lcom/reandroid/arsc/coder/xml/XmlCoder$ValuesXml;
.super Ljava/lang/Object;
.source "XmlCoder.java"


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

    .line 103
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 99
    new-instance v0, Lcom/reandroid/arsc/coder/xml/XmlCoder$BagRootAttribute;

    invoke-direct {v0}, Lcom/reandroid/arsc/coder/xml/XmlCoder$BagRootAttribute;-><init>()V

    iput-object v0, p0, Lcom/reandroid/arsc/coder/xml/XmlCoder$ValuesXml;->BAG_ROOT_ATTRIBUTE:Lcom/reandroid/arsc/coder/xml/XmlCoder$BagRootAttribute;

    .line 104
    iput-object p1, p0, Lcom/reandroid/arsc/coder/xml/XmlCoder$ValuesXml;->xmlCoder:Lcom/reandroid/arsc/coder/xml/XmlCoder;

    .line 105
    new-instance p1, Lcom/reandroid/arsc/coder/xml/XmlCoder$BagChild;

    invoke-direct {p1, p0}, Lcom/reandroid/arsc/coder/xml/XmlCoder$BagChild;-><init>(Lcom/reandroid/arsc/coder/xml/XmlCoder$ValuesXml;)V

    iput-object p1, p0, Lcom/reandroid/arsc/coder/xml/XmlCoder$ValuesXml;->BAG_CHILD:Lcom/reandroid/arsc/coder/xml/XmlCoder$BagChild;

    return-void
.end method

.method private checkVisibility(Lcom/reandroid/arsc/value/Entry;)V
    .locals 1

    .line 383
    invoke-virtual {p1}, Lcom/reandroid/arsc/value/Entry;->getHeader()Lcom/reandroid/arsc/value/ValueHeader;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 387
    invoke-virtual {p1}, Lcom/reandroid/arsc/value/Entry;->getTypeBlock()Lcom/reandroid/arsc/chunk/TypeBlock;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 391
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

    .line 392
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

    .line 196
    invoke-direct {p0, p1, p2}, Lcom/reandroid/arsc/coder/xml/XmlCoder$ValuesXml;->startEntry(Lorg/xmlpull/v1/XmlSerializer;Lcom/reandroid/arsc/value/Entry;)Ljava/lang/String;

    move-result-object v0

    .line 197
    iget-object v1, p0, Lcom/reandroid/arsc/coder/xml/XmlCoder$ValuesXml;->BAG_ROOT_ATTRIBUTE:Lcom/reandroid/arsc/coder/xml/XmlCoder$BagRootAttribute;

    invoke-virtual {v1, p1, p2}, Lcom/reandroid/arsc/coder/xml/XmlCoder$BagRootAttribute;->decode(Lorg/xmlpull/v1/XmlSerializer;Lcom/reandroid/arsc/value/Entry;)V

    .line 198
    iget-object v1, p0, Lcom/reandroid/arsc/coder/xml/XmlCoder$ValuesXml;->BAG_CHILD:Lcom/reandroid/arsc/coder/xml/XmlCoder$BagChild;

    invoke-virtual {v1, p1, p2}, Lcom/reandroid/arsc/coder/xml/XmlCoder$BagChild;->decode(Lorg/xmlpull/v1/XmlSerializer;Lcom/reandroid/arsc/value/Entry;)I

    move-result p2

    if-eqz p2, :cond_0

    const/4 p2, 0x1

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    .line 199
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

    .line 202
    invoke-direct {p0, p1, p2}, Lcom/reandroid/arsc/coder/xml/XmlCoder$ValuesXml;->startEntry(Lorg/xmlpull/v1/XmlSerializer;Lcom/reandroid/arsc/value/Entry;)Ljava/lang/String;

    move-result-object v0

    .line 203
    invoke-direct {p0, p2}, Lcom/reandroid/arsc/coder/xml/XmlCoder$ValuesXml;->ignoreIdValue(Lcom/reandroid/arsc/value/Entry;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 204
    invoke-direct {p0, p1, v0}, Lcom/reandroid/arsc/coder/xml/XmlCoder$ValuesXml;->endEntry(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    return-void

    .line 207
    :cond_0
    invoke-virtual {p2}, Lcom/reandroid/arsc/value/Entry;->getResValue()Lcom/reandroid/arsc/value/ResValue;

    move-result-object p2

    .line 208
    invoke-virtual {p2}, Lcom/reandroid/arsc/value/ResValue;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object v1

    sget-object v2, Lcom/reandroid/arsc/value/ValueType;->STRING:Lcom/reandroid/arsc/value/ValueType;

    if-ne v1, v2, :cond_1

    .line 209
    invoke-virtual {p0}, Lcom/reandroid/arsc/coder/xml/XmlCoder$ValuesXml;->getStringDecoder()Lcom/reandroid/arsc/coder/xml/XmlStringDecoder;

    move-result-object v1

    invoke-virtual {p2}, Lcom/reandroid/arsc/value/ResValue;->getDataAsPoolString()Lcom/reandroid/arsc/item/StringItem;

    move-result-object p2

    invoke-interface {v1, p2, p1}, Lcom/reandroid/arsc/coder/xml/XmlStringDecoder;->serializeText(Lcom/reandroid/arsc/item/StringItem;Lorg/xmlpull/v1/XmlSerializer;)V

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    .line 211
    invoke-virtual {p2, p1, v1}, Lcom/reandroid/arsc/value/ResValue;->serializeText(Lorg/xmlpull/v1/XmlSerializer;Z)V

    .line 213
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

    .line 346
    invoke-virtual {p2}, Lcom/reandroid/arsc/value/Entry;->getResValue()Lcom/reandroid/arsc/value/ResValue;

    move-result-object p0

    .line 347
    invoke-virtual {p1}, Lcom/reandroid/xml/XMLElement;->hasChildElements()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 348
    invoke-static {p1}, Lcom/reandroid/xml/StyleDocument;->copyInner(Lcom/reandroid/xml/XMLElement;)Lcom/reandroid/xml/StyleDocument;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ResValue;->setValueAsString(Lcom/reandroid/xml/StyleDocument;)V

    return-void

    .line 351
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/xml/XMLElement;->getTextContent()Ljava/lang/String;

    move-result-object v0

    .line 352
    invoke-virtual {p2}, Lcom/reandroid/arsc/value/Entry;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object p2

    invoke-static {p2, v0}, Lcom/reandroid/arsc/coder/ValueCoder;->encodeReference(Lcom/reandroid/arsc/chunk/PackageBlock;Ljava/lang/String;)Lcom/reandroid/arsc/coder/EncodeResult;

    move-result-object p2

    if-nez p2, :cond_3

    .line 354
    const-string p2, "type"

    .line 355
    invoke-virtual {p1, p2}, Lcom/reandroid/xml/XMLElement;->getAttributeValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 354
    invoke-static {p2}, Lcom/reandroid/arsc/value/AttributeDataFormat;->fromValueTypeName(Ljava/lang/String;)Lcom/reandroid/arsc/value/AttributeDataFormat;

    move-result-object p2

    if-nez p2, :cond_1

    .line 357
    invoke-virtual {p1}, Lcom/reandroid/xml/XMLElement;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/reandroid/arsc/value/AttributeDataFormat;->fromValueTypeName(Ljava/lang/String;)Lcom/reandroid/arsc/value/AttributeDataFormat;

    move-result-object p2

    .line 358
    sget-object v1, Lcom/reandroid/arsc/value/AttributeDataFormat;->STRING:Lcom/reandroid/arsc/value/AttributeDataFormat;

    if-eq p2, v1, :cond_1

    const/4 p2, 0x0

    :cond_1
    const/4 v1, 0x1

    .line 362
    new-array v1, v1, [Lcom/reandroid/arsc/value/AttributeDataFormat;

    const/4 v2, 0x0

    aput-object p2, v1, v2

    invoke-static {v0, v1}, Lcom/reandroid/arsc/coder/ValueCoder;->encode(Ljava/lang/String;[Lcom/reandroid/arsc/value/AttributeDataFormat;)Lcom/reandroid/arsc/coder/EncodeResult;

    move-result-object v0

    if-nez v0, :cond_2

    if-eqz p2, :cond_2

    .line 363
    sget-object v1, Lcom/reandroid/arsc/value/ValueType;->STRING:Lcom/reandroid/arsc/value/ValueType;

    invoke-virtual {p2, v1}, Lcom/reandroid/arsc/value/AttributeDataFormat;->contains(Lcom/reandroid/arsc/value/ValueType;)Z

    move-result p2

    if-nez p2, :cond_2

    .line 364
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

    .line 368
    invoke-virtual {p2}, Lcom/reandroid/arsc/coder/EncodeResult;->isError()Z

    move-result v0

    if-nez v0, :cond_4

    .line 371
    invoke-virtual {p0, p2}, Lcom/reandroid/arsc/value/ResValue;->setValue(Lcom/reandroid/arsc/coder/EncodeResult;)V

    return-void

    .line 369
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

    .line 373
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

    .line 336
    invoke-virtual {p1}, Lcom/reandroid/xml/XMLElement;->hasTextNode()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    .line 337
    invoke-virtual {p2, p0}, Lcom/reandroid/arsc/value/Entry;->setValueAsBoolean(Z)Lcom/reandroid/arsc/value/ResValue;

    goto :goto_0

    .line 339
    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/reandroid/arsc/coder/xml/XmlCoder$ValuesXml;->encodeScalarAny(Lcom/reandroid/xml/XMLElement;Lcom/reandroid/arsc/value/Entry;)V

    .line 341
    :goto_0
    invoke-virtual {p2}, Lcom/reandroid/arsc/value/Entry;->getHeader()Lcom/reandroid/arsc/value/ValueHeader;

    move-result-object p0

    const/4 p1, 0x1

    .line 342
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ValueHeader;->setPublic(Z)V

    .line 343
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

    .line 223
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

    .line 227
    invoke-static {p1}, Lcom/reandroid/arsc/coder/xml/XmlDecodeUtil;->entryIndent(Lorg/xmlpull/v1/XmlSerializer;)V

    :cond_0
    const/4 p0, 0x0

    .line 229
    invoke-interface {p1, p0, p2}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    return-void
.end method

.method private ignoreIdValue(Lcom/reandroid/arsc/value/Entry;)Z
    .locals 3

    .line 232
    invoke-virtual {p1}, Lcom/reandroid/arsc/value/Entry;->getTypeName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/arsc/item/TypeString;->isTypeId(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 235
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/coder/xml/XmlCoder$ValuesXml;->isAapt()Z

    move-result p0

    const/4 v0, 0x1

    if-eqz p0, :cond_1

    return v0

    .line 238
    :cond_1
    invoke-virtual {p1}, Lcom/reandroid/arsc/value/Entry;->getResValue()Lcom/reandroid/arsc/value/ResValue;

    move-result-object p0

    .line 239
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResValue;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object p1

    .line 240
    sget-object v2, Lcom/reandroid/arsc/value/ValueType;->BOOLEAN:Lcom/reandroid/arsc/value/ValueType;

    if-ne p1, v2, :cond_2

    return v0

    .line 243
    :cond_2
    sget-object v2, Lcom/reandroid/arsc/value/ValueType;->STRING:Lcom/reandroid/arsc/value/ValueType;

    if-ne p1, v2, :cond_4

    .line 244
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResValue;->getValueAsString()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_3

    .line 245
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

    .line 321
    invoke-virtual {p1}, Lcom/reandroid/xml/XMLElement;->getName()Ljava/lang/String;

    move-result-object p0

    .line 322
    const-string v0, "string"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 325
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/xml/XMLElement;->hasChildElements()Z

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    return v2

    .line 328
    :cond_1
    invoke-virtual {p1}, Lcom/reandroid/xml/XMLElement;->hasTextNode()Z

    move-result v0

    if-eqz v0, :cond_2

    return v1

    .line 331
    :cond_2
    const-string v0, "parent"

    invoke-virtual {p1, v0}, Lcom/reandroid/xml/XMLElement;->hasAttribute(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "formats"

    .line 332
    invoke-virtual {p1, v0}, Lcom/reandroid/xml/XMLElement;->hasAttribute(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_3

    .line 333
    invoke-static {p0}, Lcom/reandroid/arsc/item/TypeString;->isTypeArray(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_3

    return v1

    :cond_3
    return v2
.end method

.method private isTypeId(Lcom/reandroid/xml/XMLElement;)Z
    .locals 0

    .line 377
    invoke-virtual {p1}, Lcom/reandroid/xml/XMLElement;->hasChildElements()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 380
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/xml/XMLElement;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/arsc/item/TypeString;->isTypeId(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private logMessage(Ljava/lang/String;)V
    .locals 1

    .line 400
    invoke-virtual {p0}, Lcom/reandroid/arsc/coder/xml/XmlCoder$ValuesXml;->getLogger()Lcom/reandroid/arsc/coder/xml/XmlCoderLogger;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 402
    const-string v0, "Decoding"

    invoke-interface {p0, v0, p1}, Lcom/reandroid/arsc/coder/xml/XmlCoderLogger;->logMessage(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private logVerbose(Ljava/lang/String;)V
    .locals 1

    .line 406
    invoke-virtual {p0}, Lcom/reandroid/arsc/coder/xml/XmlCoder$ValuesXml;->getLogger()Lcom/reandroid/arsc/coder/xml/XmlCoderLogger;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 408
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

    .line 216
    invoke-virtual {p2}, Lcom/reandroid/arsc/value/Entry;->getXmlTag()Ljava/lang/String;

    move-result-object p0

    .line 217
    invoke-static {p1}, Lcom/reandroid/arsc/coder/xml/XmlDecodeUtil;->entryIndent(Lorg/xmlpull/v1/XmlSerializer;)V

    const/4 v0, 0x0

    .line 218
    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 219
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

    .line 158
    invoke-virtual {p2}, Lcom/reandroid/arsc/container/SpecTypePair;->getResources()Ljava/util/Iterator;

    move-result-object p2

    .line 159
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

    .line 166
    :cond_0
    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 167
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/model/ResourceEntry;

    .line 168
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

    .line 182
    invoke-virtual {p2, p3}, Lcom/reandroid/arsc/model/ResourceEntry;->get(Lcom/reandroid/arsc/value/ResConfig;)Lcom/reandroid/arsc/value/Entry;

    move-result-object p2

    const/4 p3, 0x0

    if-eqz p2, :cond_1

    .line 183
    invoke-interface {p4, p2}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result p4

    if-nez p4, :cond_1

    .line 186
    invoke-virtual {p2}, Lcom/reandroid/arsc/value/Entry;->isComplex()Z

    move-result p4

    if-eqz p4, :cond_0

    .line 187
    invoke-direct {p0, p1, p2}, Lcom/reandroid/arsc/coder/xml/XmlCoder$ValuesXml;->decodeBag(Lorg/xmlpull/v1/XmlSerializer;Lcom/reandroid/arsc/value/Entry;)V

    goto :goto_0

    .line 188
    :cond_0
    invoke-virtual {p2}, Lcom/reandroid/arsc/value/Entry;->isNull()Z

    move-result p4

    if-nez p4, :cond_1

    .line 189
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

    .line 135
    invoke-virtual {p2}, Lcom/reandroid/arsc/chunk/PackageBlock;->sortTypes()V

    .line 137
    invoke-virtual {p2}, Lcom/reandroid/arsc/chunk/PackageBlock;->listSpecTypePairs()Ljava/lang/Iterable;

    move-result-object v0

    .line 139
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/container/SpecTypePair;

    .line 140
    invoke-virtual {v1}, Lcom/reandroid/arsc/container/SpecTypePair;->listResConfig()Ljava/util/Set;

    move-result-object v2

    .line 141
    invoke-interface {v2}, Ljava/util/Set;->size()I

    move-result v3

    .line 143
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

    .line 145
    invoke-virtual {v1, v5}, Lcom/reandroid/arsc/container/SpecTypePair;->getTypeBlock(Lcom/reandroid/arsc/value/ResConfig;)Lcom/reandroid/arsc/chunk/TypeBlock;

    move-result-object v6

    .line 146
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

    .line 147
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

    .line 146
    invoke-direct {p0, v7}, Lcom/reandroid/arsc/coder/xml/XmlCoder$ValuesXml;->logVerbose(Ljava/lang/String;)V

    .line 148
    invoke-interface {p1, v6}, Lcom/reandroid/arsc/coder/xml/ValuesSerializerFactory;->createSerializer(Lcom/reandroid/arsc/chunk/TypeBlock;)Lorg/xmlpull/v1/XmlSerializer;

    move-result-object v6

    .line 149
    invoke-virtual {p0, v6, v1, v5, p3}, Lcom/reandroid/arsc/coder/xml/XmlCoder$ValuesXml;->decode(Lorg/xmlpull/v1/XmlSerializer;Lcom/reandroid/arsc/container/SpecTypePair;Lcom/reandroid/arsc/value/ResConfig;Ljava/util/function/Predicate;)I

    move-result v5

    .line 150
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

    .line 127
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

    .line 128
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

    .line 118
    const-string v0, "Resource table ..."

    invoke-direct {p0, v0}, Lcom/reandroid/arsc/coder/xml/XmlCoder$ValuesXml;->logMessage(Ljava/lang/String;)V

    .line 119
    new-instance v0, Lcom/reandroid/arsc/coder/xml/ValuesDirectorySerializer;

    invoke-direct {v0, p1}, Lcom/reandroid/arsc/coder/xml/ValuesDirectorySerializer;-><init>(Ljava/io/File;)V

    .line 121
    invoke-virtual {p0, v0, p2, p3}, Lcom/reandroid/arsc/coder/xml/XmlCoder$ValuesXml;->decodeTable(Lcom/reandroid/arsc/coder/xml/ValuesSerializerFactory;Lcom/reandroid/arsc/chunk/TableBlock;Ljava/util/function/Predicate;)V

    .line 122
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

    .line 250
    invoke-static {p1}, Lcom/reandroid/xml/XMLFactory;->newPullParser(Ljava/io/File;)Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v0

    .line 253
    invoke-static {p1}, Lcom/reandroid/arsc/coder/xml/XmlEncodeUtil;->getQualifiersFromValuesXml(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    .line 254
    invoke-static {p1}, Lcom/reandroid/arsc/coder/xml/XmlEncodeUtil;->getTypeFromValuesXml(Ljava/io/File;)Ljava/lang/String;

    move-result-object p1

    .line 252
    invoke-virtual {p2, v1, p1}, Lcom/reandroid/arsc/chunk/PackageBlock;->getOrCreateTypeBlock(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/chunk/TypeBlock;

    move-result-object p1

    .line 256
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

    .line 259
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v0

    if-nez v0, :cond_0

    .line 263
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 265
    :goto_0
    invoke-static {p1}, Lcom/reandroid/xml/XMLUtil;->ensureStartTag(Lorg/xmlpull/v1/XmlPullParser;)I

    move-result v1

    const/4 v2, 0x2

    if-ne v1, v2, :cond_4

    .line 270
    sget-object v1, Lcom/reandroid/arsc/chunk/PackageBlock;->TAG_resources:Ljava/lang/String;

    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 271
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    goto :goto_1

    :cond_1
    if-nez v0, :cond_3

    .line 276
    :goto_1
    :try_start_0
    invoke-static {p1}, Lcom/reandroid/xml/XMLUtil;->ensureStartTag(Lorg/xmlpull/v1/XmlPullParser;)I

    move-result v0

    if-ne v0, v2, :cond_2

    .line 277
    invoke-static {p1}, Lcom/reandroid/xml/XMLElement;->parseElement(Lorg/xmlpull/v1/XmlPullParser;)Lcom/reandroid/xml/XMLElement;

    move-result-object v0

    .line 278
    invoke-virtual {p0, v0, p2}, Lcom/reandroid/arsc/coder/xml/XmlCoder$ValuesXml;->encodeEntry(Lcom/reandroid/xml/XMLElement;Lcom/reandroid/arsc/chunk/TypeBlock;)V
    :try_end_0
    .catch Lcom/reandroid/arsc/coder/xml/XmlEncodeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    .line 283
    :cond_2
    invoke-static {p1}, Lcom/reandroid/utils/io/IOUtil;->close(Ljava/lang/Object;)V

    return-void

    :catch_0
    move-exception p0

    .line 281
    new-instance p2, Lcom/reandroid/arsc/coder/xml/XmlEncodeException;

    invoke-virtual {p0}, Lcom/reandroid/arsc/coder/xml/XmlEncodeException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p2, p1, p0}, Lcom/reandroid/arsc/coder/xml/XmlEncodeException;-><init>(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)V

    throw p2

    .line 273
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

    .line 267
    :cond_4
    new-instance p0, Lcom/reandroid/arsc/coder/xml/XmlEncodeException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Expecting xml state START_TAG but found: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 268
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

    .line 308
    invoke-virtual {p2, v0}, Lcom/reandroid/arsc/value/Entry;->ensureComplex(Z)V

    .line 309
    iget-object v0, p0, Lcom/reandroid/arsc/coder/xml/XmlCoder$ValuesXml;->BAG_ROOT_ATTRIBUTE:Lcom/reandroid/arsc/coder/xml/XmlCoder$BagRootAttribute;

    invoke-virtual {v0, p1, p2}, Lcom/reandroid/arsc/coder/xml/XmlCoder$BagRootAttribute;->encode(Lcom/reandroid/xml/XMLElement;Lcom/reandroid/arsc/value/Entry;)V

    .line 310
    invoke-virtual {p1}, Lcom/reandroid/xml/XMLElement;->getElements()Ljava/util/Iterator;

    move-result-object p1

    .line 311
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 312
    iget-object v0, p0, Lcom/reandroid/arsc/coder/xml/XmlCoder$ValuesXml;->BAG_CHILD:Lcom/reandroid/arsc/coder/xml/XmlCoder$BagChild;

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/xml/XMLElement;

    invoke-virtual {v0, v1, p2}, Lcom/reandroid/arsc/coder/xml/XmlCoder$BagChild;->encode(Lcom/reandroid/xml/XMLElement;Lcom/reandroid/arsc/value/Entry;)V

    goto :goto_0

    .line 314
    :cond_0
    invoke-virtual {p2}, Lcom/reandroid/arsc/value/Entry;->getResTableMapEntry()Lcom/reandroid/arsc/value/ResTableMapEntry;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 316
    invoke-virtual {p1}, Lcom/reandroid/arsc/value/ResTableMapEntry;->sortIfStyle()V

    .line 318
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

    .line 286
    const-string v0, "name"

    .line 287
    invoke-virtual {p1, v0}, Lcom/reandroid/xml/XMLElement;->getAttributeValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 286
    invoke-virtual {p2, v0}, Lcom/reandroid/arsc/chunk/TypeBlock;->getOrCreateDefinedEntry(Ljava/lang/String;)Lcom/reandroid/arsc/value/Entry;

    move-result-object p2

    if-eqz p2, :cond_1

    .line 291
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/coder/xml/XmlCoder$ValuesXml;->isBag(Lcom/reandroid/xml/XMLElement;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 292
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/coder/xml/XmlCoder$ValuesXml;->encodeBag(Lcom/reandroid/xml/XMLElement;Lcom/reandroid/arsc/value/Entry;)V

    return-void

    .line 294
    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/coder/xml/XmlCoder$ValuesXml;->encodeScalar(Lcom/reandroid/xml/XMLElement;Lcom/reandroid/arsc/value/Entry;)V

    return-void

    .line 289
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

    .line 298
    invoke-virtual {p2, v0}, Lcom/reandroid/arsc/value/Entry;->ensureComplex(Z)V

    .line 299
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/coder/xml/XmlCoder$ValuesXml;->isTypeId(Lcom/reandroid/xml/XMLElement;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 300
    invoke-direct {p0, p1, p2}, Lcom/reandroid/arsc/coder/xml/XmlCoder$ValuesXml;->encodeScalarId(Lcom/reandroid/xml/XMLElement;Lcom/reandroid/arsc/value/Entry;)V

    goto :goto_0

    .line 302
    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/reandroid/arsc/coder/xml/XmlCoder$ValuesXml;->encodeScalarAny(Lcom/reandroid/xml/XMLElement;Lcom/reandroid/arsc/value/Entry;)V

    .line 304
    :goto_0
    invoke-direct {p0, p2}, Lcom/reandroid/arsc/coder/xml/XmlCoder$ValuesXml;->checkVisibility(Lcom/reandroid/arsc/value/Entry;)V

    return-void
.end method

.method public getLogger()Lcom/reandroid/arsc/coder/xml/XmlCoderLogger;
    .locals 0

    .line 397
    iget-object p0, p0, Lcom/reandroid/arsc/coder/xml/XmlCoder$ValuesXml;->xmlCoder:Lcom/reandroid/arsc/coder/xml/XmlCoder;

    invoke-virtual {p0}, Lcom/reandroid/arsc/coder/xml/XmlCoder;->getSetting()Lcom/reandroid/arsc/coder/CoderSetting;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/coder/CoderSetting;->getLogger()Lcom/reandroid/arsc/coder/xml/XmlCoderLogger;

    move-result-object p0

    return-object p0
.end method

.method public getStringDecoder()Lcom/reandroid/arsc/coder/xml/XmlStringDecoder;
    .locals 0

    .line 109
    iget-object p0, p0, Lcom/reandroid/arsc/coder/xml/XmlCoder$ValuesXml;->xmlCoder:Lcom/reandroid/arsc/coder/xml/XmlCoder;

    invoke-virtual {p0}, Lcom/reandroid/arsc/coder/xml/XmlCoder;->getStringDecoder()Lcom/reandroid/arsc/coder/xml/XmlStringDecoder;

    move-result-object p0

    return-object p0
.end method

.method public isAapt()Z
    .locals 0

    .line 112
    iget-object p0, p0, Lcom/reandroid/arsc/coder/xml/XmlCoder$ValuesXml;->xmlCoder:Lcom/reandroid/arsc/coder/xml/XmlCoder;

    invoke-virtual {p0}, Lcom/reandroid/arsc/coder/xml/XmlCoder;->getSetting()Lcom/reandroid/arsc/coder/CoderSetting;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/coder/CoderSetting;->isAapt()Z

    move-result p0

    return p0
.end method
