.class public Lcom/reandroid/xml/StyleDocument;
.super Lcom/reandroid/xml/XMLDocument;
.source "StyleDocument.java"

# interfaces
.implements Lcom/reandroid/xml/SpanSet;
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/xml/XMLDocument;",
        "Lcom/reandroid/xml/SpanSet<",
        "Lcom/reandroid/xml/StyleElement;",
        ">;",
        "Ljava/lang/Comparable<",
        "Lcom/reandroid/xml/StyleDocument;",
        ">;"
    }
.end annotation


# static fields
.field private static final PARSER:Lorg/xmlpull/v1/XmlPullParser;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 175
    invoke-static {}, Lcom/reandroid/xml/XMLFactory;->newPullParser()Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v0

    sput-object v0, Lcom/reandroid/xml/StyleDocument;->PARSER:Lorg/xmlpull/v1/XmlPullParser;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 32
    invoke-direct {p0}, Lcom/reandroid/xml/XMLDocument;-><init>()V

    return-void
.end method

.method public static copyInner(Lcom/reandroid/xml/XMLElement;)Lcom/reandroid/xml/StyleDocument;
    .locals 3

    .line 148
    new-instance v0, Lcom/reandroid/xml/StyleDocument;

    invoke-direct {v0}, Lcom/reandroid/xml/StyleDocument;-><init>()V

    .line 149
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLElement;->iterator()Ljava/util/Iterator;

    move-result-object p0

    .line 150
    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 151
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/xml/XMLNode;

    .line 152
    instance-of v2, v1, Lcom/reandroid/xml/XMLElement;

    if-eqz v2, :cond_1

    .line 153
    invoke-virtual {v0}, Lcom/reandroid/xml/StyleDocument;->newElement()Lcom/reandroid/xml/StyleElement;

    move-result-object v2

    check-cast v1, Lcom/reandroid/xml/XMLElement;

    invoke-virtual {v2, v1}, Lcom/reandroid/xml/StyleElement;->copyFrom(Lcom/reandroid/xml/XMLElement;)V

    goto :goto_0

    .line 154
    :cond_1
    instance-of v2, v1, Lcom/reandroid/xml/XMLText;

    if-eqz v2, :cond_0

    .line 155
    check-cast v1, Lcom/reandroid/xml/XMLText;

    .line 156
    invoke-virtual {v1}, Lcom/reandroid/xml/XMLText;->getText()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/xml/StyleDocument;->newText(Ljava/lang/String;)Lcom/reandroid/xml/StyleText;

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method public static create(Ljava/lang/String;)Lcom/reandroid/xml/StyleDocument;
    .locals 0

    .line 169
    :try_start_0
    invoke-static {p0}, Lcom/reandroid/xml/StyleDocument;->parseStyledString(Ljava/lang/String;)Lcom/reandroid/xml/StyleDocument;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static parseNext(Lorg/xmlpull/v1/XmlPullParser;)Lcom/reandroid/xml/StyleDocument;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 143
    new-instance v0, Lcom/reandroid/xml/StyleDocument;

    invoke-direct {v0}, Lcom/reandroid/xml/StyleDocument;-><init>()V

    .line 144
    invoke-virtual {v0, p0}, Lcom/reandroid/xml/StyleDocument;->parseInner(Lorg/xmlpull/v1/XmlPullParser;)V

    return-object v0
.end method

.method public static parseStyledString(Ljava/lang/String;)Lcom/reandroid/xml/StyleDocument;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 163
    new-instance v0, Lcom/reandroid/xml/StyleDocument;

    invoke-direct {v0}, Lcom/reandroid/xml/StyleDocument;-><init>()V

    .line 164
    invoke-virtual {v0, p0}, Lcom/reandroid/xml/StyleDocument;->parseString(Ljava/lang/String;)V

    return-object v0
.end method


# virtual methods
.method public compareTo(Lcom/reandroid/xml/StyleDocument;)I
    .locals 0

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return p0

    .line 103
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/xml/StyleDocument;->getStyledString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/xml/StyleDocument;->getStyledString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 28
    check-cast p1, Lcom/reandroid/xml/StyleDocument;

    invoke-virtual {p0, p1}, Lcom/reandroid/xml/StyleDocument;->compareTo(Lcom/reandroid/xml/StyleDocument;)I

    move-result p0

    return p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 1

    if-ne p1, p0, :cond_0

    const/4 p0, 0x1

    return p0

    .line 114
    :cond_0
    instance-of v0, p1, Lcom/reandroid/xml/StyleDocument;

    if-nez v0, :cond_1

    const/4 p0, 0x0

    return p0

    .line 117
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/xml/StyleDocument;->getXml()Ljava/lang/String;

    move-result-object p0

    check-cast p1, Lcom/reandroid/xml/StyleDocument;

    invoke-virtual {p1}, Lcom/reandroid/xml/StyleDocument;->getXml()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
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

    .line 39
    const-class v0, Lcom/reandroid/xml/StyleElement;

    invoke-virtual {p0, v0}, Lcom/reandroid/xml/StyleDocument;->iterator(Ljava/lang/Class;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getHtml()Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    .line 58
    invoke-virtual {p0, v0, v0}, Lcom/reandroid/xml/StyleDocument;->getText(ZZ)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getSpans()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/xml/StyleElement;",
            ">;"
        }
    .end annotation

    .line 44
    invoke-virtual {p0}, Lcom/reandroid/xml/StyleDocument;->recursiveNodes()Ljava/util/Iterator;

    move-result-object p0

    const-class v0, Lcom/reandroid/xml/StyleElement;

    invoke-static {p0, v0}, Lcom/reandroid/utils/collection/InstanceIterator;->of(Ljava/util/Iterator;Ljava/lang/Class;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getStyleTexts()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/xml/StyleText;",
            ">;"
        }
    .end annotation

    .line 48
    invoke-virtual {p0}, Lcom/reandroid/xml/StyleDocument;->recursiveNodes()Ljava/util/Iterator;

    move-result-object p0

    const-class v0, Lcom/reandroid/xml/StyleText;

    invoke-static {p0, v0}, Lcom/reandroid/utils/collection/InstanceIterator;->of(Ljava/util/Iterator;Ljava/lang/Class;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getStyledString()Ljava/lang/String;
    .locals 1

    .line 64
    new-instance v0, Ljava/io/StringWriter;

    invoke-direct {v0}, Ljava/io/StringWriter;-><init>()V

    .line 66
    :try_start_0
    invoke-virtual {p0, v0}, Lcom/reandroid/xml/StyleDocument;->writeStyledText(Ljava/lang/Appendable;)V

    .line 67
    invoke-virtual {v0}, Ljava/io/StringWriter;->flush()V

    .line 68
    invoke-virtual {v0}, Ljava/io/StringWriter;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 71
    :catch_0
    invoke-virtual {v0}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getText(ZZ)Ljava/lang/String;
    .locals 0

    .line 61
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/xml/StyleDocument;->toText(ZZ)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getXml()Ljava/lang/String;
    .locals 2

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 52
    invoke-virtual {p0, v0, v1}, Lcom/reandroid/xml/StyleDocument;->toText(ZZ)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getXml(Z)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x1

    .line 55
    invoke-virtual {p0, v0, p1}, Lcom/reandroid/xml/StyleDocument;->toText(ZZ)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public hasElements()Z
    .locals 0

    .line 36
    invoke-virtual {p0}, Lcom/reandroid/xml/StyleDocument;->getElements()Ljava/util/Iterator;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p0

    return p0
.end method

.method public hashCode()I
    .locals 0

    .line 107
    invoke-virtual {p0}, Lcom/reandroid/xml/StyleDocument;->getXml()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result p0

    return p0
.end method

.method public newComment()Lcom/reandroid/xml/XMLComment;
    .locals 3

    .line 138
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Can not create comment at style document: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 139
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public newElement()Lcom/reandroid/xml/StyleElement;
    .locals 1

    .line 122
    new-instance v0, Lcom/reandroid/xml/StyleElement;

    invoke-direct {v0}, Lcom/reandroid/xml/StyleElement;-><init>()V

    .line 123
    invoke-virtual {p0, v0}, Lcom/reandroid/xml/StyleDocument;->add(Lcom/reandroid/xml/XMLNode;)Z

    return-object v0
.end method

.method public bridge synthetic newElement()Lcom/reandroid/xml/XMLElement;
    .locals 0

    .line 28
    invoke-virtual {p0}, Lcom/reandroid/xml/StyleDocument;->newElement()Lcom/reandroid/xml/StyleElement;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic newElement()Lcom/reandroid/xml/base/Element;
    .locals 0

    .line 28
    invoke-virtual {p0}, Lcom/reandroid/xml/StyleDocument;->newElement()Lcom/reandroid/xml/StyleElement;

    move-result-object p0

    return-object p0
.end method

.method public newText()Lcom/reandroid/xml/StyleText;
    .locals 1

    .line 128
    new-instance v0, Lcom/reandroid/xml/StyleText;

    invoke-direct {v0}, Lcom/reandroid/xml/StyleText;-><init>()V

    .line 129
    invoke-virtual {p0, v0}, Lcom/reandroid/xml/StyleDocument;->add(Lcom/reandroid/xml/XMLNode;)Z

    return-object v0
.end method

.method public newText(Ljava/lang/String;)Lcom/reandroid/xml/StyleText;
    .locals 0

    .line 134
    invoke-super {p0, p1}, Lcom/reandroid/xml/XMLDocument;->newText(Ljava/lang/String;)Lcom/reandroid/xml/XMLText;

    move-result-object p0

    check-cast p0, Lcom/reandroid/xml/StyleText;

    return-object p0
.end method

.method public bridge synthetic newText()Lcom/reandroid/xml/XMLText;
    .locals 0

    .line 28
    invoke-virtual {p0}, Lcom/reandroid/xml/StyleDocument;->newText()Lcom/reandroid/xml/StyleText;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic newText(Ljava/lang/String;)Lcom/reandroid/xml/XMLText;
    .locals 0

    .line 28
    invoke-virtual {p0, p1}, Lcom/reandroid/xml/StyleDocument;->newText(Ljava/lang/String;)Lcom/reandroid/xml/StyleText;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic newText()Lcom/reandroid/xml/base/Text;
    .locals 0

    .line 28
    invoke-virtual {p0}, Lcom/reandroid/xml/StyleDocument;->newText()Lcom/reandroid/xml/StyleText;

    move-result-object p0

    return-object p0
.end method

.method public parseString(Ljava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "<parser>"

    .line 87
    sget-object v1, Lcom/reandroid/xml/StyleDocument;->PARSER:Lorg/xmlpull/v1/XmlPullParser;

    monitor-enter v1

    .line 88
    :try_start_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "</parser>"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 90
    new-instance v0, Ljava/io/StringReader;

    invoke-direct {v0, p1}, Ljava/io/StringReader;-><init>(Ljava/lang/String;)V

    invoke-interface {v1, v0}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/Reader;)V

    const/4 p1, 0x1

    .line 91
    invoke-static {v1, p1}, Lcom/reandroid/xml/XMLUtil;->setFeatureRelaxed(Lorg/xmlpull/v1/XmlPullParser;Z)V

    .line 92
    invoke-static {v1}, Lcom/reandroid/xml/XMLUtil;->ensureStartTag(Lorg/xmlpull/v1/XmlPullParser;)I

    .line 93
    invoke-interface {v1}, Lorg/xmlpull/v1/XmlPullParser;->nextToken()I

    .line 94
    invoke-virtual {p0, v1}, Lcom/reandroid/xml/StyleDocument;->parseInner(Lorg/xmlpull/v1/XmlPullParser;)V

    .line 95
    invoke-static {v1}, Lcom/reandroid/utils/io/IOUtil;->close(Ljava/lang/Object;)V

    .line 96
    monitor-exit v1

    return-void

    :goto_0
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :catchall_0
    move-exception p0

    goto :goto_0
.end method

.method writeStyledText(Ljava/lang/Appendable;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 74
    invoke-virtual {p0}, Lcom/reandroid/xml/StyleDocument;->iterator()Ljava/util/Iterator;

    move-result-object p0

    .line 75
    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 76
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/xml/XMLNode;

    .line 77
    instance-of v1, v0, Lcom/reandroid/xml/StyleText;

    if-eqz v1, :cond_1

    .line 78
    check-cast v0, Lcom/reandroid/xml/StyleText;

    .line 79
    invoke-virtual {v0, p1}, Lcom/reandroid/xml/StyleText;->writeStyledText(Ljava/lang/Appendable;)V

    goto :goto_0

    .line 80
    :cond_1
    instance-of v1, v0, Lcom/reandroid/xml/StyleElement;

    if-eqz v1, :cond_0

    .line 81
    check-cast v0, Lcom/reandroid/xml/StyleElement;

    .line 82
    invoke-virtual {v0, p1}, Lcom/reandroid/xml/StyleElement;->writeStyledText(Ljava/lang/Appendable;)V

    goto :goto_0

    :cond_2
    return-void
.end method
