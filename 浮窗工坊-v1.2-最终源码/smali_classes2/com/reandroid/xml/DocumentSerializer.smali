.class public Lcom/reandroid/xml/DocumentSerializer;
.super Ljava/lang/Object;
.source "DocumentSerializer.java"

# interfaces
.implements Lorg/xmlpull/v1/XmlSerializer;


# instance fields
.field private currentElement:Lcom/reandroid/xml/XMLElement;

.field private currentText:Lcom/reandroid/xml/XMLText;

.field private document:Lcom/reandroid/xml/XMLDocument;

.field private final featureMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private final namespaceMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final propertiesMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/reandroid/xml/XMLDocument;)V
    .locals 0

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    iput-object p1, p0, Lcom/reandroid/xml/DocumentSerializer;->document:Lcom/reandroid/xml/XMLDocument;

    .line 36
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/reandroid/xml/DocumentSerializer;->namespaceMap:Ljava/util/Map;

    .line 37
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/reandroid/xml/DocumentSerializer;->propertiesMap:Ljava/util/Map;

    .line 38
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/reandroid/xml/DocumentSerializer;->featureMap:Ljava/util/Map;

    return-void
.end method

.method private appendText(Ljava/lang/String;)V
    .locals 1

    .line 246
    iget-object v0, p0, Lcom/reandroid/xml/DocumentSerializer;->currentText:Lcom/reandroid/xml/XMLText;

    if-nez v0, :cond_0

    .line 248
    invoke-direct {p0}, Lcom/reandroid/xml/DocumentSerializer;->getCurrentNode()Lcom/reandroid/xml/XMLNodeTree;

    move-result-object v0

    .line 249
    invoke-virtual {v0}, Lcom/reandroid/xml/XMLNodeTree;->newText()Lcom/reandroid/xml/XMLText;

    move-result-object v0

    .line 250
    iput-object v0, p0, Lcom/reandroid/xml/DocumentSerializer;->currentText:Lcom/reandroid/xml/XMLText;

    .line 252
    :cond_0
    invoke-virtual {v0, p1}, Lcom/reandroid/xml/XMLText;->appendText(Ljava/lang/String;)V

    return-void
.end method

.method private getCurrentNode()Lcom/reandroid/xml/XMLNodeTree;
    .locals 1

    .line 239
    iget-object v0, p0, Lcom/reandroid/xml/DocumentSerializer;->currentElement:Lcom/reandroid/xml/XMLElement;

    if-nez v0, :cond_0

    .line 241
    iget-object p0, p0, Lcom/reandroid/xml/DocumentSerializer;->document:Lcom/reandroid/xml/XMLDocument;

    return-object p0

    :cond_0
    return-object v0
.end method


# virtual methods
.method public attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 164
    iget-object v0, p0, Lcom/reandroid/xml/DocumentSerializer;->currentElement:Lcom/reandroid/xml/XMLElement;

    invoke-virtual {v0}, Lcom/reandroid/xml/XMLElement;->newAttribute()Lcom/reandroid/xml/XMLAttribute;

    move-result-object v0

    .line 165
    invoke-virtual {v0, p2, p3}, Lcom/reandroid/xml/XMLAttribute;->set(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/xml/XMLAttribute;

    const/4 p2, 0x1

    .line 166
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/xml/DocumentSerializer;->getPrefix(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Lcom/reandroid/xml/XMLAttribute;->setNamespace(Ljava/lang/String;Ljava/lang/String;)V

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

    .line 218
    invoke-direct {p0}, Lcom/reandroid/xml/DocumentSerializer;->getCurrentNode()Lcom/reandroid/xml/XMLNodeTree;

    move-result-object p0

    .line 219
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLNodeTree;->newComment()Lcom/reandroid/xml/XMLComment;

    move-result-object p0

    .line 220
    invoke-virtual {p0, p1}, Lcom/reandroid/xml/XMLComment;->setText(Ljava/lang/String;)V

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

    return-void
.end method

.method public endDocument()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/IllegalArgumentException;,
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 87
    iput-object v0, p0, Lcom/reandroid/xml/DocumentSerializer;->currentElement:Lcom/reandroid/xml/XMLElement;

    .line 88
    iput-object v0, p0, Lcom/reandroid/xml/DocumentSerializer;->currentText:Lcom/reandroid/xml/XMLText;

    .line 89
    iget-object v0, p0, Lcom/reandroid/xml/DocumentSerializer;->namespaceMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 90
    iget-object p0, p0, Lcom/reandroid/xml/DocumentSerializer;->propertiesMap:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->clear()V

    return-void
.end method

.method public endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 172
    iget-object p1, p0, Lcom/reandroid/xml/DocumentSerializer;->currentElement:Lcom/reandroid/xml/XMLElement;

    if-eqz p1, :cond_1

    .line 176
    invoke-virtual {p1, p2}, Lcom/reandroid/xml/XMLElement;->equalsName(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 179
    invoke-virtual {p1}, Lcom/reandroid/xml/XMLElement;->getParentElement()Lcom/reandroid/xml/XMLElement;

    move-result-object p1

    iput-object p1, p0, Lcom/reandroid/xml/DocumentSerializer;->currentElement:Lcom/reandroid/xml/XMLElement;

    const/4 p1, 0x0

    .line 180
    iput-object p1, p0, Lcom/reandroid/xml/DocumentSerializer;->currentText:Lcom/reandroid/xml/XMLText;

    return-object p0

    .line 177
    :cond_0
    new-instance p0, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Mismatch end: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, ", expect = "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p1}, Lcom/reandroid/xml/XMLElement;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 174
    :cond_1
    new-instance p0, Ljava/io/IOException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Invalid state endTag "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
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

    .line 208
    invoke-static {p1}, Lcom/reandroid/xml/XMLUtil;->decodeEntityRef(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/reandroid/xml/DocumentSerializer;->appendText(Ljava/lang/String;)V

    return-void
.end method

.method public flush()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    return-void
.end method

.method public getDepth()I
    .locals 0

    .line 121
    iget-object p0, p0, Lcom/reandroid/xml/DocumentSerializer;->currentElement:Lcom/reandroid/xml/XMLElement;

    if-eqz p0, :cond_0

    .line 123
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLElement;->getDepth()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public getFeature(Ljava/lang/String;)Z
    .locals 0

    .line 50
    iget-object p0, p0, Lcom/reandroid/xml/DocumentSerializer;->featureMap:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    if-eqz p0, :cond_0

    .line 52
    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 142
    iget-object p0, p0, Lcom/reandroid/xml/DocumentSerializer;->currentElement:Lcom/reandroid/xml/XMLElement;

    if-eqz p0, :cond_0

    const/4 v0, 0x0

    .line 144
    invoke-virtual {p0, v0}, Lcom/reandroid/xml/XMLElement;->getName(Z)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getNamespace()Ljava/lang/String;
    .locals 0

    .line 130
    iget-object p0, p0, Lcom/reandroid/xml/DocumentSerializer;->currentElement:Lcom/reandroid/xml/XMLElement;

    if-eqz p0, :cond_0

    .line 132
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLElement;->getNamespace()Lcom/reandroid/xml/XMLNamespace;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 134
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLNamespace;->getUri()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getPrefix(Ljava/lang/String;Z)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p1, :cond_3

    .line 100
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_3

    .line 103
    iget-object p0, p0, Lcom/reandroid/xml/DocumentSerializer;->namespaceMap:Ljava/util/Map;

    .line 104
    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-nez v1, :cond_2

    if-eqz p2, :cond_2

    const/4 p2, 0x0

    :goto_0
    const/16 v1, 0x3e8

    if-ge p2, v1, :cond_1

    .line 109
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "ns"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 110
    invoke-interface {p0, v1}, Ljava/util/Map;->containsValue(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    .line 113
    :cond_0
    invoke-interface {p0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v1

    :cond_1
    return-object v0

    :cond_2
    return-object v1

    :cond_3
    return-object v0
.end method

.method public getProperty(Ljava/lang/String;)Ljava/lang/Object;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/reandroid/xml/DocumentSerializer;->propertiesMap:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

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

    return-void
.end method

.method public setDocument(Lcom/reandroid/xml/XMLDocument;)V
    .locals 0

    .line 41
    iput-object p1, p0, Lcom/reandroid/xml/DocumentSerializer;->document:Lcom/reandroid/xml/XMLDocument;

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

    .line 45
    iget-object p0, p0, Lcom/reandroid/xml/DocumentSerializer;->featureMap:Ljava/util/Map;

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    invoke-interface {p0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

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

    .line 69
    new-instance p0, Ljava/io/IOException;

    const-string p1, "XMLDocument serializer"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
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

    .line 74
    new-instance p0, Ljava/io/IOException;

    const-string p1, "XMLDocument serializer"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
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

    .line 95
    iget-object p0, p0, Lcom/reandroid/xml/DocumentSerializer;->namespaceMap:Ljava/util/Map;

    invoke-interface {p0, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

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

    .line 59
    iget-object p0, p0, Lcom/reandroid/xml/DocumentSerializer;->propertiesMap:Ljava/util/Map;

    invoke-interface {p0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public startDocument(Ljava/lang/String;Ljava/lang/Boolean;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/IllegalArgumentException;,
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    .line 79
    iget-object v0, p0, Lcom/reandroid/xml/DocumentSerializer;->document:Lcom/reandroid/xml/XMLDocument;

    invoke-virtual {v0, p1}, Lcom/reandroid/xml/XMLDocument;->setEncoding(Ljava/lang/String;)V

    .line 80
    iget-object p1, p0, Lcom/reandroid/xml/DocumentSerializer;->document:Lcom/reandroid/xml/XMLDocument;

    invoke-virtual {p1, p2}, Lcom/reandroid/xml/XMLDocument;->setStandalone(Ljava/lang/Boolean;)V

    const/4 p1, 0x0

    .line 81
    iput-object p1, p0, Lcom/reandroid/xml/DocumentSerializer;->currentElement:Lcom/reandroid/xml/XMLElement;

    .line 82
    iput-object p1, p0, Lcom/reandroid/xml/DocumentSerializer;->currentText:Lcom/reandroid/xml/XMLText;

    return-void
.end method

.method public startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 p1, 0x0

    .line 151
    iput-object p1, p0, Lcom/reandroid/xml/DocumentSerializer;->currentText:Lcom/reandroid/xml/XMLText;

    .line 152
    iget-object p1, p0, Lcom/reandroid/xml/DocumentSerializer;->currentElement:Lcom/reandroid/xml/XMLElement;

    if-nez p1, :cond_0

    .line 154
    iget-object p1, p0, Lcom/reandroid/xml/DocumentSerializer;->document:Lcom/reandroid/xml/XMLDocument;

    .line 156
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/xml/XMLNodeTree;->newElement()Lcom/reandroid/xml/XMLElement;

    move-result-object p1

    .line 157
    invoke-virtual {p1, p2}, Lcom/reandroid/xml/XMLElement;->setName(Ljava/lang/String;)V

    .line 158
    iput-object p1, p0, Lcom/reandroid/xml/DocumentSerializer;->currentElement:Lcom/reandroid/xml/XMLElement;

    return-object p0
.end method

.method public text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 186
    invoke-direct {p0, p1}, Lcom/reandroid/xml/DocumentSerializer;->appendText(Ljava/lang/String;)V

    return-object p0
.end method

.method public text([CII)Lorg/xmlpull/v1/XmlSerializer;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/IllegalArgumentException;,
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    .line 192
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    add-int/2addr p3, p2

    :goto_0
    if-ge p2, p3, :cond_0

    .line 195
    aget-char v1, p1, p2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    .line 197
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/reandroid/xml/DocumentSerializer;->appendText(Ljava/lang/String;)V

    return-object p0
.end method
