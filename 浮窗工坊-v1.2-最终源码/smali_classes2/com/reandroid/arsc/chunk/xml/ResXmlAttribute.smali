.class public Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;
.super Lcom/reandroid/arsc/value/AttributeValue;
.source "ResXmlAttribute.java"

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

    .line 887
    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->ATTRIBUTE_RESOURCE_ID_id:I

    .line 888
    const-string v0, "class"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->ATTRIBUTE_NAME_CLASS:Ljava/lang/String;

    .line 889
    const-string v0, "style"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->ATTRIBUTE_NAME_STYLE:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    const/16 v0, 0x14

    .line 68
    invoke-direct {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;-><init>(I)V

    return-void
.end method

.method public constructor <init>(I)V
    .locals 1

    const/16 v0, 0xc

    .line 61
    invoke-direct {p0, p1, v0}, Lcom/reandroid/arsc/value/AttributeValue;-><init>(II)V

    .line 62
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getBytesInternal()[B

    move-result-object p0

    const/4 p1, 0x0

    const/4 v0, -0x1

    .line 63
    invoke-static {p0, p1, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->putInteger([BII)V

    const/4 p1, 0x4

    .line 64
    invoke-static {p0, p1, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->putInteger([BII)V

    const/16 p1, 0x8

    .line 65
    invoke-static {p0, p1, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->putInteger([BII)V

    return-void
.end method

.method private autoSetNamespace(Lcom/reandroid/arsc/model/ResourceEntry;)Z
    .locals 5

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 121
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/arsc/model/ResourceEntry;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object p1

    .line 122
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getPrefix()Ljava/lang/String;

    move-result-object v1

    .line 123
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getUri()Ljava/lang/String;

    move-result-object v2

    .line 124
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/PackageBlock;->getName()Ljava/lang/String;

    move-result-object v3

    .line 125
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/PackageBlock;->isMultiPackage()Z

    move-result v4

    if-nez v4, :cond_1

    .line 126
    invoke-static {v1, v3}, Lcom/reandroid/common/Namespace;->isValidPrefix(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 127
    invoke-static {v2, v3}, Lcom/reandroid/common/Namespace;->isValidUri(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    return v0

    .line 130
    :cond_1
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/PackageBlock;->getPrefix()Ljava/lang/String;

    move-result-object v0

    .line 131
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/PackageBlock;->getUri()Ljava/lang/String;

    move-result-object p1

    .line 132
    invoke-virtual {p0, p1, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setNamespace(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private buildErrorMessage(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 796
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getParentElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object v0

    .line 797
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

    .line 798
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

    .line 362
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getStringPool()Lcom/reandroid/arsc/pool/ResXmlStringPool;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 366
    :cond_0
    invoke-virtual {p0, p2, p1}, Lcom/reandroid/arsc/pool/ResXmlStringPool;->getOrCreate(ILjava/lang/String;)Lcom/reandroid/arsc/item/ResXmlString;

    move-result-object p0

    return-object p0
.end method

.method private getResXmlID()Lcom/reandroid/arsc/item/ResXmlID;
    .locals 1

    .line 408
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getNameReference()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getStringItem(I)Lcom/reandroid/arsc/item/StringItem;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/item/ResXmlString;

    if-eqz p0, :cond_0

    .line 410
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ResXmlString;->getResXmlID()Lcom/reandroid/arsc/item/ResXmlID;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private getResXmlIDMap()Lcom/reandroid/arsc/chunk/xml/ResXmlIDMap;
    .locals 0

    .line 415
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getParentElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 417
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getParentDocument()Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 419
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->getResXmlIDMap()Lcom/reandroid/arsc/chunk/xml/ResXmlIDMap;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private getStartNamespace()Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;
    .locals 4

    .line 347
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getNamespaceReference()I

    move-result v0

    const/4 v1, 0x0

    if-gez v0, :cond_0

    return-object v1

    .line 351
    :cond_0
    iget-object v2, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->mLinkedNamespace:Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;

    if-eqz v2, :cond_1

    .line 352
    invoke-virtual {v2}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;->getUriReference()I

    move-result v3

    if-ne v3, v0, :cond_1

    return-object v2

    .line 355
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getParentElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    if-eqz p0, :cond_2

    .line 357
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getNamespaceForUriReference(I)Lcom/reandroid/arsc/chunk/xml/ResXmlNamespace;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;

    return-object p0

    :cond_2
    return-object v1
.end method

.method private getString(I)Ljava/lang/String;
    .locals 2

    .line 387
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getStringPool()Lcom/reandroid/arsc/pool/ResXmlStringPool;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 391
    :cond_0
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getStringItem(I)Lcom/reandroid/arsc/item/StringItem;

    move-result-object p0

    if-nez p0, :cond_1

    return-object v1

    .line 395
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

    .line 401
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getStringPool()Lcom/reandroid/arsc/pool/ResXmlStringPool;

    move-result-object p0

    if-nez p0, :cond_1

    return-object v0

    .line 405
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

    .line 617
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getStringPool()Lcom/reandroid/arsc/pool/ResXmlStringPool;

    move-result-object v1

    if-nez v1, :cond_1

    return-object v0

    .line 621
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getBytesInternal()[B

    move-result-object v2

    invoke-static {v2, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getInteger([BI)I

    move-result v2

    .line 622
    invoke-virtual {v1, v2}, Lcom/reandroid/arsc/pool/StringPool;->get(I)Lcom/reandroid/arsc/item/StringItem;

    move-result-object v1

    if-nez v1, :cond_2

    return-object v0

    .line 626
    :cond_2
    new-instance v0, Lcom/reandroid/arsc/item/ReferenceBlock;

    invoke-direct {v0, p0, p1}, Lcom/reandroid/arsc/item/ReferenceBlock;-><init>(Lcom/reandroid/arsc/base/Block;I)V

    .line 627
    invoke-virtual {v1, v0}, Lcom/reandroid/arsc/item/StringItem;->addReference(Lcom/reandroid/arsc/item/ReferenceItem;)V

    return-object v0
.end method

.method private linkAll()V
    .locals 1

    .line 594
    iget-object v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->mNSReference:Lcom/reandroid/arsc/item/ReferenceItem;

    invoke-direct {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->unlink(Lcom/reandroid/arsc/item/ReferenceItem;)V

    const/4 v0, 0x0

    .line 595
    invoke-direct {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->link(I)Lcom/reandroid/arsc/item/ReferenceItem;

    move-result-object v0

    iput-object v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->mNSReference:Lcom/reandroid/arsc/item/ReferenceItem;

    .line 596
    iget-object v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->mNameReference:Lcom/reandroid/arsc/item/ReferenceItem;

    invoke-direct {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->unlink(Lcom/reandroid/arsc/item/ReferenceItem;)V

    const/4 v0, 0x4

    .line 597
    invoke-direct {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->link(I)Lcom/reandroid/arsc/item/ReferenceItem;

    move-result-object v0

    iput-object v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->mNameReference:Lcom/reandroid/arsc/item/ReferenceItem;

    .line 598
    iget-object v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->mValueStringReference:Lcom/reandroid/arsc/item/ReferenceItem;

    invoke-direct {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->unlink(Lcom/reandroid/arsc/item/ReferenceItem;)V

    const/16 v0, 0x8

    .line 599
    invoke-direct {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->link(I)Lcom/reandroid/arsc/item/ReferenceItem;

    move-result-object v0

    iput-object v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->mValueStringReference:Lcom/reandroid/arsc/item/ReferenceItem;

    .line 601
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->linkNameId()V

    return-void
.end method

.method private linkNameId()V
    .locals 3

    .line 565
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getResXmlID()Lcom/reandroid/arsc/item/ResXmlID;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 569
    iget-object v1, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->mNameIdReference:Lcom/reandroid/arsc/item/ReferenceItem;

    if-eqz v1, :cond_1

    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/item/ResXmlID;->hasReference(Lcom/reandroid/arsc/base/Block;)Z

    move-result v1

    if-eqz v1, :cond_1

    :cond_0
    return-void

    .line 572
    :cond_1
    invoke-direct {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->unLinkNameId(Lcom/reandroid/arsc/item/ResXmlID;)V

    .line 573
    new-instance v1, Lcom/reandroid/arsc/item/ReferenceBlock;

    const/4 v2, 0x4

    invoke-direct {v1, p0, v2}, Lcom/reandroid/arsc/item/ReferenceBlock;-><init>(Lcom/reandroid/arsc/base/Block;I)V

    .line 574
    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/item/ResXmlID;->addReference(Lcom/reandroid/arsc/item/ReferenceItem;)V

    .line 575
    iput-object v1, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->mNameIdReference:Lcom/reandroid/arsc/item/ReferenceItem;

    return-void
.end method

.method private linkStartNameSpace()V
    .locals 1

    .line 330
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->unLinkStartNameSpace()V

    .line 331
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getStartNamespace()Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 335
    :cond_0
    iput-object v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->mLinkedNamespace:Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;

    .line 336
    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;->addAttributeReference(Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;)V

    return-void
.end method

.method private logEncodeError(Lcom/reandroid/arsc/coder/EncodeResult;Ljava/lang/String;)V
    .locals 1

    .line 793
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

    .line 476
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->unLinkStartNameSpace()V

    .line 477
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getStringPool()Lcom/reandroid/arsc/pool/ResXmlStringPool;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 481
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

    .line 578
    iget-object v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->mNameIdReference:Lcom/reandroid/arsc/item/ReferenceItem;

    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    .line 582
    invoke-virtual {p1, v0}, Lcom/reandroid/arsc/item/ResXmlID;->removeReference(Lcom/reandroid/arsc/item/ReferenceItem;)V

    const/4 v0, 0x0

    .line 583
    iput-object v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->mNameIdReference:Lcom/reandroid/arsc/item/ReferenceItem;

    .line 584
    invoke-virtual {p1}, Lcom/reandroid/arsc/item/ResXmlID;->hasReference()Z

    move-result v0

    if-nez v0, :cond_0

    .line 587
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getResXmlIDMap()Lcom/reandroid/arsc/chunk/xml/ResXmlIDMap;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 591
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlIDMap;->removeSafely(Lcom/reandroid/arsc/item/ResXmlID;)V

    :cond_0
    return-void
.end method

.method private unLinkStartNameSpace()V
    .locals 2

    .line 339
    iget-object v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->mLinkedNamespace:Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x0

    .line 343
    iput-object v1, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->mLinkedNamespace:Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;

    .line 344
    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;->removeAttributeReference(Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;)V

    return-void
.end method

.method private unlink(Lcom/reandroid/arsc/item/ReferenceItem;)V
    .locals 0

    if-eqz p1, :cond_0

    .line 634
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getStringPool()Lcom/reandroid/arsc/pool/ResXmlStringPool;

    move-result-object p0

    if-nez p0, :cond_1

    :cond_0
    return-void

    .line 638
    :cond_1
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/pool/ResXmlStringPool;->removeReference(Lcom/reandroid/arsc/item/ReferenceItem;)Lcom/reandroid/arsc/item/StringItem;

    return-void
.end method

.method private unlinkAll()V
    .locals 1

    .line 604
    iget-object v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->mNSReference:Lcom/reandroid/arsc/item/ReferenceItem;

    invoke-direct {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->unlink(Lcom/reandroid/arsc/item/ReferenceItem;)V

    .line 605
    iget-object v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->mNameReference:Lcom/reandroid/arsc/item/ReferenceItem;

    invoke-direct {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->unlink(Lcom/reandroid/arsc/item/ReferenceItem;)V

    .line 606
    iget-object v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->mValueStringReference:Lcom/reandroid/arsc/item/ReferenceItem;

    invoke-direct {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->unlink(Lcom/reandroid/arsc/item/ReferenceItem;)V

    const/4 v0, 0x0

    .line 607
    iput-object v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->mNSReference:Lcom/reandroid/arsc/item/ReferenceItem;

    .line 608
    iput-object v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->mNameReference:Lcom/reandroid/arsc/item/ReferenceItem;

    .line 609
    iput-object v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->mValueStringReference:Lcom/reandroid/arsc/item/ReferenceItem;

    .line 611
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getResXmlID()Lcom/reandroid/arsc/item/ResXmlID;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->unLinkNameId(Lcom/reandroid/arsc/item/ResXmlID;)V

    return-void
.end method


# virtual methods
.method public autoSetName()Z
    .locals 1

    const/4 v0, 0x1

    .line 89
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->autoSetName(Z)Z

    move-result p0

    return p0
.end method

.method public autoSetName(Z)Z
    .locals 4

    .line 92
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getNameId()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_2

    if-eqz p1, :cond_1

    .line 95
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getUri()Ljava/lang/String;

    move-result-object p1

    .line 96
    invoke-static {p1}, Lcom/reandroid/common/Namespace;->isExternalUri(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 97
    invoke-static {p1}, Lcom/reandroid/common/Namespace;->isValidUri(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 98
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getPrefix()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/reandroid/common/Namespace;->isValidPrefix(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_1

    :cond_0
    const/4 p1, 0x0

    .line 99
    invoke-virtual {p0, p1, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setNamespace(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0

    :cond_1
    return v1

    .line 104
    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->resolveName()Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object p1

    if-eqz p1, :cond_5

    .line 105
    invoke-virtual {p1}, Lcom/reandroid/arsc/model/ResourceEntry;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_5

    .line 108
    invoke-virtual {p1}, Lcom/reandroid/arsc/model/ResourceEntry;->getName()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_3

    return v1

    .line 112
    :cond_3
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->autoSetNamespace(Lcom/reandroid/arsc/model/ResourceEntry;)Z

    move-result p1

    .line 113
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getName()Ljava/lang/String;

    move-result-object v3

    .line 114
    invoke-virtual {p0, v2, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setName(Ljava/lang/String;I)V

    if-nez p1, :cond_4

    .line 115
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

    .line 72
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->autoSetNamespace(Z)Z

    move-result p0

    return p0
.end method

.method public autoSetNamespace(Z)Z
    .locals 1

    .line 75
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getNameId()I

    move-result v0

    if-nez v0, :cond_2

    if-eqz p1, :cond_1

    .line 77
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getUri()Ljava/lang/String;

    move-result-object p1

    .line 78
    invoke-static {p1}, Lcom/reandroid/common/Namespace;->isExternalUri(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 79
    invoke-static {p1}, Lcom/reandroid/common/Namespace;->isValidUri(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 80
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getPrefix()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/reandroid/common/Namespace;->isValidPrefix(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_1

    :cond_0
    const/4 p1, 0x0

    .line 81
    invoke-virtual {p0, p1, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setNamespace(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0

    .line 86
    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->resolveName()Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->autoSetNamespace(Lcom/reandroid/arsc/model/ResourceEntry;)Z

    move-result p0

    return p0
.end method

.method public compareTo(Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;)I
    .locals 2

    .line 666
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getNameId()I

    move-result v0

    .line 667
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

    .line 675
    invoke-static {v0, v1}, Lcom/reandroid/utils/CompareUtil;->compare(II)I

    move-result p0

    return p0

    .line 677
    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getName()Ljava/lang/String;

    move-result-object p0

    .line 678
    const-string v0, ""

    if-nez p0, :cond_3

    move-object p0, v0

    .line 681
    :cond_3
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getName()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_4

    move-object v0, p1

    .line 685
    :cond_4
    invoke-virtual {p0, v0}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 51
    check-cast p1, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->compareTo(Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;)I

    move-result p0

    return p0
.end method

.method public decodeName(Z)Ljava/lang/String;
    .locals 4

    .line 231
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getNameId()I

    move-result v0

    .line 232
    const-string v1, ":"

    if-nez v0, :cond_2

    const/4 v0, 0x0

    .line 233
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getName(Z)Ljava/lang/String;

    move-result-object v0

    if-eqz p1, :cond_0

    .line 237
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->decodePrefix()Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_1

    :cond_0
    return-object v0

    .line 241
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

    .line 243
    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->resolveName()Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object v2

    if-eqz v2, :cond_4

    .line 244
    invoke-virtual {v2}, Lcom/reandroid/arsc/model/ResourceEntry;->isDeclared()Z

    move-result v3

    if-eqz v3, :cond_4

    .line 254
    invoke-virtual {v2}, Lcom/reandroid/arsc/model/ResourceEntry;->getName()Ljava/lang/String;

    move-result-object v0

    if-eqz p1, :cond_3

    if-eqz v0, :cond_3

    .line 256
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->decodePrefix()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_3

    .line 258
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

    .line 245
    :cond_4
    invoke-static {v0}, Lcom/reandroid/arsc/coder/ValueCoder;->decodeUnknownNameId(I)Ljava/lang/String;

    move-result-object v0

    if-eqz p1, :cond_5

    .line 247
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->decodePrefix()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_5

    .line 249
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

    .line 189
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getNameId()I

    move-result v0

    .line 190
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getPrefix()Ljava/lang/String;

    move-result-object v1

    if-nez v0, :cond_1

    .line 192
    invoke-static {v1}, Lcom/reandroid/common/Namespace;->isValidPrefix(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 193
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getUri()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/common/Namespace;->isExternalUri(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_2

    :cond_0
    const/4 p0, 0x0

    return-object p0

    .line 198
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->resolveName()Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object p0

    if-eqz p0, :cond_4

    .line 200
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceEntry;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object p0

    .line 201
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->isMultiPackage()Z

    move-result v0

    if-nez v0, :cond_3

    .line 202
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/reandroid/common/Namespace;->isValidPrefix(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    :cond_2
    return-object v1

    .line 203
    :cond_3
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getPrefix()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 206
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

    .line 828
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->toXml(Z)Lcom/reandroid/xml/XMLAttribute;

    move-result-object p0

    return-object p0
.end method

.method public decodeUri()Ljava/lang/String;
    .locals 3

    .line 211
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getUri()Ljava/lang/String;

    move-result-object v0

    .line 212
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getNameId()I

    move-result v1

    if-nez v1, :cond_0

    .line 214
    invoke-static {v0}, Lcom/reandroid/common/Namespace;->isExternalUri(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_2

    const/4 p0, 0x0

    return-object p0

    .line 219
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->resolveName()Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object p0

    .line 220
    invoke-static {v0, v1}, Lcom/reandroid/common/Namespace;->isValidUri(Ljava/lang/String;I)Z

    move-result v2

    if-nez v2, :cond_2

    if-nez p0, :cond_1

    .line 222
    invoke-static {v1}, Lcom/reandroid/common/Namespace;->uriForResourceId(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 224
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

    .line 744
    invoke-virtual {p0, p1, p2, p3}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->encodeAttributeName(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object p1

    .line 746
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object p2

    invoke-static {p2, p4}, Lcom/reandroid/arsc/coder/ValueCoder;->encodeReference(Lcom/reandroid/arsc/chunk/PackageBlock;Ljava/lang/String;)Lcom/reandroid/arsc/coder/EncodeResult;

    move-result-object p2

    if-eqz p2, :cond_1

    .line 748
    invoke-virtual {p2}, Lcom/reandroid/arsc/coder/EncodeResult;->isError()Z

    move-result p1

    if-nez p1, :cond_0

    .line 752
    invoke-virtual {p0, p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setValue(Lcom/reandroid/arsc/coder/EncodeResult;)V

    return-void

    .line 749
    :cond_0
    new-instance p1, Ljava/io/IOException;

    .line 750
    invoke-virtual {p2}, Lcom/reandroid/arsc/coder/EncodeResult;->getError()Ljava/lang/String;

    move-result-object p2

    .line 749
    invoke-direct {p0, p2, p4}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->buildErrorMessage(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    if-eqz p1, :cond_2

    .line 756
    invoke-virtual {p1}, Lcom/reandroid/arsc/model/ResourceEntry;->resolveReference()Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object p1

    :cond_2
    if-eqz p1, :cond_8

    .line 758
    invoke-virtual {p1}, Lcom/reandroid/arsc/model/ResourceEntry;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_8

    .line 767
    invoke-virtual {p1}, Lcom/reandroid/arsc/model/ResourceEntry;->get()Lcom/reandroid/arsc/value/Entry;

    move-result-object p1

    invoke-static {p1}, Lcom/reandroid/arsc/value/attribute/AttributeBag;->create(Lcom/reandroid/arsc/value/Entry;)Lcom/reandroid/arsc/value/attribute/AttributeBag;

    move-result-object p1

    .line 768
    invoke-virtual {p1, p4}, Lcom/reandroid/arsc/value/attribute/AttributeBag;->encode(Ljava/lang/String;)Lcom/reandroid/arsc/coder/EncodeResult;

    move-result-object p1

    if-eqz p1, :cond_6

    .line 770
    iget-object p2, p1, Lcom/reandroid/arsc/coder/EncodeResult;->valueType:Lcom/reandroid/arsc/value/ValueType;

    sget-object p3, Lcom/reandroid/arsc/value/ValueType;->STRING:Lcom/reandroid/arsc/value/ValueType;

    if-ne p2, p3, :cond_3

    .line 771
    invoke-static {p4}, Lcom/reandroid/arsc/coder/XmlSanitizer;->unEscapeSpecialCharacter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setValueAsString(Ljava/lang/String;)V

    return-void

    .line 774
    :cond_3
    invoke-virtual {p1}, Lcom/reandroid/arsc/coder/EncodeResult;->isError()Z

    move-result p2

    if-eqz p2, :cond_5

    if-nez p5, :cond_4

    .line 779
    invoke-direct {p0, p1, p4}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->logEncodeError(Lcom/reandroid/arsc/coder/EncodeResult;Ljava/lang/String;)V

    goto :goto_0

    .line 776
    :cond_4
    new-instance p2, Ljava/io/IOException;

    .line 777
    invoke-virtual {p1}, Lcom/reandroid/arsc/coder/EncodeResult;->getError()Ljava/lang/String;

    move-result-object p1

    .line 776
    invoke-direct {p0, p1, p4}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->buildErrorMessage(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p2, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 781
    :cond_5
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setValue(Lcom/reandroid/arsc/coder/EncodeResult;)V

    return-void

    .line 785
    :cond_6
    :goto_0
    invoke-static {p4}, Lcom/reandroid/arsc/coder/ValueCoder;->encode(Ljava/lang/String;)Lcom/reandroid/arsc/coder/EncodeResult;

    move-result-object p1

    if-eqz p1, :cond_7

    .line 787
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setValue(Lcom/reandroid/arsc/coder/EncodeResult;)V

    return-void

    .line 790
    :cond_7
    invoke-static {p4}, Lcom/reandroid/arsc/coder/XmlSanitizer;->unEscapeSpecialCharacter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setValueAsString(Ljava/lang/String;)V

    return-void

    .line 759
    :cond_8
    invoke-static {p4}, Lcom/reandroid/arsc/coder/ValueCoder;->encode(Ljava/lang/String;)Lcom/reandroid/arsc/coder/EncodeResult;

    move-result-object p1

    if-eqz p1, :cond_9

    .line 761
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setValue(Lcom/reandroid/arsc/coder/EncodeResult;)V

    return-void

    .line 763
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

    .line 737
    invoke-virtual {p0, p2, p3, p4}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->encodeAttributeName(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object p2

    .line 738
    invoke-super {p0, p1, p2, p5}, Lcom/reandroid/arsc/value/AttributeValue;->encodeStyleValue(ZLcom/reandroid/arsc/model/ResourceEntry;Ljava/lang/String;)Lcom/reandroid/arsc/coder/EncodeResult;

    move-result-object p1

    .line 739
    invoke-virtual {p1}, Lcom/reandroid/arsc/coder/EncodeResult;->isError()Z

    move-result p2

    if-nez p2, :cond_0

    return-void

    .line 740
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

    .line 720
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setNamespace(Ljava/lang/String;Ljava/lang/String;)Z

    .line 721
    invoke-static {p1}, Lcom/reandroid/common/Namespace;->isValidUri(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-eqz v0, :cond_2

    invoke-static {p1}, Lcom/reandroid/common/Namespace;->isExternalUri(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_2

    .line 725
    invoke-super {p0, p2, p3}, Lcom/reandroid/arsc/value/AttributeValue;->encodeAttrName(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object p1

    if-eqz p1, :cond_0

    return-object p1

    .line 729
    :cond_0
    invoke-static {p2}, Lcom/reandroid/utils/StringsUtil;->emptyToNull(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_1

    .line 731
    invoke-virtual {p0, p3, v2}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setName(Ljava/lang/String;I)V

    return-object v1

    .line 734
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

    .line 722
    :cond_2
    invoke-virtual {p0, p3, v2}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setName(Ljava/lang/String;I)V

    return-object v1
.end method

.method public equalsName(Ljava/lang/String;)Z
    .locals 3

    const/4 v0, 0x0

    if-nez p1, :cond_1

    .line 151
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getName()Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    return v0

    .line 153
    :cond_1
    invoke-static {p1}, Lcom/reandroid/xml/XMLUtil;->splitPrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 154
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getPrefix()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v0

    .line 157
    :cond_2
    invoke-static {p1}, Lcom/reandroid/xml/XMLUtil;->splitName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 158
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public equalsNameId(I)Z
    .locals 0

    if-eqz p1, :cond_0

    .line 143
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

    .line 146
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

    .line 51
    check-cast p1, Lcom/reandroid/json/JSONObject;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->fromJson(Lcom/reandroid/json/JSONObject;)V

    return-void
.end method

.method public fromJson(Lcom/reandroid/json/JSONObject;)V
    .locals 3

    .line 819
    sget-object v0, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->JSON_name:Ljava/lang/String;

    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Lcom/reandroid/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 820
    sget-object v1, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->JSON_id:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {p1, v1, v2}, Lcom/reandroid/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    .line 821
    invoke-virtual {p0, v0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setName(Ljava/lang/String;I)V

    .line 822
    sget-object v0, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->JSON_uri:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Lcom/reandroid/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sget-object v2, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->JSON_prefix:Ljava/lang/String;

    .line 823
    invoke-virtual {p1, v2, v1}, Lcom/reandroid/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 822
    invoke-virtual {p0, v0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setNamespace(Ljava/lang/String;Ljava/lang/String;)Z

    .line 824
    invoke-super {p0, p1}, Lcom/reandroid/arsc/value/AttributeValue;->fromJson(Lcom/reandroid/json/JSONObject;)V

    return-void
.end method

.method public getAttributesUnitSize()I
    .locals 0

    .line 380
    invoke-super {p0}, Lcom/reandroid/arsc/value/AttributeValue;->getSize()I

    move-result p0

    add-int/lit8 p0, p0, 0xc

    return p0
.end method

.method public getLineNumber()I
    .locals 0

    .line 288
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getParentNode()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getLineNumber()I

    move-result p0

    return p0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 180
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getNameReference()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getName(Z)Ljava/lang/String;
    .locals 1

    .line 169
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getName()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    .line 173
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getPrefix()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 177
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

    .line 299
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getResXmlID()Lcom/reandroid/arsc/item/ResXmlID;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 301
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ResXmlID;->get()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method getNameReference()I
    .locals 1

    .line 493
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getBytesInternal()[B

    move-result-object p0

    const/4 v0, 0x4

    invoke-static {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getInteger([BI)I

    move-result p0

    return p0
.end method

.method public getNamespace()Lcom/reandroid/arsc/chunk/xml/ResXmlNamespace;
    .locals 0

    .line 271
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getStartNamespace()Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getNamespace()Lcom/reandroid/common/Namespace;
    .locals 0

    .line 51
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getNamespace()Lcom/reandroid/arsc/chunk/xml/ResXmlNamespace;

    move-result-object p0

    return-object p0
.end method

.method getNamespaceReference()I
    .locals 1

    .line 426
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getBytesInternal()[B

    move-result-object p0

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getInteger([BI)I

    move-result p0

    return p0
.end method

.method public bridge synthetic getParentChunk()Lcom/reandroid/arsc/chunk/ParentChunk;
    .locals 0

    .line 51
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getParentChunk()Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;

    move-result-object p0

    return-object p0
.end method

.method public getParentChunk()Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;
    .locals 0

    .line 557
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getParentElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 559
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getParentDocument()Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getParentElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;
    .locals 1

    .line 376
    const-class v0, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getParent(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    return-object p0
.end method

.method public getParentNode()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;
    .locals 1

    .line 283
    const-class v0, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    return-object p0
.end method

.method public bridge synthetic getParentNode()Lcom/reandroid/xml/base/Element;
    .locals 0

    .line 51
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getParentNode()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getParentNode()Lcom/reandroid/xml/base/Node;
    .locals 0

    .line 51
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getParentNode()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    return-object p0
.end method

.method public getPrefix()Ljava/lang/String;
    .locals 0

    .line 264
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getStartNamespace()Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 266
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;->getPrefix()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getStringPool()Lcom/reandroid/arsc/pool/ResXmlStringPool;
    .locals 1

    .line 642
    invoke-super {p0}, Lcom/reandroid/arsc/value/AttributeValue;->getStringPool()Lcom/reandroid/arsc/pool/StringPool;

    move-result-object p0

    .line 643
    instance-of v0, p0, Lcom/reandroid/arsc/pool/ResXmlStringPool;

    if-eqz v0, :cond_0

    .line 644
    check-cast p0, Lcom/reandroid/arsc/pool/ResXmlStringPool;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public bridge synthetic getStringPool()Lcom/reandroid/arsc/pool/StringPool;
    .locals 0

    .line 51
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getStringPool()Lcom/reandroid/arsc/pool/ResXmlStringPool;

    move-result-object p0

    return-object p0
.end method

.method public getUri()Ljava/lang/String;
    .locals 1

    .line 139
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getNamespaceReference()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getValueString()Ljava/lang/String;
    .locals 1

    .line 295
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getValueStringReference()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method getValueStringReference()I
    .locals 1

    .line 506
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

    .line 161
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getUri()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, p1}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 164
    invoke-static {p2}, Lcom/reandroid/xml/XMLUtil;->splitName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 165
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getName(Z)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_0

    .line 166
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

    .line 136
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

    .line 651
    invoke-super {p0, p1}, Lcom/reandroid/arsc/value/AttributeValue;->merge(Lcom/reandroid/arsc/value/ValueItem;)V

    .line 652
    check-cast p1, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    const/4 v0, 0x0

    .line 653
    invoke-virtual {p1, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getName(Z)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getNameId()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setName(Ljava/lang/String;I)V

    .line 654
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getUri()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getPrefix()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setNamespace(Ljava/lang/String;Ljava/lang/String;)Z

    return-void
.end method

.method public mergeWithName(Lcom/reandroid/arsc/refactor/ResourceMergeOption;Lcom/reandroid/arsc/value/ValueItem;)V
    .locals 0

    .line 659
    invoke-super {p0, p1, p2}, Lcom/reandroid/arsc/value/AttributeValue;->mergeWithName(Lcom/reandroid/arsc/refactor/ResourceMergeOption;Lcom/reandroid/arsc/value/ValueItem;)V

    .line 660
    check-cast p2, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    .line 661
    invoke-virtual {p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getUri()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getPrefix()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setNamespace(Ljava/lang/String;Ljava/lang/String;)Z

    return-void
.end method

.method protected onDataChanged()V
    .locals 2

    .line 549
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object v0

    sget-object v1, Lcom/reandroid/arsc/value/ValueType;->STRING:Lcom/reandroid/arsc/value/ValueType;

    if-ne v0, v1, :cond_0

    .line 550
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getData()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setValueStringReference(I)V

    return-void

    :cond_0
    const/4 v0, -0x1

    .line 552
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

    .line 532
    invoke-super {p0, p1}, Lcom/reandroid/arsc/value/AttributeValue;->onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    .line 533
    invoke-super {p0}, Lcom/reandroid/arsc/value/AttributeValue;->onDataLoaded()V

    .line 534
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->linkAll()V

    .line 535
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->linkStartNameSpace()V

    return-void
.end method

.method public onRemoved()V
    .locals 0

    .line 539
    invoke-super {p0}, Lcom/reandroid/arsc/value/AttributeValue;->onRemoved()V

    .line 540
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->unLinkStartNameSpace()V

    .line 541
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->unlinkAll()V

    return-void
.end method

.method protected onUnlinkDataString(Lcom/reandroid/arsc/item/ReferenceItem;)V
    .locals 0

    .line 545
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

    .line 369
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getParentElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 371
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

    .line 688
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

    .line 692
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object v0

    sget-object v1, Lcom/reandroid/arsc/value/ValueType;->STRING:Lcom/reandroid/arsc/value/ValueType;

    if-ne v0, v1, :cond_2

    .line 693
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getValueAsString()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 698
    :cond_0
    invoke-static {v0}, Lcom/reandroid/arsc/coder/XmlSanitizer;->escapeSpecialCharacter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 699
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getNameId()I

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->resolveName()Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object v1

    if-nez v1, :cond_3

    .line 700
    :cond_1
    invoke-static {v0}, Lcom/reandroid/arsc/coder/XmlSanitizer;->escapeDecodedValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 703
    :cond_2
    invoke-virtual {p0, p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->decodeValue(Z)Ljava/lang/String;

    move-result-object v0

    :cond_3
    :goto_0
    const/4 v1, 0x0

    if-eqz p2, :cond_4

    .line 707
    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->decodeName(Z)Ljava/lang/String;

    move-result-object p2

    .line 713
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->decodeUri()Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    .line 709
    :cond_4
    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getName(Z)Ljava/lang/String;

    move-result-object p2

    .line 715
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getUri()Ljava/lang/String;

    move-result-object p0

    .line 717
    :goto_1
    invoke-interface {p1, p0, p2, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    return-void
.end method

.method public setAttributesUnitSize(I)V
    .locals 0

    add-int/lit8 p1, p1, -0xc

    .line 384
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

    .line 184
    invoke-virtual {p0, p1, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setName(Ljava/lang/String;I)V

    return-void
.end method

.method public setName(Ljava/lang/String;I)V
    .locals 1

    .line 316
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getNameId()I

    move-result v0

    if-eq p2, v0, :cond_1

    .line 319
    :cond_0
    iget-object v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->mNameReference:Lcom/reandroid/arsc/item/ReferenceItem;

    invoke-direct {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->unlink(Lcom/reandroid/arsc/item/ReferenceItem;)V

    .line 320
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getResXmlID()Lcom/reandroid/arsc/item/ResXmlID;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->unLinkNameId(Lcom/reandroid/arsc/item/ResXmlID;)V

    .line 321
    invoke-direct {p0, p1, p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getOrCreateAttributeName(Ljava/lang/String;I)Lcom/reandroid/arsc/item/ResXmlString;

    move-result-object p1

    if-nez p1, :cond_2

    :cond_1
    return-void

    .line 325
    :cond_2
    invoke-virtual {p1}, Lcom/reandroid/arsc/item/ResXmlString;->getIndex()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setNameReference(I)V

    const/4 p1, 0x4

    .line 326
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->link(I)Lcom/reandroid/arsc/item/ReferenceItem;

    move-result-object p1

    iput-object p1, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->mNameReference:Lcom/reandroid/arsc/item/ReferenceItem;

    .line 327
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->linkNameId()V

    return-void
.end method

.method public setNameId(I)V
    .locals 1

    .line 307
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getResXmlIDMap()Lcom/reandroid/arsc/chunk/xml/ResXmlIDMap;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 311
    :cond_0
    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlIDMap;->getOrCreate(I)Lcom/reandroid/arsc/item/ResXmlID;

    move-result-object p1

    .line 312
    invoke-virtual {p1}, Lcom/reandroid/arsc/item/ResXmlID;->getIndex()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setNameReference(I)V

    return-void
.end method

.method setNameReference(I)V
    .locals 2

    .line 496
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getNameReference()I

    move-result v0

    if-ne p1, v0, :cond_0

    return-void

    .line 499
    :cond_0
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getResXmlID()Lcom/reandroid/arsc/item/ResXmlID;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->unLinkNameId(Lcom/reandroid/arsc/item/ResXmlID;)V

    .line 500
    iget-object v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->mNameReference:Lcom/reandroid/arsc/item/ReferenceItem;

    invoke-direct {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->unlink(Lcom/reandroid/arsc/item/ReferenceItem;)V

    .line 501
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getBytesInternal()[B

    move-result-object v0

    const/4 v1, 0x4

    invoke-static {v0, v1, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->putInteger([BII)V

    .line 502
    invoke-direct {p0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->link(I)Lcom/reandroid/arsc/item/ReferenceItem;

    move-result-object p1

    iput-object p1, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->mNameReference:Lcom/reandroid/arsc/item/ReferenceItem;

    .line 503
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->linkNameId()V

    return-void
.end method

.method public setNamespace(Lcom/reandroid/common/Namespace;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 275
    invoke-interface {p1}, Lcom/reandroid/common/Namespace;->getUri()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1}, Lcom/reandroid/common/Namespace;->getPrefix()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setNamespace(Ljava/lang/String;Ljava/lang/String;)Z

    return-void

    :cond_0
    const/4 p1, 0x0

    .line 277
    invoke-virtual {p0, p1, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setNamespace(Ljava/lang/String;Ljava/lang/String;)Z

    return-void
.end method

.method public setNamespace(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 2

    if-nez p1, :cond_0

    if-nez p2, :cond_0

    const/4 p1, -0x1

    .line 430
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setNamespaceReference(I)Z

    move-result p0

    return p0

    .line 432
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getParentElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_1

    return v1

    :cond_1
    if-eqz p1, :cond_4

    if-eqz p2, :cond_2

    .line 438
    invoke-virtual {v0, p1, p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getOrCreateNamespace(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlNamespace;

    move-result-object p1

    goto :goto_0

    .line 440
    :cond_2
    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getNamespaceForUri(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlNamespace;

    move-result-object p2

    if-nez p2, :cond_3

    .line 442
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setUriWithNullPrefix(Ljava/lang/String;)Z

    move-result p0

    return p0

    :cond_3
    move-object p1, p2

    goto :goto_0

    .line 445
    :cond_4
    invoke-virtual {v0, p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getNamespaceForPrefix(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlNamespace;

    move-result-object p1

    if-nez p1, :cond_5

    .line 447
    const-string p1, ""

    invoke-virtual {v0, p1, p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getOrCreateNamespace(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlNamespace;

    move-result-object p1

    :cond_5
    :goto_0
    if-nez p1, :cond_6

    return v1

    .line 454
    :cond_6
    invoke-interface {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlNamespace;->getUriReference()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setNamespaceReference(I)Z

    move-result p0

    return p0
.end method

.method public setNamespaceReference(I)Z
    .locals 3

    .line 457
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getNamespaceReference()I

    move-result v0

    if-ne p1, v0, :cond_1

    .line 463
    iget-object v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->mLinkedNamespace:Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;

    const/4 v1, 0x0

    if-gez p1, :cond_0

    if-nez v0, :cond_1

    return v1

    :cond_0
    if-eqz v0, :cond_1

    .line 465
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;->isRemoved()Z

    move-result v2

    if-nez v2, :cond_1

    .line 466
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;->getUriReference()I

    move-result v0

    if-ne v0, p1, :cond_1

    return v1

    .line 471
    :cond_1
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setUriReference(I)V

    .line 472
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->linkStartNameSpace()V

    const/4 p0, 0x1

    return p0
.end method

.method setUriReference(I)V
    .locals 3

    .line 485
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getNamespaceReference()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getStringItem(I)Lcom/reandroid/arsc/item/StringItem;

    move-result-object v0

    .line 486
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getBytesInternal()[B

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v1, v2, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->putInteger([BII)V

    if-eqz v0, :cond_0

    .line 488
    iget-object p1, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->mNSReference:Lcom/reandroid/arsc/item/ReferenceItem;

    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/item/StringItem;->removeReference(Lcom/reandroid/arsc/item/ReferenceItem;)V

    .line 490
    :cond_0
    invoke-direct {p0, v2}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->link(I)Lcom/reandroid/arsc/item/ReferenceItem;

    move-result-object p1

    iput-object p1, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->mNSReference:Lcom/reandroid/arsc/item/ReferenceItem;

    return-void
.end method

.method setValueStringReference(I)V
    .locals 3

    .line 509
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getValueStringReference()I

    move-result v0

    if-ne p1, v0, :cond_0

    iget-object v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->mValueStringReference:Lcom/reandroid/arsc/item/ReferenceItem;

    if-nez v0, :cond_1

    .line 512
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getStringPool()Lcom/reandroid/arsc/pool/ResXmlStringPool;

    move-result-object v0

    if-nez v0, :cond_2

    :cond_1
    return-void

    .line 516
    :cond_2
    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/pool/StringPool;->get(I)Lcom/reandroid/arsc/item/StringItem;

    move-result-object v0

    .line 517
    iget-object v1, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->mValueStringReference:Lcom/reandroid/arsc/item/ReferenceItem;

    invoke-direct {p0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->unlink(Lcom/reandroid/arsc/item/ReferenceItem;)V

    if-eqz v0, :cond_3

    .line 519
    invoke-virtual {v0}, Lcom/reandroid/arsc/item/StringItem;->getIndex()I

    move-result p1

    .line 521
    :cond_3
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getBytesInternal()[B

    move-result-object v1

    const/16 v2, 0x8

    invoke-static {v1, v2, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->putInteger([BII)V

    if-eqz v0, :cond_4

    .line 524
    new-instance p1, Lcom/reandroid/arsc/item/ReferenceBlock;

    invoke-direct {p1, p0, v2}, Lcom/reandroid/arsc/item/ReferenceBlock;-><init>(Lcom/reandroid/arsc/base/Block;I)V

    .line 525
    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/item/StringItem;->addReference(Lcom/reandroid/arsc/item/ReferenceItem;)V

    goto :goto_0

    :cond_4
    const/4 p1, 0x0

    .line 527
    :goto_0
    iput-object p1, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->mValueStringReference:Lcom/reandroid/arsc/item/ReferenceItem;

    return-void
.end method

.method public bridge synthetic toJson()Lcom/reandroid/json/JSONItem;
    .locals 0

    .line 51
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->toJson()Lcom/reandroid/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method public toJson()Lcom/reandroid/json/JSONObject;
    .locals 4

    .line 802
    new-instance v0, Lcom/reandroid/json/JSONObject;

    invoke-direct {v0}, Lcom/reandroid/json/JSONObject;-><init>()V

    .line 804
    sget-object v1, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->JSON_name:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    .line 805
    sget-object v1, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->JSON_id:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getNameId()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;I)Lcom/reandroid/json/JSONObject;

    .line 807
    sget-object v1, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->JSON_uri:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getUri()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    .line 808
    sget-object v1, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->JSON_prefix:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getPrefix()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    .line 810
    invoke-super {p0}, Lcom/reandroid/arsc/value/AttributeValue;->toJson()Lcom/reandroid/json/JSONObject;

    move-result-object p0

    .line 811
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

    .line 812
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

    .line 841
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getName(Z)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_5

    .line 843
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getNameId()I

    move-result v1

    if-eqz v1, :cond_0

    .line 845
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

    .line 848
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object v1

    .line 849
    sget-object v2, Lcom/reandroid/arsc/value/ValueType;->STRING:Lcom/reandroid/arsc/value/ValueType;

    const-string v3, "["

    if-ne v1, v2, :cond_1

    .line 850
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getValueAsString()Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    .line 851
    :cond_1
    sget-object v2, Lcom/reandroid/arsc/value/ValueType;->BOOLEAN:Lcom/reandroid/arsc/value/ValueType;

    if-ne v1, v2, :cond_2

    .line 852
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getValueAsBoolean()Z

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    .line 853
    :cond_2
    sget-object v2, Lcom/reandroid/arsc/value/ValueType;->DEC:Lcom/reandroid/arsc/value/ValueType;

    if-ne v1, v2, :cond_3

    .line 854
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getData()I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    .line 856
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

    .line 858
    :goto_0
    const-string v4, "\""

    if-eqz v2, :cond_4

    .line 859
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

    .line 861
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

    .line 863
    :cond_5
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 864
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 865
    const-string v1, ": "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 866
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getIndex()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 867
    const-string v1, "{NamespaceReference="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getNamespaceReference()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 868
    const-string v1, ", NameReference="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getNameReference()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 869
    const-string v1, ", ValueStringReference="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getValueStringReference()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 870
    const-string v1, ", ValueSize="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getSize()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 871
    const-string v1, ", ValueTypeByte="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getType()B

    move-result v2

    and-int/lit16 v2, v2, 0xff

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 872
    const-string v1, ", Data="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getData()I

    move-result p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 873
    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 874
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public toXml()Lcom/reandroid/xml/XMLAttribute;
    .locals 1

    const/4 v0, 0x0

    .line 831
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->toXml(Z)Lcom/reandroid/xml/XMLAttribute;

    move-result-object p0

    return-object p0
.end method

.method public toXml(Z)Lcom/reandroid/xml/XMLAttribute;
    .locals 2

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 835
    new-instance p1, Lcom/reandroid/xml/XMLAttribute;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->decodeName(Z)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->decodeValue()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, v0, p0}, Lcom/reandroid/xml/XMLAttribute;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object p1

    .line 837
    :cond_0
    new-instance p1, Lcom/reandroid/xml/XMLAttribute;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getName(Z)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->decodeValue(Z)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, v1, p0}, Lcom/reandroid/xml/XMLAttribute;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object p1
.end method
