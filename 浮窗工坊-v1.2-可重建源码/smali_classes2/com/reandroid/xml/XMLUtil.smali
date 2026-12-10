.class public Lcom/reandroid/xml/XMLUtil;
.super Ljava/lang/Object;
.source "XMLUtil.java"


# static fields
.field public static EVENT_TYPES:[Ljava/lang/String;

.field public static final FEATURE_INDENT_OUTPUT:Ljava/lang/String;

.field public static final FEATURE_RELAXED:Ljava/lang/String;

.field public static final KEEP_CHARSET_ENCODING:Z

.field public static final PROPERTY_LOCATION:Ljava/lang/String;

.field public static final PROPERTY_XMLDECL_STANDALONE:Ljava/lang/String;

.field public static final PROPERTY_XMLDECL_VERSION:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 30
    const-string v0, "com.reandroid.xml.KeepCharsetEncoding"

    invoke-static {v0}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    sput-boolean v0, Lcom/reandroid/xml/XMLUtil;->KEEP_CHARSET_ENCODING:Z

    .line 249
    const-string v0, "http://xmlpull.org/v1/doc/properties.html#xmldecl-version"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/xml/XMLUtil;->PROPERTY_XMLDECL_VERSION:Ljava/lang/String;

    .line 251
    const-string v0, "http://xmlpull.org/v1/doc/properties.html#xmldecl-standalone"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/xml/XMLUtil;->PROPERTY_XMLDECL_STANDALONE:Ljava/lang/String;

    .line 254
    const-string v0, "http://xmlpull.org/v1/doc/features.html#indent-output"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/xml/XMLUtil;->FEATURE_INDENT_OUTPUT:Ljava/lang/String;

    .line 256
    const-string v0, "http://xmlpull.org/v1/doc/properties.html#location"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/xml/XMLUtil;->PROPERTY_LOCATION:Ljava/lang/String;

    .line 258
    const-string v0, "http://xmlpull.org/v1/doc/features.html#relaxed"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/xml/XMLUtil;->FEATURE_RELAXED:Ljava/lang/String;

    const/16 v0, 0xb

    .line 261
    new-array v0, v0, [Ljava/lang/String;

    const-string v3, "START_DOCUMENT"

    aput-object v3, v0, v2

    const-string v2, "END_DOCUMENT"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "START_TAG"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "END_TAG"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "TEXT"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const-string v2, "CDSECT"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "ENTITY_REF"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "IGNORABLE_WHITESPACE"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "PROCESSING_INSTRUCTION"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    const-string v2, "COMMENT"

    aput-object v2, v0, v1

    const/16 v1, 0xa

    const-string v2, "DOCDECL"

    aput-object v2, v0, v1

    sput-object v0, Lcom/reandroid/xml/XMLUtil;->EVENT_TYPES:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static appendCodePoint(Ljava/lang/StringBuilder;I)V
    .locals 1

    .line 159
    const-string v0, "&#"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 160
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 161
    const-string p1, ";"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void
.end method

.method public static close(Lorg/xmlpull/v1/XmlSerializer;)V
    .locals 1

    .line 197
    instance-of v0, p0, Lcom/reandroid/xml/XmlSerializerWrapper;

    if-eqz v0, :cond_0

    .line 198
    check-cast p0, Lcom/reandroid/xml/XmlSerializerWrapper;

    invoke-virtual {p0}, Lcom/reandroid/xml/XmlSerializerWrapper;->getBaseSerializer()Lorg/xmlpull/v1/XmlSerializer;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/xml/XMLUtil;->close(Lorg/xmlpull/v1/XmlSerializer;)V

    return-void

    :cond_0
    if-eqz p0, :cond_1

    .line 201
    :try_start_0
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlSerializer;->flush()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 203
    :catch_0
    instance-of v0, p0, Ljava/io/Closeable;

    if-eqz v0, :cond_1

    .line 205
    :try_start_1
    check-cast p0, Ljava/io/Closeable;

    invoke-interface {p0}, Ljava/io/Closeable;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :cond_1
    return-void
.end method

.method public static decodeEntityRef(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    if-eqz p0, :cond_6

    .line 41
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_6

    .line 45
    const-string v0, "lt"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 46
    const-string p0, "<"

    return-object p0

    .line 47
    :cond_0
    const-string v0, "gt"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 48
    const-string p0, ">"

    return-object p0

    .line 49
    :cond_1
    const-string v0, "amp"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 50
    const-string p0, "&"

    return-object p0

    .line 51
    :cond_2
    const-string v0, "quote"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 52
    const-string p0, "\""

    return-object p0

    .line 53
    :cond_3
    const-string v0, "apos"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 54
    const-string p0, "\'"

    return-object p0

    .line 55
    :cond_4
    const-string v0, "#"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 57
    const-string v0, "#x"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    const/4 v0, 0x2

    .line 58
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x10

    invoke-static {p0, v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result p0

    goto :goto_0

    :cond_5
    const/4 v0, 0x1

    .line 60
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    .line 62
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->appendCodePoint(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :cond_6
    return-object p0
.end method

.method public static ensureStartTag(Lorg/xmlpull/v1/XmlPullParser;)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 96
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v0

    :goto_0
    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    .line 99
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v0

    goto :goto_0

    :cond_0
    return v0
.end method

.method public static ensureTag(Lorg/xmlpull/v1/XmlPullParser;)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 105
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v0

    :goto_0
    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    const/4 v1, 0x3

    if-eq v0, v1, :cond_0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    .line 109
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v0

    goto :goto_0

    :cond_0
    return v0
.end method

.method public static escapeXmlChars(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    .line 120
    invoke-static {p0, v0}, Lcom/reandroid/xml/XMLUtil;->escapeXmlChars(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static escapeXmlChars(Ljava/lang/String;Z)Ljava/lang/String;
    .locals 5

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 126
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_1

    return-object p0

    .line 130
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    add-int/lit8 v2, v0, 0x10

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_b

    .line 132
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0xa

    if-eq v3, v4, :cond_9

    const/16 v4, 0xd

    if-eq v3, v4, :cond_9

    const/16 v4, 0x9

    if-eq v3, v4, :cond_9

    const/16 v4, 0x26

    if-ne v3, v4, :cond_2

    .line 140
    const-string v3, "&amp;"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    :cond_2
    const/16 v4, 0x3c

    if-ne v3, v4, :cond_3

    .line 142
    const-string v3, "&lt;"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    :cond_3
    const/16 v4, 0x3e

    if-ne v3, v4, :cond_4

    .line 144
    const-string v3, "&gt;"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    :cond_4
    const/16 v4, 0x20

    if-lt v3, v4, :cond_5

    const v4, 0xd7ff

    if-le v3, v4, :cond_6

    :cond_5
    const v4, 0xe000

    if-lt v3, v4, :cond_7

    const v4, 0xfffd

    if-gt v3, v4, :cond_7

    .line 147
    :cond_6
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 148
    :cond_7
    invoke-static {v3}, Ljava/lang/Character;->isHighSurrogate(C)Z

    move-result v4

    if-eqz v4, :cond_8

    add-int/lit8 v4, v0, -0x1

    if-ge v2, v4, :cond_8

    add-int/lit8 v2, v2, 0x1

    .line 150
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Character;->toCodePoint(CC)I

    move-result v3

    invoke-static {v1, v3}, Lcom/reandroid/xml/XMLUtil;->appendCodePoint(Ljava/lang/StringBuilder;I)V

    goto :goto_1

    .line 152
    :cond_8
    invoke-static {v1, v3}, Lcom/reandroid/xml/XMLUtil;->appendCodePoint(Ljava/lang/StringBuilder;I)V

    goto :goto_1

    :cond_9
    if-eqz p1, :cond_a

    .line 135
    invoke-static {v1, v3}, Lcom/reandroid/xml/XMLUtil;->appendCodePoint(Ljava/lang/StringBuilder;I)V

    goto :goto_1

    .line 137
    :cond_a
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 156
    :cond_b
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static expectEvent(Lorg/xmlpull/v1/XmlPullParser;I)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 34
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result p0

    if-ne p0, p1, :cond_0

    return-void

    .line 36
    :cond_0
    new-instance v0, Lorg/xmlpull/v1/XmlPullParserException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Expecting event: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lcom/reandroid/xml/XMLUtil;->toEventName(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, ", but found: "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 37
    invoke-static {p0}, Lcom/reandroid/xml/XMLUtil;->toEventName(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static getFeatureSafe(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;Z)Z
    .locals 0

    .line 172
    :try_start_0
    invoke-interface {p0, p1}, Lorg/xmlpull/v1/XmlPullParser;->getFeature(Ljava/lang/String;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    return p2
.end method

.method public static getKXmlSerializer(Lorg/xmlpull/v1/XmlSerializer;)Lcom/reandroid/xml/kxml2/KXmlSerializer;
    .locals 1

    .line 239
    instance-of v0, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;

    if-eqz v0, :cond_0

    .line 240
    check-cast p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;

    return-object p0

    .line 242
    :cond_0
    instance-of v0, p0, Lcom/reandroid/xml/XmlSerializerWrapper;

    if-eqz v0, :cond_1

    .line 243
    check-cast p0, Lcom/reandroid/xml/XmlSerializerWrapper;

    .line 244
    invoke-virtual {p0}, Lcom/reandroid/xml/XmlSerializerWrapper;->getBaseSerializer()Lorg/xmlpull/v1/XmlSerializer;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/xml/XMLUtil;->getKXmlSerializer(Lorg/xmlpull/v1/XmlSerializer;)Lcom/reandroid/xml/kxml2/KXmlSerializer;

    move-result-object p0

    return-object p0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public static getLocation(Lorg/xmlpull/v1/XmlPullParser;)Ljava/lang/Object;
    .locals 1

    .line 213
    :try_start_0
    sget-object v0, Lcom/reandroid/xml/XMLUtil;->PROPERTY_LOCATION:Ljava/lang/String;

    invoke-interface {p0, v0}, Lorg/xmlpull/v1/XmlPullParser;->getProperty(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static getPropertySafe(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/Object;
    .locals 0

    .line 191
    :try_start_0
    invoke-interface {p0, p1}, Lorg/xmlpull/v1/XmlPullParser;->getProperty(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static getSimplePositionDescription(Lorg/xmlpull/v1/XmlPullParser;)Ljava/lang/String;
    .locals 1

    .line 225
    instance-of v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;

    if-eqz v0, :cond_0

    .line 226
    check-cast p0, Lcom/reandroid/xml/kxml2/KXmlParser;

    invoke-virtual {p0}, Lcom/reandroid/xml/kxml2/KXmlParser;->getSimplePositionDescription()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    if-eqz p0, :cond_1

    .line 228
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getPositionDescription()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public static hasFeatureRelaxed(Lorg/xmlpull/v1/XmlPullParser;)Z
    .locals 2

    .line 233
    sget-object v0, Lcom/reandroid/xml/XMLUtil;->FEATURE_RELAXED:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lcom/reandroid/xml/XMLUtil;->getFeatureSafe(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public static isEmpty(Ljava/lang/String;)Z
    .locals 1

    const/4 v0, 0x1

    if-nez p0, :cond_0

    return v0

    .line 117
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    if-nez p0, :cond_1

    return v0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public static setFeatureRelaxed(Lorg/xmlpull/v1/XmlPullParser;Z)V
    .locals 1

    .line 236
    sget-object v0, Lcom/reandroid/xml/XMLUtil;->FEATURE_RELAXED:Ljava/lang/String;

    invoke-static {p0, v0, p1}, Lcom/reandroid/xml/XMLUtil;->setFeatureSafe(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;Z)V

    return-void
.end method

.method public static setFeatureSafe(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;Z)V
    .locals 0

    .line 179
    :try_start_0
    invoke-interface {p0, p1, p2}, Lorg/xmlpull/v1/XmlPullParser;->setFeature(Ljava/lang/String;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public static setFeatureSafe(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Z)V
    .locals 0

    .line 185
    :try_start_0
    invoke-interface {p0, p1, p2}, Lorg/xmlpull/v1/XmlSerializer;->setFeature(Ljava/lang/String;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public static setLocation(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/Object;)V
    .locals 1

    .line 220
    :try_start_0
    sget-object v0, Lcom/reandroid/xml/XMLUtil;->PROPERTY_LOCATION:Ljava/lang/String;

    invoke-interface {p0, v0, p1}, Lorg/xmlpull/v1/XmlPullParser;->setProperty(Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public static splitName(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    const/16 v1, 0x3a

    .line 73
    invoke-virtual {p0, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    if-ltz v1, :cond_1

    add-int/lit8 v1, v1, 0x1

    .line 76
    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 78
    :cond_1
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 79
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_2

    return-object v0

    :cond_2
    return-object p0
.end method

.method public static splitPrefix(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    const/16 v1, 0x3a

    .line 88
    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-lez v1, :cond_1

    const/4 v0, 0x0

    .line 90
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    return-object v0
.end method

.method public static toEventName(I)Ljava/lang/String;
    .locals 2

    .line 164
    sget-object v0, Lcom/reandroid/xml/XMLUtil;->EVENT_TYPES:[Ljava/lang/String;

    if-ltz p0, :cond_0

    .line 165
    array-length v1, v0

    if-ge p0, v1, :cond_0

    .line 168
    aget-object p0, v0, p0

    return-object p0

    .line 166
    :cond_0
    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
