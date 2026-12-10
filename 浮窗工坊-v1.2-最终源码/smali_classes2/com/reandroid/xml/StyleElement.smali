.class public Lcom/reandroid/xml/StyleElement;
.super Lcom/reandroid/xml/XMLElement;
.source "StyleElement.java"

# interfaces
.implements Lcom/reandroid/xml/Span;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 31
    invoke-direct {p0}, Lcom/reandroid/xml/XMLElement;-><init>()V

    return-void
.end method


# virtual methods
.method public addAttribute(Lcom/reandroid/xml/base/Attribute;)V
    .locals 2

    .line 44
    instance-of v0, p1, Lcom/reandroid/xml/StyleAttribute;

    if-eqz v0, :cond_0

    .line 48
    invoke-super {p0, p1}, Lcom/reandroid/xml/XMLElement;->addAttribute(Lcom/reandroid/xml/base/Attribute;)V

    return-void

    .line 45
    :cond_0
    new-instance p0, Ljava/lang/ClassCastException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Incompatible attribute type: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 46
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/ClassCastException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method copyFrom(Lcom/reandroid/xml/XMLElement;)V
    .locals 3

    .line 226
    invoke-virtual {p1}, Lcom/reandroid/xml/XMLElement;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/xml/StyleElement;->setName(Ljava/lang/String;)V

    .line 227
    invoke-virtual {p1}, Lcom/reandroid/xml/XMLElement;->isVoidHtml()Z

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/xml/StyleElement;->setVoidHtml(Z)V

    .line 228
    invoke-virtual {p1}, Lcom/reandroid/xml/XMLElement;->getAttributes()Ljava/util/Iterator;

    move-result-object v0

    .line 229
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 230
    invoke-virtual {p0}, Lcom/reandroid/xml/StyleElement;->newAttribute()Lcom/reandroid/xml/StyleAttribute;

    move-result-object v1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/xml/XMLAttribute;

    invoke-virtual {v1, v2}, Lcom/reandroid/xml/StyleAttribute;->setFrom(Lcom/reandroid/xml/XMLAttribute;)V

    goto :goto_0

    .line 232
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/xml/XMLElement;->iterator()Ljava/util/Iterator;

    move-result-object p1

    .line 233
    :cond_1
    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 234
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/xml/XMLNode;

    .line 235
    instance-of v1, v0, Lcom/reandroid/xml/XMLElement;

    if-eqz v1, :cond_2

    .line 236
    invoke-virtual {p0}, Lcom/reandroid/xml/StyleElement;->newElement()Lcom/reandroid/xml/StyleElement;

    move-result-object v1

    check-cast v0, Lcom/reandroid/xml/XMLElement;

    invoke-virtual {v1, v0}, Lcom/reandroid/xml/StyleElement;->copyFrom(Lcom/reandroid/xml/XMLElement;)V

    goto :goto_1

    .line 237
    :cond_2
    instance-of v1, v0, Lcom/reandroid/xml/XMLText;

    if-eqz v1, :cond_3

    .line 238
    check-cast v0, Lcom/reandroid/xml/XMLText;

    .line 239
    invoke-virtual {p0}, Lcom/reandroid/xml/StyleElement;->getOrCreateLastText()Lcom/reandroid/xml/XMLText;

    move-result-object v1

    invoke-virtual {v0}, Lcom/reandroid/xml/XMLText;->getText()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/reandroid/xml/XMLText;->appendText(Ljava/lang/String;)V

    goto :goto_1

    .line 240
    :cond_3
    instance-of v1, v0, Lcom/reandroid/xml/XMLCDSect;

    if-eqz v1, :cond_1

    .line 241
    check-cast v0, Lcom/reandroid/xml/XMLCDSect;

    .line 242
    invoke-virtual {p0}, Lcom/reandroid/xml/StyleElement;->getOrCreateLastText()Lcom/reandroid/xml/XMLText;

    move-result-object v1

    invoke-virtual {v0}, Lcom/reandroid/xml/XMLCDSect;->getText()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/reandroid/xml/XMLText;->appendText(Ljava/lang/String;)V

    goto :goto_1

    :cond_4
    return-void
.end method

.method endSerialize(Lorg/xmlpull/v1/XmlSerializer;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 171
    invoke-virtual {p0}, Lcom/reandroid/xml/StyleElement;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    return-void
.end method

.method public getAttribute(Ljava/lang/String;)Lcom/reandroid/xml/StyleAttribute;
    .locals 0

    .line 53
    invoke-super {p0, p1}, Lcom/reandroid/xml/XMLElement;->getAttribute(Ljava/lang/String;)Lcom/reandroid/xml/XMLAttribute;

    move-result-object p0

    check-cast p0, Lcom/reandroid/xml/StyleAttribute;

    return-object p0
.end method

.method public bridge synthetic getAttribute(Ljava/lang/String;)Lcom/reandroid/xml/XMLAttribute;
    .locals 0

    .line 28
    invoke-virtual {p0, p1}, Lcom/reandroid/xml/StyleElement;->getAttribute(Ljava/lang/String;)Lcom/reandroid/xml/StyleAttribute;

    move-result-object p0

    return-object p0
.end method

.method public getAttributeAt(I)Lcom/reandroid/xml/StyleAttribute;
    .locals 0

    .line 40
    invoke-super {p0, p1}, Lcom/reandroid/xml/XMLElement;->getAttributeAt(I)Lcom/reandroid/xml/XMLAttribute;

    move-result-object p0

    check-cast p0, Lcom/reandroid/xml/StyleAttribute;

    return-object p0
.end method

.method public bridge synthetic getAttributeAt(I)Lcom/reandroid/xml/XMLAttribute;
    .locals 0

    .line 28
    invoke-virtual {p0, p1}, Lcom/reandroid/xml/StyleElement;->getAttributeAt(I)Lcom/reandroid/xml/StyleAttribute;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getAttributeAt(I)Lcom/reandroid/xml/base/Attribute;
    .locals 0

    .line 28
    invoke-virtual {p0, p1}, Lcom/reandroid/xml/StyleElement;->getAttributeAt(I)Lcom/reandroid/xml/StyleAttribute;

    move-result-object p0

    return-object p0
.end method

.method public getAttributes()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/xml/StyleAttribute;",
            ">;"
        }
    .end annotation

    .line 61
    new-instance v0, Lcom/reandroid/utils/collection/IndexIterator;

    new-instance v1, Lcom/reandroid/xml/StyleElement$1;

    invoke-direct {v1, p0}, Lcom/reandroid/xml/StyleElement$1;-><init>(Lcom/reandroid/xml/StyleElement;)V

    invoke-direct {v0, v1}, Lcom/reandroid/utils/collection/IndexIterator;-><init>(Lcom/reandroid/utils/collection/SizedSupplier;)V

    return-object v0
.end method

.method public getElements()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/xml/StyleElement;",
            ">;"
        }
    .end annotation

    .line 57
    const-class v0, Lcom/reandroid/xml/StyleElement;

    invoke-virtual {p0, v0}, Lcom/reandroid/xml/StyleElement;->iterator(Ljava/lang/Class;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getFirstChar()I
    .locals 3

    .line 89
    invoke-virtual {p0}, Lcom/reandroid/xml/StyleElement;->getRootParentNode()Lcom/reandroid/xml/XMLNode;

    move-result-object v0

    .line 91
    check-cast v0, Lcom/reandroid/xml/XMLNodeTree;

    invoke-virtual {v0}, Lcom/reandroid/xml/XMLNodeTree;->recursiveNodes()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    .line 92
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 93
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/xml/XMLNode;

    if-eq v2, p0, :cond_0

    .line 97
    invoke-virtual {v2}, Lcom/reandroid/xml/XMLNode;->getTextLength()I

    move-result v2

    add-int/2addr v1, v2

    goto :goto_0

    :cond_0
    return v1
.end method

.method public getLastChar()I
    .locals 1

    .line 104
    invoke-virtual {p0}, Lcom/reandroid/xml/StyleElement;->getFirstChar()I

    move-result v0

    invoke-virtual {p0}, Lcom/reandroid/xml/StyleElement;->getLength()I

    move-result p0

    add-int/2addr v0, p0

    if-eqz v0, :cond_0

    add-int/lit8 v0, v0, -0x1

    :cond_0
    return v0
.end method

.method getLength()I
    .locals 2

    .line 140
    invoke-virtual {p0}, Lcom/reandroid/xml/StyleElement;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    .line 141
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 142
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/xml/XMLNode;

    .line 143
    invoke-virtual {v1}, Lcom/reandroid/xml/XMLNode;->getLength()I

    move-result v1

    add-int/2addr v0, v1

    goto :goto_0

    :cond_0
    return v0
.end method

.method public getParentElement()Lcom/reandroid/xml/StyleElement;
    .locals 0

    .line 36
    invoke-super {p0}, Lcom/reandroid/xml/XMLElement;->getParentElement()Lcom/reandroid/xml/XMLElement;

    move-result-object p0

    check-cast p0, Lcom/reandroid/xml/StyleElement;

    return-object p0
.end method

.method public bridge synthetic getParentElement()Lcom/reandroid/xml/XMLElement;
    .locals 0

    .line 28
    invoke-virtual {p0}, Lcom/reandroid/xml/StyleElement;->getParentElement()Lcom/reandroid/xml/StyleElement;

    move-result-object p0

    return-object p0
.end method

.method public getSpanAttributes()Ljava/lang/String;
    .locals 0

    .line 130
    invoke-static {p0}, Lcom/reandroid/xml/SpanAttributesEncoder;->encodeAttributes(Lcom/reandroid/xml/StyleElement;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getSpanOrder()I
    .locals 3

    .line 113
    invoke-virtual {p0}, Lcom/reandroid/xml/StyleElement;->getRootParentNode()Lcom/reandroid/xml/XMLNode;

    move-result-object v0

    .line 115
    check-cast v0, Lcom/reandroid/xml/XMLNodeTree;

    invoke-virtual {v0}, Lcom/reandroid/xml/XMLNodeTree;->recursiveNodes()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    .line 116
    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 117
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/xml/XMLNode;

    if-eq v2, p0, :cond_1

    .line 121
    instance-of v2, v2, Lcom/reandroid/xml/StyleElement;

    if-eqz v2, :cond_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method public getTagName()Ljava/lang/String;
    .locals 0

    .line 84
    invoke-virtual {p0}, Lcom/reandroid/xml/StyleElement;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getTagString()Ljava/lang/String;
    .locals 2

    .line 74
    invoke-virtual {p0}, Lcom/reandroid/xml/StyleElement;->getTagName()Ljava/lang/String;

    move-result-object v0

    .line 75
    invoke-virtual {p0}, Lcom/reandroid/xml/StyleElement;->getSpanAttributes()Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_0

    return-object v0

    .line 79
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public newAttribute()Lcom/reandroid/xml/StyleAttribute;
    .locals 1

    .line 220
    new-instance v0, Lcom/reandroid/xml/StyleAttribute;

    invoke-direct {v0}, Lcom/reandroid/xml/StyleAttribute;-><init>()V

    .line 221
    invoke-virtual {p0, v0}, Lcom/reandroid/xml/StyleElement;->addAttribute(Lcom/reandroid/xml/base/Attribute;)V

    return-object v0
.end method

.method public bridge synthetic newAttribute()Lcom/reandroid/xml/XMLAttribute;
    .locals 0

    .line 28
    invoke-virtual {p0}, Lcom/reandroid/xml/StyleElement;->newAttribute()Lcom/reandroid/xml/StyleAttribute;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic newAttribute()Lcom/reandroid/xml/base/Attribute;
    .locals 0

    .line 28
    invoke-virtual {p0}, Lcom/reandroid/xml/StyleElement;->newAttribute()Lcom/reandroid/xml/StyleAttribute;

    move-result-object p0

    return-object p0
.end method

.method public newComment()Lcom/reandroid/xml/XMLComment;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public newElement()Lcom/reandroid/xml/StyleElement;
    .locals 1

    .line 200
    new-instance v0, Lcom/reandroid/xml/StyleElement;

    invoke-direct {v0}, Lcom/reandroid/xml/StyleElement;-><init>()V

    .line 201
    invoke-virtual {p0, v0}, Lcom/reandroid/xml/StyleElement;->add(Lcom/reandroid/xml/XMLNode;)Z

    return-object v0
.end method

.method public bridge synthetic newElement()Lcom/reandroid/xml/XMLElement;
    .locals 0

    .line 28
    invoke-virtual {p0}, Lcom/reandroid/xml/StyleElement;->newElement()Lcom/reandroid/xml/StyleElement;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic newElement()Lcom/reandroid/xml/base/Element;
    .locals 0

    .line 28
    invoke-virtual {p0}, Lcom/reandroid/xml/StyleElement;->newElement()Lcom/reandroid/xml/StyleElement;

    move-result-object p0

    return-object p0
.end method

.method public newText()Lcom/reandroid/xml/StyleText;
    .locals 1

    .line 206
    new-instance v0, Lcom/reandroid/xml/StyleText;

    invoke-direct {v0}, Lcom/reandroid/xml/StyleText;-><init>()V

    .line 207
    invoke-virtual {p0, v0}, Lcom/reandroid/xml/StyleElement;->add(Lcom/reandroid/xml/XMLNode;)Z

    return-object v0
.end method

.method public newText(Ljava/lang/String;)Lcom/reandroid/xml/StyleText;
    .locals 0

    .line 211
    invoke-virtual {p0}, Lcom/reandroid/xml/StyleElement;->newText()Lcom/reandroid/xml/StyleText;

    move-result-object p0

    .line 212
    invoke-virtual {p0, p1}, Lcom/reandroid/xml/StyleText;->setText(Ljava/lang/String;)V

    return-object p0
.end method

.method public bridge synthetic newText()Lcom/reandroid/xml/XMLText;
    .locals 0

    .line 28
    invoke-virtual {p0}, Lcom/reandroid/xml/StyleElement;->newText()Lcom/reandroid/xml/StyleText;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic newText(Ljava/lang/String;)Lcom/reandroid/xml/XMLText;
    .locals 0

    .line 28
    invoke-virtual {p0, p1}, Lcom/reandroid/xml/StyleElement;->newText(Ljava/lang/String;)Lcom/reandroid/xml/StyleText;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic newText()Lcom/reandroid/xml/base/Text;
    .locals 0

    .line 28
    invoke-virtual {p0}, Lcom/reandroid/xml/StyleElement;->newText()Lcom/reandroid/xml/StyleText;

    move-result-object p0

    return-object p0
.end method

.method public parse(Lorg/xmlpull/v1/XmlPullParser;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x2

    .line 175
    invoke-static {p1, v0}, Lcom/reandroid/xml/XMLUtil;->expectEvent(Lorg/xmlpull/v1/XmlPullParser;I)V

    .line 176
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/reandroid/xml/StyleElement;->setName(Ljava/lang/String;)V

    .line 177
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeCount()I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    .line 179
    invoke-virtual {p0}, Lcom/reandroid/xml/StyleElement;->newAttribute()Lcom/reandroid/xml/StyleAttribute;

    move-result-object v3

    invoke-interface {p1, v2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object v4

    .line 180
    invoke-interface {p1, v2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v5

    .line 179
    invoke-virtual {v3, v4, v5}, Lcom/reandroid/xml/StyleAttribute;->set(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/xml/StyleAttribute;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 182
    :cond_0
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v1

    :goto_1
    const/4 v2, 0x3

    if-eq v1, v2, :cond_3

    const/4 v3, 0x1

    if-eq v1, v3, :cond_3

    if-ne v1, v0, :cond_1

    .line 185
    invoke-virtual {p0}, Lcom/reandroid/xml/StyleElement;->newElement()Lcom/reandroid/xml/StyleElement;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/reandroid/xml/StyleElement;->parse(Lorg/xmlpull/v1/XmlPullParser;)V

    goto :goto_2

    .line 186
    :cond_1
    invoke-static {v1}, Lcom/reandroid/xml/XMLText;->isTextEvent(I)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 187
    invoke-virtual {p0}, Lcom/reandroid/xml/StyleElement;->newText()Lcom/reandroid/xml/StyleText;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/reandroid/xml/StyleText;->parse(Lorg/xmlpull/v1/XmlPullParser;)V

    goto :goto_2

    .line 189
    :cond_2
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    .line 191
    :goto_2
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v1

    goto :goto_1

    .line 193
    :cond_3
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result p0

    if-ne p0, v2, :cond_4

    .line 194
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    :cond_4
    return-void
.end method

.method startSerialize(Lorg/xmlpull/v1/XmlSerializer;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 163
    invoke-virtual {p0}, Lcom/reandroid/xml/StyleElement;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 164
    invoke-virtual {p0}, Lcom/reandroid/xml/StyleElement;->getAttributes()Ljava/util/Iterator;

    move-result-object p0

    .line 165
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 166
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/xml/StyleAttribute;

    invoke-virtual {v0, p1}, Lcom/reandroid/xml/StyleAttribute;->serialize(Lorg/xmlpull/v1/XmlSerializer;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public toElement()Lcom/reandroid/xml/StyleElement;
    .locals 0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 248
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/xml/StyleElement;->getFirstChar()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/xml/StyleElement;->getLastChar()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "] "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 249
    invoke-virtual {p0}, Lcom/reandroid/xml/StyleElement;->getTagString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method writeStyledText(Ljava/lang/Appendable;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 148
    invoke-virtual {p0}, Lcom/reandroid/xml/StyleElement;->iterator()Ljava/util/Iterator;

    move-result-object p0

    .line 149
    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 150
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/xml/XMLNode;

    .line 151
    instance-of v1, v0, Lcom/reandroid/xml/StyleText;

    if-eqz v1, :cond_1

    .line 152
    check-cast v0, Lcom/reandroid/xml/StyleText;

    .line 153
    invoke-virtual {v0, p1}, Lcom/reandroid/xml/StyleText;->writeStyledText(Ljava/lang/Appendable;)V

    goto :goto_0

    .line 154
    :cond_1
    instance-of v1, v0, Lcom/reandroid/xml/StyleElement;

    if-eqz v1, :cond_0

    .line 155
    check-cast v0, Lcom/reandroid/xml/StyleElement;

    .line 156
    invoke-virtual {v0, p1}, Lcom/reandroid/xml/StyleElement;->writeStyledText(Ljava/lang/Appendable;)V

    goto :goto_0

    :cond_2
    return-void
.end method
