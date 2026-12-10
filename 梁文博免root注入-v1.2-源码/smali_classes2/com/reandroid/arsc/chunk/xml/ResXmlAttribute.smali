.class public Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;
.super Lcom/reandroid/arsc/value/AttributeValue;

# interfaces
.implements Lcom/reandroid/xml/base/Attribute;
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/arsc/value/AttributeValue;",
        "Lcom/reandroid/xml/base/Attribute;",
        "Ljava/lang/Comparable<",
        "Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;",
        ">;"
    }
.end annotation


# static fields
.field public static final ATTRIBUTE_NAME_CLASS:Ljava/lang/String;

.field public static final ATTRIBUTE_NAME_STYLE:Ljava/lang/String;

.field public static final ATTRIBUTE_RESOURCE_ID_id:I

.field private static final OFFSET_NAME:I = 0x4

.field private static final OFFSET_NS:I = 0x0

.field private static final OFFSET_SIZE:I = 0xc

.field private static final OFFSET_STRING:I = 0x8


# instance fields
.field private mLinkedNamespace:Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;

.field private mNSReference:Lcom/reandroid/arsc/item/ReferenceItem;

.field private mNameIdReference:Lcom/reandroid/arsc/item/ReferenceItem;

.field private mNameReference:Lcom/reandroid/arsc/item/ReferenceItem;

.field private mValueStringReference:Lcom/reandroid/arsc/item/ReferenceItem;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const v0, 0x10100d0

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->ATTRIBUTE_RESOURCE_ID_id:I

    const-string v0, "class"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->ATTRIBUTE_NAME_CLASS:Ljava/lang/String;

    const-string v0, "style"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->ATTRIBUTE_NAME_STYLE:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    const/16 v0, 0x14

    invoke-direct {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;-><init>(I)V

    return-void
.end method

.method public constructor <init>(I)V
    .locals 1

    const/16 v0, 0xc

    invoke-direct {p0, p1, v0}, Lcom/reandroid/arsc/value/AttributeValue;-><init>(II)V

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getBytesInternal()[B

    move-result-object p0

    const/4 p1, 0x0

    const/4 v0, -0x1

    invoke-static {p0, p1, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->putInteger([BII)V

    const/4 p1, 0x4

    invoke-static {p0, p1, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->putInteger([BII)V

    const/16 p1, 0x8

    invoke-static {p0, p1, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->putInteger([BII)V

    return-void
.end method

.method private autoSetNamespace(Lcom/reandroid/arsc/model/ResourceEntry;)Z
    .locals 5

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/arsc/model/ResourceEntry;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object p1

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getPrefix()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getUri()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/PackageBlock;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/PackageBlock;->isMultiPackage()Z

    move-result v4

    if-nez v4, :cond_1

    invoke-static {v1, v3}, Lcom/reandroid/common/Namespace;->isValidPrefix(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-static {v2, v3}, Lcom/reandroid/common/Namespace;->isValidUri(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    return v0

    :cond_1
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/PackageBlock;->getPrefix()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/PackageBlock;->getUri()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setNamespace(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private buildErrorMessage(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getParentElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, ", at line = "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getLineNumber()I

    move-result v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, ", <"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getName(Z)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getName(Z)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "=\""

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "\""

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private getOrCreateAttributeName(Ljava/lang/String;I)Lcom/reandroid/arsc/item/ResXmlString;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getStringPool()Lcom/reandroid/arsc/pool/ResXmlStringPool;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    invoke-virtual {p0, p2, p1}, Lcom/reandroid/arsc/pool/ResXmlStringPool;->getOrCreate(ILjava/lang/String;)Lcom/reandroid/arsc/item/ResXmlString;

    move-result-object p0

    return-object p0
.end method

.method private getResXmlID()Lcom/reandroid/arsc/item/ResXmlID;
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getNameReference()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getStringItem(I)Lcom/reandroid/arsc/item/StringItem;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/item/ResXmlString;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ResXmlString;->getResXmlID()Lcom/reandroid/arsc/item/ResXmlID;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private getResXmlIDMap()Lcom/reandroid/arsc/chunk/xml/ResXmlIDMap;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getParentElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getParentDocument()Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->getResXmlIDMap()Lcom/reandroid/arsc/chunk/xml/ResXmlIDMap;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private getStartNamespace()Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;
    .locals 4

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getNamespaceReference()I

    move-result v0

    const/4 v1, 0x0

    if-gez v0, :cond_0

    return-object v1

    :cond_0
    iget-object v2, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->mLinkedNamespace:Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;->getUriReference()I

    move-result v3

    if-ne v3, v0, :cond_1

    return-object v2

    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getParentElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    if-eqz p0, :cond_2

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getNamespaceForUriReference(I)Lcom/reandroid/arsc/chunk/xml/ResXmlNamespace;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;

    return-object p0

    :cond_2
    return-object v1
.end method

.method private getString(I)Ljava/lang/String;
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getStringPool()Lcom/reandroid/arsc/pool/ResXmlStringPool;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    :cond_0
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getStringItem(I)Lcom/reandroid/arsc/item/StringItem;

    move-result-object p0

    if-nez p0, :cond_1

    return-object v1

    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StringItem;->getHtml()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private getStringItem(I)Lcom/reandroid/arsc/item/StringItem;
    .locals 1

    const/4 v0, 0x0

    if-gez p1, :cond_0

    return-object v0

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getStringPool()Lcom/reandroid/arsc/pool/ResXmlStringPool;

    move-result-object p0

    if-nez p0, :cond_1

    return-object v0

    :cond_1
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/pool/StringPool;->get(I)Lcom/reandroid/arsc/item/StringItem;

    move-result-object p0

    return-object p0
.end method

.method private link(I)Lcom/reandroid/arsc/item/ReferenceItem;
    .locals 3

    const/4 v0, 0x0

    if-gez p1, :cond_0

    return-object v0

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getStringPool()Lcom/reandroid/arsc/pool/ResXmlStringPool;

    move-result-object v1

    if-nez v1, :cond_1

    return-object v0

    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getBytesInternal()[B

    move-result-object v2

    invoke-static {v2, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getInteger([BI)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/reandroid/arsc/pool/StringPool;->get(I)Lcom/reandroid/arsc/item/StringItem;

    move-result-object v1

    if-nez v1, :cond_2

    return-object v0

    :cond_2
    new-instance v0, Lcom/reandroid/arsc/item/ReferenceBlock;

    invoke-direct {v0, p0, p1}, Lcom/reandroid/arsc/item/ReferenceBlock;-><init>(Lcom/reandroid/arsc/base/Block;I)V

    invoke-virtual {v1, v0}, Lcom/reandroid/arsc/item/StringItem;->addReference(Lcom/reandroid/arsc/item/ReferenceItem;)V

    return-object v0
.end method

.method private linkAll()V
    .locals 1

    iget-object v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->mNSReference:Lcom/reandroid/arsc/item/ReferenceItem;

    invoke-direct {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->unlink(Lcom/reandroid/arsc/item/ReferenceItem;)V

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->link(I)Lcom/reandroid/arsc/item/ReferenceItem;

    move-result-object v0

    iput-object v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->mNSReference:Lcom/reandroid/arsc/item/ReferenceItem;

    iget-object v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->mNameReference:Lcom/reandroid/arsc/item/ReferenceItem;

    invoke-direct {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->unlink(Lcom/reandroid/arsc/item/ReferenceItem;)V

    const/4 v0, 0x4

    invoke-direct {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->link(I)Lcom/reandroid/arsc/item/ReferenceItem;

    move-result-object v0

    iput-object v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->mNameReference:Lcom/reandroid/arsc/item/ReferenceItem;

    iget-object v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->mValueStringReference:Lcom/reandroid/arsc/item/ReferenceItem;

    invoke-direct {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->unlink(Lcom/reandroid/arsc/item/ReferenceItem;)V

    const/16 v0, 0x8

    invoke-direct {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->link(I)Lcom/reandroid/arsc/item/ReferenceItem;

    move-result-object v0

    iput-object v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->mValueStringReference:Lcom/reandroid/arsc/item/ReferenceItem;

    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->linkNameId()V

    return-void
.end method

.method private linkNameId()V
    .locals 3

    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getResXmlID()Lcom/reandroid/arsc/item/ResXmlID;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->mNameIdReference:Lcom/reandroid/arsc/item/ReferenceItem;

    if-eqz v1, :cond_1

    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/item/ResXmlID;->hasReference(Lcom/reandroid/arsc/base/Block;)Z

    move-result v1

    if-eqz v1, :cond_1

    :cond_0
    return-void

    :cond_1
    invoke-direct {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->unLinkNameId(Lcom/reandroid/arsc/item/ResXmlID;)V

    new-instance v1, Lcom/reandroid/arsc/item/ReferenceBlock;

    const/4 v2, 0x4

    invoke-direct {v1, p0, v2}, Lcom/reandroid/arsc/item/ReferenceBlock;-><init>(Lcom/reandroid/arsc/base/Block;I)V

    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/item/ResXmlID;->addReference(Lcom/reandroid/arsc/item/ReferenceItem;)V

    iput-object v1, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->mNameIdReference:Lcom/reandroid/arsc/item/ReferenceItem;

    return-void
.end method

.method private linkStartNameSpace()V
    .locals 1

    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->unLinkStartNameSpace()V

    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getStartNamespace()Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iput-object v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->mLinkedNamespace:Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;

    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;->addAttributeReference(Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;)V

    return-void
.end method

.method private logEncodeError(Lcom/reandroid/arsc/coder/EncodeResult;Ljava/lang/String;)V
    .locals 1

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {p1}, Lcom/reandroid/arsc/coder/EncodeResult;->getError()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1, p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->buildErrorMessage(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return-void
.end method

.method private setUriWithNullPrefix(Ljava/lang/String;)Z
    .locals 1

    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->unLinkStartNameSpace()V

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getStringPool()Lcom/reandroid/arsc/pool/ResXmlStringPool;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/pool/ResXmlStringPool;->getOrCreate(Ljava/lang/String;)Lcom/reandroid/arsc/item/ResXmlString;

    move-result-object p1

    invoke-virtual {p1}, Lcom/reandroid/arsc/item/ResXmlString;->getIndex()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setUriReference(I)V

    const/4 p0, 0x1

    return p0
.end method

.method private unLinkNameId(Lcom/reandroid/arsc/item/ResXmlID;)V
    .locals 1

    iget-object v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->mNameIdReference:Lcom/reandroid/arsc/item/ReferenceItem;

    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    invoke-virtual {p1, v0}, Lcom/reandroid/arsc/item/ResXmlID;->removeReference(Lcom/reandroid/arsc/item/ReferenceItem;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->mNameIdReference:Lcom/reandroid/arsc/item/ReferenceItem;

    invoke-virtual {p1}, Lcom/reandroid/arsc/item/ResXmlID;->hasReference()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getResXmlIDMap()Lcom/reandroid/arsc/chunk/xml/ResXmlIDMap;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlIDMap;->removeSafely(Lcom/reandroid/arsc/item/ResXmlID;)V

    :cond_0
    return-void
.end method

.method private unLinkStartNameSpace()V
    .locals 2

    iget-object v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->mLinkedNamespace:Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->mLinkedNamespace:Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;

    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;->removeAttributeReference(Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;)V

    return-void
.end method

.method private unlink(Lcom/reandroid/arsc/item/ReferenceItem;)V
    .locals 0

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getStringPool()Lcom/reandroid/arsc/pool/ResXmlStringPool;

    move-result-object p0

    if-nez p0, :cond_1

    :cond_0
    return-void

    :cond_1
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/pool/ResXmlStringPool;->removeReference(Lcom/reandroid/arsc/item/ReferenceItem;)Lcom/reandroid/arsc/item/StringItem;

    return-void
.end method

.method private unlinkAll()V
    .locals 1

    iget-object v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->mNSReference:Lcom/reandroid/arsc/item/ReferenceItem;

    invoke-direct {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->unlink(Lcom/reandroid/arsc/item/ReferenceItem;)V

    iget-object v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->mNameReference:Lcom/reandroid/arsc/item/ReferenceItem;

    invoke-direct {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->unlink(Lcom/reandroid/arsc/item/ReferenceItem;)V

    iget-object v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->mValueStringReference:Lcom/reandroid/arsc/item/ReferenceItem;

    invoke-direct {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->unlink(Lcom/reandroid/arsc/item/ReferenceItem;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->mNSReference:Lcom/reandroid/arsc/item/ReferenceItem;

    iput-object v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->mNameReference:Lcom/reandroid/arsc/item/ReferenceItem;

    iput-object v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->mValueStringReference:Lcom/reandroid/arsc/item/ReferenceItem;

    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getResXmlID()Lcom/reandroid/arsc/item/ResXmlID;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->unLinkNameId(Lcom/reandroid/arsc/item/ResXmlID;)V

    return-void
.end method


# virtual methods
.method public autoSetName()Z
    .locals 1

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->autoSetName(Z)Z

    move-result p0

    return p0
.end method

.method public autoSetName(Z)Z
    .locals 4

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getNameId()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_2

    if-eqz p1, :cond_1

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getUri()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/reandroid/common/Namespace;->isExternalUri(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p1}, Lcom/reandroid/common/Namespace;->isValidUri(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getPrefix()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/reandroid/common/Namespace;->isValidPrefix(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_1

    :cond_0
    const/4 p1, 0x0

    invoke-virtual {p0, p1, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setNamespace(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0

    :cond_1
    return v1

    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->resolveName()Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object p1

    if-eqz p1, :cond_5

    invoke-virtual {p1}, Lcom/reandroid/arsc/model/ResourceEntry;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_5

    invoke-virtual {p1}, Lcom/reandroid/arsc/model/ResourceEntry;->getName()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_3

    return v1

    :cond_3
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->autoSetNamespace(Lcom/reandroid/arsc/model/ResourceEntry;)Z

    move-result p1

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v2, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setName(Ljava/lang/String;I)V

    if-nez p1, :cond_4

    invoke-static {v3, v2}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_4

    return v1

    :cond_4
    const/4 p0, 0x1

    return p0

    :cond_5
    return v1
.end method

.method public autoSetNamespace()Z
    .locals 1

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->autoSetNamespace(Z)Z

    move-result p0

    return p0
.end method

.method public autoSetNamespace(Z)Z
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getNameId()I

    move-result v0

    if-nez v0, :cond_2

    if-eqz p1, :cond_1

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getUri()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/reandroid/common/Namespace;->isExternalUri(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p1}, Lcom/reandroid/common/Namespace;->isValidUri(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getPrefix()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/reandroid/common/Namespace;->isValidPrefix(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_1

    :cond_0
    const/4 p1, 0x0

    invoke-virtual {p0, p1, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setNamespace(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0

    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->resolveName()Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->autoSetNamespace(Lcom/reandroid/arsc/model/ResourceEntry;)Z

    move-result p0

    return p0
.end method

.method public compareTo(Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;)I
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getNameId()I

    move-result v0

    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getNameId()I

    move-result v1

    if-nez v0, :cond_0

    if-eqz v1, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    if-nez v1, :cond_1

    if-eqz v0, :cond_1

    const/4 p0, -0x1

    return p0

    :cond_1
    if-eqz v0, :cond_2

    invoke-static {v0, v1}, Lcom/reandroid/utils/CompareUtil;->compare(II)I

    move-result p0

    return p0

    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getName()Ljava/lang/String;

    move-result-object p0

    const-string v0, ""

    if-nez p0, :cond_3

    move-object p0, v0

    :cond_3
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getName()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_4

    move-object v0, p1

    :cond_4
    invoke-virtual {p0, v0}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    check-cast p1, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->compareTo(Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;)I

    move-result p0

    return p0
.end method

.method public decodeName(Z)Ljava/lang/String;
    .locals 4

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getNameId()I

    move-result v0

    const-string v1, ":"

    if-nez v0, :cond_2

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getName(Z)Ljava/lang/String;

    move-result-object v0

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->decodePrefix()Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_1

    :cond_0
    return-object v0

    :cond_1
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->resolveName()Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object v2

    if-eqz v2, :cond_4

    invoke-virtual {v2}, Lcom/reandroid/arsc/model/ResourceEntry;->isDeclared()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-virtual {v2}, Lcom/reandroid/arsc/model/ResourceEntry;->getName()Ljava/lang/String;

    move-result-object v0

    if-eqz p1, :cond_3

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->decodePrefix()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_3

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_3
    return-object v0

    :cond_4
    invoke-static {v0}, Lcom/reandroid/arsc/coder/ValueCoder;->decodeUnknownNameId(I)Ljava/lang/String;

    move-result-object v0

    if-eqz p1, :cond_5

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->decodePrefix()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_5

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_5
    return-object v0
.end method

.method public decodePrefix()Ljava/lang/String;
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getNameId()I

    move-result v0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getPrefix()Ljava/lang/String;

    move-result-object v1

    if-nez v0, :cond_1

    invoke-static {v1}, Lcom/reandroid/common/Namespace;->isValidPrefix(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getUri()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/common/Namespace;->isExternalUri(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_2

    :cond_0
    const/4 p0, 0x0

    return-object p0

    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->resolveName()Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object p0

    if-eqz p0, :cond_4

    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceEntry;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->isMultiPackage()Z

    move-result v0

    if-nez v0, :cond_3

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/reandroid/common/Namespace;->isValidPrefix(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    :cond_2
    return-object v1

    :cond_3
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getPrefix()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_4
    invoke-static {v0}, Lcom/reandroid/common/Namespace;->prefixForResourceId(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public decodeToXml()Lcom/reandroid/xml/XMLAttribute;
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->toXml(Z)Lcom/reandroid/xml/XMLAttribute;

    move-result-object p0

    return-object p0
.end method

.method public decodeUri()Ljava/lang/String;
    .locals 3

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getUri()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getNameId()I

    move-result v1

    if-nez v1, :cond_0

    invoke-static {v0}, Lcom/reandroid/common/Namespace;->isExternalUri(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_2

    const/4 p0, 0x0

    return-object p0

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->resolveName()Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object p0

    invoke-static {v0, v1}, Lcom/reandroid/common/Namespace;->isValidUri(Ljava/lang/String;I)Z

    move-result v2

    if-nez v2, :cond_2

    if-nez p0, :cond_1

    invoke-static {v1}, Lcom/reandroid/common/Namespace;->uriForResourceId(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceEntry;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getUri()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2
    return-object v0
.end method

.method public encode(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0, p1, p2, p3}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->encodeAttributeName(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object p1

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object p2

    invoke-static {p2, p4}, Lcom/reandroid/arsc/coder/ValueCoder;->encodeReference(Lcom/reandroid/arsc/chunk/PackageBlock;Ljava/lang/String;)Lcom/reandroid/arsc/coder/EncodeResult;

    move-result-object p2

    if-eqz p2, :cond_1

    invoke-virtual {p2}, Lcom/reandroid/arsc/coder/EncodeResult;->isError()Z

    move-result p1

    if-nez p1, :cond_0

    invoke-virtual {p0, p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setValue(Lcom/reandroid/arsc/coder/EncodeResult;)V

    return-void

    :cond_0
    new-instance p1, Ljava/io/IOException;

    invoke-virtual {p2}, Lcom/reandroid/arsc/coder/EncodeResult;->getError()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p2, p4}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->buildErrorMessage(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    if-eqz p1, :cond_2

    invoke-virtual {p1}, Lcom/reandroid/arsc/model/ResourceEntry;->resolveReference()Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object p1

    :cond_2
    if-eqz p1, :cond_8

    invoke-virtual {p1}, Lcom/reandroid/arsc/model/ResourceEntry;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_8

    invoke-virtual {p1}, Lcom/reandroid/arsc/model/ResourceEntry;->get()Lcom/reandroid/arsc/value/Entry;

    move-result-object p1

    invoke-static {p1}, Lcom/reandroid/arsc/value/attribute/AttributeBag;->create(Lcom/reandroid/arsc/value/Entry;)Lcom/reandroid/arsc/value/attribute/AttributeBag;

    move-result-object p1

    invoke-virtual {p1, p4}, Lcom/reandroid/arsc/value/attribute/AttributeBag;->encode(Ljava/lang/String;)Lcom/reandroid/arsc/coder/EncodeResult;

    move-result-object p1

    if-eqz p1, :cond_6

    iget-object p2, p1, Lcom/reandroid/arsc/coder/EncodeResult;->valueType:Lcom/reandroid/arsc/value/ValueType;

    sget-object p3, Lcom/reandroid/arsc/value/ValueType;->STRING:Lcom/reandroid/arsc/value/ValueType;

    if-ne p2, p3, :cond_3

    invoke-static {p4}, Lcom/reandroid/arsc/coder/XmlSanitizer;->unEscapeSpecialCharacter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setValueAsString(Ljava/lang/String;)V

    return-void

    :cond_3
    invoke-virtual {p1}, Lcom/reandroid/arsc/coder/EncodeResult;->isError()Z

    move-result p2

    if-eqz p2, :cond_5

    if-nez p5, :cond_4

    invoke-direct {p0, p1, p4}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->logEncodeError(Lcom/reandroid/arsc/coder/EncodeResult;Ljava/lang/String;)V

    goto :goto_0

    :cond_4
    new-instance p2, Ljava/io/IOException;

    invoke-virtual {p1}, Lcom/reandroid/arsc/coder/EncodeResult;->getError()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1, p4}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->buildErrorMessage(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p2, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p2

    :cond_5
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setValue(Lcom/reandroid/arsc/coder/EncodeResult;)V

    return-void

    :cond_6
    :goto_0
    invoke-static {p4}, Lcom/reandroid/arsc/coder/ValueCoder;->encode(Ljava/lang/String;)Lcom/reandroid/arsc/coder/EncodeResult;

    move-result-object p1

    if-eqz p1, :cond_7

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setValue(Lcom/reandroid/arsc/coder/EncodeResult;)V

    return-void

    :cond_7
    invoke-static {p4}, Lcom/reandroid/arsc/coder/XmlSanitizer;->unEscapeSpecialCharacter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setValueAsString(Ljava/lang/String;)V

    return-void

    :cond_8
    invoke-static {p4}, Lcom/reandroid/arsc/coder/ValueCoder;->encode(Ljava/lang/String;)Lcom/reandroid/arsc/coder/EncodeResult;

    move-result-object p1

    if-eqz p1, :cond_9

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setValue(Lcom/reandroid/arsc/coder/EncodeResult;)V

    return-void

    :cond_9
    invoke-static {p4}, Lcom/reandroid/arsc/coder/XmlSanitizer;->unEscapeSpecialCharacter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setValueAsString(Ljava/lang/String;)V

    return-void
.end method

.method public encode(ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0, p2, p3, p4}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->encodeAttributeName(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object p2

    invoke-super {p0, p1, p2, p5}, Lcom/reandroid/arsc/value/AttributeValue;->encodeStyleValue(ZLcom/reandroid/arsc/model/ResourceEntry;Ljava/lang/String;)Lcom/reandroid/arsc/coder/EncodeResult;

    move-result-object p1

    invoke-virtual {p1}, Lcom/reandroid/arsc/coder/EncodeResult;->isError()Z

    move-result p2

    if-nez p2, :cond_0

    return-void

    :cond_0
    new-instance p2, Ljava/io/IOException;

    invoke-virtual {p1}, Lcom/reandroid/arsc/coder/EncodeResult;->getError()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1, p5}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->buildErrorMessage(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p2, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public encodeAttributeName(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/model/ResourceEntry;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setNamespace(Ljava/lang/String;Ljava/lang/String;)Z

    invoke-static {p1}, Lcom/reandroid/common/Namespace;->isValidUri(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-eqz v0, :cond_2

    invoke-static {p1}, Lcom/reandroid/common/Namespace;->isExternalUri(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_2

    invoke-super {p0, p2, p3}, Lcom/reandroid/arsc/value/AttributeValue;->encodeAttrName(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object p1

    if-eqz p1, :cond_0

    return-object p1

    :cond_0
    invoke-static {p2}, Lcom/reandroid/utils/StringsUtil;->emptyToNull(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_1

    invoke-virtual {p0, p3, v2}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setName(Ljava/lang/String;I)V

    return-object v1

    :cond_1
    new-instance p0, Ljava/io/IOException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Unknown attribute name \'"

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ":"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "\'"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-virtual {p0, p3, v2}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setName(Ljava/lang/String;I)V

    return-object v1
.end method

.method public equalsName(Ljava/lang/String;)Z
    .locals 3

    const/4 v0, 0x0

    if-nez p1, :cond_1

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getName()Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    return v0

    :cond_1
    invoke-static {p1}, Lcom/reandroid/xml/XMLUtil;->splitPrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_2

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getPrefix()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v0

    :cond_2
    invoke-static {p1}, Lcom/reandroid/xml/XMLUtil;->splitName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public equalsNameId(I)Z
    .locals 0

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getNameId()I

    move-result p0

    if-ne p1, p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public equalsNameWithNoId(Ljava/lang/String;)Z
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getNameId()I

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->equalsName(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public bridge synthetic fromJson(Lcom/reandroid/json/JSONItem;)V
    .locals 0

    check-cast p1, Lcom/reandroid/json/JSONObject;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->fromJson(Lcom/reandroid/json/JSONObject;)V

    return-void
.end method

.method public fromJson(Lcom/reandroid/json/JSONObject;)V
    .locals 3

    sget-object v0, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->JSON_name:Ljava/lang/String;

    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Lcom/reandroid/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->JSON_id:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {p1, v1, v2}, Lcom/reandroid/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setName(Ljava/lang/String;I)V

    sget-object v0, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->JSON_uri:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Lcom/reandroid/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sget-object v2, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->JSON_prefix:Ljava/lang/String;

    invoke-virtual {p1, v2, v1}, Lcom/reandroid/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setNamespace(Ljava/lang/String;Ljava/lang/String;)Z

    invoke-super {p0, p1}, Lcom/reandroid/arsc/value/AttributeValue;->fromJson(Lcom/reandroid/json/JSONObject;)V

    return-void
.end method

.method public getAttributesUnitSize()I
    .locals 0

    invoke-super {p0}, Lcom/reandroid/arsc/value/AttributeValue;->getSize()I

    move-result p0

    add-int/lit8 p0, p0, 0xc

    return p0
.end method

.method public getLineNumber()I
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getParentNode()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getLineNumber()I

    move-result p0

    return p0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getNameReference()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getName(Z)Ljava/lang/String;
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getName()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getPrefix()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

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

.method public getNameId()I
    .locals 0

    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getResXmlID()Lcom/reandroid/arsc/item/ResXmlID;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ResXmlID;->get()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method getNameReference()I
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getBytesInternal()[B

    move-result-object p0

    const/4 v0, 0x4

    invoke-static {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getInteger([BI)I

    move-result p0

    return p0
.end method

.method public getNamespace()Lcom/reandroid/arsc/chunk/xml/ResXmlNamespace;
    .locals 0

    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getStartNamespace()Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getNamespace()Lcom/reandroid/common/Namespace;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getNamespace()Lcom/reandroid/arsc/chunk/xml/ResXmlNamespace;

    move-result-object p0

    return-object p0
.end method

.method getNamespaceReference()I
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getBytesInternal()[B

    move-result-object p0

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getInteger([BI)I

    move-result p0

    return p0
.end method

.method public bridge synthetic getParentChunk()Lcom/reandroid/arsc/chunk/ParentChunk;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getParentChunk()Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;

    move-result-object p0

    return-object p0
.end method

.method public getParentChunk()Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getParentElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getParentDocument()Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getParentElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;
    .locals 1

    const-class v0, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getParent(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    return-object p0
.end method

.method public getParentNode()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;
    .locals 1

    const-class v0, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    return-object p0
.end method

.method public bridge synthetic getParentNode()Lcom/reandroid/xml/base/Element;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getParentNode()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getParentNode()Lcom/reandroid/xml/base/Node;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getParentNode()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    return-object p0
.end method

.method public getPrefix()Ljava/lang/String;
    .locals 0

    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getStartNamespace()Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;->getPrefix()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getStringPool()Lcom/reandroid/arsc/pool/ResXmlStringPool;
    .locals 1

    invoke-super {p0}, Lcom/reandroid/arsc/value/AttributeValue;->getStringPool()Lcom/reandroid/arsc/pool/StringPool;

    move-result-object p0

    instance-of v0, p0, Lcom/reandroid/arsc/pool/ResXmlStringPool;

    if-eqz v0, :cond_0

    check-cast p0, Lcom/reandroid/arsc/pool/ResXmlStringPool;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public bridge synthetic getStringPool()Lcom/reandroid/arsc/pool/StringPool;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getStringPool()Lcom/reandroid/arsc/pool/ResXmlStringPool;

    move-result-object p0

    return-object p0
.end method

.method public getUri()Ljava/lang/String;
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getNamespaceReference()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getValueString()Ljava/lang/String;
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getValueStringReference()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method getValueStringReference()I
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getBytesInternal()[B

    move-result-object p0

    const/16 v0, 0x8

    invoke-static {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getInteger([BI)I

    move-result p0

    return p0
.end method

.method public isEqual(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 2

    const/4 v0, 0x0

    if-eqz p2, :cond_1

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getUri()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, p1}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-static {p2}, Lcom/reandroid/xml/XMLUtil;->splitName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getName(Z)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->decodeName(Z)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_0

    return v0

    :cond_0
    const/4 p0, 0x1

    return p0

    :cond_1
    return v0
.end method

.method public isUndefined()Z
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getNameReference()I

    move-result p0

    if-gez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public merge(Lcom/reandroid/arsc/value/ValueItem;)V
    .locals 2

    invoke-super {p0, p1}, Lcom/reandroid/arsc/value/AttributeValue;->merge(Lcom/reandroid/arsc/value/ValueItem;)V

    check-cast p1, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getName(Z)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getNameId()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setName(Ljava/lang/String;I)V

    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getUri()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getPrefix()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setNamespace(Ljava/lang/String;Ljava/lang/String;)Z

    return-void
.end method

.method public mergeWithName(Lcom/reandroid/arsc/refactor/ResourceMergeOption;Lcom/reandroid/arsc/value/ValueItem;)V
    .locals 0

    invoke-super {p0, p1, p2}, Lcom/reandroid/arsc/value/AttributeValue;->mergeWithName(Lcom/reandroid/arsc/refactor/ResourceMergeOption;Lcom/reandroid/arsc/value/ValueItem;)V

    check-cast p2, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    invoke-virtual {p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getUri()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getPrefix()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setNamespace(Ljava/lang/String;Ljava/lang/String;)Z

    return-void
.end method

.method protected onDataChanged()V
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object v0

    sget-object v1, Lcom/reandroid/arsc/value/ValueType;->STRING:Lcom/reandroid/arsc/value/ValueType;

    if-ne v0, v1, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getData()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setValueStringReference(I)V

    return-void

    :cond_0
    const/4 v0, -0x1

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setValueStringReference(I)V

    return-void
.end method

.method public onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-super {p0, p1}, Lcom/reandroid/arsc/value/AttributeValue;->onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    invoke-super {p0}, Lcom/reandroid/arsc/value/AttributeValue;->onDataLoaded()V

    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->linkAll()V

    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->linkStartNameSpace()V

    return-void
.end method

.method public onRemoved()V
    .locals 0

    invoke-super {p0}, Lcom/reandroid/arsc/value/AttributeValue;->onRemoved()V

    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->unLinkStartNameSpace()V

    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->unlinkAll()V

    return-void
.end method

.method protected onUnlinkDataString(Lcom/reandroid/arsc/item/ReferenceItem;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->unlink(Lcom/reandroid/arsc/item/ReferenceItem;)V

    return-void
.end method

.method public parse(Lorg/xmlpull/v1/XmlPullParser;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    return-void
.end method

.method public removeSelf()Z
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getParentElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->removeAttribute(Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;)Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public serialize(Lorg/xmlpull/v1/XmlSerializer;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->serialize(Lorg/xmlpull/v1/XmlSerializer;Z)V

    return-void
.end method

.method public serialize(Lorg/xmlpull/v1/XmlSerializer;Z)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object v0

    sget-object v1, Lcom/reandroid/arsc/value/ValueType;->STRING:Lcom/reandroid/arsc/value/ValueType;

    if-ne v0, v1, :cond_2

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getValueAsString()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-static {v0}, Lcom/reandroid/arsc/coder/XmlSanitizer;->escapeSpecialCharacter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getNameId()I

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->resolveName()Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object v1

    if-nez v1, :cond_3

    :cond_1
    invoke-static {v0}, Lcom/reandroid/arsc/coder/XmlSanitizer;->escapeDecodedValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_2
    invoke-virtual {p0, p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->decodeValue(Z)Ljava/lang/String;

    move-result-object v0

    :cond_3
    :goto_0
    const/4 v1, 0x0

    if-eqz p2, :cond_4

    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->decodeName(Z)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->decodeUri()Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    :cond_4
    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getName(Z)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getUri()Ljava/lang/String;

    move-result-object p0

    :goto_1
    invoke-interface {p1, p0, p2, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    return-void
.end method

.method public setAttributesUnitSize(I)V
    .locals 0

    add-int/lit8 p1, p1, -0xc

    invoke-super {p0, p1}, Lcom/reandroid/arsc/value/AttributeValue;->setSize(I)V

    return-void
.end method

.method public setLineNumber(I)V
    .locals 0

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setName(Ljava/lang/String;I)V

    return-void
.end method

.method public setName(Ljava/lang/String;I)V
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getNameId()I

    move-result v0

    if-eq p2, v0, :cond_1

    :cond_0
    iget-object v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->mNameReference:Lcom/reandroid/arsc/item/ReferenceItem;

    invoke-direct {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->unlink(Lcom/reandroid/arsc/item/ReferenceItem;)V

    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getResXmlID()Lcom/reandroid/arsc/item/ResXmlID;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->unLinkNameId(Lcom/reandroid/arsc/item/ResXmlID;)V

    invoke-direct {p0, p1, p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getOrCreateAttributeName(Ljava/lang/String;I)Lcom/reandroid/arsc/item/ResXmlString;

    move-result-object p1

    if-nez p1, :cond_2

    :cond_1
    return-void

    :cond_2
    invoke-virtual {p1}, Lcom/reandroid/arsc/item/ResXmlString;->getIndex()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setNameReference(I)V

    const/4 p1, 0x4

    invoke-direct {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->link(I)Lcom/reandroid/arsc/item/ReferenceItem;

    move-result-object p1

    iput-object p1, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->mNameReference:Lcom/reandroid/arsc/item/ReferenceItem;

    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->linkNameId()V

    return-void
.end method

.method public setNameId(I)V
    .locals 1

    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getResXmlIDMap()Lcom/reandroid/arsc/chunk/xml/ResXmlIDMap;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlIDMap;->getOrCreate(I)Lcom/reandroid/arsc/item/ResXmlID;

    move-result-object p1

    invoke-virtual {p1}, Lcom/reandroid/arsc/item/ResXmlID;->getIndex()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setNameReference(I)V

    return-void
.end method

.method setNameReference(I)V
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getNameReference()I

    move-result v0

    if-ne p1, v0, :cond_0

    return-void

    :cond_0
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getResXmlID()Lcom/reandroid/arsc/item/ResXmlID;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->unLinkNameId(Lcom/reandroid/arsc/item/ResXmlID;)V

    iget-object v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->mNameReference:Lcom/reandroid/arsc/item/ReferenceItem;

    invoke-direct {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->unlink(Lcom/reandroid/arsc/item/ReferenceItem;)V

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getBytesInternal()[B

    move-result-object v0

    const/4 v1, 0x4

    invoke-static {v0, v1, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->putInteger([BII)V

    invoke-direct {p0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->link(I)Lcom/reandroid/arsc/item/ReferenceItem;

    move-result-object p1

    iput-object p1, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->mNameReference:Lcom/reandroid/arsc/item/ReferenceItem;

    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->linkNameId()V

    return-void
.end method

.method public setNamespace(Lcom/reandroid/common/Namespace;)V
    .locals 1

    if-eqz p1, :cond_0

    invoke-interface {p1}, Lcom/reandroid/common/Namespace;->getUri()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1}, Lcom/reandroid/common/Namespace;->getPrefix()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setNamespace(Ljava/lang/String;Ljava/lang/String;)Z

    return-void

    :cond_0
    const/4 p1, 0x0

    invoke-virtual {p0, p1, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setNamespace(Ljava/lang/String;Ljava/lang/String;)Z

    return-void
.end method

.method public setNamespace(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 2

    if-nez p1, :cond_0

    if-nez p2, :cond_0

    const/4 p1, -0x1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setNamespaceReference(I)Z

    move-result p0

    return p0

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getParentElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_1

    return v1

    :cond_1
    if-eqz p1, :cond_4

    if-eqz p2, :cond_2

    invoke-virtual {v0, p1, p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getOrCreateNamespace(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlNamespace;

    move-result-object p1

    goto :goto_0

    :cond_2
    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getNamespaceForUri(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlNamespace;

    move-result-object p2

    if-nez p2, :cond_3

    invoke-direct {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setUriWithNullPrefix(Ljava/lang/String;)Z

    move-result p0

    return p0

    :cond_3
    move-object p1, p2

    goto :goto_0

    :cond_4
    invoke-virtual {v0, p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getNamespaceForPrefix(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlNamespace;

    move-result-object p1

    if-nez p1, :cond_5

    const-string p1, ""

    invoke-virtual {v0, p1, p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getOrCreateNamespace(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlNamespace;

    move-result-object p1

    :cond_5
    :goto_0
    if-nez p1, :cond_6

    return v1

    :cond_6
    invoke-interface {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlNamespace;->getUriReference()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setNamespaceReference(I)Z

    move-result p0

    return p0
.end method

.method public setNamespaceReference(I)Z
    .locals 3

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getNamespaceReference()I

    move-result v0

    if-ne p1, v0, :cond_1

    iget-object v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->mLinkedNamespace:Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;

    const/4 v1, 0x0

    if-gez p1, :cond_0

    if-nez v0, :cond_1

    return v1

    :cond_0
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;->isRemoved()Z

    move-result v2

    if-nez v2, :cond_1

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;->getUriReference()I

    move-result v0

    if-ne v0, p1, :cond_1

    return v1

    :cond_1
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setUriReference(I)V

    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->linkStartNameSpace()V

    const/4 p0, 0x1

    return p0
.end method

.method setUriReference(I)V
    .locals 3

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getNamespaceReference()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getStringItem(I)Lcom/reandroid/arsc/item/StringItem;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getBytesInternal()[B

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v1, v2, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->putInteger([BII)V

    if-eqz v0, :cond_0

    iget-object p1, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->mNSReference:Lcom/reandroid/arsc/item/ReferenceItem;

    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/item/StringItem;->removeReference(Lcom/reandroid/arsc/item/ReferenceItem;)V

    :cond_0
    invoke-direct {p0, v2}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->link(I)Lcom/reandroid/arsc/item/ReferenceItem;

    move-result-object p1

    iput-object p1, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->mNSReference:Lcom/reandroid/arsc/item/ReferenceItem;

    return-void
.end method

.method setValueStringReference(I)V
    .locals 3

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getValueStringReference()I

    move-result v0

    if-ne p1, v0, :cond_0

    iget-object v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->mValueStringReference:Lcom/reandroid/arsc/item/ReferenceItem;

    if-nez v0, :cond_1

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getStringPool()Lcom/reandroid/arsc/pool/ResXmlStringPool;

    move-result-object v0

    if-nez v0, :cond_2

    :cond_1
    return-void

    :cond_2
    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/pool/StringPool;->get(I)Lcom/reandroid/arsc/item/StringItem;

    move-result-object v0

    iget-object v1, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->mValueStringReference:Lcom/reandroid/arsc/item/ReferenceItem;

    invoke-direct {p0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->unlink(Lcom/reandroid/arsc/item/ReferenceItem;)V

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Lcom/reandroid/arsc/item/StringItem;->getIndex()I

    move-result p1

    :cond_3
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getBytesInternal()[B

    move-result-object v1

    const/16 v2, 0x8

    invoke-static {v1, v2, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->putInteger([BII)V

    if-eqz v0, :cond_4

    new-instance p1, Lcom/reandroid/arsc/item/ReferenceBlock;

    invoke-direct {p1, p0, v2}, Lcom/reandroid/arsc/item/ReferenceBlock;-><init>(Lcom/reandroid/arsc/base/Block;I)V

    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/item/StringItem;->addReference(Lcom/reandroid/arsc/item/ReferenceItem;)V

    goto :goto_0

    :cond_4
    const/4 p1, 0x0

    :goto_0
    iput-object p1, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->mValueStringReference:Lcom/reandroid/arsc/item/ReferenceItem;

    return-void
.end method

.method public bridge synthetic toJson()Lcom/reandroid/json/JSONItem;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->toJson()Lcom/reandroid/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method public toJson()Lcom/reandroid/json/JSONObject;
    .locals 4

    new-instance v0, Lcom/reandroid/json/JSONObject;

    invoke-direct {v0}, Lcom/reandroid/json/JSONObject;-><init>()V

    sget-object v1, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->JSON_name:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    sget-object v1, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->JSON_id:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getNameId()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;I)Lcom/reandroid/json/JSONObject;

    sget-object v1, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->JSON_uri:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getUri()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    sget-object v1, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->JSON_prefix:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getPrefix()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    invoke-super {p0}, Lcom/reandroid/arsc/value/AttributeValue;->toJson()Lcom/reandroid/json/JSONObject;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/json/JSONObject;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {p0, v2}, Lcom/reandroid/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 5

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getName(Z)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_5

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getNameId()I

    move-result v1

    if-eqz v1, :cond_0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "(@"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {v1}, Lcom/reandroid/utils/HexUtil;->toHex8(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object v1

    sget-object v2, Lcom/reandroid/arsc/value/ValueType;->STRING:Lcom/reandroid/arsc/value/ValueType;

    const-string v3, "["

    if-ne v1, v2, :cond_1

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getValueAsString()Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :cond_1
    sget-object v2, Lcom/reandroid/arsc/value/ValueType;->BOOLEAN:Lcom/reandroid/arsc/value/ValueType;

    if-ne v1, v2, :cond_2

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getValueAsBoolean()Z

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :cond_2
    sget-object v2, Lcom/reandroid/arsc/value/ValueType;->DEC:Lcom/reandroid/arsc/value/ValueType;

    if-ne v1, v2, :cond_3

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getData()I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :cond_3
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "] "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getData()I

    move-result v4

    invoke-static {v4}, Lcom/reandroid/utils/HexUtil;->toHex8(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_0
    const-string v4, "\""

    if-eqz v2, :cond_4

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "=\""

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_4
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]=\""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getData()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_5
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ": "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getIndex()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "{NamespaceReference="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getNamespaceReference()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", NameReference="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getNameReference()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", ValueStringReference="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getValueStringReference()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", ValueSize="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getSize()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", ValueTypeByte="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getType()B

    move-result v2

    and-int/lit16 v2, v2, 0xff

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", Data="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getData()I

    move-result p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public toXml()Lcom/reandroid/xml/XMLAttribute;
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->toXml(Z)Lcom/reandroid/xml/XMLAttribute;

    move-result-object p0

    return-object p0
.end method

.method public toXml(Z)Lcom/reandroid/xml/XMLAttribute;
    .locals 2

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    new-instance p1, Lcom/reandroid/xml/XMLAttribute;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->decodeName(Z)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->decodeValue()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, v0, p0}, Lcom/reandroid/xml/XMLAttribute;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object p1

    :cond_0
    new-instance p1, Lcom/reandroid/xml/XMLAttribute;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getName(Z)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->decodeValue(Z)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, v1, p0}, Lcom/reandroid/xml/XMLAttribute;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object p1
.end method
