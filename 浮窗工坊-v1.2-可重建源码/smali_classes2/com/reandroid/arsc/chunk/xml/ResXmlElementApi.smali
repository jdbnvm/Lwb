.class public Lcom/reandroid/arsc/chunk/xml/ResXmlElementApi;
.super Ljava/lang/Object;
.source "ResXmlElementApi.java"


# instance fields
.field private final element:Lcom/reandroid/arsc/chunk/xml/ResXmlElement;


# direct methods
.method public constructor <init>(Lcom/reandroid/arsc/chunk/xml/ResXmlElement;)V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    iput-object p1, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlElementApi;->element:Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    return-void
.end method


# virtual methods
.method public getAttributeArray()Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;
    .locals 0

    .line 33
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElementApi;->getStartElement()Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getResXmlAttributeArray()Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;

    move-result-object p0

    return-object p0
.end method

.method public getAttributeCount()Lcom/reandroid/arsc/item/IntegerReference;
    .locals 0

    .line 59
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElementApi;->getStartElement()Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getAttributeCount()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object p0

    return-object p0
.end method

.method public getAttributeStart()Lcom/reandroid/arsc/item/IntegerReference;
    .locals 0

    .line 56
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElementApi;->getStartElement()Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getAttributeStart()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object p0

    return-object p0
.end method

.method public getAttributeUnitSize()Lcom/reandroid/arsc/item/IntegerReference;
    .locals 0

    .line 62
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElementApi;->getStartElement()Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getAttributeUnitSize()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object p0

    return-object p0
.end method

.method public getClassAttributePosition()Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;
    .locals 0

    .line 69
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElementApi;->getStartElement()Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getClassAttributePosition()Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;

    move-result-object p0

    return-object p0
.end method

.method public getElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;
    .locals 0

    .line 76
    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlElementApi;->element:Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    return-object p0
.end method

.method public getEndElement()Lcom/reandroid/arsc/chunk/xml/ResXmlEndElement;
    .locals 0

    .line 39
    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlElementApi;->element:Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getChunk()Lcom/reandroid/arsc/chunk/xml/ResXmlElementChunk;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElementChunk;->getEndElement()Lcom/reandroid/arsc/chunk/xml/ResXmlEndElement;

    move-result-object p0

    return-object p0
.end method

.method public getIdAttributePosition()Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;
    .locals 0

    .line 66
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElementApi;->getStartElement()Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getIdAttributePosition()Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;

    move-result-object p0

    return-object p0
.end method

.method public getResXmlEndNamespace()Lcom/reandroid/arsc/chunk/xml/ResXmlEndNamespace;
    .locals 0

    .line 45
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElementApi;->getResXmlStartNamespace()Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 47
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;->getEnd()Lcom/reandroid/arsc/chunk/xml/ResXmlEndNamespace;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getResXmlStartNamespace()Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;
    .locals 0

    .line 42
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElementApi;->getStartElement()Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getResXmlStartNamespace()Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;

    move-result-object p0

    return-object p0
.end method

.method public getStartElement()Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;
    .locals 0

    .line 36
    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlElementApi;->element:Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getChunk()Lcom/reandroid/arsc/chunk/xml/ResXmlElementChunk;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElementChunk;->getStartElement()Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;

    move-result-object p0

    return-object p0
.end method

.method public getStartNamespaceList()Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;
    .locals 0

    .line 52
    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlElementApi;->element:Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getChunk()Lcom/reandroid/arsc/chunk/xml/ResXmlElementChunk;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElementChunk;->getStartNamespaceList()Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;

    move-result-object p0

    return-object p0
.end method

.method public getStyleAttributePosition()Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;
    .locals 0

    .line 72
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElementApi;->getStartElement()Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getStyleAttributePosition()Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;

    move-result-object p0

    return-object p0
.end method

.method public getUnknownBytes()Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement$UnknownBytes;
    .locals 0

    .line 79
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElementApi;->getStartElement()Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getUnknownBytes()Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement$UnknownBytes;

    move-result-object p0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 83
    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlElementApi;->element:Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
