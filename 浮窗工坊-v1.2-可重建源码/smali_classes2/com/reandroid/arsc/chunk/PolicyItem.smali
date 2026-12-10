.class public Lcom/reandroid/arsc/chunk/PolicyItem;
.super Lcom/reandroid/arsc/item/IntegerItem;
.source "PolicyItem.java"


# static fields
.field public static final ATTR_name:Ljava/lang/String;

.field public static final ATTR_type:Ljava/lang/String;

.field public static final TAG_item:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 121
    const-string v0, "name"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/chunk/PolicyItem;->ATTR_name:Ljava/lang/String;

    .line 122
    const-string v0, "type"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/chunk/PolicyItem;->ATTR_type:Ljava/lang/String;

    .line 124
    const-string v0, "item"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/chunk/PolicyItem;->TAG_item:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 35
    invoke-direct {p0}, Lcom/reandroid/arsc/item/IntegerItem;-><init>()V

    return-void
.end method

.method private skipToEnd(Lorg/xmlpull/v1/XmlPullParser;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 73
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    .line 74
    invoke-static {p1}, Lcom/reandroid/xml/XMLUtil;->ensureTag(Lorg/xmlpull/v1/XmlPullParser;)I

    .line 75
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result p0

    const/4 v0, 0x3

    if-ne p0, v0, :cond_0

    .line 76
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    .line 77
    invoke-static {p1}, Lcom/reandroid/xml/XMLUtil;->ensureTag(Lorg/xmlpull/v1/XmlPullParser;)I

    :cond_0
    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 3

    const/4 v0, 0x1

    if-ne p1, p0, :cond_0

    return v0

    .line 105
    :cond_0
    instance-of v1, p1, Lcom/reandroid/arsc/chunk/PolicyItem;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    .line 108
    :cond_1
    check-cast p1, Lcom/reandroid/arsc/chunk/PolicyItem;

    .line 109
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PolicyItem;->get()I

    move-result p0

    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/PolicyItem;->get()I

    move-result p1

    if-ne p0, p1, :cond_2

    return v0

    :cond_2
    return v2
.end method

.method public getResourceEntry()Lcom/reandroid/arsc/model/ResourceEntry;
    .locals 1

    .line 39
    const-class v0, Lcom/reandroid/arsc/chunk/PackageBlock;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/PolicyItem;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/chunk/PackageBlock;

    if-eqz v0, :cond_0

    .line 41
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PolicyItem;->get()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getResource(I)Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public hashCode()I
    .locals 0

    .line 97
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PolicyItem;->get()I

    move-result p0

    return p0
.end method

.method public parse(Lorg/xmlpull/v1/XmlPullParser;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 47
    sget-object v0, Lcom/reandroid/arsc/chunk/PolicyItem;->ATTR_name:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-interface {p1, v1, v0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 48
    invoke-static {v2}, Lcom/reandroid/utils/StringsUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_3

    .line 51
    sget-object v0, Lcom/reandroid/arsc/chunk/PolicyItem;->ATTR_type:Ljava/lang/String;

    invoke-interface {p1, v1, v0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 52
    invoke-static {v0}, Lcom/reandroid/utils/StringsUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 53
    sget-object v3, Lcom/reandroid/arsc/coder/CoderUnknownReferenceId;->INS:Lcom/reandroid/arsc/coder/CoderUnknownReferenceId;

    invoke-virtual {v3, v2}, Lcom/reandroid/arsc/coder/CoderUnknownReferenceId;->encode(Ljava/lang/String;)Lcom/reandroid/arsc/coder/EncodeResult;

    move-result-object v3

    if-eqz v3, :cond_0

    .line 55
    iget v0, v3, Lcom/reandroid/arsc/coder/EncodeResult;->value:I

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/PolicyItem;->set(I)V

    .line 56
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/chunk/PolicyItem;->skipToEnd(Lorg/xmlpull/v1/XmlPullParser;)V

    return-void

    .line 60
    :cond_0
    const-class v3, Lcom/reandroid/arsc/chunk/PackageBlock;

    invoke-virtual {p0, v3}, Lcom/reandroid/arsc/chunk/PolicyItem;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/reandroid/arsc/chunk/PackageBlock;

    .line 61
    invoke-virtual {v3, v0, v2}, Lcom/reandroid/arsc/chunk/PackageBlock;->getResource(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object v4

    if-nez v4, :cond_1

    .line 63
    invoke-virtual {v3}, Lcom/reandroid/arsc/chunk/PackageBlock;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object v3

    move-object v4, v1

    check-cast v4, Ljava/lang/String;

    .line 64
    invoke-virtual {v3, v1, v0, v2}, Lcom/reandroid/arsc/chunk/TableBlock;->getResource(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object v4

    :cond_1
    if-eqz v4, :cond_2

    .line 69
    invoke-virtual {v4}, Lcom/reandroid/arsc/model/ResourceEntry;->getResourceId()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/PolicyItem;->set(I)V

    .line 70
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/chunk/PolicyItem;->skipToEnd(Lorg/xmlpull/v1/XmlPullParser;)V

    return-void

    .line 67
    :cond_2
    new-instance p0, Lcom/reandroid/apk/xmlencoder/EncodeException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Unknown policy item: type = "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", name = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/reandroid/apk/xmlencoder/EncodeException;-><init>(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)V

    throw p0

    .line 49
    :cond_3
    new-instance p0, Lcom/reandroid/apk/xmlencoder/EncodeException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Missing attribute \'"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/reandroid/apk/xmlencoder/EncodeException;-><init>(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)V

    throw p0
.end method

.method public serialize(Lorg/xmlpull/v1/XmlSerializer;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 82
    sget-object v0, Lcom/reandroid/arsc/chunk/PolicyItem;->TAG_item:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-interface {p1, v1, v0}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 83
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PolicyItem;->getResourceEntry()Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object v2

    .line 88
    sget-object v3, Lcom/reandroid/arsc/chunk/PolicyItem;->ATTR_type:Ljava/lang/String;

    if-eqz v2, :cond_0

    .line 85
    invoke-virtual {v2}, Lcom/reandroid/arsc/model/ResourceEntry;->getType()Ljava/lang/String;

    move-result-object p0

    invoke-interface {p1, v1, v3, p0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 86
    sget-object p0, Lcom/reandroid/arsc/chunk/PolicyItem;->ATTR_name:Ljava/lang/String;

    invoke-virtual {v2}, Lcom/reandroid/arsc/model/ResourceEntry;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v1, p0, v2}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    goto :goto_0

    .line 88
    :cond_0
    const-string v2, ""

    invoke-interface {p1, v1, v3, v2}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 89
    sget-object v2, Lcom/reandroid/arsc/chunk/PolicyItem;->ATTR_name:Ljava/lang/String;

    sget-object v3, Lcom/reandroid/arsc/coder/CoderUnknownReferenceId;->INS:Lcom/reandroid/arsc/coder/CoderUnknownReferenceId;

    .line 90
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PolicyItem;->get()I

    move-result p0

    invoke-virtual {v3, p0}, Lcom/reandroid/arsc/coder/CoderUnknownReferenceId;->decode(I)Ljava/lang/String;

    move-result-object p0

    .line 89
    invoke-interface {p1, v1, v2, p0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 92
    :goto_0
    invoke-interface {p1, v1, v0}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 114
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PolicyItem;->getResourceEntry()Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 116
    const-class v1, Lcom/reandroid/arsc/chunk/PackageBlock;

    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/chunk/PolicyItem;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/chunk/PackageBlock;

    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/model/ResourceEntry;->buildReference(Lcom/reandroid/arsc/chunk/PackageBlock;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 118
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PolicyItem;->toHex()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
