.class public Lcom/reandroid/xml/SpanAttributesEncoder;
.super Ljava/lang/Object;
.source "SpanAttributesEncoder.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static encodeAttributes(Lcom/reandroid/xml/StyleElement;)Ljava/lang/String;
    .locals 6

    .line 26
    invoke-static {p0}, Lcom/reandroid/xml/SpanAttributesEncoder;->getSortedAttributes(Lcom/reandroid/xml/StyleElement;)[Lcom/reandroid/xml/StyleAttribute;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 30
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 31
    array-length v1, p0

    .line 32
    sget-object v2, Lcom/reandroid/xml/Span;->RAW_STYLE_TAG_ATTRIBUTE:Ljava/lang/String;

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_2

    .line 34
    aget-object v4, p0, v3

    .line 35
    invoke-virtual {v4}, Lcom/reandroid/xml/StyleAttribute;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1

    const/16 v5, 0x3b

    .line 36
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 37
    invoke-virtual {v4}, Lcom/reandroid/xml/StyleAttribute;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v5, 0x3d

    .line 38
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 40
    :cond_1
    invoke-virtual {v4}, Lcom/reandroid/xml/StyleAttribute;->getValueAsString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 42
    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static getSortedAttributes(Lcom/reandroid/xml/StyleElement;)[Lcom/reandroid/xml/StyleAttribute;
    .locals 4

    .line 46
    invoke-virtual {p0}, Lcom/reandroid/xml/StyleElement;->getAttributeCount()I

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 50
    :cond_0
    new-array v1, v0, [Lcom/reandroid/xml/StyleAttribute;

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_1

    .line 52
    invoke-virtual {p0, v2}, Lcom/reandroid/xml/StyleElement;->getAttributeAt(I)Lcom/reandroid/xml/StyleAttribute;

    move-result-object v3

    aput-object v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x1

    if-eq v0, p0, :cond_2

    .line 55
    new-instance p0, Lcom/reandroid/xml/SpanAttributesEncoder$$ExternalSyntheticLambda0;

    invoke-direct {p0}, Lcom/reandroid/xml/SpanAttributesEncoder$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v1, p0}, Lcom/reandroid/utils/collection/ArraySort;->sort([Ljava/lang/Object;Ljava/util/Comparator;)Z

    :cond_2
    return-object v1
.end method

.method static synthetic lambda$getSortedAttributes$0(Lcom/reandroid/xml/StyleAttribute;Lcom/reandroid/xml/StyleAttribute;)I
    .locals 0

    .line 56
    invoke-virtual {p0}, Lcom/reandroid/xml/StyleAttribute;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/xml/StyleAttribute;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/CompareUtil;->compare(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p0

    return p0
.end method
