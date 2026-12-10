.class public Lcom/reandroid/arsc/item/TypeString;
.super Lcom/reandroid/arsc/item/StringItem;
.source "TypeString.java"


# direct methods
.method public constructor <init>(Z)V
    .locals 0

    .line 24
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/item/StringItem;-><init>(Z)V

    return-void
.end method

.method public static isTypeArray(Ljava/lang/String;)Z
    .locals 1

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 74
    :cond_0
    const-string v0, "array"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    return p0
.end method

.method public static isTypeAttr(Ljava/lang/String;)Z
    .locals 1

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 67
    :cond_0
    const-string v0, "attr"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    return p0
.end method

.method public static isTypeId(Ljava/lang/String;)Z
    .locals 1

    .line 92
    const-string v0, "id"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static isTypePlurals(Ljava/lang/String;)Z
    .locals 1

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 88
    :cond_0
    const-string v0, "plurals"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    return p0
.end method

.method public static isTypeString(Ljava/lang/String;)Z
    .locals 1

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 99
    :cond_0
    const-string v0, "string"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static isTypeStyle(Ljava/lang/String;)Z
    .locals 1

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 81
    :cond_0
    const-string v0, "style"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    return p0
.end method

.method public static toXmlTagName(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    if-eqz p0, :cond_0

    .line 103
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x5e

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    .line 104
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    :cond_0
    return-object p0
.end method


# virtual methods
.method public compareTo(Lcom/reandroid/arsc/item/StringItem;)I
    .locals 0

    if-nez p1, :cond_0

    const/4 p0, -0x1

    return p0

    .line 54
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/TypeString;->getIndex()I

    move-result p0

    invoke-virtual {p1}, Lcom/reandroid/arsc/item/StringItem;->getIndex()I

    move-result p1

    invoke-static {p0, p1}, Ljava/lang/Integer;->compare(II)I

    move-result p0

    return p0
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 22
    check-cast p1, Lcom/reandroid/arsc/item/StringItem;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/TypeString;->compareTo(Lcom/reandroid/arsc/item/StringItem;)I

    move-result p0

    return p0
.end method

.method ensureStringLinkUnlocked()V
    .locals 0

    return-void
.end method

.method public getId()I
    .locals 1

    .line 34
    const-class v0, Lcom/reandroid/arsc/pool/TypeStringPool;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/item/TypeString;->getParent(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/pool/TypeStringPool;

    if-eqz v0, :cond_0

    .line 36
    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/pool/TypeStringPool;->idOf(Lcom/reandroid/arsc/item/TypeString;)I

    move-result p0

    return p0

    .line 39
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/TypeString;->getIndex()I

    move-result p0

    add-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public getOrCreateStyle()Lcom/reandroid/arsc/item/StyleItem;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public isTypeAttr()Z
    .locals 0

    .line 28
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/TypeString;->get()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/arsc/item/TypeString;->isTypeAttr(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public isTypeId()Z
    .locals 0

    .line 31
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/TypeString;->get()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/arsc/item/TypeString;->isTypeId(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 58
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/TypeString;->getId()I

    move-result v1

    int-to-byte v1, v1

    invoke-static {v1}, Lcom/reandroid/utils/HexUtil;->toHex2(B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x3a

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/TypeString;->get()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
