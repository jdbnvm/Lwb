.class public Lcom/reandroid/xml/StyleAttribute;
.super Lcom/reandroid/xml/XMLAttribute;
.source "StyleAttribute.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 25
    invoke-direct {p0}, Lcom/reandroid/xml/XMLAttribute;-><init>()V

    return-void
.end method


# virtual methods
.method public getParentNode()Lcom/reandroid/xml/StyleElement;
    .locals 0

    .line 30
    invoke-super {p0}, Lcom/reandroid/xml/XMLAttribute;->getParentNode()Lcom/reandroid/xml/XMLElement;

    move-result-object p0

    check-cast p0, Lcom/reandroid/xml/StyleElement;

    return-object p0
.end method

.method public bridge synthetic getParentNode()Lcom/reandroid/xml/XMLElement;
    .locals 0

    .line 22
    invoke-virtual {p0}, Lcom/reandroid/xml/StyleAttribute;->getParentNode()Lcom/reandroid/xml/StyleElement;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getParentNode()Lcom/reandroid/xml/XMLNode;
    .locals 0

    .line 22
    invoke-virtual {p0}, Lcom/reandroid/xml/StyleAttribute;->getParentNode()Lcom/reandroid/xml/StyleElement;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getParentNode()Lcom/reandroid/xml/base/Element;
    .locals 0

    .line 22
    invoke-virtual {p0}, Lcom/reandroid/xml/StyleAttribute;->getParentNode()Lcom/reandroid/xml/StyleElement;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getParentNode()Lcom/reandroid/xml/base/Node;
    .locals 0

    .line 22
    invoke-virtual {p0}, Lcom/reandroid/xml/StyleAttribute;->getParentNode()Lcom/reandroid/xml/StyleElement;

    move-result-object p0

    return-object p0
.end method

.method public serialize(Lorg/xmlpull/v1/XmlSerializer;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 46
    invoke-virtual {p0}, Lcom/reandroid/xml/StyleAttribute;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/xml/StyleAttribute;->getValueAsString()Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x0

    invoke-interface {p1, v1, v0, p0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    return-void
.end method

.method public set(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/xml/StyleAttribute;
    .locals 0

    .line 40
    invoke-super {p0, p1, p2}, Lcom/reandroid/xml/XMLAttribute;->set(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/xml/XMLAttribute;

    return-object p0
.end method

.method public bridge synthetic set(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/xml/XMLAttribute;
    .locals 0

    .line 22
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/xml/StyleAttribute;->set(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/xml/StyleAttribute;

    move-result-object p0

    return-object p0
.end method

.method public setFrom(Lcom/reandroid/xml/XMLAttribute;)V
    .locals 2

    const/4 v0, 0x1

    .line 34
    invoke-virtual {p1, v0}, Lcom/reandroid/xml/XMLAttribute;->getName(Z)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    .line 35
    invoke-virtual {p1, v1}, Lcom/reandroid/xml/XMLAttribute;->getValueAsString(Z)Ljava/lang/String;

    move-result-object p1

    .line 34
    invoke-virtual {p0, v0, p1}, Lcom/reandroid/xml/StyleAttribute;->set(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/xml/StyleAttribute;

    return-void
.end method
