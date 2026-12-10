.class public Lcom/reandroid/xml/XmlSerializerWrapper;
.super Ljava/lang/Object;
.source "XmlSerializerWrapper.java"

# interfaces
.implements Lorg/xmlpull/v1/XmlSerializer;


# instance fields
.field private final baseSerializer:Lorg/xmlpull/v1/XmlSerializer;


# direct methods
.method public constructor <init>(Lorg/xmlpull/v1/XmlSerializer;)V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    iput-object p1, p0, Lcom/reandroid/xml/XmlSerializerWrapper;->baseSerializer:Lorg/xmlpull/v1/XmlSerializer;

    return-void
.end method


# virtual methods
.method public attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/IllegalArgumentException;,
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    .line 94
    invoke-virtual {p0}, Lcom/reandroid/xml/XmlSerializerWrapper;->getBaseSerializer()Lorg/xmlpull/v1/XmlSerializer;

    move-result-object p0

    invoke-interface {p0, p1, p2, p3}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    move-result-object p0

    return-object p0
.end method

.method public cdsect(Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/IllegalArgumentException;,
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    .line 110
    invoke-virtual {p0}, Lcom/reandroid/xml/XmlSerializerWrapper;->getBaseSerializer()Lorg/xmlpull/v1/XmlSerializer;

    move-result-object p0

    invoke-interface {p0, p1}, Lorg/xmlpull/v1/XmlSerializer;->cdsect(Ljava/lang/String;)V

    return-void
.end method

.method public comment(Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/IllegalArgumentException;,
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    .line 122
    invoke-virtual {p0}, Lcom/reandroid/xml/XmlSerializerWrapper;->getBaseSerializer()Lorg/xmlpull/v1/XmlSerializer;

    move-result-object p0

    invoke-interface {p0, p1}, Lorg/xmlpull/v1/XmlSerializer;->comment(Ljava/lang/String;)V

    return-void
.end method

.method public docdecl(Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/IllegalArgumentException;,
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    .line 126
    invoke-virtual {p0}, Lcom/reandroid/xml/XmlSerializerWrapper;->getBaseSerializer()Lorg/xmlpull/v1/XmlSerializer;

    move-result-object p0

    invoke-interface {p0, p1}, Lorg/xmlpull/v1/XmlSerializer;->docdecl(Ljava/lang/String;)V

    return-void
.end method

.method public endDocument()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/IllegalArgumentException;,
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    .line 66
    invoke-virtual {p0}, Lcom/reandroid/xml/XmlSerializerWrapper;->getBaseSerializer()Lorg/xmlpull/v1/XmlSerializer;

    move-result-object p0

    invoke-interface {p0}, Lorg/xmlpull/v1/XmlSerializer;->endDocument()V

    return-void
.end method

.method public endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/IllegalArgumentException;,
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    .line 98
    invoke-virtual {p0}, Lcom/reandroid/xml/XmlSerializerWrapper;->getBaseSerializer()Lorg/xmlpull/v1/XmlSerializer;

    move-result-object p0

    invoke-interface {p0, p1, p2}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    move-result-object p0

    return-object p0
.end method

.method public entityRef(Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/IllegalArgumentException;,
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    .line 114
    invoke-virtual {p0}, Lcom/reandroid/xml/XmlSerializerWrapper;->getBaseSerializer()Lorg/xmlpull/v1/XmlSerializer;

    move-result-object p0

    invoke-interface {p0, p1}, Lorg/xmlpull/v1/XmlSerializer;->entityRef(Ljava/lang/String;)V

    return-void
.end method

.method public flush()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 134
    invoke-virtual {p0}, Lcom/reandroid/xml/XmlSerializerWrapper;->getBaseSerializer()Lorg/xmlpull/v1/XmlSerializer;

    move-result-object p0

    invoke-interface {p0}, Lorg/xmlpull/v1/XmlSerializer;->flush()V

    return-void
.end method

.method public getBaseSerializer()Lorg/xmlpull/v1/XmlSerializer;
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/reandroid/xml/XmlSerializerWrapper;->baseSerializer:Lorg/xmlpull/v1/XmlSerializer;

    return-object p0
.end method

.method public getDepth()I
    .locals 0

    .line 78
    invoke-virtual {p0}, Lcom/reandroid/xml/XmlSerializerWrapper;->getBaseSerializer()Lorg/xmlpull/v1/XmlSerializer;

    move-result-object p0

    invoke-interface {p0}, Lorg/xmlpull/v1/XmlSerializer;->getDepth()I

    move-result p0

    return p0
.end method

.method public getFeature(Ljava/lang/String;)Z
    .locals 0

    .line 42
    invoke-virtual {p0}, Lcom/reandroid/xml/XmlSerializerWrapper;->getBaseSerializer()Lorg/xmlpull/v1/XmlSerializer;

    move-result-object p0

    invoke-interface {p0, p1}, Lorg/xmlpull/v1/XmlSerializer;->getFeature(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    .line 86
    invoke-virtual {p0}, Lcom/reandroid/xml/XmlSerializerWrapper;->getBaseSerializer()Lorg/xmlpull/v1/XmlSerializer;

    move-result-object p0

    invoke-interface {p0}, Lorg/xmlpull/v1/XmlSerializer;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getNamespace()Ljava/lang/String;
    .locals 0

    .line 82
    invoke-virtual {p0}, Lcom/reandroid/xml/XmlSerializerWrapper;->getBaseSerializer()Lorg/xmlpull/v1/XmlSerializer;

    move-result-object p0

    invoke-interface {p0}, Lorg/xmlpull/v1/XmlSerializer;->getNamespace()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getPrefix(Ljava/lang/String;Z)Ljava/lang/String;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 74
    invoke-virtual {p0}, Lcom/reandroid/xml/XmlSerializerWrapper;->getBaseSerializer()Lorg/xmlpull/v1/XmlSerializer;

    move-result-object p0

    invoke-interface {p0, p1, p2}, Lorg/xmlpull/v1/XmlSerializer;->getPrefix(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getProperty(Ljava/lang/String;)Ljava/lang/Object;
    .locals 0

    .line 50
    invoke-virtual {p0}, Lcom/reandroid/xml/XmlSerializerWrapper;->getBaseSerializer()Lorg/xmlpull/v1/XmlSerializer;

    move-result-object p0

    invoke-interface {p0, p1}, Lorg/xmlpull/v1/XmlSerializer;->getProperty(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public ignorableWhitespace(Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/IllegalArgumentException;,
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    .line 130
    invoke-virtual {p0}, Lcom/reandroid/xml/XmlSerializerWrapper;->getBaseSerializer()Lorg/xmlpull/v1/XmlSerializer;

    move-result-object p0

    invoke-interface {p0, p1}, Lorg/xmlpull/v1/XmlSerializer;->ignorableWhitespace(Ljava/lang/String;)V

    return-void
.end method

.method public processingInstruction(Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/IllegalArgumentException;,
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    .line 118
    invoke-virtual {p0}, Lcom/reandroid/xml/XmlSerializerWrapper;->getBaseSerializer()Lorg/xmlpull/v1/XmlSerializer;

    move-result-object p0

    invoke-interface {p0, p1}, Lorg/xmlpull/v1/XmlSerializer;->processingInstruction(Ljava/lang/String;)V

    return-void
.end method

.method public setFeature(Ljava/lang/String;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;,
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    .line 38
    invoke-virtual {p0}, Lcom/reandroid/xml/XmlSerializerWrapper;->getBaseSerializer()Lorg/xmlpull/v1/XmlSerializer;

    move-result-object p0

    invoke-interface {p0, p1, p2}, Lorg/xmlpull/v1/XmlSerializer;->setFeature(Ljava/lang/String;Z)V

    return-void
.end method

.method public setOutput(Ljava/io/OutputStream;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/IllegalArgumentException;,
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    .line 54
    invoke-virtual {p0}, Lcom/reandroid/xml/XmlSerializerWrapper;->getBaseSerializer()Lorg/xmlpull/v1/XmlSerializer;

    move-result-object p0

    invoke-interface {p0, p1, p2}, Lorg/xmlpull/v1/XmlSerializer;->setOutput(Ljava/io/OutputStream;Ljava/lang/String;)V

    return-void
.end method

.method public setOutput(Ljava/io/Writer;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/IllegalArgumentException;,
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    .line 58
    invoke-virtual {p0}, Lcom/reandroid/xml/XmlSerializerWrapper;->getBaseSerializer()Lorg/xmlpull/v1/XmlSerializer;

    move-result-object p0

    invoke-interface {p0, p1}, Lorg/xmlpull/v1/XmlSerializer;->setOutput(Ljava/io/Writer;)V

    return-void
.end method

.method public setPrefix(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/IllegalArgumentException;,
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    .line 70
    invoke-virtual {p0}, Lcom/reandroid/xml/XmlSerializerWrapper;->getBaseSerializer()Lorg/xmlpull/v1/XmlSerializer;

    move-result-object p0

    invoke-interface {p0, p1, p2}, Lorg/xmlpull/v1/XmlSerializer;->setPrefix(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setProperty(Ljava/lang/String;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;,
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    .line 46
    invoke-virtual {p0}, Lcom/reandroid/xml/XmlSerializerWrapper;->getBaseSerializer()Lorg/xmlpull/v1/XmlSerializer;

    move-result-object p0

    invoke-interface {p0, p1, p2}, Lorg/xmlpull/v1/XmlSerializer;->setProperty(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public startDocument(Ljava/lang/String;Ljava/lang/Boolean;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/IllegalArgumentException;,
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    .line 62
    invoke-virtual {p0}, Lcom/reandroid/xml/XmlSerializerWrapper;->getBaseSerializer()Lorg/xmlpull/v1/XmlSerializer;

    move-result-object p0

    invoke-interface {p0, p1, p2}, Lorg/xmlpull/v1/XmlSerializer;->startDocument(Ljava/lang/String;Ljava/lang/Boolean;)V

    return-void
.end method

.method public startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/IllegalArgumentException;,
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    .line 90
    invoke-virtual {p0}, Lcom/reandroid/xml/XmlSerializerWrapper;->getBaseSerializer()Lorg/xmlpull/v1/XmlSerializer;

    move-result-object p0

    invoke-interface {p0, p1, p2}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    move-result-object p0

    return-object p0
.end method

.method public text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/IllegalArgumentException;,
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    .line 102
    invoke-virtual {p0}, Lcom/reandroid/xml/XmlSerializerWrapper;->getBaseSerializer()Lorg/xmlpull/v1/XmlSerializer;

    move-result-object p0

    invoke-interface {p0, p1}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    move-result-object p0

    return-object p0
.end method

.method public text([CII)Lorg/xmlpull/v1/XmlSerializer;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/IllegalArgumentException;,
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    .line 106
    invoke-virtual {p0}, Lcom/reandroid/xml/XmlSerializerWrapper;->getBaseSerializer()Lorg/xmlpull/v1/XmlSerializer;

    move-result-object p0

    invoke-interface {p0, p1, p2, p3}, Lorg/xmlpull/v1/XmlSerializer;->text([CII)Lorg/xmlpull/v1/XmlSerializer;

    move-result-object p0

    return-object p0
.end method
