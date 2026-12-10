.class public Lcom/reandroid/xml/SpanAttributesDecoder;
.super Ljava/lang/Object;


# instance fields
.field private final element:Lcom/reandroid/xml/StyleElement;

.field private final encodedAttributes:Ljava/lang/String;

.field private error:Z

.field private index:I

.field private final length:I


# direct methods
.method public constructor <init>(Lcom/reandroid/xml/StyleElement;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/reandroid/xml/SpanAttributesDecoder;->element:Lcom/reandroid/xml/StyleElement;

    iput-object p2, p0, Lcom/reandroid/xml/SpanAttributesDecoder;->encodedAttributes:Ljava/lang/String;

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p1

    iput p1, p0, Lcom/reandroid/xml/SpanAttributesDecoder;->length:I

    return-void
.end method

.method private getLastAttribute()Lcom/reandroid/xml/StyleAttribute;
    .locals 1

    iget-object v0, p0, Lcom/reandroid/xml/SpanAttributesDecoder;->element:Lcom/reandroid/xml/StyleElement;

    invoke-virtual {v0}, Lcom/reandroid/xml/StyleElement;->getAttributeCount()I

    move-result v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/reandroid/xml/SpanAttributesDecoder;->element:Lcom/reandroid/xml/StyleElement;

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v0}, Lcom/reandroid/xml/StyleElement;->getAttributeAt(I)Lcom/reandroid/xml/StyleAttribute;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private isAttributeChar(C)Z
    .locals 1

    invoke-static {p1}, Lcom/reandroid/utils/StringsUtil;->isAzOrDigits(C)Z

    move-result p0

    const/4 v0, 0x1

    if-eqz p0, :cond_0

    return v0

    :cond_0
    const/16 p0, 0x5f

    if-ne p1, p0, :cond_1

    return v0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method private isAttributeName(Ljava/lang/String;)Z
    .locals 5

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-direct {p0, v2}, Lcom/reandroid/xml/SpanAttributesDecoder;->isFirstAttributeChar(C)Z

    move-result v2

    if-nez v2, :cond_1

    return v1

    :cond_1
    const/4 v2, 0x1

    move v3, v2

    :goto_0
    if-ge v3, v0, :cond_3

    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-direct {p0, v4}, Lcom/reandroid/xml/SpanAttributesDecoder;->isAttributeChar(C)Z

    move-result v4

    if-nez v4, :cond_2

    return v1

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    invoke-direct {p0}, Lcom/reandroid/xml/SpanAttributesDecoder;->getLastAttribute()Lcom/reandroid/xml/StyleAttribute;

    move-result-object p0

    if-eqz p0, :cond_4

    invoke-virtual {p0}, Lcom/reandroid/xml/StyleAttribute;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p0

    if-gez p0, :cond_4

    return v1

    :cond_4
    return v2
.end method

.method private isFirstAttributeChar(C)Z
    .locals 0

    invoke-static {p1}, Lcom/reandroid/utils/StringsUtil;->isAz(C)Z

    move-result p0

    return p0
.end method

.method private onError()V
    .locals 3

    iget-object v0, p0, Lcom/reandroid/xml/SpanAttributesDecoder;->element:Lcom/reandroid/xml/StyleElement;

    invoke-virtual {v0}, Lcom/reandroid/xml/StyleElement;->clearAttributes()V

    iget v0, p0, Lcom/reandroid/xml/SpanAttributesDecoder;->length:I

    iput v0, p0, Lcom/reandroid/xml/SpanAttributesDecoder;->index:I

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/reandroid/xml/SpanAttributesDecoder;->error:Z

    new-instance v0, Lcom/reandroid/xml/StyleAttribute;

    invoke-direct {v0}, Lcom/reandroid/xml/StyleAttribute;-><init>()V

    sget-object v1, Lcom/reandroid/xml/Span;->RAW_STYLE_TAG_ATTRIBUTE:Ljava/lang/String;

    iget-object v2, p0, Lcom/reandroid/xml/SpanAttributesDecoder;->encodedAttributes:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/xml/StyleAttribute;->set(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/xml/StyleAttribute;

    iget-object p0, p0, Lcom/reandroid/xml/SpanAttributesDecoder;->element:Lcom/reandroid/xml/StyleElement;

    invoke-virtual {p0, v0}, Lcom/reandroid/xml/StyleElement;->addAttribute(Lcom/reandroid/xml/base/Attribute;)V

    return-void
.end method

.method private parseNext()Z
    .locals 4

    invoke-direct {p0}, Lcom/reandroid/xml/SpanAttributesDecoder;->pickAttributeName()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0}, Lcom/reandroid/xml/SpanAttributesDecoder;->pickAttributeValue()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    if-nez v0, :cond_0

    if-nez v1, :cond_1

    return v2

    :cond_0
    if-nez v1, :cond_4

    :cond_1
    invoke-direct {p0}, Lcom/reandroid/xml/SpanAttributesDecoder;->getLastAttribute()Lcom/reandroid/xml/StyleAttribute;

    move-result-object v3

    if-eqz v3, :cond_3

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3}, Lcom/reandroid/xml/StyleAttribute;->getValueAsString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v2, 0x3b

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    if-nez v0, :cond_2

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_2
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v0, 0x3d

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_0
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v3, p0}, Lcom/reandroid/xml/StyleAttribute;->setValue(Ljava/lang/String;)V

    goto :goto_1

    :cond_3
    invoke-direct {p0}, Lcom/reandroid/xml/SpanAttributesDecoder;->onError()V

    return v2

    :cond_4
    new-instance v2, Lcom/reandroid/xml/StyleAttribute;

    invoke-direct {v2}, Lcom/reandroid/xml/StyleAttribute;-><init>()V

    invoke-virtual {v2, v0, v1}, Lcom/reandroid/xml/StyleAttribute;->set(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/xml/StyleAttribute;

    iget-object p0, p0, Lcom/reandroid/xml/SpanAttributesDecoder;->element:Lcom/reandroid/xml/StyleElement;

    invoke-virtual {p0, v2}, Lcom/reandroid/xml/StyleElement;->addAttribute(Lcom/reandroid/xml/base/Attribute;)V

    :goto_1
    const/4 p0, 0x1

    return p0
.end method

.method private pickAttributeName()Ljava/lang/String;
    .locals 5

    iget v0, p0, Lcom/reandroid/xml/SpanAttributesDecoder;->length:I

    add-int/lit8 v0, v0, -0x1

    iget v1, p0, Lcom/reandroid/xml/SpanAttributesDecoder;->index:I

    :goto_0
    const/4 v2, 0x0

    if-ge v1, v0, :cond_2

    iget-object v3, p0, Lcom/reandroid/xml/SpanAttributesDecoder;->encodedAttributes:Ljava/lang/String;

    invoke-virtual {v3, v1}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x3d

    if-ne v3, v4, :cond_1

    iget-object v0, p0, Lcom/reandroid/xml/SpanAttributesDecoder;->encodedAttributes:Ljava/lang/String;

    iget v3, p0, Lcom/reandroid/xml/SpanAttributesDecoder;->index:I

    invoke-virtual {v0, v3, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/reandroid/xml/SpanAttributesDecoder;->isAttributeName(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/reandroid/xml/SpanAttributesDecoder;->index:I

    return-object v0

    :cond_0
    return-object v2

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-object v2
.end method

.method private pickAttributeValue()Ljava/lang/String;
    .locals 4

    iget v0, p0, Lcom/reandroid/xml/SpanAttributesDecoder;->length:I

    add-int/lit8 v0, v0, -0x1

    iget v1, p0, Lcom/reandroid/xml/SpanAttributesDecoder;->index:I

    :goto_0
    if-ge v1, v0, :cond_1

    iget-object v2, p0, Lcom/reandroid/xml/SpanAttributesDecoder;->encodedAttributes:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x3b

    if-ne v2, v3, :cond_0

    iget-object v0, p0, Lcom/reandroid/xml/SpanAttributesDecoder;->encodedAttributes:Ljava/lang/String;

    iget v2, p0, Lcom/reandroid/xml/SpanAttributesDecoder;->index:I

    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/reandroid/xml/SpanAttributesDecoder;->index:I

    return-object v0

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    iget v0, p0, Lcom/reandroid/xml/SpanAttributesDecoder;->length:I

    iget v1, p0, Lcom/reandroid/xml/SpanAttributesDecoder;->index:I

    if-ge v1, v0, :cond_2

    iput v0, p0, Lcom/reandroid/xml/SpanAttributesDecoder;->index:I

    iget-object p0, p0, Lcom/reandroid/xml/SpanAttributesDecoder;->encodedAttributes:Ljava/lang/String;

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2
    const/4 p0, 0x0

    return-object p0
.end method

.method private reset()V
    .locals 1

    iget-object v0, p0, Lcom/reandroid/xml/SpanAttributesDecoder;->element:Lcom/reandroid/xml/StyleElement;

    invoke-virtual {v0}, Lcom/reandroid/xml/StyleElement;->clearAttributes()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/reandroid/xml/SpanAttributesDecoder;->index:I

    iput-boolean v0, p0, Lcom/reandroid/xml/SpanAttributesDecoder;->error:Z

    return-void
.end method


# virtual methods
.method public decode()Z
    .locals 1

    invoke-direct {p0}, Lcom/reandroid/xml/SpanAttributesDecoder;->reset()V

    :cond_0
    invoke-direct {p0}, Lcom/reandroid/xml/SpanAttributesDecoder;->parseNext()Z

    move-result v0

    if-nez v0, :cond_0

    iget-boolean p0, p0, Lcom/reandroid/xml/SpanAttributesDecoder;->error:Z

    return p0
.end method
