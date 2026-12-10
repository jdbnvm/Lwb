.class abstract Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;
.super Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;
.source "ResXmlDocumentOrElement.java"


# direct methods
.method constructor <init>(Lcom/reandroid/arsc/base/Block;)V
    .locals 0

    .line 32
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;-><init>(Lcom/reandroid/arsc/base/Block;)V

    return-void
.end method

.method private createForEvent(I)Lcom/reandroid/arsc/chunk/xml/ResXmlNode;
    .locals 2

    const/4 v0, 0x2

    if-ne p1, v0, :cond_0

    .line 280
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->newElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    return-object p0

    .line 281
    :cond_0
    invoke-static {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->isTextEvent(I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 282
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->getOrCreateLastText()Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;

    move-result-object p0

    return-object p0

    :cond_1
    const/16 v0, 0x9

    if-ne p1, v0, :cond_2

    .line 284
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->newText()Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;

    move-result-object p0

    return-object p0

    :cond_2
    if-nez p1, :cond_3

    .line 286
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->newDocument()Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;

    move-result-object p0

    return-object p0

    .line 288
    :cond_3
    new-instance p0, Ljava/lang/RuntimeException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unexpected event "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private isEndEvent(I)Z
    .locals 2

    const/4 v0, 0x3

    const/4 v1, 0x1

    if-ne p1, v0, :cond_0

    .line 291
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->isElement()Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    if-ne p1, v1, :cond_2

    .line 292
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->isDocument()Z

    move-result p0

    if-eqz p0, :cond_2

    :cond_1
    return v1

    :cond_2
    const/4 p0, 0x0

    return p0
.end method

.method static synthetic lambda$getElements$0(Ljava/lang/String;Lcom/reandroid/arsc/chunk/xml/ResXmlElement;)Z
    .locals 0

    .line 68
    invoke-virtual {p1, p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->equalsName(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$removeElementsIf$1(Ljava/util/function/Predicate;Lcom/reandroid/arsc/chunk/xml/ResXmlNode;)Z
    .locals 1

    .line 94
    instance-of v0, p1, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    if-eqz v0, :cond_0

    check-cast p1, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    .line 95
    invoke-interface {p0, p1}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public autoSetAttributeNames()Z
    .locals 2

    .line 257
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->recursiveAttributes()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    .line 258
    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 259
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    .line 260
    invoke-virtual {v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->autoSetName()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method public fixAttributeNames()V
    .locals 1

    .line 229
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->recursiveAttributes()Ljava/util/Iterator;

    move-result-object p0

    .line 230
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 231
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->autoSetName()Z

    goto :goto_0

    :cond_0
    return-void
.end method

.method public fixNamespaces()V
    .locals 1

    .line 223
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->getElements()Ljava/util/Iterator;

    move-result-object p0

    .line 224
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 225
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->fixNamespaces()V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public getElement(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlElement;
    .locals 0

    .line 58
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->getElements(Ljava/lang/String;)Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/collection/CollectionUtil;->getFirst(Ljava/util/Iterator;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    return-object p0
.end method

.method public getElements()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/chunk/xml/ResXmlElement;",
            ">;"
        }
    .end annotation

    .line 36
    const-class v0, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->iterator(Ljava/lang/Class;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getElements(Ljava/lang/String;)Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/chunk/xml/ResXmlElement;",
            ">;"
        }
    .end annotation

    .line 68
    const-class v0, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    new-instance v1, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement$$ExternalSyntheticLambda1;

    invoke-direct {v1, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement$$ExternalSyntheticLambda1;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->iterator(Ljava/lang/Class;Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getElements(Ljava/util/function/Predicate;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "-",
            "Lcom/reandroid/arsc/chunk/xml/ResXmlElement;",
            ">;)",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/chunk/xml/ResXmlElement;",
            ">;"
        }
    .end annotation

    .line 117
    const-class v0, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->iterator(Ljava/lang/Class;Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getElementsCount()I
    .locals 1

    .line 43
    const-class v0, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->countNodeWithType(Ljava/lang/Class;)I

    move-result p0

    return p0
.end method

.method public getElementsCount(Ljava/lang/String;)I
    .locals 0

    .line 46
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->getElements(Ljava/lang/String;)Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/collection/CollectionUtil;->count(Ljava/util/Iterator;)I

    move-result p0

    return p0
.end method

.method public varargs getElementsWithChild([Ljava/lang/String;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/chunk/xml/ResXmlElement;",
            ">;"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 71
    array-length v0, p1

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 74
    invoke-virtual {p0, p1, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->getElementsWithChild([Ljava/lang/String;I)Ljava/util/Iterator;

    move-result-object p0

    return-object p0

    .line 72
    :cond_0
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0
.end method

.method getElementsWithChild([Ljava/lang/String;I)Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/String;",
            "I)",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/chunk/xml/ResXmlElement;",
            ">;"
        }
    .end annotation

    .line 77
    array-length v0, p1

    add-int/lit8 v0, v0, -0x1

    if-le p2, v0, :cond_0

    .line 79
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0

    .line 81
    :cond_0
    aget-object v1, p1, p2

    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->getElements(Ljava/lang/String;)Ljava/util/Iterator;

    move-result-object v1

    if-eq p2, v0, :cond_1

    .line 82
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    add-int/lit8 p2, p2, 0x1

    .line 86
    new-instance v0, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement$1;

    invoke-direct {v0, p0, v1, p1, p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement$1;-><init>(Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;Ljava/util/Iterator;[Ljava/lang/String;I)V

    return-object v0

    :cond_1
    return-object v1
.end method

.method public getOrCreateElement(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlElement;
    .locals 1

    .line 61
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->getElement(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object v0

    if-nez v0, :cond_0

    .line 63
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->newElement(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    return-object p0

    :cond_0
    return-object v0
.end method

.method public getOrCreateLastText()Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;
    .locals 3

    .line 194
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->size()I

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    add-int/lit8 v0, v0, -0x1

    .line 196
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->get(I)Lcom/reandroid/arsc/chunk/xml/ResXmlNode;

    move-result-object v0

    .line 197
    instance-of v2, v0, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;

    if-eqz v2, :cond_0

    .line 198
    check-cast v0, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;

    .line 199
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;->isComment()Z

    move-result v2

    if-nez v2, :cond_0

    move-object v1, v0

    :cond_0
    if-nez v1, :cond_1

    .line 205
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->newText()Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;

    move-result-object p0

    return-object p0

    :cond_1
    return-object v1
.end method

.method public getTexts()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;",
            ">;"
        }
    .end annotation

    .line 39
    const-class v0, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->iterator(Ljava/lang/Class;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getTextsCount()I
    .locals 1

    .line 49
    const-class v0, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->countNodeWithType(Ljava/lang/Class;)I

    move-result p0

    return p0
.end method

.method public hasElement()Z
    .locals 1

    .line 52
    const-class v0, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->containsNodeWithType(Ljava/lang/Class;)Z

    move-result p0

    return p0
.end method

.method public hasText()Z
    .locals 1

    .line 55
    const-class v0, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->containsNodeWithType(Ljava/lang/Class;)Z

    move-result p0

    return p0
.end method

.method public lastIndexOf(Ljava/lang/String;)I
    .locals 0

    .line 105
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->getElements(Ljava/lang/String;)Ljava/util/Iterator;

    move-result-object p0

    .line 106
    invoke-static {p0}, Lcom/reandroid/utils/collection/CollectionUtil;->getLast(Ljava/util/Iterator;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    if-eqz p0, :cond_0

    .line 108
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getIndex()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, -0x1

    return p0
.end method

.method linkStringReferences()V
    .locals 1

    .line 237
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->iterator()Ljava/util/Iterator;

    move-result-object p0

    .line 238
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 239
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/chunk/xml/ResXmlNode;

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNode;->linkStringReferences()V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public listElements(Ljava/lang/String;)Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/reandroid/arsc/chunk/xml/ResXmlElement;",
            ">;"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 114
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->getElements(Ljava/lang/String;)Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/collection/CollectionUtil;->toList(Ljava/util/Iterator;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public newDocument()Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;
    .locals 1

    .line 173
    new-instance v0, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;

    invoke-direct {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;-><init>()V

    .line 174
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->add(Lcom/reandroid/arsc/chunk/xml/ResXmlNode;)Z

    return-object v0
.end method

.method public bridge synthetic newDocument()Lcom/reandroid/arsc/chunk/xml/ResXmlNode;
    .locals 0

    .line 29
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->newDocument()Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;

    move-result-object p0

    return-object p0
.end method

.method public newElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;
    .locals 1

    const/4 v0, 0x0

    .line 144
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->newElement(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    return-object p0
.end method

.method public newElement(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlElement;
    .locals 1

    .line 147
    new-instance v0, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    invoke-direct {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;-><init>()V

    .line 148
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->add(Lcom/reandroid/arsc/chunk/xml/ResXmlNode;)Z

    if-eqz p1, :cond_0

    .line 150
    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->setName(Ljava/lang/String;)V

    :cond_0
    return-object v0
.end method

.method public bridge synthetic newElement()Lcom/reandroid/arsc/chunk/xml/ResXmlNode;
    .locals 0

    .line 29
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->newElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    return-object p0
.end method

.method public newElementAt(I)Lcom/reandroid/arsc/chunk/xml/ResXmlElement;
    .locals 1

    const/4 v0, 0x0

    .line 155
    invoke-virtual {p0, p1, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->newElementAt(ILjava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    return-object p0
.end method

.method public newElementAt(ILjava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlElement;
    .locals 1

    .line 158
    new-instance v0, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    invoke-direct {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;-><init>()V

    .line 159
    invoke-virtual {p0, p1, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->add(ILcom/reandroid/arsc/chunk/xml/ResXmlNode;)V

    if-eqz p2, :cond_0

    .line 161
    invoke-virtual {v0, p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->setName(Ljava/lang/String;)V

    :cond_0
    return-object v0
.end method

.method public bridge synthetic newText()Lcom/reandroid/arsc/chunk/xml/ResXmlNode;
    .locals 0

    .line 29
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->newText()Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;

    move-result-object p0

    return-object p0
.end method

.method public newText()Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;
    .locals 1

    .line 167
    new-instance v0, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;

    invoke-direct {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;-><init>()V

    .line 168
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->add(Lcom/reandroid/arsc/chunk/xml/ResXmlNode;)Z

    return-object v0
.end method

.method public bridge synthetic newUnknown()Lcom/reandroid/arsc/chunk/xml/ResXmlNode;
    .locals 0

    .line 29
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->newUnknown()Lcom/reandroid/arsc/chunk/xml/UnknownResXmlNode;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic newUnknown(Lcom/reandroid/arsc/chunk/ChunkType;)Lcom/reandroid/arsc/chunk/xml/ResXmlNode;
    .locals 0

    .line 29
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->newUnknown(Lcom/reandroid/arsc/chunk/ChunkType;)Lcom/reandroid/arsc/chunk/xml/UnknownResXmlNode;

    move-result-object p0

    return-object p0
.end method

.method public newUnknown()Lcom/reandroid/arsc/chunk/xml/UnknownResXmlNode;
    .locals 1

    .line 179
    sget-object v0, Lcom/reandroid/arsc/chunk/ChunkType;->NULL:Lcom/reandroid/arsc/chunk/ChunkType;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->newUnknown(Lcom/reandroid/arsc/chunk/ChunkType;)Lcom/reandroid/arsc/chunk/xml/UnknownResXmlNode;

    move-result-object p0

    return-object p0
.end method

.method public newUnknown(Lcom/reandroid/arsc/chunk/ChunkType;)Lcom/reandroid/arsc/chunk/xml/UnknownResXmlNode;
    .locals 1

    .line 184
    invoke-static {p1}, Lcom/reandroid/arsc/chunk/xml/UnexpectedResXmlNode;->isSet(Lcom/reandroid/arsc/chunk/ChunkType;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 185
    new-instance v0, Lcom/reandroid/arsc/chunk/xml/UnexpectedResXmlNode;

    invoke-direct {v0, p1}, Lcom/reandroid/arsc/chunk/xml/UnexpectedResXmlNode;-><init>(Lcom/reandroid/arsc/chunk/ChunkType;)V

    goto :goto_0

    .line 187
    :cond_0
    new-instance v0, Lcom/reandroid/arsc/chunk/xml/UnknownResXmlNode;

    invoke-direct {v0}, Lcom/reandroid/arsc/chunk/xml/UnknownResXmlNode;-><init>()V

    .line 189
    :goto_0
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->add(Lcom/reandroid/arsc/chunk/xml/ResXmlNode;)Z

    return-object v0
.end method

.method public parse(Lorg/xmlpull/v1/XmlPullParser;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 269
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->parseInnerNodes(Lorg/xmlpull/v1/XmlPullParser;)V

    return-void
.end method

.method parseInnerNodes(Lorg/xmlpull/v1/XmlPullParser;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 273
    :goto_0
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->isEndEvent(I)Z

    move-result v1

    if-nez v1, :cond_0

    .line 274
    invoke-direct {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->createForEvent(I)Lcom/reandroid/arsc/chunk/xml/ResXmlNode;

    move-result-object v0

    .line 275
    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlNode;->parse(Lorg/xmlpull/v1/XmlPullParser;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public recursiveAttributes()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;",
            ">;"
        }
    .end annotation

    .line 129
    new-instance v0, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement$2;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->recursiveElements()Ljava/util/Iterator;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement$2;-><init>(Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;Ljava/util/Iterator;)V

    .line 135
    instance-of v1, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    if-eqz v1, :cond_0

    .line 136
    check-cast p0, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    .line 137
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getAttributes()Ljava/util/Iterator;

    move-result-object p0

    .line 136
    invoke-static {p0, v0}, Lcom/reandroid/utils/collection/CombiningIterator;->two(Ljava/util/Iterator;Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0

    :cond_0
    return-object v0
.end method

.method public recursiveAttributes(Ljava/util/function/Predicate;)Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "-",
            "Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;",
            ">;)",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;",
            ">;"
        }
    .end annotation

    .line 126
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->recursiveAttributes()Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/reandroid/utils/collection/FilterIterator;->of(Ljava/util/Iterator;Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public recursiveElements()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/chunk/xml/ResXmlElement;",
            ">;"
        }
    .end annotation

    .line 120
    const-class v0, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->recursive(Ljava/lang/Class;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public recursiveElements(Ljava/util/function/Predicate;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "-",
            "Lcom/reandroid/arsc/chunk/xml/ResXmlElement;",
            ">;)",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/chunk/xml/ResXmlElement;",
            ">;"
        }
    .end annotation

    .line 123
    const-class v0, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->recursive(Ljava/lang/Class;Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public removeElementsIf(Ljava/util/function/Predicate;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "-",
            "Lcom/reandroid/arsc/chunk/xml/ResXmlElement;",
            ">;)Z"
        }
    .end annotation

    .line 94
    new-instance v0, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement$$ExternalSyntheticLambda0;

    invoke-direct {v0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement$$ExternalSyntheticLambda0;-><init>(Ljava/util/function/Predicate;)V

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->removeIf(Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public removeNullElements()Z
    .locals 2

    .line 244
    new-instance v0, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentChunk$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentChunk$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->removeElementsIf(Ljava/util/function/Predicate;)Z

    move-result v0

    .line 247
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->getElements()Ljava/util/Iterator;

    move-result-object p0

    .line 248
    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 249
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    invoke-virtual {v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->removeNullElements()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method public removeUndefinedAttributes()V
    .locals 1

    .line 217
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->getElements()Ljava/util/Iterator;

    move-result-object p0

    .line 218
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 219
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->removeUndefinedAttributes()V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public removeUnusedNamespaces()V
    .locals 1

    .line 211
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->getElements()Ljava/util/Iterator;

    move-result-object p0

    .line 212
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 213
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->removeUnusedNamespaces()V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public setAttributesUnitSize(IZ)V
    .locals 1

    .line 98
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->getElements()Ljava/util/Iterator;

    move-result-object p0

    .line 99
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 100
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    .line 101
    invoke-virtual {v0, p1, p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->setAttributesUnitSize(IZ)V

    goto :goto_0

    :cond_0
    return-void
.end method
