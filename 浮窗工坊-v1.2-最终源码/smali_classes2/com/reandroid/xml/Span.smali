.class public interface abstract Lcom/reandroid/xml/Span;
.super Ljava/lang/Object;
.source "Span.java"


# static fields
.field public static final RAW_STYLE_TAG_ATTRIBUTE:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 74
    const-string v0, "raw_style_tag_attribute"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/xml/Span;->RAW_STYLE_TAG_ATTRIBUTE:Ljava/lang/String;

    return-void
.end method

.method public static splitAttribute(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    const/4 v0, 0x0

    if-eqz p0, :cond_5

    .line 52
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_5

    const/4 v1, 0x0

    .line 55
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v2, 0x20

    if-ne v1, v2, :cond_0

    .line 56
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    :cond_0
    const/16 v1, 0x3b

    .line 58
    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    .line 59
    invoke-virtual {p0, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    if-ltz v1, :cond_1

    if-ltz v2, :cond_2

    if-ge v2, v1, :cond_2

    :cond_1
    move v1, v2

    :cond_2
    if-gez v1, :cond_3

    return-object v0

    :cond_3
    add-int/lit8 v1, v1, 0x1

    .line 68
    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 69
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_4

    return-object v0

    :cond_4
    return-object p0

    :cond_5
    return-object v0
.end method

.method public static splitTagName(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    const/16 v0, 0x3b

    .line 42
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-gez v0, :cond_1

    const/16 v0, 0x20

    .line 44
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    :cond_1
    if-gez v0, :cond_2

    return-object p0

    :cond_2
    const/4 v1, 0x0

    .line 49
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public abstract getFirstChar()I
.end method

.method public abstract getLastChar()I
.end method

.method public abstract getSpanAttributes()Ljava/lang/String;
.end method

.method public abstract getSpanOrder()I
.end method

.method public abstract getTagName()Ljava/lang/String;
.end method

.method public toElement()Lcom/reandroid/xml/StyleElement;
    .locals 2

    .line 29
    new-instance v0, Lcom/reandroid/xml/StyleElement;

    invoke-direct {v0}, Lcom/reandroid/xml/StyleElement;-><init>()V

    .line 30
    invoke-interface {p0}, Lcom/reandroid/xml/Span;->getTagName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/xml/StyleElement;->setName(Ljava/lang/String;)V

    .line 31
    invoke-interface {p0}, Lcom/reandroid/xml/Span;->getSpanAttributes()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 33
    new-instance v1, Lcom/reandroid/xml/SpanAttributesDecoder;

    invoke-direct {v1, v0, p0}, Lcom/reandroid/xml/SpanAttributesDecoder;-><init>(Lcom/reandroid/xml/StyleElement;Ljava/lang/String;)V

    invoke-virtual {v1}, Lcom/reandroid/xml/SpanAttributesDecoder;->decode()Z

    :cond_0
    return-object v0
.end method
