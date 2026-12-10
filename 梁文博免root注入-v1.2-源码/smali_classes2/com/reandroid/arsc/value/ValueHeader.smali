.class public Lcom/reandroid/arsc/value/ValueHeader;
.super Lcom/reandroid/arsc/item/BlockItem;

# interfaces
.implements Lcom/reandroid/json/JSONConvert;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/reandroid/arsc/value/ValueHeader$ValueHeaderReference;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/arsc/item/BlockItem;",
        "Lcom/reandroid/json/JSONConvert<",
        "Lcom/reandroid/json/JSONObject;",
        ">;"
    }
.end annotation


# static fields
.field public static final NAME_entry_name:Ljava/lang/String; = "entry_name"

.field public static final NAME_is_complex:Ljava/lang/String; = "is_complex"

.field public static final NAME_is_public:Ljava/lang/String; = "is_public"

.field public static final NAME_is_weak:Ljava/lang/String; = "is_weak"

.field private static final OFFSET_DATA_TYPE:I = 0x3

.field private static final OFFSET_FLAGS:I = 0x2

.field private static final OFFSET_SIZE:I = 0x0

.field private static final OFFSET_SPEC_REFERENCE:I = 0x4


# instance fields
.field private mStringReference:Lcom/reandroid/arsc/item/ReferenceItem;


# direct methods
.method public constructor <init>(I)V
    .locals 1

    invoke-direct {p0, p1}, Lcom/reandroid/arsc/item/BlockItem;-><init>(I)V

    invoke-direct {p0}, Lcom/reandroid/arsc/value/ValueHeader;->writeSize()V

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueHeader;->getBytesInternal()[B

    move-result-object p0

    const/4 p1, 0x4

    const/4 v0, -0x1

    invoke-static {p0, p1, v0}, Lcom/reandroid/arsc/value/ValueHeader;->putInteger([BII)V

    return-void
.end method

.method private getSpecString(I)Lcom/reandroid/arsc/item/StringItem;
    .locals 1

    const/4 v0, 0x0

    if-gez p1, :cond_0

    return-object v0

    :cond_0
    invoke-direct {p0}, Lcom/reandroid/arsc/value/ValueHeader;->getSpecStringPool()Lcom/reandroid/arsc/pool/StringPool;

    move-result-object p0

    if-nez p0, :cond_1

    return-object v0

    :cond_1
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/pool/StringPool;->get(I)Lcom/reandroid/arsc/item/StringItem;

    move-result-object p0

    return-object p0
.end method

.method private getSpecStringPool()Lcom/reandroid/arsc/pool/StringPool;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/arsc/pool/StringPool<",
            "*>;"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueHeader;->getParent()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    :goto_0
    if-eqz p0, :cond_1

    instance-of v0, p0, Lcom/reandroid/arsc/chunk/ParentChunk;

    if-eqz v0, :cond_0

    check-cast p0, Lcom/reandroid/arsc/chunk/ParentChunk;

    invoke-interface {p0}, Lcom/reandroid/arsc/chunk/ParentChunk;->getSpecStringPool()Lcom/reandroid/arsc/pool/StringPool;

    move-result-object p0

    return-object p0

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/base/Block;->getParent()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private ignoreUpdateKey(Lcom/reandroid/arsc/item/StringItem;)Z
    .locals 4

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueHeader;->getKey()I

    move-result v0

    iget-object v1, p0, Lcom/reandroid/arsc/value/ValueHeader;->mStringReference:Lcom/reandroid/arsc/item/ReferenceItem;

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez p1, :cond_1

    if-nez v1, :cond_0

    const/4 p0, -0x1

    if-ne v0, p0, :cond_0

    return v2

    :cond_0
    return v3

    :cond_1
    if-eqz v1, :cond_2

    invoke-virtual {p1}, Lcom/reandroid/arsc/item/StringItem;->getIndex()I

    move-result v1

    if-ne v0, v1, :cond_2

    invoke-direct {p0, v0}, Lcom/reandroid/arsc/value/ValueHeader;->getSpecString(I)Lcom/reandroid/arsc/item/StringItem;

    move-result-object p0

    if-ne p0, p1, :cond_2

    return v2

    :cond_2
    return v3
.end method

.method private linkStringReference()V
    .locals 2

    invoke-direct {p0}, Lcom/reandroid/arsc/value/ValueHeader;->getSpecStringPool()Lcom/reandroid/arsc/pool/StringPool;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/reandroid/arsc/pool/StringPool;->isStringLinkLocked()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueHeader;->getKey()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/pool/StringPool;->get(I)Lcom/reandroid/arsc/item/StringItem;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/reandroid/arsc/value/ValueHeader;->linkStringReference(Lcom/reandroid/arsc/item/StringItem;)V

    :cond_0
    return-void
.end method

.method private linkStringReference(Lcom/reandroid/arsc/item/StringItem;)V
    .locals 1

    invoke-direct {p0}, Lcom/reandroid/arsc/value/ValueHeader;->unLinkStringReference()V

    if-nez p1, :cond_0

    return-void

    :cond_0
    new-instance v0, Lcom/reandroid/arsc/value/ValueHeader$ValueHeaderReference;

    invoke-direct {v0, p0}, Lcom/reandroid/arsc/value/ValueHeader$ValueHeaderReference;-><init>(Lcom/reandroid/arsc/value/ValueHeader;)V

    iput-object v0, p0, Lcom/reandroid/arsc/value/ValueHeader;->mStringReference:Lcom/reandroid/arsc/item/ReferenceItem;

    invoke-virtual {p1, v0}, Lcom/reandroid/arsc/item/StringItem;->addReference(Lcom/reandroid/arsc/item/ReferenceItem;)V

    return-void
.end method

.method private setName(Ljava/lang/String;)V
    .locals 1

    if-nez p1, :cond_0

    const-string p1, ""

    :cond_0
    invoke-direct {p0}, Lcom/reandroid/arsc/value/ValueHeader;->getSpecStringPool()Lcom/reandroid/arsc/pool/StringPool;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    :cond_1
    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/pool/StringPool;->getOrCreate(Ljava/lang/String;)Lcom/reandroid/arsc/item/StringItem;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ValueHeader;->setKey(Lcom/reandroid/arsc/item/StringItem;)V

    return-void
.end method

.method private unLinkStringReference()V
    .locals 2

    iget-object v0, p0, Lcom/reandroid/arsc/value/ValueHeader;->mStringReference:Lcom/reandroid/arsc/item/ReferenceItem;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/reandroid/arsc/value/ValueHeader;->mStringReference:Lcom/reandroid/arsc/item/ReferenceItem;

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueHeader;->getNameString()Lcom/reandroid/arsc/item/StringItem;

    move-result-object p0

    if-nez p0, :cond_1

    :cond_0
    return-void

    :cond_1
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/item/StringItem;->removeReference(Lcom/reandroid/arsc/item/ReferenceItem;)V

    return-void
.end method

.method private writeKey(IZ)V
    .locals 0

    if-eqz p2, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueHeader;->getBytesInternal()[B

    move-result-object p0

    const/4 p2, 0x0

    invoke-static {p0, p2, p1}, Lcom/reandroid/arsc/value/ValueHeader;->putShort([BII)V

    return-void

    :cond_0
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ValueHeader;->setData(I)V

    return-void
.end method

.method private writeSize()V
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueHeader;->getSize()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueHeader;->getBytesInternal()[B

    move-result-object p0

    const/4 v1, 0x0

    int-to-short v0, v0

    invoke-static {p0, v1, v0}, Lcom/reandroid/arsc/value/ValueHeader;->putShort([BIS)V

    :cond_0
    return-void
.end method


# virtual methods
.method public bridge synthetic fromJson(Lcom/reandroid/json/JSONItem;)V
    .locals 0

    check-cast p1, Lcom/reandroid/json/JSONObject;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ValueHeader;->fromJson(Lcom/reandroid/json/JSONObject;)V

    return-void
.end method

.method public fromJson(Lcom/reandroid/json/JSONObject;)V
    .locals 2

    const-string v0, "is_weak"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Lcom/reandroid/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/ValueHeader;->setWeak(Z)V

    const-string v0, "is_public"

    invoke-virtual {p1, v0, v1}, Lcom/reandroid/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/ValueHeader;->setPublic(Z)V

    const-string v0, "entry_name"

    invoke-virtual {p1, v0}, Lcom/reandroid/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/reandroid/arsc/value/ValueHeader;->setName(Ljava/lang/String;)V

    return-void
.end method

.method getData()I
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueHeader;->getBytesInternal()[B

    move-result-object p0

    const/4 v0, 0x4

    invoke-static {p0, v0}, Lcom/reandroid/arsc/value/ValueHeader;->getInteger([BI)I

    move-result p0

    return p0
.end method

.method public getKey()I
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueHeader;->isCompact()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueHeader;->getBytesInternal()[B

    move-result-object p0

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/reandroid/arsc/value/ValueHeader;->getShortUnsigned([BI)I

    move-result p0

    return p0

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueHeader;->getData()I

    move-result p0

    return p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueHeader;->getNameString()Lcom/reandroid/arsc/item/StringItem;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StringItem;->get()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getNameString()Lcom/reandroid/arsc/item/StringItem;
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueHeader;->getKey()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/reandroid/arsc/value/ValueHeader;->getSpecString(I)Lcom/reandroid/arsc/item/StringItem;

    move-result-object p0

    return-object p0
.end method

.method public getSize()I
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueHeader;->getBytesInternal()[B

    move-result-object p0

    array-length p0, p0

    return p0
.end method

.method getType()B
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueHeader;->getBytesInternal()[B

    move-result-object p0

    const/4 v0, 0x3

    aget-byte p0, p0, v0

    return p0
.end method

.method public isCompact()Z
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueHeader;->getBytesInternal()[B

    move-result-object p0

    const/4 v0, 0x2

    const/4 v1, 0x3

    invoke-static {p0, v0, v1}, Lcom/reandroid/arsc/value/ValueHeader;->getBit([BII)Z

    move-result p0

    return p0
.end method

.method public isComplex()Z
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueHeader;->getBytesInternal()[B

    move-result-object p0

    const/4 v0, 0x2

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lcom/reandroid/arsc/value/ValueHeader;->getBit([BII)Z

    move-result p0

    return p0
.end method

.method public isPublic()Z
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueHeader;->getBytesInternal()[B

    move-result-object p0

    const/4 v0, 0x2

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Lcom/reandroid/arsc/value/ValueHeader;->getBit([BII)Z

    move-result p0

    return p0
.end method

.method public isWeak()Z
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueHeader;->getBytesInternal()[B

    move-result-object p0

    const/4 v0, 0x2

    invoke-static {p0, v0, v0}, Lcom/reandroid/arsc/value/ValueHeader;->getBit([BII)Z

    move-result p0

    return p0
.end method

.method linkSpecStringsInternal(Lcom/reandroid/arsc/pool/SpecStringPool;)V
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueHeader;->getKey()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/reandroid/arsc/pool/SpecStringPool;->get(I)Lcom/reandroid/arsc/item/StringItem;

    move-result-object p1

    check-cast p1, Lcom/reandroid/arsc/item/SpecString;

    if-nez p1, :cond_0

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/reandroid/arsc/value/ValueHeader;->mStringReference:Lcom/reandroid/arsc/item/ReferenceItem;

    return-void

    :cond_0
    iget-object v0, p0, Lcom/reandroid/arsc/value/ValueHeader;->mStringReference:Lcom/reandroid/arsc/item/ReferenceItem;

    if-eqz v0, :cond_1

    invoke-virtual {p1, v0}, Lcom/reandroid/arsc/item/SpecString;->removeReference(Lcom/reandroid/arsc/item/ReferenceItem;)V

    :cond_1
    new-instance v0, Lcom/reandroid/arsc/value/ValueHeader$ValueHeaderReference;

    invoke-direct {v0, p0}, Lcom/reandroid/arsc/value/ValueHeader$ValueHeaderReference;-><init>(Lcom/reandroid/arsc/value/ValueHeader;)V

    iput-object v0, p0, Lcom/reandroid/arsc/value/ValueHeader;->mStringReference:Lcom/reandroid/arsc/item/ReferenceItem;

    invoke-virtual {p1, v0}, Lcom/reandroid/arsc/item/SpecString;->addReference(Lcom/reandroid/arsc/item/ReferenceItem;)V

    return-void
.end method

.method public merge(Lcom/reandroid/arsc/value/ValueHeader;)V
    .locals 1

    if-eqz p1, :cond_0

    if-eq p1, p0, :cond_0

    invoke-virtual {p1}, Lcom/reandroid/arsc/value/ValueHeader;->isComplex()Z

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/ValueHeader;->setComplex(Z)V

    invoke-virtual {p1}, Lcom/reandroid/arsc/value/ValueHeader;->isWeak()Z

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/ValueHeader;->setWeak(Z)V

    invoke-virtual {p1}, Lcom/reandroid/arsc/value/ValueHeader;->isPublic()Z

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/ValueHeader;->setPublic(Z)V

    invoke-virtual {p1}, Lcom/reandroid/arsc/value/ValueHeader;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/reandroid/arsc/value/ValueHeader;->setName(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public mergeWithName(Lcom/reandroid/arsc/refactor/ResourceMergeOption;Lcom/reandroid/arsc/value/ValueHeader;)V
    .locals 0

    invoke-virtual {p0, p2}, Lcom/reandroid/arsc/value/ValueHeader;->merge(Lcom/reandroid/arsc/value/ValueHeader;)V

    return-void
.end method

.method public onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p1}, Lcom/reandroid/arsc/io/BlockReader;->getPosition()I

    move-result v0

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueHeader;->getBytesInternal()[B

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/reandroid/arsc/io/BlockReader;->readFully([B)I

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueHeader;->isCompact()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {p1, v0}, Lcom/reandroid/arsc/io/BlockReader;->seek(I)V

    invoke-virtual {p1}, Lcom/reandroid/arsc/io/BlockReader;->readUnsignedShort()I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/arsc/value/ValueHeader;->setBytesLength(IZ)V

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueHeader;->getBytesInternal()[B

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/reandroid/arsc/io/BlockReader;->readFully([B)I

    :cond_0
    return-void
.end method

.method public onRemoved()V
    .locals 0

    invoke-direct {p0}, Lcom/reandroid/arsc/value/ValueHeader;->unLinkStringReference()V

    return-void
.end method

.method readSize()I
    .locals 3

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueHeader;->getSize()I

    move-result v0

    const/4 v1, 0x2

    const/4 v2, 0x0

    if-ge v0, v1, :cond_0

    return v2

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueHeader;->getBytesInternal()[B

    move-result-object p0

    invoke-static {p0, v2}, Lcom/reandroid/arsc/value/ValueHeader;->getShort([BI)S

    move-result p0

    const v0, 0xffff

    and-int/2addr p0, v0

    return p0
.end method

.method setCompact(Z)V
    .locals 4

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueHeader;->isCompact()Z

    move-result v0

    if-ne p1, v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueHeader;->getKey()I

    move-result v0

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueHeader;->getBytesInternal()[B

    move-result-object v1

    const/4 v2, 0x2

    const/4 v3, 0x3

    invoke-static {v1, v2, v3, p1}, Lcom/reandroid/arsc/value/ValueHeader;->putBit([BIIZ)V

    invoke-direct {p0, v0, p1}, Lcom/reandroid/arsc/value/ValueHeader;->writeKey(IZ)V

    return-void
.end method

.method public setComplex(Z)V
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueHeader;->getBytesInternal()[B

    move-result-object p0

    const/4 v0, 0x2

    const/4 v1, 0x0

    invoke-static {p0, v0, v1, p1}, Lcom/reandroid/arsc/value/ValueHeader;->putBit([BIIZ)V

    return-void
.end method

.method setData(I)V
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueHeader;->getBytesInternal()[B

    move-result-object p0

    const/4 v0, 0x4

    invoke-static {p0, v0, p1}, Lcom/reandroid/arsc/value/ValueHeader;->putInteger([BII)V

    return-void
.end method

.method public setKey(I)V
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueHeader;->getKey()I

    move-result v0

    if-ne p1, v0, :cond_0

    return-void

    :cond_0
    invoke-direct {p0}, Lcom/reandroid/arsc/value/ValueHeader;->unLinkStringReference()V

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ValueHeader;->writeKey(I)V

    invoke-direct {p0}, Lcom/reandroid/arsc/value/ValueHeader;->linkStringReference()V

    return-void
.end method

.method public setKey(Lcom/reandroid/arsc/item/StringItem;)V
    .locals 1

    invoke-direct {p0, p1}, Lcom/reandroid/arsc/value/ValueHeader;->ignoreUpdateKey(Lcom/reandroid/arsc/item/StringItem;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-direct {p0}, Lcom/reandroid/arsc/value/ValueHeader;->unLinkStringReference()V

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lcom/reandroid/arsc/item/StringItem;->getIndex()I

    move-result v0

    goto :goto_0

    :cond_1
    const/4 v0, -0x1

    :goto_0
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/ValueHeader;->writeKey(I)V

    invoke-direct {p0, p1}, Lcom/reandroid/arsc/value/ValueHeader;->linkStringReference(Lcom/reandroid/arsc/item/StringItem;)V

    return-void
.end method

.method public setPublic(Z)V
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueHeader;->getBytesInternal()[B

    move-result-object p0

    const/4 v0, 0x2

    const/4 v1, 0x1

    invoke-static {p0, v0, v1, p1}, Lcom/reandroid/arsc/value/ValueHeader;->putBit([BIIZ)V

    return-void
.end method

.method public setSize(I)V
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueHeader;->isCompact()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    invoke-super {p0, p1, v0}, Lcom/reandroid/arsc/item/BlockItem;->setBytesLength(IZ)V

    invoke-direct {p0}, Lcom/reandroid/arsc/value/ValueHeader;->writeSize()V

    :cond_0
    return-void
.end method

.method setType(B)V
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueHeader;->getBytesInternal()[B

    move-result-object p0

    const/4 v0, 0x3

    aput-byte p1, p0, v0

    return-void
.end method

.method public setWeak(Z)V
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueHeader;->getBytesInternal()[B

    move-result-object p0

    const/4 v0, 0x2

    invoke-static {p0, v0, v0, p1}, Lcom/reandroid/arsc/value/ValueHeader;->putBit([BIIZ)V

    return-void
.end method

.method public bridge synthetic toJson()Lcom/reandroid/json/JSONItem;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueHeader;->toJson()Lcom/reandroid/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method public toJson()Lcom/reandroid/json/JSONObject;
    .locals 1

    new-instance v0, Lcom/reandroid/json/JSONObject;

    invoke-direct {v0}, Lcom/reandroid/json/JSONObject;-><init>()V

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/ValueHeader;->toJson(Lcom/reandroid/json/JSONObject;)V

    return-object v0
.end method

.method public toJson(Lcom/reandroid/json/JSONObject;)V
    .locals 2

    const-string v0, "entry_name"

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueHeader;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueHeader;->isWeak()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    const-string v0, "is_weak"

    invoke-virtual {p1, v0, v1}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Z)Lcom/reandroid/json/JSONObject;

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueHeader;->isPublic()Z

    move-result p0

    if-eqz p0, :cond_1

    const-string p0, "is_public"

    invoke-virtual {p1, p0, v1}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Z)Lcom/reandroid/json/JSONObject;

    :cond_1
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueHeader;->isNull()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p0, "null"

    return-object p0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueHeader;->getSize()I

    move-result v1

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueHeader;->readSize()I

    move-result v2

    const/16 v3, 0x8

    if-eq v1, v3, :cond_1

    const-string v3, "size="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    :cond_1
    if-eq v1, v2, :cond_2

    const-string v1, ", readSize="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueHeader;->isComplex()Z

    move-result v1

    if-eqz v1, :cond_3

    const-string v1, ", complex"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_3
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueHeader;->isPublic()Z

    move-result v1

    if-eqz v1, :cond_4

    const-string v1, ", public"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_4
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueHeader;->isWeak()Z

    move-result v1

    if-eqz v1, :cond_5

    const-string v1, ", weak"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_5
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueHeader;->isCompact()Z

    move-result v1

    if-eqz v1, :cond_6

    const-string v1, ", compact"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_6
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueHeader;->getName()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_7

    const-string p0, ", name="

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_7
    const-string v1, ", key="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueHeader;->getKey()I

    move-result p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    :goto_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method writeKey(I)V
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueHeader;->isCompact()Z

    move-result v0

    invoke-direct {p0, p1, v0}, Lcom/reandroid/arsc/value/ValueHeader;->writeKey(IZ)V

    return-void
.end method
