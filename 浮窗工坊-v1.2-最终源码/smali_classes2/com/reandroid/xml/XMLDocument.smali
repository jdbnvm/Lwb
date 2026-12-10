.class public Lcom/reandroid/xml/XMLDocument;
.super Lcom/reandroid/xml/XMLNodeTree;
.source "XMLDocument.java"

# interfaces
.implements Lcom/reandroid/xml/base/Document;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/xml/XMLNodeTree;",
        "Lcom/reandroid/xml/base/Document<",
        "Lcom/reandroid/xml/XMLElement;",
        ">;"
    }
.end annotation


# instance fields
.field private final declaration:Lcom/reandroid/xml/XMLDocDeclaration;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 37
    invoke-direct {p0}, Lcom/reandroid/xml/XMLNodeTree;-><init>()V

    .line 38
    new-instance v0, Lcom/reandroid/xml/XMLDocDeclaration;

    invoke-direct {v0}, Lcom/reandroid/xml/XMLDocDeclaration;-><init>()V

    iput-object v0, p0, Lcom/reandroid/xml/XMLDocument;->declaration:Lcom/reandroid/xml/XMLDocDeclaration;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    .line 32
    invoke-direct {p0}, Lcom/reandroid/xml/XMLDocument;-><init>()V

    .line 33
    new-instance v0, Lcom/reandroid/xml/XMLElement;

    invoke-direct {v0, p1}, Lcom/reandroid/xml/XMLElement;-><init>(Ljava/lang/String;)V

    .line 34
    invoke-virtual {p0, v0}, Lcom/reandroid/xml/XMLDocument;->setDocumentElement(Lcom/reandroid/xml/XMLElement;)V

    return-void
.end method

.method public static load(Ljava/io/File;)Lcom/reandroid/xml/XMLDocument;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 144
    new-instance v0, Lcom/reandroid/xml/XMLDocument;

    invoke-direct {v0}, Lcom/reandroid/xml/XMLDocument;-><init>()V

    .line 145
    invoke-static {p0}, Lcom/reandroid/xml/XMLFactory;->newPullParser(Ljava/io/File;)Lorg/xmlpull/v1/XmlPullParser;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/reandroid/xml/XMLDocument;->parse(Lorg/xmlpull/v1/XmlPullParser;)V

    return-object v0
.end method

.method public static load(Ljava/io/InputStream;)Lcom/reandroid/xml/XMLDocument;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 139
    new-instance v0, Lcom/reandroid/xml/XMLDocument;

    invoke-direct {v0}, Lcom/reandroid/xml/XMLDocument;-><init>()V

    .line 140
    invoke-static {p0}, Lcom/reandroid/xml/XMLFactory;->newPullParser(Ljava/io/InputStream;)Lorg/xmlpull/v1/XmlPullParser;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/reandroid/xml/XMLDocument;->parse(Lorg/xmlpull/v1/XmlPullParser;)V

    return-object v0
.end method

.method public static load(Ljava/lang/String;)Lcom/reandroid/xml/XMLDocument;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 134
    new-instance v0, Lcom/reandroid/xml/XMLDocument;

    invoke-direct {v0}, Lcom/reandroid/xml/XMLDocument;-><init>()V

    .line 135
    invoke-static {p0}, Lcom/reandroid/xml/XMLFactory;->newPullParser(Ljava/lang/String;)Lorg/xmlpull/v1/XmlPullParser;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/reandroid/xml/XMLDocument;->parse(Lorg/xmlpull/v1/XmlPullParser;)V

    return-object v0
.end method


# virtual methods
.method endSerialize(Lorg/xmlpull/v1/XmlSerializer;)V
    .locals 0

    .line 114
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLDocument;->getDeclaration()Lcom/reandroid/xml/XMLDocDeclaration;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/xml/XMLDocDeclaration;->isValid()Z

    move-result p0

    if-eqz p0, :cond_0

    .line 116
    :try_start_0
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlSerializer;->endDocument()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 118
    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V

    :cond_0
    return-void
.end method

.method public getDeclaration()Lcom/reandroid/xml/XMLDocDeclaration;
    .locals 0

    .line 50
    iget-object p0, p0, Lcom/reandroid/xml/XMLDocument;->declaration:Lcom/reandroid/xml/XMLDocDeclaration;

    return-object p0
.end method

.method public getDocType()Lcom/reandroid/xml/XMLDocType;
    .locals 1

    .line 84
    const-class v0, Lcom/reandroid/xml/XMLDocType;

    invoke-virtual {p0, v0}, Lcom/reandroid/xml/XMLDocument;->iterator(Ljava/lang/Class;)Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/collection/CollectionUtil;->getFirst(Ljava/util/Iterator;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/xml/XMLDocType;

    return-object p0
.end method

.method public getDocumentElement()Lcom/reandroid/xml/XMLElement;
    .locals 1

    .line 42
    const-class v0, Lcom/reandroid/xml/XMLElement;

    invoke-virtual {p0, v0}, Lcom/reandroid/xml/XMLDocument;->iterator(Ljava/lang/Class;)Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/collection/CollectionUtil;->getFirst(Ljava/util/Iterator;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/xml/XMLElement;

    return-object p0
.end method

.method public bridge synthetic getDocumentElement()Lcom/reandroid/xml/base/Element;
    .locals 0

    .line 27
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLDocument;->getDocumentElement()Lcom/reandroid/xml/XMLElement;

    move-result-object p0

    return-object p0
.end method

.method public getOrCreateDocType()Lcom/reandroid/xml/XMLDocType;
    .locals 2

    .line 87
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLDocument;->getDocType()Lcom/reandroid/xml/XMLDocType;

    move-result-object v0

    if-nez v0, :cond_0

    .line 89
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLDocument;->newDocType()Lcom/reandroid/xml/XMLDocType;

    move-result-object v0

    const/4 v1, 0x0

    .line 90
    invoke-virtual {p0, v0, v1}, Lcom/reandroid/xml/XMLDocument;->move(Ljava/lang/Object;I)V

    :cond_0
    return-object v0
.end method

.method public newComment()Lcom/reandroid/xml/XMLComment;
    .locals 1

    .line 78
    new-instance v0, Lcom/reandroid/xml/XMLComment;

    invoke-direct {v0}, Lcom/reandroid/xml/XMLComment;-><init>()V

    .line 79
    invoke-virtual {p0, v0}, Lcom/reandroid/xml/XMLDocument;->add(Lcom/reandroid/xml/XMLNode;)Z

    return-object v0
.end method

.method public newElement()Lcom/reandroid/xml/XMLElement;
    .locals 1

    .line 62
    new-instance v0, Lcom/reandroid/xml/XMLElement;

    invoke-direct {v0}, Lcom/reandroid/xml/XMLElement;-><init>()V

    .line 63
    invoke-virtual {p0, v0}, Lcom/reandroid/xml/XMLDocument;->add(Lcom/reandroid/xml/XMLNode;)Z

    return-object v0
.end method

.method public bridge synthetic newElement()Lcom/reandroid/xml/base/Element;
    .locals 0

    .line 27
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLDocument;->newElement()Lcom/reandroid/xml/XMLElement;

    move-result-object p0

    return-object p0
.end method

.method public newText()Lcom/reandroid/xml/XMLText;
    .locals 1

    .line 68
    new-instance v0, Lcom/reandroid/xml/XMLText;

    invoke-direct {v0}, Lcom/reandroid/xml/XMLText;-><init>()V

    .line 69
    invoke-virtual {p0, v0}, Lcom/reandroid/xml/XMLDocument;->add(Lcom/reandroid/xml/XMLNode;)Z

    return-object v0
.end method

.method public newText(Ljava/lang/String;)Lcom/reandroid/xml/XMLText;
    .locals 0

    .line 74
    invoke-super {p0, p1}, Lcom/reandroid/xml/XMLNodeTree;->newText(Ljava/lang/String;)Lcom/reandroid/xml/XMLText;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic newText()Lcom/reandroid/xml/base/Text;
    .locals 0

    .line 27
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLDocument;->newText()Lcom/reandroid/xml/XMLText;

    move-result-object p0

    return-object p0
.end method

.method protected onEndParse(Lorg/xmlpull/v1/XmlPullParser;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    return-void
.end method

.method protected onStartParse(Lorg/xmlpull/v1/XmlPullParser;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 97
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v0

    if-nez v0, :cond_0

    .line 99
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLDocument;->clear()V

    .line 100
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLDocument;->getDeclaration()Lcom/reandroid/xml/XMLDocDeclaration;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/xml/XMLDocDeclaration;->parse(Lorg/xmlpull/v1/XmlPullParser;)V

    return-void

    .line 101
    :cond_0
    invoke-static {p1}, Lcom/reandroid/xml/XMLUtil;->hasFeatureRelaxed(Lorg/xmlpull/v1/XmlPullParser;)Z

    move-result p0

    if-nez p0, :cond_1

    const/4 p0, 0x0

    .line 102
    invoke-static {p1, p0}, Lcom/reandroid/xml/XMLUtil;->expectEvent(Lorg/xmlpull/v1/XmlPullParser;I)V

    :cond_1
    return-void
.end method

.method public setDocumentElement(Lcom/reandroid/xml/XMLElement;)V
    .locals 0

    .line 45
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLDocument;->clear()V

    .line 46
    invoke-virtual {p0, p1}, Lcom/reandroid/xml/XMLDocument;->add(Lcom/reandroid/xml/XMLNode;)Z

    return-void
.end method

.method public setEncoding(Ljava/lang/String;)V
    .locals 0

    .line 54
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLDocument;->getDeclaration()Lcom/reandroid/xml/XMLDocDeclaration;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/xml/XMLDocDeclaration;->encoding(Ljava/lang/String;)V

    return-void
.end method

.method public setStandalone(Ljava/lang/Boolean;)V
    .locals 0

    .line 57
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLDocument;->getDeclaration()Lcom/reandroid/xml/XMLDocDeclaration;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/xml/XMLDocDeclaration;->standalone(Ljava/lang/Boolean;)V

    return-void
.end method

.method startSerialize(Lorg/xmlpull/v1/XmlSerializer;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 110
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLDocument;->getDeclaration()Lcom/reandroid/xml/XMLDocDeclaration;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/xml/XMLDocDeclaration;->serialize(Lorg/xmlpull/v1/XmlSerializer;)V

    return-void
.end method

.method write(Ljava/lang/Appendable;ZZ)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 124
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLDocument;->getDeclaration()Lcom/reandroid/xml/XMLDocDeclaration;

    move-result-object v0

    .line 125
    invoke-virtual {v0}, Lcom/reandroid/xml/XMLDocDeclaration;->isValid()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 126
    invoke-virtual {v0}, Lcom/reandroid/xml/XMLDocDeclaration;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/lang/Appendable;->append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;

    .line 128
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLDocument;->iterator()Ljava/util/Iterator;

    move-result-object p0

    .line 129
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 130
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/xml/XMLNode;

    invoke-virtual {v0, p1, p2, p3}, Lcom/reandroid/xml/XMLNode;->write(Ljava/lang/Appendable;ZZ)V

    goto :goto_0

    :cond_1
    return-void
.end method
