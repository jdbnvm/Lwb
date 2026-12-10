.class public Lcom/reandroid/xml/XMLElement;
.super Lcom/reandroid/xml/XMLNodeTree;
.source "XMLElement.java"

# interfaces
.implements Lcom/reandroid/xml/base/Element;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/xml/XMLNodeTree;",
        "Lcom/reandroid/xml/base/Element<",
        "Lcom/reandroid/xml/XMLNode;",
        ">;"
    }
.end annotation


# static fields
.field private static final EMPTY_ATTRIBUTES:Lcom/reandroid/utils/collection/ArrayCollection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/utils/collection/ArrayCollection<",
            "Lcom/reandroid/xml/XMLAttribute;",
            ">;"
        }
    .end annotation
.end field

.field private static final EMPTY_NAMESPACES:Lcom/reandroid/utils/collection/ArrayCollection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/utils/collection/ArrayCollection<",
            "Lcom/reandroid/xml/XMLNamespace;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private mAttributes:Lcom/reandroid/utils/collection/ArrayCollection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/utils/collection/ArrayCollection<",
            "Lcom/reandroid/xml/XMLAttribute;",
            ">;"
        }
    .end annotation
.end field

.field private mName:Ljava/lang/String;

.field private mNamespace:Lcom/reandroid/xml/XMLNamespace;

.field private mNamespaceList:Lcom/reandroid/utils/collection/ArrayCollection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/utils/collection/ArrayCollection<",
            "Lcom/reandroid/xml/XMLNamespace;",
            ">;"
        }
    .end annotation
.end field

.field private mVoidHtml:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 617
    invoke-static {}, Lcom/reandroid/utils/collection/ArrayCollection;->empty()Lcom/reandroid/utils/collection/ArrayCollection;

    move-result-object v0

    sput-object v0, Lcom/reandroid/xml/XMLElement;->EMPTY_ATTRIBUTES:Lcom/reandroid/utils/collection/ArrayCollection;

    .line 618
    invoke-static {}, Lcom/reandroid/utils/collection/ArrayCollection;->empty()Lcom/reandroid/utils/collection/ArrayCollection;

    move-result-object v0

    sput-object v0, Lcom/reandroid/xml/XMLElement;->EMPTY_NAMESPACES:Lcom/reandroid/utils/collection/ArrayCollection;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 47
    invoke-direct {p0}, Lcom/reandroid/xml/XMLNodeTree;-><init>()V

    .line 48
    sget-object v0, Lcom/reandroid/xml/XMLElement;->EMPTY_ATTRIBUTES:Lcom/reandroid/utils/collection/ArrayCollection;

    iput-object v0, p0, Lcom/reandroid/xml/XMLElement;->mAttributes:Lcom/reandroid/utils/collection/ArrayCollection;

    .line 49
    sget-object v0, Lcom/reandroid/xml/XMLElement;->EMPTY_NAMESPACES:Lcom/reandroid/utils/collection/ArrayCollection;

    iput-object v0, p0, Lcom/reandroid/xml/XMLElement;->mNamespaceList:Lcom/reandroid/utils/collection/ArrayCollection;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 52
    invoke-direct {p0}, Lcom/reandroid/xml/XMLElement;-><init>()V

    .line 53
    invoke-virtual {p0, p1}, Lcom/reandroid/xml/XMLElement;->setName(Ljava/lang/String;)V

    return-void
.end method

.method public static parseElement(Lorg/xmlpull/v1/XmlPullParser;)Lcom/reandroid/xml/XMLElement;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 612
    new-instance v0, Lcom/reandroid/xml/XMLElement;

    invoke-direct {v0}, Lcom/reandroid/xml/XMLElement;-><init>()V

    .line 613
    invoke-virtual {v0, p0}, Lcom/reandroid/xml/XMLElement;->parse(Lorg/xmlpull/v1/XmlPullParser;)V

    return-object v0
.end method

.method private parseNamespaces(Lorg/xmlpull/v1/XmlPullParser;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 542
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLElement;->getDepth()I

    move-result v0

    invoke-interface {p1, v0}, Lorg/xmlpull/v1/XmlPullParser;->getNamespaceCount(I)I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_0

    .line 544
    invoke-interface {p1, v2}, Lorg/xmlpull/v1/XmlPullParser;->getNamespaceUri(I)Ljava/lang/String;

    move-result-object v3

    .line 545
    invoke-interface {p1, v2}, Lorg/xmlpull/v1/XmlPullParser;->getNamespacePrefix(I)Ljava/lang/String;

    move-result-object v4

    .line 544
    invoke-virtual {p0, v3, v4}, Lcom/reandroid/xml/XMLElement;->addNamespace(Ljava/lang/String;Ljava/lang/String;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 547
    :cond_0
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeCount()I

    move-result v0

    :goto_1
    if-ge v1, v0, :cond_2

    .line 549
    invoke-interface {p1, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object v2

    .line 550
    invoke-interface {p1, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v3

    .line 551
    invoke-static {v2, v3}, Lcom/reandroid/xml/XMLNamespace;->looksNamespace(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 552
    invoke-static {v2}, Lcom/reandroid/xml/XMLUtil;->splitName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v3, v2}, Lcom/reandroid/xml/XMLElement;->addNamespace(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_2
    return-void
.end method

.method private transferChildrenToParent()V
    .locals 3

    .line 472
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLElement;->getParentNode()Lcom/reandroid/xml/XMLNode;

    move-result-object v0

    check-cast v0, Lcom/reandroid/xml/XMLNodeTree;

    if-eqz v0, :cond_0

    .line 474
    invoke-virtual {v0, p0}, Lcom/reandroid/xml/XMLNodeTree;->indexOfExact(Lcom/reandroid/xml/XMLNode;)I

    move-result v1

    .line 475
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLElement;->iterator()Ljava/util/Iterator;

    move-result-object v2

    invoke-static {v2}, Lcom/reandroid/utils/collection/CollectionUtil;->toList(Ljava/util/Iterator;)Ljava/util/List;

    move-result-object v2

    .line 476
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLElement;->clear()V

    .line 477
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/xml/XMLNode;

    add-int/lit8 v1, v1, 0x1

    .line 479
    invoke-virtual {v0, v1, v2}, Lcom/reandroid/xml/XMLNodeTree;->add(ILcom/reandroid/xml/XMLNode;)V

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method public addAttribute(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/xml/XMLElement;
    .locals 1

    .line 304
    invoke-static {p1}, Lcom/reandroid/utils/StringsUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 305
    invoke-static {p1, p2}, Lcom/reandroid/xml/XMLNamespace;->looksNamespace(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 306
    invoke-static {p1}, Lcom/reandroid/xml/XMLUtil;->splitName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p2, p1}, Lcom/reandroid/xml/XMLElement;->newNamespace(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/xml/XMLNamespace;

    return-object p0

    .line 308
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLElement;->newAttribute()Lcom/reandroid/xml/XMLAttribute;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/reandroid/xml/XMLAttribute;->set(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/xml/XMLAttribute;

    :cond_1
    return-object p0
.end method

.method public addAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/xml/XMLElement;
    .locals 1

    .line 314
    invoke-static {p3}, Lcom/reandroid/utils/StringsUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 315
    invoke-static {p3, p4}, Lcom/reandroid/xml/XMLNamespace;->looksNamespace(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 316
    invoke-static {p3}, Lcom/reandroid/xml/XMLUtil;->splitName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p4, p1}, Lcom/reandroid/xml/XMLElement;->newNamespace(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/xml/XMLNamespace;

    return-object p0

    .line 318
    :cond_0
    new-instance v0, Lcom/reandroid/xml/XMLAttribute;

    invoke-direct {v0}, Lcom/reandroid/xml/XMLAttribute;-><init>()V

    .line 319
    invoke-virtual {p0, v0}, Lcom/reandroid/xml/XMLElement;->addAttribute(Lcom/reandroid/xml/base/Attribute;)V

    .line 320
    invoke-virtual {v0, p1, p2, p3}, Lcom/reandroid/xml/XMLAttribute;->setName(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 321
    invoke-virtual {v0, p4}, Lcom/reandroid/xml/XMLAttribute;->setValue(Ljava/lang/String;)V

    :cond_1
    return-object p0
.end method

.method public addAttribute(ILcom/reandroid/xml/base/Attribute;)V
    .locals 2

    if-nez p2, :cond_0

    return-void

    .line 341
    :cond_0
    check-cast p2, Lcom/reandroid/xml/XMLAttribute;

    .line 342
    iget-object v0, p0, Lcom/reandroid/xml/XMLElement;->mAttributes:Lcom/reandroid/utils/collection/ArrayCollection;

    sget-object v1, Lcom/reandroid/xml/XMLElement;->EMPTY_ATTRIBUTES:Lcom/reandroid/utils/collection/ArrayCollection;

    if-ne v0, v1, :cond_1

    .line 343
    new-instance v0, Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-direct {v0}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>()V

    iput-object v0, p0, Lcom/reandroid/xml/XMLElement;->mAttributes:Lcom/reandroid/utils/collection/ArrayCollection;

    .line 345
    :cond_1
    invoke-virtual {v0, p1, p2}, Lcom/reandroid/utils/collection/ArrayCollection;->add(ILjava/lang/Object;)V

    .line 346
    invoke-virtual {p2, p0}, Lcom/reandroid/xml/XMLAttribute;->setParentNode(Lcom/reandroid/xml/XMLNode;)V

    return-void
.end method

.method public addAttribute(Lcom/reandroid/xml/base/Attribute;)V
    .locals 2

    if-nez p1, :cond_0

    return-void

    .line 330
    :cond_0
    check-cast p1, Lcom/reandroid/xml/XMLAttribute;

    .line 331
    iget-object v0, p0, Lcom/reandroid/xml/XMLElement;->mAttributes:Lcom/reandroid/utils/collection/ArrayCollection;

    sget-object v1, Lcom/reandroid/xml/XMLElement;->EMPTY_ATTRIBUTES:Lcom/reandroid/utils/collection/ArrayCollection;

    if-ne v0, v1, :cond_1

    .line 332
    new-instance v0, Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-direct {v0}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>()V

    iput-object v0, p0, Lcom/reandroid/xml/XMLElement;->mAttributes:Lcom/reandroid/utils/collection/ArrayCollection;

    .line 334
    :cond_1
    invoke-virtual {v0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->add(Ljava/lang/Object;)Z

    .line 335
    invoke-virtual {p1, p0}, Lcom/reandroid/xml/XMLAttribute;->setParentNode(Lcom/reandroid/xml/XMLNode;)V

    return-void
.end method

.method public addNamespace(Lcom/reandroid/xml/XMLNamespace;)V
    .locals 2

    if-eqz p1, :cond_1

    .line 154
    iget-object v0, p0, Lcom/reandroid/xml/XMLElement;->mNamespaceList:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {v0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 155
    iget-object v0, p0, Lcom/reandroid/xml/XMLElement;->mNamespaceList:Lcom/reandroid/utils/collection/ArrayCollection;

    sget-object v1, Lcom/reandroid/xml/XMLElement;->EMPTY_NAMESPACES:Lcom/reandroid/utils/collection/ArrayCollection;

    if-ne v0, v1, :cond_0

    .line 156
    new-instance v0, Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-direct {v0}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>()V

    iput-object v0, p0, Lcom/reandroid/xml/XMLElement;->mNamespaceList:Lcom/reandroid/utils/collection/ArrayCollection;

    goto :goto_0

    .line 157
    :cond_0
    invoke-virtual {v0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 160
    :goto_0
    iget-object p0, p0, Lcom/reandroid/xml/XMLElement;->mNamespaceList:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {p0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->add(Ljava/lang/Object;)Z

    :cond_1
    return-void
.end method

.method public addNamespace(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    .line 151
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/xml/XMLElement;->newNamespace(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/xml/XMLNamespace;

    :cond_0
    return-void
.end method

.method public addText(Ljava/lang/String;)V
    .locals 0

    .line 56
    invoke-virtual {p0, p1}, Lcom/reandroid/xml/XMLElement;->newText(Ljava/lang/String;)Lcom/reandroid/xml/XMLText;

    return-void
.end method

.method appendAttributes(Ljava/lang/Appendable;ZZ)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p2, :cond_0

    const/16 v0, 0x20

    goto :goto_0

    :cond_0
    const/16 v0, 0x3b

    .line 604
    :goto_0
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLElement;->getAttributes()Ljava/util/Iterator;

    move-result-object p0

    .line 605
    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 606
    invoke-interface {p1, v0}, Ljava/lang/Appendable;->append(C)Ljava/lang/Appendable;

    .line 607
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/xml/XMLAttribute;

    invoke-virtual {v1, p1, p2, p3}, Lcom/reandroid/xml/XMLAttribute;->write(Ljava/lang/Appendable;ZZ)V

    goto :goto_1

    :cond_1
    return-void
.end method

.method public clearAttributes()V
    .locals 3

    .line 261
    iget-object v0, p0, Lcom/reandroid/xml/XMLElement;->mAttributes:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {v0}, Lcom/reandroid/utils/collection/ArrayCollection;->size()I

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 264
    :goto_0
    iget-object v1, p0, Lcom/reandroid/xml/XMLElement;->mAttributes:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {v1}, Lcom/reandroid/utils/collection/ArrayCollection;->size()I

    move-result v1

    .line 268
    iget-object v2, p0, Lcom/reandroid/xml/XMLElement;->mAttributes:Lcom/reandroid/utils/collection/ArrayCollection;

    if-ge v0, v1, :cond_1

    .line 265
    invoke-virtual {v2, v0}, Lcom/reandroid/utils/collection/ArrayCollection;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/xml/XMLAttribute;

    const/4 v2, 0x0

    .line 266
    invoke-virtual {v1, v2}, Lcom/reandroid/xml/XMLAttribute;->setParentNode(Lcom/reandroid/xml/XMLNode;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 268
    :cond_1
    invoke-virtual {v2}, Lcom/reandroid/utils/collection/ArrayCollection;->clear()V

    .line 269
    iget-object p0, p0, Lcom/reandroid/xml/XMLElement;->mAttributes:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->trimToSize()V

    return-void
.end method

.method endSerialize(Lorg/xmlpull/v1/XmlSerializer;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 500
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLElement;->isVoidHtml()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 501
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLElement;->getUri()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v1}, Lcom/reandroid/xml/XMLElement;->getName(Z)Ljava/lang/String;

    move-result-object p0

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    return-void

    .line 503
    :cond_0
    invoke-static {p1}, Lcom/reandroid/xml/XMLUtil;->getKXmlSerializer(Lorg/xmlpull/v1/XmlSerializer;)Lcom/reandroid/xml/kxml2/KXmlSerializer;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 505
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLElement;->getUri()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v1}, Lcom/reandroid/xml/XMLElement;->getName(Z)Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x1

    invoke-virtual {p1, v1, v0, p0}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->endTag(ZLjava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    :cond_1
    return-void
.end method

.method public equalsName(Ljava/lang/String;)Z
    .locals 3

    const/4 v0, 0x0

    if-nez p1, :cond_1

    .line 381
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLElement;->getName()Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    return v0

    .line 383
    :cond_1
    invoke-static {p1}, Lcom/reandroid/xml/XMLUtil;->splitPrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 384
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLElement;->getPrefix()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v0

    .line 387
    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLElement;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public getAttribute(Ljava/lang/String;)Lcom/reandroid/xml/XMLAttribute;
    .locals 5

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 251
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLElement;->getAttributeCount()I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    .line 253
    invoke-virtual {p0, v2}, Lcom/reandroid/xml/XMLElement;->getAttributeAt(I)Lcom/reandroid/xml/XMLAttribute;

    move-result-object v3

    .line 254
    invoke-virtual {v3, p1}, Lcom/reandroid/xml/XMLAttribute;->equalsName(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    return-object v3

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method public getAttributeAt(I)Lcom/reandroid/xml/XMLAttribute;
    .locals 0

    .line 59
    iget-object p0, p0, Lcom/reandroid/xml/XMLElement;->mAttributes:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {p0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/xml/XMLAttribute;

    return-object p0
.end method

.method public bridge synthetic getAttributeAt(I)Lcom/reandroid/xml/base/Attribute;
    .locals 0

    .line 37
    invoke-virtual {p0, p1}, Lcom/reandroid/xml/XMLElement;->getAttributeAt(I)Lcom/reandroid/xml/XMLAttribute;

    move-result-object p0

    return-object p0
.end method

.method public getAttributeCount()I
    .locals 0

    .line 238
    iget-object p0, p0, Lcom/reandroid/xml/XMLElement;->mAttributes:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->size()I

    move-result p0

    return p0
.end method

.method public getAttributeValue(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 241
    invoke-virtual {p0, p1}, Lcom/reandroid/xml/XMLElement;->getAttribute(Ljava/lang/String;)Lcom/reandroid/xml/XMLAttribute;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 243
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLAttribute;->getValueAsString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getAttributes()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "+",
            "Lcom/reandroid/xml/XMLAttribute;",
            ">;"
        }
    .end annotation

    .line 62
    new-instance v0, Lcom/reandroid/utils/collection/IndexIterator;

    new-instance v1, Lcom/reandroid/xml/XMLElement$1;

    invoke-direct {v1, p0}, Lcom/reandroid/xml/XMLElement$1;-><init>(Lcom/reandroid/xml/XMLElement;)V

    invoke-direct {v0, v1}, Lcom/reandroid/utils/collection/IndexIterator;-><init>(Lcom/reandroid/utils/collection/SizedSupplier;)V

    return-object v0
.end method

.method public getChildElementList()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/reandroid/xml/XMLElement;",
            ">;"
        }
    .end annotation

    .line 232
    const-class v0, Lcom/reandroid/xml/XMLElement;

    invoke-virtual {p0, v0}, Lcom/reandroid/xml/XMLElement;->iterator(Ljava/lang/Class;)Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/collection/CollectionUtil;->toList(Ljava/util/Iterator;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public getChildElementsCount()I
    .locals 1

    .line 229
    const-class v0, Lcom/reandroid/xml/XMLElement;

    invoke-super {p0, v0}, Lcom/reandroid/xml/XMLNodeTree;->countNodeWithType(Ljava/lang/Class;)I

    move-result p0

    return p0
.end method

.method public getDepth()I
    .locals 1

    .line 372
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLElement;->getParentElement()Lcom/reandroid/xml/XMLElement;

    move-result-object p0

    const/4 v0, 0x1

    :goto_0
    if-eqz p0, :cond_0

    add-int/lit8 v0, v0, 0x1

    .line 375
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLElement;->getParentElement()Lcom/reandroid/xml/XMLElement;

    move-result-object p0

    goto :goto_0

    :cond_0
    return v0
.end method

.method public getElements(Ljava/util/function/Predicate;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "Lcom/reandroid/xml/XMLElement;",
            ">;)",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/xml/XMLElement;",
            ">;"
        }
    .end annotation

    .line 235
    const-class v0, Lcom/reandroid/xml/XMLElement;

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/xml/XMLElement;->iterator(Ljava/lang/Class;Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    .line 390
    iget-object p0, p0, Lcom/reandroid/xml/XMLElement;->mName:Ljava/lang/String;

    return-object p0
.end method

.method public getName(Z)Ljava/lang/String;
    .locals 1

    .line 393
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLElement;->getName()Ljava/lang/String;

    move-result-object v0

    if-eqz p1, :cond_0

    .line 397
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLElement;->getPrefix()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 399
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ":"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    return-object v0
.end method

.method public bridge synthetic getNamespace()Lcom/reandroid/common/Namespace;
    .locals 0

    .line 37
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLElement;->getNamespace()Lcom/reandroid/xml/XMLNamespace;

    move-result-object p0

    return-object p0
.end method

.method public getNamespace()Lcom/reandroid/xml/XMLNamespace;
    .locals 0

    .line 88
    iget-object p0, p0, Lcom/reandroid/xml/XMLElement;->mNamespace:Lcom/reandroid/xml/XMLNamespace;

    return-object p0
.end method

.method public bridge synthetic getNamespaceAt(I)Lcom/reandroid/common/Namespace;
    .locals 0

    .line 37
    invoke-virtual {p0, p1}, Lcom/reandroid/xml/XMLElement;->getNamespaceAt(I)Lcom/reandroid/xml/XMLNamespace;

    move-result-object p0

    return-object p0
.end method

.method public getNamespaceAt(I)Lcom/reandroid/xml/XMLNamespace;
    .locals 0

    .line 108
    iget-object p0, p0, Lcom/reandroid/xml/XMLElement;->mNamespaceList:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {p0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/xml/XMLNamespace;

    return-object p0
.end method

.method public getNamespaceCount()I
    .locals 0

    .line 105
    iget-object p0, p0, Lcom/reandroid/xml/XMLElement;->mNamespaceList:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->size()I

    move-result p0

    return p0
.end method

.method public getNamespaces()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "+",
            "Lcom/reandroid/xml/XMLNamespace;",
            ">;"
        }
    .end annotation

    .line 113
    iget-object p0, p0, Lcom/reandroid/xml/XMLElement;->mNamespaceList:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getOrCreateXMLNamespace(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/xml/XMLNamespace;
    .locals 1

    if-eqz p1, :cond_1

    if-eqz p2, :cond_1

    .line 167
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/xml/XMLElement;->getXMLNamespace(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/xml/XMLNamespace;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    .line 171
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLElement;->getRootElement()Lcom/reandroid/xml/XMLElement;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/xml/XMLElement;->newNamespace(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/xml/XMLNamespace;

    move-result-object p0

    return-object p0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public getParentDocument()Lcom/reandroid/xml/XMLDocument;
    .locals 1

    .line 363
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLElement;->getRootElement()Lcom/reandroid/xml/XMLElement;

    move-result-object p0

    .line 364
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLElement;->getParentNode()Lcom/reandroid/xml/XMLNode;

    move-result-object p0

    .line 365
    instance-of v0, p0, Lcom/reandroid/xml/XMLDocument;

    if-eqz v0, :cond_0

    .line 366
    check-cast p0, Lcom/reandroid/xml/XMLDocument;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getParentElement()Lcom/reandroid/xml/XMLElement;
    .locals 1

    .line 349
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLElement;->getParentNode()Lcom/reandroid/xml/XMLNode;

    move-result-object p0

    .line 350
    instance-of v0, p0, Lcom/reandroid/xml/XMLElement;

    if-eqz v0, :cond_0

    .line 351
    check-cast p0, Lcom/reandroid/xml/XMLElement;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getPrefix()Ljava/lang/String;
    .locals 0

    .line 81
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLElement;->getNamespace()Lcom/reandroid/xml/XMLNamespace;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 83
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLNamespace;->getPrefix()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getRootElement()Lcom/reandroid/xml/XMLElement;
    .locals 1

    .line 356
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLElement;->getParentElement()Lcom/reandroid/xml/XMLElement;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 358
    invoke-virtual {v0}, Lcom/reandroid/xml/XMLElement;->getRootElement()Lcom/reandroid/xml/XMLElement;

    move-result-object p0

    :cond_0
    return-object p0
.end method

.method public getTextContent()Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    .line 435
    invoke-virtual {p0, v0}, Lcom/reandroid/xml/XMLElement;->getTextContent(Z)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getTextContent(Z)Ljava/lang/String;
    .locals 3

    .line 438
    new-instance v0, Ljava/io/StringWriter;

    invoke-direct {v0}, Ljava/io/StringWriter;-><init>()V

    .line 440
    :try_start_0
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLElement;->iterator()Ljava/util/Iterator;

    move-result-object p0

    .line 441
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 442
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/xml/XMLNode;

    const/4 v2, 0x1

    .line 443
    invoke-virtual {v1, v0, v2, p1}, Lcom/reandroid/xml/XMLNode;->write(Ljava/lang/Appendable;ZZ)V

    goto :goto_0

    .line 445
    :cond_0
    invoke-virtual {v0}, Ljava/io/StringWriter;->flush()V

    .line 446
    invoke-virtual {v0}, Ljava/io/StringWriter;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 449
    :catch_0
    invoke-virtual {v0}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getUri()Ljava/lang/String;
    .locals 0

    .line 74
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLElement;->getNamespace()Lcom/reandroid/xml/XMLNamespace;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 76
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLNamespace;->getUri()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getXMLNamespace(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/xml/XMLNamespace;
    .locals 5

    const/4 v0, 0x0

    if-eqz p1, :cond_2

    if-eqz p2, :cond_2

    .line 178
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLElement;->getNamespaceCount()I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    .line 180
    invoke-virtual {p0, v2}, Lcom/reandroid/xml/XMLElement;->getNamespaceAt(I)Lcom/reandroid/xml/XMLNamespace;

    move-result-object v3

    .line 181
    invoke-virtual {v3, p1, p2}, Lcom/reandroid/xml/XMLNamespace;->isEqual(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 185
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLElement;->getParentElement()Lcom/reandroid/xml/XMLElement;

    move-result-object p0

    if-eqz p0, :cond_2

    .line 187
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/xml/XMLElement;->getXMLNamespace(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/xml/XMLNamespace;

    move-result-object p0

    return-object p0

    :cond_2
    return-object v0
.end method

.method public getXMLNamespaceByPrefix(Ljava/lang/String;)Lcom/reandroid/xml/XMLNamespace;
    .locals 5

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 212
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLElement;->getNamespaceCount()I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    .line 214
    invoke-virtual {p0, v2}, Lcom/reandroid/xml/XMLElement;->getNamespaceAt(I)Lcom/reandroid/xml/XMLNamespace;

    move-result-object v3

    .line 215
    invoke-virtual {v3}, Lcom/reandroid/xml/XMLNamespace;->getPrefix()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    return-object v3

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 219
    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLElement;->getParentElement()Lcom/reandroid/xml/XMLElement;

    move-result-object p0

    if-eqz p0, :cond_3

    .line 221
    invoke-virtual {p0, p1}, Lcom/reandroid/xml/XMLElement;->getXMLNamespaceByPrefix(Ljava/lang/String;)Lcom/reandroid/xml/XMLNamespace;

    move-result-object p0

    return-object p0

    :cond_3
    return-object v0
.end method

.method public getXMLNamespaceByUri(Ljava/lang/String;)Lcom/reandroid/xml/XMLNamespace;
    .locals 5

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 195
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLElement;->getNamespaceCount()I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    .line 197
    invoke-virtual {p0, v2}, Lcom/reandroid/xml/XMLElement;->getNamespaceAt(I)Lcom/reandroid/xml/XMLNamespace;

    move-result-object v3

    .line 198
    invoke-virtual {v3}, Lcom/reandroid/xml/XMLNamespace;->getUri()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    return-object v3

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 202
    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLElement;->getParentElement()Lcom/reandroid/xml/XMLElement;

    move-result-object p0

    if-eqz p0, :cond_3

    .line 204
    invoke-virtual {p0, p1}, Lcom/reandroid/xml/XMLElement;->getXMLNamespaceByUri(Ljava/lang/String;)Lcom/reandroid/xml/XMLNamespace;

    move-result-object p0

    return-object p0

    :cond_3
    return-object v0
.end method

.method public hasAttribute(Ljava/lang/String;)Z
    .locals 0

    .line 452
    invoke-virtual {p0, p1}, Lcom/reandroid/xml/XMLElement;->getAttribute(Ljava/lang/String;)Lcom/reandroid/xml/XMLAttribute;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isVoidHtml()Z
    .locals 0

    .line 463
    iget-boolean p0, p0, Lcom/reandroid/xml/XMLElement;->mVoidHtml:Z

    return p0
.end method

.method public listAttributes()Ljava/util/Collection;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Lcom/reandroid/xml/XMLAttribute;",
            ">;"
        }
    .end annotation

    .line 226
    iget-object p0, p0, Lcom/reandroid/xml/XMLElement;->mAttributes:Lcom/reandroid/utils/collection/ArrayCollection;

    return-object p0
.end method

.method public newAttribute()Lcom/reandroid/xml/XMLAttribute;
    .locals 1

    .line 142
    new-instance v0, Lcom/reandroid/xml/XMLAttribute;

    invoke-direct {v0}, Lcom/reandroid/xml/XMLAttribute;-><init>()V

    .line 143
    invoke-virtual {p0, v0}, Lcom/reandroid/xml/XMLElement;->addAttribute(Lcom/reandroid/xml/base/Attribute;)V

    return-object v0
.end method

.method public bridge synthetic newAttribute()Lcom/reandroid/xml/base/Attribute;
    .locals 0

    .line 37
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLElement;->newAttribute()Lcom/reandroid/xml/XMLAttribute;

    move-result-object p0

    return-object p0
.end method

.method public newComment()Lcom/reandroid/xml/XMLComment;
    .locals 1

    .line 137
    new-instance v0, Lcom/reandroid/xml/XMLComment;

    invoke-direct {v0}, Lcom/reandroid/xml/XMLComment;-><init>()V

    .line 138
    invoke-virtual {p0, v0}, Lcom/reandroid/xml/XMLElement;->add(Lcom/reandroid/xml/XMLNode;)Z

    return-object v0
.end method

.method public newElement()Lcom/reandroid/xml/XMLElement;
    .locals 1

    .line 124
    new-instance v0, Lcom/reandroid/xml/XMLElement;

    invoke-direct {v0}, Lcom/reandroid/xml/XMLElement;-><init>()V

    .line 125
    invoke-virtual {p0, v0}, Lcom/reandroid/xml/XMLElement;->add(Lcom/reandroid/xml/XMLNode;)Z

    return-object v0
.end method

.method public bridge synthetic newElement()Lcom/reandroid/xml/base/Element;
    .locals 0

    .line 37
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLElement;->newElement()Lcom/reandroid/xml/XMLElement;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic newNamespace(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/common/Namespace;
    .locals 0

    .line 37
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/xml/XMLElement;->newNamespace(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/xml/XMLNamespace;

    move-result-object p0

    return-object p0
.end method

.method public newNamespace(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/xml/XMLNamespace;
    .locals 1

    .line 118
    new-instance v0, Lcom/reandroid/xml/XMLNamespace;

    invoke-direct {v0, p1, p2}, Lcom/reandroid/xml/XMLNamespace;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 119
    invoke-virtual {p0, v0}, Lcom/reandroid/xml/XMLElement;->addNamespace(Lcom/reandroid/xml/XMLNamespace;)V

    return-object v0
.end method

.method public newText()Lcom/reandroid/xml/XMLText;
    .locals 1

    .line 130
    new-instance v0, Lcom/reandroid/xml/XMLText;

    invoke-direct {v0}, Lcom/reandroid/xml/XMLText;-><init>()V

    .line 131
    invoke-virtual {p0, v0}, Lcom/reandroid/xml/XMLElement;->add(Lcom/reandroid/xml/XMLNode;)Z

    return-object v0
.end method

.method public bridge synthetic newText()Lcom/reandroid/xml/base/Text;
    .locals 0

    .line 37
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLElement;->newText()Lcom/reandroid/xml/XMLText;

    move-result-object p0

    return-object p0
.end method

.method protected onEndParse(Lorg/xmlpull/v1/XmlPullParser;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 521
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v0

    const/4 v1, 0x3

    const/4 v2, 0x1

    if-ne v0, v1, :cond_2

    .line 523
    instance-of v0, p1, Lcom/reandroid/xml/kxml2/KXmlParser;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/xml/XMLElement;->size()I

    move-result v0

    if-nez v0, :cond_0

    .line 524
    move-object v0, p1

    check-cast v0, Lcom/reandroid/xml/kxml2/KXmlParser;

    .line 525
    invoke-virtual {v0}, Lcom/reandroid/xml/kxml2/KXmlParser;->isClosedWithTag()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 526
    const-string v0, ""

    invoke-virtual {p0, v0}, Lcom/reandroid/xml/XMLElement;->newText(Ljava/lang/String;)Lcom/reandroid/xml/XMLText;

    .line 532
    :cond_0
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/xml/XMLElement;->equalsName(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 533
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->nextToken()I

    return-void

    .line 534
    :cond_1
    invoke-static {p1}, Lcom/reandroid/xml/XMLUtil;->hasFeatureRelaxed(Lorg/xmlpull/v1/XmlPullParser;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 535
    invoke-virtual {p0, v2}, Lcom/reandroid/xml/XMLElement;->setVoidHtml(Z)V

    return-void

    :cond_2
    if-ne v0, v2, :cond_3

    .line 538
    invoke-virtual {p0, v2}, Lcom/reandroid/xml/XMLElement;->setVoidHtml(Z)V

    :cond_3
    return-void
.end method

.method protected onStartParse(Lorg/xmlpull/v1/XmlPullParser;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x2

    .line 512
    invoke-static {p1, v0}, Lcom/reandroid/xml/XMLUtil;->expectEvent(Lorg/xmlpull/v1/XmlPullParser;I)V

    .line 513
    invoke-direct {p0, p1}, Lcom/reandroid/xml/XMLElement;->parseNamespaces(Lorg/xmlpull/v1/XmlPullParser;)V

    .line 514
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getNamespace()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getPrefix()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/reandroid/xml/XMLElement;->setName(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 515
    invoke-virtual {p0, p1}, Lcom/reandroid/xml/XMLElement;->parseAttributes(Lorg/xmlpull/v1/XmlPullParser;)V

    .line 516
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->nextToken()I

    return-void
.end method

.method public parseAttributes(Lorg/xmlpull/v1/XmlPullParser;)V
    .locals 7

    .line 557
    const-string v0, "http://xmlpull.org/v1/doc/features.html#process-namespaces"

    invoke-interface {p1, v0}, Lorg/xmlpull/v1/XmlPullParser;->getFeature(Ljava/lang/String;)Z

    move-result v0

    .line 558
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeCount()I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    .line 560
    invoke-interface {p1, v2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object v3

    .line 561
    invoke-interface {p1, v2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v4

    .line 562
    invoke-static {v3, v4}, Lcom/reandroid/xml/XMLNamespace;->looksNamespace(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_1

    .line 563
    invoke-interface {p1, v2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeNamespace(I)Ljava/lang/String;

    move-result-object v5

    .line 564
    invoke-interface {p1, v2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributePrefix(I)Ljava/lang/String;

    move-result-object v6

    if-eqz v0, :cond_0

    .line 566
    invoke-static {v3}, Lcom/reandroid/xml/XMLUtil;->splitName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 568
    :cond_0
    invoke-virtual {p0, v5, v6, v3, v4}, Lcom/reandroid/xml/XMLElement;->addAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/xml/XMLElement;

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method public removeAttribute(Lcom/reandroid/xml/XMLAttribute;)Lcom/reandroid/xml/XMLAttribute;
    .locals 0

    .line 275
    iget-object p0, p0, Lcom/reandroid/xml/XMLElement;->mAttributes:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {p0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->remove(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    if-eqz p1, :cond_0

    const/4 p0, 0x0

    .line 276
    invoke-virtual {p1, p0}, Lcom/reandroid/xml/XMLAttribute;->setParentNode(Lcom/reandroid/xml/XMLNode;)V

    :cond_0
    return-object p1
.end method

.method public removeAttribute(Ljava/lang/String;)Lcom/reandroid/xml/XMLAttribute;
    .locals 0

    .line 272
    invoke-virtual {p0, p1}, Lcom/reandroid/xml/XMLElement;->getAttribute(Ljava/lang/String;)Lcom/reandroid/xml/XMLAttribute;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/xml/XMLElement;->removeAttribute(Lcom/reandroid/xml/XMLAttribute;)Lcom/reandroid/xml/XMLAttribute;

    move-result-object p0

    return-object p0
.end method

.method public removeAttributeAt(I)Lcom/reandroid/xml/XMLAttribute;
    .locals 0

    .line 281
    iget-object p0, p0, Lcom/reandroid/xml/XMLElement;->mAttributes:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {p0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->remove(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/xml/XMLAttribute;

    if-eqz p0, :cond_0

    const/4 p1, 0x0

    .line 283
    invoke-virtual {p0, p1}, Lcom/reandroid/xml/XMLAttribute;->setParentNode(Lcom/reandroid/xml/XMLNode;)V

    :cond_0
    return-object p0
.end method

.method public setAttribute(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/xml/XMLAttribute;
    .locals 2

    .line 288
    invoke-static {p1}, Lcom/reandroid/utils/StringsUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 291
    :cond_0
    invoke-virtual {p0, p1}, Lcom/reandroid/xml/XMLElement;->getAttribute(Ljava/lang/String;)Lcom/reandroid/xml/XMLAttribute;

    move-result-object v0

    if-nez v0, :cond_2

    .line 293
    invoke-static {p1, p2}, Lcom/reandroid/xml/XMLNamespace;->looksNamespace(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 294
    invoke-static {p1}, Lcom/reandroid/xml/XMLUtil;->splitName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p2, p1}, Lcom/reandroid/xml/XMLElement;->newNamespace(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/xml/XMLNamespace;

    return-object v0

    .line 296
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLElement;->newAttribute()Lcom/reandroid/xml/XMLAttribute;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/xml/XMLAttribute;->set(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/xml/XMLAttribute;

    return-object v0

    .line 299
    :cond_2
    invoke-virtual {v0, p2}, Lcom/reandroid/xml/XMLAttribute;->setValue(Ljava/lang/String;)V

    return-object v0
.end method

.method public setName(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 404
    invoke-virtual {p0, v0, v0, p1}, Lcom/reandroid/xml/XMLElement;->setName(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setName(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 407
    invoke-virtual {p0, p1, v0, p2}, Lcom/reandroid/xml/XMLElement;->setName(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setName(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 410
    invoke-static {p3}, Lcom/reandroid/xml/XMLUtil;->splitName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/reandroid/xml/XMLElement;->mName:Ljava/lang/String;

    if-nez p2, :cond_0

    .line 412
    invoke-static {p3}, Lcom/reandroid/xml/XMLUtil;->splitPrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 414
    :cond_0
    invoke-static {p1}, Lcom/reandroid/xml/XMLUtil;->isEmpty(Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_1

    const/4 p1, 0x0

    :cond_1
    if-nez p1, :cond_3

    if-nez p2, :cond_2

    return-void

    .line 422
    :cond_2
    invoke-virtual {p0, p2}, Lcom/reandroid/xml/XMLElement;->getXMLNamespaceByPrefix(Ljava/lang/String;)Lcom/reandroid/xml/XMLNamespace;

    move-result-object p1

    if-nez p1, :cond_4

    .line 424
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "Namespace not found for prefix: "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 427
    :cond_3
    invoke-virtual {p0, p1}, Lcom/reandroid/xml/XMLElement;->getXMLNamespaceByUri(Ljava/lang/String;)Lcom/reandroid/xml/XMLNamespace;

    move-result-object p2

    if-eqz p2, :cond_5

    move-object p1, p2

    .line 432
    :cond_4
    invoke-virtual {p0, p1}, Lcom/reandroid/xml/XMLElement;->setNamespace(Lcom/reandroid/xml/XMLNamespace;)V

    return-void

    .line 429
    :cond_5
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Namespace not found for uri: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public setNamespace(Lcom/reandroid/common/Namespace;)V
    .locals 1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    .line 95
    invoke-virtual {p0, p1, p1}, Lcom/reandroid/xml/XMLElement;->setNamespace(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 97
    :cond_0
    invoke-interface {p1}, Lcom/reandroid/common/Namespace;->getUri()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1}, Lcom/reandroid/common/Namespace;->getPrefix()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/xml/XMLElement;->setNamespace(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setNamespace(Lcom/reandroid/xml/XMLNamespace;)V
    .locals 0

    .line 91
    iput-object p1, p0, Lcom/reandroid/xml/XMLElement;->mNamespace:Lcom/reandroid/xml/XMLNamespace;

    return-void
.end method

.method public setNamespace(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 101
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/xml/XMLElement;->getOrCreateXMLNamespace(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/xml/XMLNamespace;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/xml/XMLElement;->setNamespace(Lcom/reandroid/xml/XMLNamespace;)V

    return-void
.end method

.method public setTextContent(Ljava/lang/String;Z)V
    .locals 0

    .line 455
    invoke-super {p0}, Lcom/reandroid/xml/XMLNodeTree;->clear()V

    if-eqz p2, :cond_0

    .line 457
    invoke-static {p1}, Lcom/reandroid/xml/XMLUtil;->escapeXmlChars(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 459
    :cond_0
    invoke-virtual {p0, p1}, Lcom/reandroid/xml/XMLElement;->addText(Ljava/lang/String;)V

    return-void
.end method

.method public setVoidHtml(Z)V
    .locals 0

    .line 466
    iput-boolean p1, p0, Lcom/reandroid/xml/XMLElement;->mVoidHtml:Z

    if-eqz p1, :cond_0

    .line 468
    invoke-direct {p0}, Lcom/reandroid/xml/XMLElement;->transferChildrenToParent()V

    :cond_0
    return-void
.end method

.method startSerialize(Lorg/xmlpull/v1/XmlSerializer;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 486
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLElement;->getNamespaceCount()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_0

    .line 488
    invoke-virtual {p0, v2}, Lcom/reandroid/xml/XMLElement;->getNamespaceAt(I)Lcom/reandroid/xml/XMLNamespace;

    move-result-object v3

    .line 489
    invoke-virtual {v3}, Lcom/reandroid/xml/XMLNamespace;->getPrefix()Ljava/lang/String;

    move-result-object v4

    .line 490
    invoke-virtual {v3}, Lcom/reandroid/xml/XMLNamespace;->getUri()Ljava/lang/String;

    move-result-object v3

    .line 489
    invoke-interface {p1, v4, v3}, Lorg/xmlpull/v1/XmlSerializer;->setPrefix(Ljava/lang/String;Ljava/lang/String;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 492
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLElement;->getUri()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v1}, Lcom/reandroid/xml/XMLElement;->getName(Z)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v0, v2}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 493
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLElement;->getAttributeCount()I

    move-result v0

    :goto_1
    if-ge v1, v0, :cond_1

    .line 495
    invoke-virtual {p0, v1}, Lcom/reandroid/xml/XMLElement;->getAttributeAt(I)Lcom/reandroid/xml/XMLAttribute;

    move-result-object v2

    invoke-virtual {v2, p1}, Lcom/reandroid/xml/XMLAttribute;->serialize(Lorg/xmlpull/v1/XmlSerializer;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_1
    return-void
.end method

.method write(Ljava/lang/Appendable;ZZ)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x3c

    .line 574
    invoke-interface {p1, v0}, Ljava/lang/Appendable;->append(C)Ljava/lang/Appendable;

    .line 575
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLElement;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/lang/Appendable;->append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;

    .line 576
    invoke-virtual {p0, p1, p2, p3}, Lcom/reandroid/xml/XMLElement;->appendAttributes(Ljava/lang/Appendable;ZZ)V

    .line 578
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLElement;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    .line 579
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    if-nez v1, :cond_0

    .line 581
    const-string v1, ">"

    invoke-interface {p1, v1}, Ljava/lang/Appendable;->append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;

    .line 583
    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/xml/XMLNode;

    .line 584
    invoke-virtual {v1, p1, p2, p3}, Lcom/reandroid/xml/XMLNode;->write(Ljava/lang/Appendable;ZZ)V

    const/4 v1, 0x1

    goto :goto_0

    .line 587
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLElement;->isVoidHtml()Z

    move-result p2

    if-nez p2, :cond_3

    if-eqz v1, :cond_2

    .line 589
    const-string p2, "</"

    invoke-interface {p1, p2}, Ljava/lang/Appendable;->append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;

    .line 590
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLElement;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-interface {p1, p0}, Ljava/lang/Appendable;->append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;

    const/16 p0, 0x3e

    .line 591
    invoke-interface {p1, p0}, Ljava/lang/Appendable;->append(C)Ljava/lang/Appendable;

    return-void

    .line 593
    :cond_2
    const-string p0, " />"

    invoke-interface {p1, p0}, Ljava/lang/Appendable;->append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;

    :cond_3
    return-void
.end method
