.class public Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement$UnknownBytes;
.super Lcom/reandroid/arsc/item/BlockItem;
.source "ResXmlStartElement.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "UnknownBytes"
.end annotation


# instance fields
.field private final startElement:Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;


# direct methods
.method constructor <init>(Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;)V
    .locals 1

    const/4 v0, 0x0

    .line 320
    invoke-direct {p0, v0}, Lcom/reandroid/arsc/item/BlockItem;-><init>(I)V

    .line 321
    iput-object p1, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement$UnknownBytes;->startElement:Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;

    return-void
.end method


# virtual methods
.method public clear()V
    .locals 1

    const/4 v0, 0x0

    .line 344
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement$UnknownBytes;->setSize(I)V

    return-void
.end method

.method public getBytes()[B
    .locals 0

    .line 333
    invoke-super {p0}, Lcom/reandroid/arsc/item/BlockItem;->getBytesInternal()[B

    move-result-object p0

    return-object p0
.end method

.method public isEmpty()Z
    .locals 0

    .line 347
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement$UnknownBytes;->size()I

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 352
    iget-object v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement$UnknownBytes;->startElement:Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;

    .line 354
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getAttributeCount()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object v1

    invoke-interface {v1}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    move v0, v2

    goto :goto_0

    .line 357
    :cond_0
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getAttributesOffset()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object v0

    invoke-interface {v0}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result v0

    invoke-virtual {p1}, Lcom/reandroid/arsc/io/BlockReader;->getPosition()I

    move-result v1

    sub-int/2addr v0, v1

    .line 359
    :goto_0
    invoke-virtual {p0, v0, v2}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement$UnknownBytes;->setBytesLength(IZ)V

    .line 360
    invoke-super {p0, p1}, Lcom/reandroid/arsc/item/BlockItem;->onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    return-void
.end method

.method public setBytes([B)V
    .locals 2

    .line 336
    array-length v0, p1

    .line 337
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement$UnknownBytes;->setSize(I)V

    if-eqz v0, :cond_0

    .line 339
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement$UnknownBytes;->getBytes()[B

    move-result-object p0

    const/4 v1, 0x0

    .line 340
    invoke-static {p1, v1, p0, v1, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :cond_0
    return-void
.end method

.method public setSize(I)V
    .locals 1

    const/4 v0, 0x0

    .line 328
    invoke-virtual {p0, p1, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement$UnknownBytes;->setBytesLength(IZ)V

    .line 329
    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement$UnknownBytes;->startElement:Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->updateAttributesOffset()V

    return-void
.end method

.method public size()I
    .locals 0

    .line 325
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement$UnknownBytes;->countBytes()I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 365
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "size = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement$UnknownBytes;->size()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
