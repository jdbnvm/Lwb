.class Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement$1;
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
.field private final _startElement:Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;

.field final synthetic this$0:Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;


# direct methods
.method constructor <init>(Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;)V
    .locals 0

    .line 65
    iput-object p1, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement$1;->this$0:Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 67
    iput-object p1, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement$1;->_startElement:Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;

    return-void
.end method


# virtual methods
.method public get()I
    .locals 1

    .line 71
    iget-object v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement$1;->_startElement:Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getHeaderBlock()Lcom/reandroid/arsc/header/HeaderBlock;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/header/XmlNodeHeader;

    invoke-virtual {v0}, Lcom/reandroid/arsc/header/XmlNodeHeader;->getHeaderSize()I

    move-result v0

    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement$1;->_startElement:Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;

    .line 72
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getAttributeStart()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object p0

    invoke-interface {p0}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public set(I)V
    .locals 1

    .line 76
    iget-object v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement$1;->_startElement:Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getAttributeStart()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object v0

    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement$1;->_startElement:Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;

    .line 77
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getHeaderBlock()Lcom/reandroid/arsc/header/HeaderBlock;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/header/XmlNodeHeader;

    invoke-virtual {p0}, Lcom/reandroid/arsc/header/XmlNodeHeader;->countBytes()I

    move-result p0

    sub-int/2addr p1, p0

    .line 76
    invoke-interface {v0, p1}, Lcom/reandroid/arsc/item/IntegerReference;->set(I)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 81
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement$1;->get()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
