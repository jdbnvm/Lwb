.class public Lcom/reandroid/xml/XMLText;
.super Lcom/reandroid/xml/XMLNode;
.source "XMLText.java"

# interfaces
.implements Lcom/reandroid/xml/base/Text;


# instance fields
.field private text:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    .line 34
    invoke-direct {p0, v0}, Lcom/reandroid/xml/XMLText;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 30
    invoke-direct {p0}, Lcom/reandroid/xml/XMLNode;-><init>()V

    .line 31
    iput-object p1, p0, Lcom/reandroid/xml/XMLText;->text:Ljava/lang/String;

    return-void
.end method

.method private static isEmptyOrNewlineBlank(Ljava/lang/String;)Z
    .locals 2

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    .line 116
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_1

    return v1

    :cond_1
    const/16 v0, 0xa

    .line 119
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-gez v0, :cond_2

    return v1

    .line 122
    :cond_2
    invoke-static {p0}, Lcom/reandroid/utils/StringsUtil;->isBlank(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static isTextEvent(I)Z
    .locals 1

    const/4 v0, 0x4

    if-eq p0, v0, :cond_0

    const/4 v0, 0x6

    if-eq p0, v0, :cond_0

    const/4 v0, 0x7

    if-eq p0, v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method


# virtual methods
.method public appendText(C)V
    .locals 0

    if-nez p1, :cond_0

    return-void

    .line 59
    :cond_0
    invoke-static {p1}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/xml/XMLText;->appendText(Ljava/lang/String;)V

    return-void
.end method

.method public appendText(Ljava/lang/String;)V
    .locals 2

    if-nez p1, :cond_0

    return-void

    .line 65
    :cond_0
    iget-object v0, p0, Lcom/reandroid/xml/XMLText;->text:Ljava/lang/String;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_1

    .line 69
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/reandroid/xml/XMLText;->text:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/reandroid/xml/XMLText;->text:Ljava/lang/String;

    return-void

    .line 66
    :cond_1
    iput-object p1, p0, Lcom/reandroid/xml/XMLText;->text:Ljava/lang/String;

    return-void
.end method

.method public bridge synthetic getParentNode()Lcom/reandroid/xml/XMLNode;
    .locals 0

    .line 26
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLText;->getParentNode()Lcom/reandroid/xml/XMLNodeTree;

    move-result-object p0

    return-object p0
.end method

.method public getParentNode()Lcom/reandroid/xml/XMLNodeTree;
    .locals 0

    .line 39
    invoke-super {p0}, Lcom/reandroid/xml/XMLNode;->getParentNode()Lcom/reandroid/xml/XMLNode;

    move-result-object p0

    check-cast p0, Lcom/reandroid/xml/XMLNodeTree;

    return-object p0
.end method

.method public bridge synthetic getParentNode()Lcom/reandroid/xml/base/Node;
    .locals 0

    .line 26
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLText;->getParentNode()Lcom/reandroid/xml/XMLNodeTree;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getParentNode()Lcom/reandroid/xml/base/NodeTree;
    .locals 0

    .line 26
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLText;->getParentNode()Lcom/reandroid/xml/XMLNodeTree;

    move-result-object p0

    return-object p0
.end method

.method public getText()Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    .line 43
    invoke-virtual {p0, v0}, Lcom/reandroid/xml/XMLText;->getText(Z)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getText(Z)Ljava/lang/String;
    .locals 0

    .line 49
    iget-object p0, p0, Lcom/reandroid/xml/XMLText;->text:Ljava/lang/String;

    if-eqz p1, :cond_0

    .line 47
    invoke-static {p0}, Lcom/reandroid/xml/XMLUtil;->escapeXmlChars(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :cond_0
    return-object p0
.end method

.method public isBlank()Z
    .locals 0

    .line 100
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLText;->getText()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/StringsUtil;->isBlank(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public isIndent()Z
    .locals 0

    .line 96
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLText;->getText()Ljava/lang/String;

    move-result-object p0

    .line 97
    invoke-static {p0}, Lcom/reandroid/xml/XMLText;->isEmptyOrNewlineBlank(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public parse(Lorg/xmlpull/v1/XmlPullParser;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 77
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v0

    .line 78
    invoke-static {v0}, Lcom/reandroid/xml/XMLText;->isTextEvent(I)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 82
    :goto_0
    invoke-static {v0}, Lcom/reandroid/xml/XMLText;->isTextEvent(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 83
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/xml/XMLText;->appendText(Ljava/lang/String;)V

    .line 84
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->nextToken()I

    move-result v0

    goto :goto_0

    :cond_0
    return-void

    .line 79
    :cond_1
    new-instance p0, Lorg/xmlpull/v1/XmlPullParserException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "Not TEXT event: "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 80
    invoke-static {v0}, Lcom/reandroid/xml/XMLUtil;->toEventName(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public serialize(Lorg/xmlpull/v1/XmlSerializer;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 73
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLText;->getText()Ljava/lang/String;

    move-result-object p0

    invoke-interface {p1, p0}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    return-void
.end method

.method public setText(Ljava/lang/String;)V
    .locals 0

    .line 52
    iput-object p1, p0, Lcom/reandroid/xml/XMLText;->text:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 105
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLText;->getText()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method write(Ljava/lang/Appendable;ZZ)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 89
    invoke-virtual {p0, p3}, Lcom/reandroid/xml/XMLText;->getText(Z)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 91
    invoke-interface {p1, p0}, Ljava/lang/Appendable;->append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;

    :cond_0
    return-void
.end method
