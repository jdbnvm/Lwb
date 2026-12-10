.class public Lcom/reandroid/arsc/coder/xml/AaptXmlStringDecoder;
.super Ljava/lang/Object;
.source "AaptXmlStringDecoder.java"

# interfaces
.implements Lcom/reandroid/arsc/coder/xml/XmlStringDecoder;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private decodePlainToAaptString(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 55
    invoke-static {p1}, Lcom/reandroid/arsc/coder/xml/AaptXmlStringDecoder;->escapeXmlValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static escapeStyleDocument(Lcom/reandroid/xml/StyleDocument;)V
    .locals 2

    .line 48
    invoke-virtual {p0}, Lcom/reandroid/xml/StyleDocument;->getStyleTexts()Ljava/util/Iterator;

    move-result-object p0

    .line 49
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 50
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/xml/StyleText;

    const/4 v1, 0x0

    .line 51
    invoke-virtual {v0, v1}, Lcom/reandroid/xml/StyleText;->getText(Z)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/reandroid/arsc/coder/xml/AaptXmlStringDecoder;->escapeXmlValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/xml/StyleText;->setText(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static escapeXmlValue(Ljava/lang/String;)Ljava/lang/String;
    .locals 14

    if-eqz p0, :cond_d

    .line 60
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_d

    .line 64
    invoke-virtual {p0}, Ljava/lang/String;->toCharArray()[C

    move-result-object v0

    .line 65
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    const/16 v2, 0xa

    add-int/2addr p0, v2

    invoke-direct {v1, p0}, Ljava/lang/StringBuilder;-><init>(I)V

    const/4 p0, 0x0

    .line 67
    aget-char v3, v0, p0

    const/16 v4, 0x23

    const/16 v5, 0x5c

    if-eq v3, v4, :cond_0

    const/16 v4, 0x3f

    if-eq v3, v4, :cond_0

    const/16 v4, 0x40

    if-ne v3, v4, :cond_1

    .line 71
    :cond_0
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 78
    :cond_1
    array-length v3, v0

    const/4 v4, 0x1

    move v6, p0

    move v7, v6

    move v8, v7

    move v10, v8

    move v9, v4

    :goto_0
    const/16 v11, 0x22

    if-ge v6, v3, :cond_a

    aget-char v12, v0, v6

    if-eqz v8, :cond_2

    const/16 v11, 0x3e

    if-ne v12, v11, :cond_9

    .line 82
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v7

    add-int/lit8 v10, v7, 0x1

    move v7, p0

    move v8, v7

    goto :goto_2

    :cond_2
    const/16 v13, 0x20

    if-ne v12, v13, :cond_4

    if-eqz v9, :cond_3

    move v7, v4

    :cond_3
    move v9, v4

    goto :goto_2

    :cond_4
    if-eq v12, v2, :cond_8

    if-eq v12, v11, :cond_7

    const/16 v9, 0x27

    if-eq v12, v9, :cond_8

    const/16 v9, 0x3c

    if-eq v12, v9, :cond_5

    if-eq v12, v5, :cond_7

    goto :goto_1

    :cond_5
    if-eqz v7, :cond_6

    .line 104
    invoke-virtual {v1, v10, v11}, Ljava/lang/StringBuilder;->insert(IC)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_6
    move v9, p0

    move v8, v4

    goto :goto_2

    .line 95
    :cond_7
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_1
    move v9, p0

    goto :goto_2

    :cond_8
    move v9, p0

    move v7, v4

    .line 110
    :cond_9
    :goto_2
    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_a
    if-nez v7, :cond_b

    if-eqz v9, :cond_c

    .line 114
    :cond_b
    invoke-virtual {v1, v10, v11}, Ljava/lang/StringBuilder;->insert(IC)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v11}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 116
    :cond_c
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :cond_d
    return-object p0
.end method


# virtual methods
.method public decodeAttributeValue(Lcom/reandroid/arsc/item/StringItem;)Ljava/lang/String;
    .locals 0

    .line 45
    invoke-virtual {p1}, Lcom/reandroid/arsc/item/StringItem;->getXml()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/xml/XMLUtil;->escapeXmlChars(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public serializeText(Lcom/reandroid/arsc/item/StringItem;Lorg/xmlpull/v1/XmlSerializer;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 34
    invoke-virtual {p1}, Lcom/reandroid/arsc/item/StringItem;->getStyleDocument()Lcom/reandroid/xml/StyleDocument;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 36
    invoke-static {v0}, Lcom/reandroid/arsc/coder/xml/AaptXmlStringDecoder;->escapeStyleDocument(Lcom/reandroid/xml/StyleDocument;)V

    .line 37
    invoke-virtual {v0, p2}, Lcom/reandroid/xml/StyleDocument;->serialize(Lorg/xmlpull/v1/XmlSerializer;)V

    return-void

    .line 39
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/arsc/item/StringItem;->getXml()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/reandroid/arsc/coder/xml/AaptXmlStringDecoder;->decodePlainToAaptString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-interface {p2, p0}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    return-void
.end method
