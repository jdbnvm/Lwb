.class public Lcom/reandroid/arsc/coder/xml/XmlCoder$BagChild;
.super Ljava/lang/Object;
.source "XmlCoder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/arsc/coder/xml/XmlCoder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "BagChild"
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z


# instance fields
.field private final valuesXml:Lcom/reandroid/arsc/coder/xml/XmlCoder$ValuesXml;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 412
    const-class v0, Lcom/reandroid/arsc/coder/xml/XmlCoder;

    return-void
.end method

.method public constructor <init>(Lcom/reandroid/arsc/coder/xml/XmlCoder$ValuesXml;)V
    .locals 0

    .line 416
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 417
    iput-object p1, p0, Lcom/reandroid/arsc/coder/xml/XmlCoder$BagChild;->valuesXml:Lcom/reandroid/arsc/coder/xml/XmlCoder$ValuesXml;

    return-void
.end method

.method private endTag(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 p0, 0x0

    .line 600
    invoke-interface {p1, p0, p2}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    return-void
.end method

.method private getParentArrayType(Lcom/reandroid/xml/XMLElement;)Lcom/reandroid/arsc/value/AttributeDataFormat;
    .locals 1

    .line 603
    invoke-virtual {p1}, Lcom/reandroid/xml/XMLElement;->getParentElement()Lcom/reandroid/xml/XMLElement;

    move-result-object p0

    const/4 p1, 0x0

    if-nez p0, :cond_0

    return-object p1

    .line 607
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLElement;->getName()Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x2d

    .line 608
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-gez v0, :cond_1

    return-object p1

    :cond_1
    const/4 p1, 0x0

    .line 612
    invoke-virtual {p0, p1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 613
    invoke-static {p0}, Lcom/reandroid/arsc/value/AttributeDataFormat;->fromValueTypeName(Ljava/lang/String;)Lcom/reandroid/arsc/value/AttributeDataFormat;

    move-result-object p0

    return-object p0
.end method

.method private getValue(Lcom/reandroid/xml/XMLElement;)Ljava/lang/String;
    .locals 0

    .line 652
    const-string p0, "value"

    invoke-virtual {p1, p0}, Lcom/reandroid/xml/XMLElement;->getAttributeValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_0

    .line 654
    invoke-virtual {p1}, Lcom/reandroid/xml/XMLElement;->getTextContent()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 656
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    :cond_0
    return-object p0
.end method

.method private startTag(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 596
    invoke-static {p1}, Lcom/reandroid/arsc/coder/xml/XmlDecodeUtil;->bagIndent(Lorg/xmlpull/v1/XmlSerializer;)V

    const/4 p0, 0x0

    .line 597
    invoke-interface {p1, p0, p2}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    return-void
.end method


# virtual methods
.method public decode(Lorg/xmlpull/v1/XmlSerializer;Lcom/reandroid/arsc/value/Entry;)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 443
    invoke-static {p2}, Lcom/reandroid/arsc/coder/xml/XmlCoder$ChildType;->getType(Lcom/reandroid/arsc/value/Entry;)Lcom/reandroid/arsc/coder/xml/XmlCoder$ChildType;

    move-result-object v0

    .line 444
    sget-object v1, Lcom/reandroid/arsc/coder/xml/XmlCoder$1;->$SwitchMap$com$reandroid$arsc$coder$xml$XmlCoder$ChildType:[I

    invoke-virtual {v0}, Lcom/reandroid/arsc/coder/xml/XmlCoder$ChildType;->ordinal()I

    move-result v0

    aget v0, v1, v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_3

    const/4 v1, 0x2

    if-eq v0, v1, :cond_2

    const/4 v1, 0x3

    if-eq v0, v1, :cond_1

    const/4 v1, 0x4

    if-eq v0, v1, :cond_0

    const/4 p0, 0x0

    return p0

    .line 452
    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/coder/xml/XmlCoder$BagChild;->decodeStyle(Lorg/xmlpull/v1/XmlSerializer;Lcom/reandroid/arsc/value/Entry;)I

    move-result p0

    return p0

    .line 450
    :cond_1
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/coder/xml/XmlCoder$BagChild;->decodePlural(Lorg/xmlpull/v1/XmlSerializer;Lcom/reandroid/arsc/value/Entry;)I

    move-result p0

    return p0

    .line 448
    :cond_2
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/coder/xml/XmlCoder$BagChild;->decodeArray(Lorg/xmlpull/v1/XmlSerializer;Lcom/reandroid/arsc/value/Entry;)I

    move-result p0

    return p0

    .line 446
    :cond_3
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/coder/xml/XmlCoder$BagChild;->decodeAttr(Lorg/xmlpull/v1/XmlSerializer;Lcom/reandroid/arsc/value/Entry;)I

    move-result p0

    return p0
.end method

.method public decodeArray(Lorg/xmlpull/v1/XmlSerializer;Lcom/reandroid/arsc/value/Entry;)I
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 528
    const-string v0, "array"

    invoke-virtual {p2}, Lcom/reandroid/arsc/value/Entry;->getXmlTag()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 529
    invoke-virtual {p2}, Lcom/reandroid/arsc/value/Entry;->getResTableMapEntry()Lcom/reandroid/arsc/value/ResTableMapEntry;

    move-result-object p2

    .line 530
    invoke-virtual {p2}, Lcom/reandroid/arsc/value/ResTableMapEntry;->getValue()Lcom/reandroid/arsc/base/Block;

    move-result-object p2

    check-cast p2, Lcom/reandroid/arsc/array/ResValueMapArray;

    .line 532
    invoke-virtual {p2}, Lcom/reandroid/arsc/array/ResValueMapArray;->iterator()Ljava/util/Iterator;

    move-result-object p2

    const/4 v1, 0x0

    .line 533
    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 534
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/arsc/value/ResValueMap;

    .line 535
    const-string v3, "item"

    invoke-direct {p0, p1, v3}, Lcom/reandroid/arsc/coder/xml/XmlCoder$BagChild;->startTag(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    .line 536
    invoke-virtual {v2}, Lcom/reandroid/arsc/value/ResValueMap;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object v4

    sget-object v5, Lcom/reandroid/arsc/value/ValueType;->STRING:Lcom/reandroid/arsc/value/ValueType;

    if-ne v4, v5, :cond_0

    .line 537
    invoke-virtual {p0}, Lcom/reandroid/arsc/coder/xml/XmlCoder$BagChild;->getStringDecoder()Lcom/reandroid/arsc/coder/xml/XmlStringDecoder;

    move-result-object v4

    invoke-virtual {v2}, Lcom/reandroid/arsc/value/ResValueMap;->getDataAsPoolString()Lcom/reandroid/arsc/item/StringItem;

    move-result-object v2

    invoke-interface {v4, v2, p1}, Lcom/reandroid/arsc/coder/xml/XmlStringDecoder;->serializeText(Lcom/reandroid/arsc/item/StringItem;Lorg/xmlpull/v1/XmlSerializer;)V

    goto :goto_1

    .line 539
    :cond_0
    invoke-virtual {v2, p1, v0}, Lcom/reandroid/arsc/value/ResValueMap;->serializeText(Lorg/xmlpull/v1/XmlSerializer;Z)V

    .line 541
    :goto_1
    invoke-direct {p0, p1, v3}, Lcom/reandroid/arsc/coder/xml/XmlCoder$BagChild;->endTag(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method public decodeAttr(Lorg/xmlpull/v1/XmlSerializer;Lcom/reandroid/arsc/value/Entry;)I
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 457
    invoke-virtual {p2}, Lcom/reandroid/arsc/value/Entry;->getResTableMapEntry()Lcom/reandroid/arsc/value/ResTableMapEntry;

    move-result-object p2

    .line 459
    sget-object v0, Lcom/reandroid/arsc/value/AttributeType;->FORMATS:Lcom/reandroid/arsc/value/AttributeType;

    invoke-virtual {p2, v0}, Lcom/reandroid/arsc/value/ResTableMapEntry;->getByType(Lcom/reandroid/arsc/value/AttributeType;)Lcom/reandroid/arsc/value/ResValueMap;

    move-result-object v0

    .line 460
    invoke-virtual {v0}, Lcom/reandroid/arsc/value/ResValueMap;->getData()I

    move-result v0

    invoke-static {v0}, Lcom/reandroid/arsc/value/AttributeDataFormat;->typeOfBag(I)Lcom/reandroid/arsc/value/AttributeDataFormat;

    move-result-object v0

    .line 463
    invoke-virtual {p2}, Lcom/reandroid/arsc/value/ResTableMapEntry;->iterator()Ljava/util/Iterator;

    move-result-object p2

    const/4 v1, 0x0

    :cond_0
    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/arsc/value/ResValueMap;

    .line 464
    invoke-virtual {v2}, Lcom/reandroid/arsc/value/ResValueMap;->getAttributeType()Lcom/reandroid/arsc/value/AttributeType;

    move-result-object v3

    if-nez v3, :cond_0

    .line 469
    invoke-virtual {v0}, Lcom/reandroid/arsc/value/AttributeDataFormat;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, p1, v3}, Lcom/reandroid/arsc/coder/xml/XmlCoder$BagChild;->startTag(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    .line 470
    const-string v3, "name"

    invoke-virtual {v2}, Lcom/reandroid/arsc/value/ResValueMap;->decodeName()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    invoke-interface {p1, v5, v3, v4}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 471
    const-string v3, "value"

    invoke-virtual {v2}, Lcom/reandroid/arsc/value/ResValueMap;->decodeValue()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v5, v3, v2}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 472
    invoke-virtual {v0}, Lcom/reandroid/arsc/value/AttributeDataFormat;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, p1, v2}, Lcom/reandroid/arsc/coder/xml/XmlCoder$BagChild;->endTag(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method public decodePlural(Lorg/xmlpull/v1/XmlSerializer;Lcom/reandroid/arsc/value/Entry;)I
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 478
    invoke-virtual {p2}, Lcom/reandroid/arsc/value/Entry;->getResTableMapEntry()Lcom/reandroid/arsc/value/ResTableMapEntry;

    move-result-object p2

    .line 479
    invoke-virtual {p2}, Lcom/reandroid/arsc/value/ResTableMapEntry;->getValue()Lcom/reandroid/arsc/base/Block;

    move-result-object p2

    check-cast p2, Lcom/reandroid/arsc/array/ResValueMapArray;

    .line 481
    invoke-virtual {p2}, Lcom/reandroid/arsc/array/ResValueMapArray;->iterator()Ljava/util/Iterator;

    move-result-object p2

    const/4 v0, 0x0

    .line 482
    :cond_0
    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 483
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/value/ResValueMap;

    .line 484
    invoke-virtual {v1}, Lcom/reandroid/arsc/value/ResValueMap;->getAttributeType()Lcom/reandroid/arsc/value/AttributeType;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 488
    const-string v3, "item"

    invoke-direct {p0, p1, v3}, Lcom/reandroid/arsc/coder/xml/XmlCoder$BagChild;->startTag(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    .line 489
    const-string v4, "quantity"

    invoke-virtual {v2}, Lcom/reandroid/arsc/value/AttributeType;->getName()Ljava/lang/String;

    move-result-object v2

    const/4 v5, 0x0

    invoke-interface {p1, v5, v4, v2}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 490
    invoke-virtual {v1}, Lcom/reandroid/arsc/value/ResValueMap;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object v2

    sget-object v4, Lcom/reandroid/arsc/value/ValueType;->STRING:Lcom/reandroid/arsc/value/ValueType;

    if-ne v2, v4, :cond_1

    .line 491
    invoke-virtual {p0}, Lcom/reandroid/arsc/coder/xml/XmlCoder$BagChild;->getStringDecoder()Lcom/reandroid/arsc/coder/xml/XmlStringDecoder;

    move-result-object v2

    invoke-virtual {v1}, Lcom/reandroid/arsc/value/ResValueMap;->getDataAsPoolString()Lcom/reandroid/arsc/item/StringItem;

    move-result-object v1

    invoke-interface {v2, v1, p1}, Lcom/reandroid/arsc/coder/xml/XmlStringDecoder;->serializeText(Lcom/reandroid/arsc/item/StringItem;Lorg/xmlpull/v1/XmlSerializer;)V

    goto :goto_1

    .line 493
    :cond_1
    invoke-virtual {v1, p1}, Lcom/reandroid/arsc/value/ResValueMap;->serializeText(Lorg/xmlpull/v1/XmlSerializer;)V

    .line 495
    :goto_1
    invoke-direct {p0, p1, v3}, Lcom/reandroid/arsc/coder/xml/XmlCoder$BagChild;->endTag(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    return v0
.end method

.method public decodeStyle(Lorg/xmlpull/v1/XmlSerializer;Lcom/reandroid/arsc/value/Entry;)I
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 501
    invoke-virtual {p2}, Lcom/reandroid/arsc/value/Entry;->getResTableMapEntry()Lcom/reandroid/arsc/value/ResTableMapEntry;

    move-result-object p2

    .line 502
    invoke-virtual {p2}, Lcom/reandroid/arsc/value/ResTableMapEntry;->getValue()Lcom/reandroid/arsc/base/Block;

    move-result-object p2

    check-cast p2, Lcom/reandroid/arsc/array/ResValueMapArray;

    .line 504
    invoke-virtual {p2}, Lcom/reandroid/arsc/array/ResValueMapArray;->iterator()Ljava/util/Iterator;

    move-result-object p2

    const/4 v0, 0x0

    move v1, v0

    .line 505
    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 506
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/arsc/value/ResValueMap;

    .line 507
    const-string v3, "item"

    invoke-direct {p0, p1, v3}, Lcom/reandroid/arsc/coder/xml/XmlCoder$BagChild;->startTag(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    const/4 v4, 0x1

    .line 508
    invoke-virtual {v2, v4}, Lcom/reandroid/arsc/value/ResValueMap;->decodeName(Z)Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_0

    .line 511
    invoke-virtual {v2}, Lcom/reandroid/arsc/value/ResValueMap;->getNameId()I

    move-result v5

    invoke-static {v5}, Lcom/reandroid/arsc/coder/ValueCoder;->decodeUnknownNameId(I)Ljava/lang/String;

    move-result-object v5

    goto :goto_1

    :cond_0
    move v4, v0

    :goto_1
    const/4 v6, 0x0

    .line 514
    const-string v7, "name"

    invoke-interface {p1, v6, v7, v5}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 516
    invoke-virtual {v2}, Lcom/reandroid/arsc/value/ResValueMap;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object v5

    sget-object v6, Lcom/reandroid/arsc/value/ValueType;->STRING:Lcom/reandroid/arsc/value/ValueType;

    if-ne v5, v6, :cond_1

    .line 517
    invoke-virtual {p0}, Lcom/reandroid/arsc/coder/xml/XmlCoder$BagChild;->getStringDecoder()Lcom/reandroid/arsc/coder/xml/XmlStringDecoder;

    move-result-object v4

    invoke-virtual {v2}, Lcom/reandroid/arsc/value/ResValueMap;->getDataAsPoolString()Lcom/reandroid/arsc/item/StringItem;

    move-result-object v2

    invoke-interface {v4, v2, p1}, Lcom/reandroid/arsc/coder/xml/XmlStringDecoder;->serializeText(Lcom/reandroid/arsc/item/StringItem;Lorg/xmlpull/v1/XmlSerializer;)V

    goto :goto_2

    .line 519
    :cond_1
    invoke-virtual {v2, p1, v4}, Lcom/reandroid/arsc/value/ResValueMap;->serializeText(Lorg/xmlpull/v1/XmlSerializer;Z)V

    .line 522
    :goto_2
    invoke-direct {p0, p1, v3}, Lcom/reandroid/arsc/coder/xml/XmlCoder$BagChild;->endTag(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return v1
.end method

.method public encode(Lcom/reandroid/xml/XMLElement;Lcom/reandroid/arsc/value/Entry;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 423
    invoke-static {p1}, Lcom/reandroid/arsc/coder/xml/XmlCoder$ChildType;->getType(Lcom/reandroid/xml/XMLElement;)Lcom/reandroid/arsc/coder/xml/XmlCoder$ChildType;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 427
    sget-object v1, Lcom/reandroid/arsc/coder/xml/XmlCoder$1;->$SwitchMap$com$reandroid$arsc$coder$xml$XmlCoder$ChildType:[I

    invoke-virtual {v0}, Lcom/reandroid/arsc/coder/xml/XmlCoder$ChildType;->ordinal()I

    move-result v0

    aget v0, v1, v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_3

    const/4 v1, 0x2

    if-eq v0, v1, :cond_2

    const/4 v1, 0x3

    if-eq v0, v1, :cond_1

    const/4 v1, 0x4

    if-eq v0, v1, :cond_0

    return-void

    .line 438
    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/coder/xml/XmlCoder$BagChild;->encodeStyle(Lcom/reandroid/xml/XMLElement;Lcom/reandroid/arsc/value/Entry;)V

    return-void

    .line 435
    :cond_1
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/coder/xml/XmlCoder$BagChild;->encodePlural(Lcom/reandroid/xml/XMLElement;Lcom/reandroid/arsc/value/Entry;)V

    return-void

    .line 432
    :cond_2
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/coder/xml/XmlCoder$BagChild;->encodeArray(Lcom/reandroid/xml/XMLElement;Lcom/reandroid/arsc/value/Entry;)V

    return-void

    .line 429
    :cond_3
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/coder/xml/XmlCoder$BagChild;->encodeAttr(Lcom/reandroid/xml/XMLElement;Lcom/reandroid/arsc/value/Entry;)V

    return-void

    .line 425
    :cond_4
    new-instance p0, Lcom/reandroid/arsc/coder/xml/XmlEncodeException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Unknown child bag: "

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

.method public encodeArray(Lcom/reandroid/xml/XMLElement;Lcom/reandroid/arsc/value/Entry;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 574
    invoke-virtual {p2, v0}, Lcom/reandroid/arsc/value/Entry;->ensureComplex(Z)V

    .line 575
    invoke-virtual {p2}, Lcom/reandroid/arsc/value/Entry;->getResValueMapArray()Lcom/reandroid/arsc/array/ResValueMapArray;

    move-result-object v1

    .line 577
    invoke-virtual {v1}, Lcom/reandroid/arsc/array/ResValueMapArray;->createNext()Lcom/reandroid/arsc/value/ResValueMap;

    move-result-object v1

    .line 578
    invoke-virtual {v1}, Lcom/reandroid/arsc/value/ResValueMap;->setArrayIndex()V

    .line 580
    invoke-virtual {p1}, Lcom/reandroid/xml/XMLElement;->getTextContent()Ljava/lang/String;

    move-result-object v2

    .line 581
    invoke-virtual {p2}, Lcom/reandroid/arsc/value/Entry;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object p2

    invoke-static {p2, v2}, Lcom/reandroid/arsc/coder/ValueCoder;->encodeReference(Lcom/reandroid/arsc/chunk/PackageBlock;Ljava/lang/String;)Lcom/reandroid/arsc/coder/EncodeResult;

    move-result-object p2

    if-nez p2, :cond_0

    .line 583
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/coder/xml/XmlCoder$BagChild;->getParentArrayType(Lcom/reandroid/xml/XMLElement;)Lcom/reandroid/arsc/value/AttributeDataFormat;

    move-result-object p0

    .line 584
    new-array p2, v0, [Lcom/reandroid/arsc/value/AttributeDataFormat;

    const/4 v0, 0x0

    aput-object p0, p2, v0

    invoke-static {v2, p2}, Lcom/reandroid/arsc/coder/ValueCoder;->encode(Ljava/lang/String;[Lcom/reandroid/arsc/value/AttributeDataFormat;)Lcom/reandroid/arsc/coder/EncodeResult;

    move-result-object p2

    :cond_0
    if-eqz p2, :cond_2

    .line 587
    invoke-virtual {p2}, Lcom/reandroid/arsc/coder/EncodeResult;->isError()Z

    move-result p0

    if-nez p0, :cond_1

    .line 590
    invoke-virtual {v1, p2}, Lcom/reandroid/arsc/value/ResValueMap;->setValue(Lcom/reandroid/arsc/coder/EncodeResult;)V

    return-void

    .line 588
    :cond_1
    new-instance p0, Lcom/reandroid/arsc/coder/xml/XmlEncodeException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Unexpected array value: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/reandroid/xml/XMLElement;->getDebugText()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/reandroid/arsc/coder/xml/XmlEncodeException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 593
    :cond_2
    invoke-static {p1}, Lcom/reandroid/xml/StyleDocument;->copyInner(Lcom/reandroid/xml/XMLElement;)Lcom/reandroid/xml/StyleDocument;

    move-result-object p0

    invoke-virtual {v1, p0}, Lcom/reandroid/arsc/value/ResValueMap;->setValueAsString(Lcom/reandroid/xml/StyleDocument;)V

    return-void
.end method

.method public encodeAttr(Lcom/reandroid/xml/XMLElement;Lcom/reandroid/arsc/value/Entry;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 547
    invoke-virtual {p1}, Lcom/reandroid/xml/XMLElement;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/arsc/value/AttributeDataFormat;->fromBagTypeName(Ljava/lang/String;)Lcom/reandroid/arsc/value/AttributeDataFormat;

    move-result-object v0

    const/4 v1, 0x1

    .line 548
    invoke-virtual {p2, v1}, Lcom/reandroid/arsc/value/Entry;->ensureComplex(Z)V

    .line 549
    invoke-virtual {p2}, Lcom/reandroid/arsc/value/Entry;->getResValueMapArray()Lcom/reandroid/arsc/array/ResValueMapArray;

    move-result-object v2

    .line 550
    sget-object v3, Lcom/reandroid/arsc/value/AttributeType;->FORMATS:Lcom/reandroid/arsc/value/AttributeType;

    invoke-virtual {v2, v3}, Lcom/reandroid/arsc/array/ResValueMapArray;->getOrCreateType(Lcom/reandroid/arsc/value/AttributeType;)Lcom/reandroid/arsc/value/ResValueMap;

    move-result-object v3

    .line 551
    invoke-virtual {v3, v0}, Lcom/reandroid/arsc/value/ResValueMap;->addAttributeTypeFormat(Lcom/reandroid/arsc/value/AttributeDataFormat;)V

    .line 552
    invoke-virtual {v2}, Lcom/reandroid/arsc/array/ResValueMapArray;->createNext()Lcom/reandroid/arsc/value/ResValueMap;

    move-result-object v2

    .line 553
    const-string v3, "name"

    invoke-virtual {p1, v3}, Lcom/reandroid/xml/XMLElement;->getAttribute(Ljava/lang/String;)Lcom/reandroid/xml/XMLAttribute;

    move-result-object v3

    .line 555
    invoke-virtual {v3}, Lcom/reandroid/xml/XMLAttribute;->getPrefix()Ljava/lang/String;

    move-result-object v4

    .line 556
    invoke-virtual {v3}, Lcom/reandroid/xml/XMLAttribute;->getValueAsString()Ljava/lang/String;

    move-result-object v3

    .line 555
    invoke-virtual {v2, v4, v3}, Lcom/reandroid/arsc/value/ResValueMap;->encodeIdName(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object v3

    if-eqz v3, :cond_2

    .line 562
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/coder/xml/XmlCoder$BagChild;->getValue(Lcom/reandroid/xml/XMLElement;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/arsc/coder/ValueCoder;->encode(Ljava/lang/String;)Lcom/reandroid/arsc/coder/EncodeResult;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 567
    invoke-virtual {p0}, Lcom/reandroid/arsc/coder/EncodeResult;->isError()Z

    move-result v0

    if-nez v0, :cond_0

    .line 570
    invoke-virtual {v2, p0}, Lcom/reandroid/arsc/value/ResValueMap;->setValue(Lcom/reandroid/arsc/coder/EncodeResult;)V

    .line 571
    invoke-virtual {p2}, Lcom/reandroid/arsc/value/Entry;->getHeader()Lcom/reandroid/arsc/value/ValueHeader;

    move-result-object p0

    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/value/ValueHeader;->setPublic(Z)V

    return-void

    .line 568
    :cond_0
    new-instance p2, Lcom/reandroid/arsc/coder/xml/XmlEncodeException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/arsc/coder/EncodeResult;->getError()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ": "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/xml/XMLElement;->getDebugText()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p2, p0}, Lcom/reandroid/arsc/coder/xml/XmlEncodeException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 565
    :cond_1
    new-instance p0, Lcom/reandroid/arsc/coder/xml/XmlEncodeException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Unexpected value: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/reandroid/xml/XMLElement;->getDebugText()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/reandroid/arsc/coder/xml/XmlEncodeException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 558
    :cond_2
    new-instance p0, Lcom/reandroid/arsc/coder/xml/XmlEncodeException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "Unknown "

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/reandroid/arsc/value/AttributeDataFormat;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, " name: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    .line 559
    invoke-virtual {p1}, Lcom/reandroid/xml/XMLElement;->getDebugText()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/reandroid/arsc/coder/xml/XmlEncodeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public encodePlural(Lcom/reandroid/xml/XMLElement;Lcom/reandroid/arsc/value/Entry;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 616
    const-string p0, "quantity"

    .line 617
    invoke-virtual {p1, p0}, Lcom/reandroid/xml/XMLElement;->getAttributeValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 616
    invoke-static {p0}, Lcom/reandroid/arsc/value/AttributeType;->fromName(Ljava/lang/String;)Lcom/reandroid/arsc/value/AttributeType;

    move-result-object p0

    if-eqz p0, :cond_3

    const/4 v0, 0x1

    .line 622
    invoke-virtual {p2, v0}, Lcom/reandroid/arsc/value/Entry;->ensureComplex(Z)V

    .line 623
    invoke-virtual {p2}, Lcom/reandroid/arsc/value/Entry;->getResValueMapArray()Lcom/reandroid/arsc/array/ResValueMapArray;

    move-result-object v0

    .line 624
    invoke-virtual {v0}, Lcom/reandroid/arsc/array/ResValueMapArray;->createNext()Lcom/reandroid/arsc/value/ResValueMap;

    move-result-object v0

    .line 625
    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/value/ResValueMap;->setAttributeType(Lcom/reandroid/arsc/value/AttributeType;)V

    .line 627
    invoke-virtual {p1}, Lcom/reandroid/xml/XMLElement;->getTextContent()Ljava/lang/String;

    move-result-object p0

    .line 628
    invoke-virtual {p2}, Lcom/reandroid/arsc/value/Entry;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object p2

    invoke-static {p2, p0}, Lcom/reandroid/arsc/coder/ValueCoder;->encodeReference(Lcom/reandroid/arsc/chunk/PackageBlock;Ljava/lang/String;)Lcom/reandroid/arsc/coder/EncodeResult;

    move-result-object p2

    if-nez p2, :cond_0

    .line 630
    invoke-static {p0}, Lcom/reandroid/arsc/coder/ValueCoder;->encode(Ljava/lang/String;)Lcom/reandroid/arsc/coder/EncodeResult;

    move-result-object p2

    :cond_0
    if-eqz p2, :cond_2

    .line 633
    invoke-virtual {p2}, Lcom/reandroid/arsc/coder/EncodeResult;->isError()Z

    move-result p0

    if-nez p0, :cond_1

    .line 636
    invoke-virtual {v0, p2}, Lcom/reandroid/arsc/value/ResValueMap;->setValue(Lcom/reandroid/arsc/coder/EncodeResult;)V

    return-void

    .line 634
    :cond_1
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

    .line 639
    :cond_2
    invoke-static {p1}, Lcom/reandroid/xml/StyleDocument;->copyInner(Lcom/reandroid/xml/XMLElement;)Lcom/reandroid/xml/StyleDocument;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/value/ResValueMap;->setValueAsString(Lcom/reandroid/xml/StyleDocument;)V

    return-void

    .line 619
    :cond_3
    new-instance p0, Lcom/reandroid/arsc/coder/xml/XmlEncodeException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Failed to get attribute \'quantity\'"

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 620
    invoke-virtual {p1}, Lcom/reandroid/xml/XMLElement;->getDebugText()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/reandroid/arsc/coder/xml/XmlEncodeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public encodeStyle(Lcom/reandroid/xml/XMLElement;Lcom/reandroid/arsc/value/Entry;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 p0, 0x1

    .line 642
    invoke-virtual {p2, p0}, Lcom/reandroid/arsc/value/Entry;->ensureComplex(Z)V

    .line 643
    invoke-virtual {p2}, Lcom/reandroid/arsc/value/Entry;->getResValueMapArray()Lcom/reandroid/arsc/array/ResValueMapArray;

    move-result-object p0

    .line 645
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/ResValueMapArray;->createNext()Lcom/reandroid/arsc/value/ResValueMap;

    move-result-object p0

    .line 646
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ResValueMap;->encodeStyle(Lcom/reandroid/xml/XMLElement;)Lcom/reandroid/arsc/coder/EncodeResult;

    move-result-object p0

    .line 647
    invoke-virtual {p0}, Lcom/reandroid/arsc/coder/EncodeResult;->isError()Z

    move-result p2

    if-nez p2, :cond_0

    return-void

    .line 648
    :cond_0
    new-instance p2, Lcom/reandroid/arsc/coder/xml/XmlEncodeException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/arsc/coder/EncodeResult;->getError()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ": "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/xml/XMLElement;->getDebugText()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p2, p0}, Lcom/reandroid/arsc/coder/xml/XmlEncodeException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public getStringDecoder()Lcom/reandroid/arsc/coder/xml/XmlStringDecoder;
    .locals 0

    .line 420
    iget-object p0, p0, Lcom/reandroid/arsc/coder/xml/XmlCoder$BagChild;->valuesXml:Lcom/reandroid/arsc/coder/xml/XmlCoder$ValuesXml;

    invoke-virtual {p0}, Lcom/reandroid/arsc/coder/xml/XmlCoder$ValuesXml;->getStringDecoder()Lcom/reandroid/arsc/coder/xml/XmlStringDecoder;

    move-result-object p0

    return-object p0
.end method
