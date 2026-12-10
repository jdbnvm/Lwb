.class public Lcom/reandroid/arsc/coder/xml/RawXmlStringDecoder;
.super Ljava/lang/Object;
.source "RawXmlStringDecoder.java"

# interfaces
.implements Lcom/reandroid/arsc/coder/xml/XmlStringDecoder;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public decodeAttributeValue(Lcom/reandroid/arsc/item/StringItem;)Ljava/lang/String;
    .locals 0

    .line 35
    invoke-virtual {p1}, Lcom/reandroid/arsc/item/StringItem;->getXml()Ljava/lang/String;

    move-result-object p0

    .line 36
    invoke-static {p0}, Lcom/reandroid/xml/XMLUtil;->escapeXmlChars(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public serializeText(Lcom/reandroid/arsc/item/StringItem;Lorg/xmlpull/v1/XmlSerializer;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 p0, 0x1

    .line 31
    invoke-virtual {p1, p2, p0}, Lcom/reandroid/arsc/item/StringItem;->serializeText(Lorg/xmlpull/v1/XmlSerializer;Z)V

    return-void
.end method
