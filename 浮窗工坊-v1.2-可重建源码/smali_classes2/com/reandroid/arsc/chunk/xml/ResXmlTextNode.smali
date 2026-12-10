.class public Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;
.super Lcom/reandroid/arsc/chunk/xml/ResXmlNode;
.source "ResXmlTextNode.java"

# interfaces
.implements Lcom/reandroid/xml/base/Text;


# instance fields
.field private mIndentText:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 41
    new-instance v0, Lcom/reandroid/arsc/chunk/xml/ResXmlTextChunk;

    invoke-direct {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextChunk;-><init>()V

    invoke-direct {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNode;-><init>(Lcom/reandroid/arsc/base/Block;)V

    return-void
.end method

.method private static isIndent(Ljava/lang/String;)Z
    .locals 5

    const/4 v0, 0x1

    if-nez p0, :cond_0

    return v0

    .line 277
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_1

    return v0

    :cond_1
    const/4 v2, 0x0

    .line 281
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0xa

    if-eq v3, v4, :cond_2

    return v2

    :cond_2
    move v3, v0

    :goto_0
    if-ge v3, v1, :cond_4

    .line 285
    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {v4}, Lcom/reandroid/utils/StringsUtil;->isWhiteSpace(C)Z

    move-result v4

    if-nez v4, :cond_3

    return v2

    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_4
    return v0
.end method

.method private isNextElement()Z
    .locals 1

    .line 77
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;->getParentNode()Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 79
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;->getIndex()I

    move-result p0

    add-int/lit8 p0, p0, 0x1

    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;->get(I)Lcom/reandroid/arsc/chunk/xml/ResXmlNode;

    move-result-object p0

    instance-of p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public append(Ljava/lang/String;)V
    .locals 2

    .line 134
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;->getText()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 135
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_1

    .line 136
    :cond_0
    iget-object v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;->mIndentText:Ljava/lang/String;

    :cond_1
    if-nez v0, :cond_2

    .line 138
    invoke-static {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;->isIndent(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 139
    iput-object p1, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;->mIndentText:Ljava/lang/String;

    return-void

    .line 143
    :cond_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 145
    :cond_3
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;->setText(Ljava/lang/String;)V

    return-void
.end method

.method autoSetLineNumber(I)I
    .locals 3

    .line 63
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;->isComment()Z

    move-result v0

    if-eqz v0, :cond_0

    add-int/lit8 v0, p1, 0x1

    goto :goto_0

    .line 66
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;->getText()Ljava/lang/String;

    move-result-object v0

    .line 67
    invoke-static {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;->isIndent(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;->isNextElement()Z

    move-result v1

    if-eqz v1, :cond_1

    add-int/lit8 v0, p1, 0x1

    move v2, v0

    move v0, p1

    move p1, v2

    goto :goto_0

    :cond_1
    const/16 v1, 0xa

    .line 70
    invoke-static {v0, v1}, Lcom/reandroid/utils/StringsUtil;->countChar(Ljava/lang/String;C)I

    move-result v0

    add-int/2addr v0, p1

    .line 73
    :goto_0
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;->setLineNumber(I)V

    return v0
.end method

.method public bridge synthetic fromJson(Lcom/reandroid/json/JSONItem;)V
    .locals 0

    .line 36
    check-cast p1, Lcom/reandroid/json/JSONObject;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;->fromJson(Lcom/reandroid/json/JSONObject;)V

    return-void
.end method

.method public fromJson(Lcom/reandroid/json/JSONObject;)V
    .locals 2

    .line 260
    sget-object v0, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;->JSON_value:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Lcom/reandroid/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;->setText(Ljava/lang/String;)V

    .line 261
    sget-object v0, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;->JSON_comment:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Lcom/reandroid/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;->setComment(Ljava/lang/String;)V

    .line 262
    sget-object v0, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;->JSON_line:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/reandroid/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;->setLineNumber(I)V

    return-void
.end method

.method bridge synthetic getChunk()Lcom/reandroid/arsc/base/Block;
    .locals 0

    .line 36
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;->getChunk()Lcom/reandroid/arsc/chunk/xml/ResXmlTextChunk;

    move-result-object p0

    return-object p0
.end method

.method getChunk()Lcom/reandroid/arsc/chunk/xml/ResXmlTextChunk;
    .locals 0

    .line 53
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNode;->getChunk()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/chunk/xml/ResXmlTextChunk;

    return-object p0
.end method

.method public getComment()Ljava/lang/String;
    .locals 0

    .line 84
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;->getChunk()Lcom/reandroid/arsc/chunk/xml/ResXmlTextChunk;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextChunk;->getComment()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getEndLineNumber()I
    .locals 2

    .line 113
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;->getStartLineNumber()I

    move-result v0

    .line 114
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;->isIndent()Z

    move-result v1

    if-nez v1, :cond_0

    .line 115
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;->getText()Ljava/lang/String;

    move-result-object p0

    const/16 v1, 0xa

    invoke-static {p0, v1}, Lcom/reandroid/utils/StringsUtil;->countChar(Ljava/lang/String;C)I

    move-result p0

    add-int/2addr v0, p0

    :cond_0
    return v0
.end method

.method public bridge synthetic getParentNode()Lcom/reandroid/arsc/chunk/xml/ResXmlNode;
    .locals 0

    .line 36
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;->getParentNode()Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;

    move-result-object p0

    return-object p0
.end method

.method public getParentNode()Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;
    .locals 0

    .line 104
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNode;->getParentNode()Lcom/reandroid/arsc/chunk/xml/ResXmlNode;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;

    return-object p0
.end method

.method public bridge synthetic getParentNode()Lcom/reandroid/xml/base/Node;
    .locals 0

    .line 36
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;->getParentNode()Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getParentNode()Lcom/reandroid/xml/base/NodeTree;
    .locals 0

    .line 36
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;->getParentNode()Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;

    move-result-object p0

    return-object p0
.end method

.method getParserEvents()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/chunk/xml/ResXmlEvent;",
            ">;"
        }
    .end annotation

    .line 92
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;->isComment()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 93
    invoke-static {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEvent;->comment(Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;)Lcom/reandroid/arsc/chunk/xml/ResXmlEvent;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/collection/SingleIterator;->of(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0

    .line 95
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;->hasComment()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 96
    invoke-static {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEvent;->comment(Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;)Lcom/reandroid/arsc/chunk/xml/ResXmlEvent;

    move-result-object v0

    .line 97
    invoke-static {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEvent;->text(Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;)Lcom/reandroid/arsc/chunk/xml/ResXmlEvent;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/collection/SingleIterator;->of(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object p0

    .line 96
    invoke-static {v0, p0}, Lcom/reandroid/utils/collection/CombiningIterator;->singleOne(Ljava/lang/Object;Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0

    .line 99
    :cond_1
    invoke-static {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEvent;->text(Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;)Lcom/reandroid/arsc/chunk/xml/ResXmlEvent;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/collection/SingleIterator;->of(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getStartLineNumber()I
    .locals 0

    .line 109
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;->getChunk()Lcom/reandroid/arsc/chunk/xml/ResXmlTextChunk;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextChunk;->getLineNumber()I

    move-result p0

    return p0
.end method

.method public getText()Ljava/lang/String;
    .locals 0

    .line 126
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;->getChunk()Lcom/reandroid/arsc/chunk/xml/ResXmlTextChunk;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextChunk;->getText()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public hasComment()Z
    .locals 0

    .line 237
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;->getComment()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/StringsUtil;->isEmpty(Ljava/lang/String;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public isBlank()Z
    .locals 0

    .line 48
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;->getText()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/StringsUtil;->isBlank(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public isComment()Z
    .locals 1

    .line 234
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;->hasComment()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isEmpty()Z
    .locals 0

    .line 45
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;->getText()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/StringsUtil;->isEmpty(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public isIndent()Z
    .locals 1

    .line 57
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;->hasComment()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;->getText()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;->isIndent(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isNull()Z
    .locals 0

    .line 150
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;->getChunk()Lcom/reandroid/arsc/chunk/xml/ResXmlTextChunk;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextChunk;->isNull()Z

    move-result p0

    return p0
.end method

.method public isText()Z
    .locals 0

    .line 231
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;->isComment()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method linkStringReferences()V
    .locals 0

    .line 167
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;->getChunk()Lcom/reandroid/arsc/chunk/xml/ResXmlTextChunk;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextChunk;->linkStringReferences()V

    return-void
.end method

.method public merge(Lcom/reandroid/arsc/chunk/xml/ResXmlNode;)V
    .locals 1

    if-ne p1, p0, :cond_0

    return-void

    .line 219
    :cond_0
    check-cast p1, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;

    .line 220
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;->getText()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;->setText(Ljava/lang/String;)V

    .line 221
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;->getComment()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;->setComment(Ljava/lang/String;)V

    .line 222
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;->getLineNumber()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;->setLineNumber(I)V

    return-void
.end method

.method public mergeWithName(Lcom/reandroid/arsc/refactor/ResourceMergeOption;Lcom/reandroid/arsc/chunk/xml/ResXmlNode;)V
    .locals 0

    .line 226
    invoke-virtual {p0, p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;->merge(Lcom/reandroid/arsc/chunk/xml/ResXmlNode;)V

    return-void
.end method

.method nodeTypeName()Ljava/lang/String;
    .locals 0

    .line 242
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;->isComment()Z

    move-result p0

    if-eqz p0, :cond_0

    .line 243
    sget-object p0, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;->JSON_node_type_comment:Ljava/lang/String;

    return-object p0

    .line 245
    :cond_0
    sget-object p0, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;->JSON_node_type_text:Ljava/lang/String;

    return-object p0
.end method

.method onPreRemove()V
    .locals 0

    .line 163
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;->getChunk()Lcom/reandroid/arsc/chunk/xml/ResXmlTextChunk;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextChunk;->onPreRemove()V

    return-void
.end method

.method public parse(Lorg/xmlpull/v1/XmlPullParser;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 183
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getLineNumber()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;->setLineNumber(I)V

    .line 185
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v0

    const/16 v1, 0x9

    if-ne v0, v1, :cond_0

    .line 186
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;->setComment(Ljava/lang/String;)V

    .line 187
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->nextToken()I

    return-void

    .line 189
    :cond_0
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v0

    invoke-static {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;->isTextEvent(I)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 195
    :goto_0
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v0

    invoke-static {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;->isTextEvent(I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 196
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/arsc/coder/XmlSanitizer;->unEscapeUnQuote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;->append(Ljava/lang/String;)V

    .line 197
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->nextToken()I

    goto :goto_0

    .line 200
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;->isNull()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 201
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;->removeSelf()Z

    :cond_2
    return-void

    .line 190
    :cond_3
    new-instance p0, Lorg/xmlpull/v1/XmlPullParserException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Expecting text events, but found: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 191
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v1

    invoke-static {v1}, Lcom/reandroid/xml/XMLUtil;->toEventName(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 192
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getPositionDescription()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public removeSelf()Z
    .locals 1

    .line 154
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;->getParentNode()Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 156
    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;->remove(Lcom/reandroid/arsc/chunk/xml/ResXmlNode;)Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public serialize(Lorg/xmlpull/v1/XmlSerializer;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 171
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;->getComment()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;->serializeComment(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    .line 172
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;->isText()Z

    move-result p2

    if-eqz p2, :cond_0

    .line 173
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;->getText()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 175
    invoke-interface {p1, p0}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    :cond_0
    return-void
.end method

.method public setComment(Ljava/lang/String;)V
    .locals 0

    .line 87
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;->getChunk()Lcom/reandroid/arsc/chunk/xml/ResXmlTextChunk;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextChunk;->setComment(Ljava/lang/String;)V

    return-void
.end method

.method public setLineNumber(I)V
    .locals 0

    .line 122
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;->getChunk()Lcom/reandroid/arsc/chunk/xml/ResXmlTextChunk;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextChunk;->setLineNumber(I)V

    return-void
.end method

.method public setText(Ljava/lang/String;)V
    .locals 1

    .line 130
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;->getChunk()Lcom/reandroid/arsc/chunk/xml/ResXmlTextChunk;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextChunk;->setText(Ljava/lang/String;)V

    const/4 p1, 0x0

    .line 131
    iput-object p1, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;->mIndentText:Ljava/lang/String;

    return-void
.end method

.method public bridge synthetic toJson()Lcom/reandroid/json/JSONItem;
    .locals 0

    .line 36
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;->toJson()Lcom/reandroid/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method public toJson()Lcom/reandroid/json/JSONObject;
    .locals 3

    .line 249
    new-instance v0, Lcom/reandroid/json/JSONObject;

    invoke-direct {v0}, Lcom/reandroid/json/JSONObject;-><init>()V

    .line 250
    sget-object v1, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;->JSON_node_type:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;->nodeTypeName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    .line 251
    sget-object v1, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;->JSON_line:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;->getLineNumber()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;I)Lcom/reandroid/json/JSONObject;

    .line 252
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;->isText()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 253
    sget-object v1, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;->JSON_value:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;->getText()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    .line 255
    :cond_0
    sget-object v1, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;->JSON_comment:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;->getComment()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 267
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;->isText()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 268
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;->getText()Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_0

    .line 269
    const-string p0, "null"

    :cond_0
    return-object p0

    .line 271
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "<!--"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;->getComment()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "-->"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public toXml(Z)Lcom/reandroid/xml/XMLNode;
    .locals 0

    .line 208
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;->isComment()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 209
    new-instance p1, Lcom/reandroid/xml/XMLComment;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;->getComment()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Lcom/reandroid/xml/XMLComment;-><init>(Ljava/lang/String;)V

    return-object p1

    .line 211
    :cond_0
    new-instance p1, Lcom/reandroid/xml/XMLText;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;->getText()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Lcom/reandroid/xml/XMLText;-><init>(Ljava/lang/String;)V

    return-object p1
.end method
