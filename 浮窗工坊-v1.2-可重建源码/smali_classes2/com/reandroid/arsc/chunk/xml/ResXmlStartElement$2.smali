.class Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement$2;
.super Ljava/lang/Object;
.source "ResXmlStartElement.java"

# interfaces
.implements Lcom/reandroid/arsc/item/IntegerReference;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;-><init>(Lcom/reandroid/arsc/chunk/xml/ResXmlEndElement;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final _reference:Lcom/reandroid/arsc/item/IntegerReference;

.field private final _startElement:Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;

.field final synthetic this$0:Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;

.field final synthetic val$_unitSizeReferenceBlock:Lcom/reandroid/arsc/item/ShortItem;


# direct methods
.method constructor <init>(Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;Lcom/reandroid/arsc/item/ShortItem;)V
    .locals 0

    .line 88
    iput-object p1, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement$2;->this$0:Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;

    iput-object p2, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement$2;->val$_unitSizeReferenceBlock:Lcom/reandroid/arsc/item/ShortItem;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 89
    iput-object p1, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement$2;->_startElement:Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;

    .line 90
    iput-object p2, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement$2;->_reference:Lcom/reandroid/arsc/item/IntegerReference;

    return-void
.end method


# virtual methods
.method public get()I
    .locals 3

    .line 93
    iget-object v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement$2;->_reference:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-interface {v0}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result v0

    const/16 v1, 0x14

    if-ge v0, v1, :cond_0

    .line 94
    iget-object v2, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement$2;->_startElement:Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;

    invoke-virtual {v2}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getAttributeCount()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object v2

    invoke-interface {v2}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result v2

    if-eqz v2, :cond_0

    .line 96
    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement$2;->_reference:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-interface {p0, v1}, Lcom/reandroid/arsc/item/IntegerReference;->set(I)V

    return v1

    :cond_0
    return v0
.end method

.method public set(I)V
    .locals 3

    .line 102
    iget-object v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement$2;->_reference:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-interface {v0, p1}, Lcom/reandroid/arsc/item/IntegerReference;->set(I)V

    .line 103
    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement$2;->_startElement:Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getResXmlAttributeArray()Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;

    move-result-object p0

    .line 104
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 106
    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v2

    check-cast v2, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    invoke-virtual {v2, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setAttributesUnitSize(I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 111
    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement$2;->_reference:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-interface {p0}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
