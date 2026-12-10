.class public Lcom/reandroid/arsc/item/ResXmlString;
.super Lcom/reandroid/arsc/item/StringItem;
.source "ResXmlString.java"


# instance fields
.field private mResXmlID:Lcom/reandroid/arsc/item/ResXmlID;

.field private namespacePrefix:Lcom/reandroid/arsc/item/ResXmlString;


# direct methods
.method public constructor <init>(Z)V
    .locals 0

    .line 29
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/item/StringItem;-><init>(Z)V

    return-void
.end method

.method private getNamespacePrefixString()Ljava/lang/String;
    .locals 0

    .line 94
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ResXmlString;->getNamespacePrefix()Lcom/reandroid/arsc/item/ResXmlString;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 96
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ResXmlString;->getXml()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public compareTo(Lcom/reandroid/arsc/item/StringItem;)I
    .locals 6

    .line 181
    instance-of v0, p1, Lcom/reandroid/arsc/item/ResXmlString;

    if-nez v0, :cond_0

    const/4 p0, -0x1

    return p0

    :cond_0
    const/4 v0, 0x0

    if-ne p1, p0, :cond_1

    return v0

    .line 187
    :cond_1
    move-object v1, p1

    check-cast v1, Lcom/reandroid/arsc/item/ResXmlString;

    .line 188
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ResXmlString;->getResourceId()I

    move-result v2

    .line 189
    invoke-virtual {v1}, Lcom/reandroid/arsc/item/ResXmlString;->getResourceId()I

    move-result v3

    const/4 v4, 0x1

    if-nez v2, :cond_2

    move v5, v4

    goto :goto_0

    :cond_2
    move v5, v0

    :goto_0
    if-eqz v3, :cond_3

    move v4, v0

    .line 190
    :cond_3
    invoke-static {v5, v4}, Lcom/reandroid/utils/CompareUtil;->compare(ZZ)I

    move-result v4

    if-eqz v4, :cond_4

    return v4

    .line 194
    :cond_4
    invoke-static {v2, v3}, Lcom/reandroid/utils/CompareUtil;->compareUnsigned(II)I

    move-result v2

    if-eqz v2, :cond_5

    return v2

    .line 198
    :cond_5
    invoke-virtual {v1}, Lcom/reandroid/arsc/item/ResXmlString;->hasStyle()Z

    move-result v2

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ResXmlString;->hasStyle()Z

    move-result v3

    invoke-static {v2, v3}, Lcom/reandroid/utils/CompareUtil;->compare(ZZ)I

    move-result v2

    if-eqz v2, :cond_6

    return v2

    .line 202
    :cond_6
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ResXmlString;->getXml()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Lcom/reandroid/arsc/item/StringItem;->getXml()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Lcom/reandroid/utils/CompareUtil;->compare(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p1

    if-eqz p1, :cond_7

    return p1

    .line 206
    :cond_7
    invoke-virtual {v1}, Lcom/reandroid/arsc/item/ResXmlString;->hasNamespacePrefix()Z

    move-result p1

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ResXmlString;->hasNamespacePrefix()Z

    move-result v2

    invoke-static {p1, v2}, Lcom/reandroid/utils/CompareUtil;->compare(ZZ)I

    move-result p1

    if-eqz p1, :cond_8

    return p1

    .line 210
    :cond_8
    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/item/ResXmlString;->compareReferences(Lcom/reandroid/arsc/item/StringItem;)I

    move-result p1

    if-eqz p1, :cond_9

    return p1

    .line 214
    :cond_9
    invoke-direct {p0}, Lcom/reandroid/arsc/item/ResXmlString;->getNamespacePrefixString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1}, Lcom/reandroid/arsc/item/ResXmlString;->getNamespacePrefixString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/CompareUtil;->compare(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p0

    if-eqz p0, :cond_a

    return p0

    :cond_a
    return v0
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 23
    check-cast p1, Lcom/reandroid/arsc/item/StringItem;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/ResXmlString;->compareTo(Lcom/reandroid/arsc/item/StringItem;)I

    move-result p0

    return p0
.end method

.method ensureStringLinkUnlocked()V
    .locals 0

    return-void
.end method

.method public equalsNamespace(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 2

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    if-eqz p2, :cond_1

    .line 107
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ResXmlString;->getXml()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    return v0

    .line 110
    :cond_0
    invoke-direct {p0}, Lcom/reandroid/arsc/item/ResXmlString;->getNamespacePrefixString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_1
    return v0
.end method

.method public equalsValue(ILcom/reandroid/xml/StyleDocument;)Z
    .locals 1

    .line 174
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ResXmlString;->getResourceId()I

    move-result v0

    if-ne p1, v0, :cond_0

    invoke-super {p0, p2}, Lcom/reandroid/arsc/item/StringItem;->equalsValue(Lcom/reandroid/xml/StyleDocument;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public equalsValue(ILjava/lang/String;)Z
    .locals 1

    .line 177
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ResXmlString;->getResourceId()I

    move-result v0

    if-ne p1, v0, :cond_0

    invoke-super {p0, p2}, Lcom/reandroid/arsc/item/StringItem;->equalsValue(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public equalsValue(Lcom/reandroid/xml/StyleDocument;)Z
    .locals 1

    .line 171
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ResXmlString;->hasResourceId()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-super {p0, p1}, Lcom/reandroid/arsc/item/StringItem;->equalsValue(Lcom/reandroid/xml/StyleDocument;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public equalsValue(Ljava/lang/String;)Z
    .locals 1

    .line 167
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ResXmlString;->hasResourceId()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-super {p0, p1}, Lcom/reandroid/arsc/item/StringItem;->equalsValue(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public getNamespacePrefix()Lcom/reandroid/arsc/item/ResXmlString;
    .locals 2

    .line 86
    iget-object v0, p0, Lcom/reandroid/arsc/item/ResXmlString;->namespacePrefix:Lcom/reandroid/arsc/item/ResXmlString;

    if-eqz v0, :cond_0

    .line 87
    invoke-virtual {v0}, Lcom/reandroid/arsc/item/ResXmlString;->getParent()Lcom/reandroid/arsc/base/Block;

    move-result-object v1

    if-nez v1, :cond_0

    const/4 v0, 0x0

    .line 89
    iput-object v0, p0, Lcom/reandroid/arsc/item/ResXmlString;->namespacePrefix:Lcom/reandroid/arsc/item/ResXmlString;

    :cond_0
    return-object v0
.end method

.method public getOrCreateResXmlID()Lcom/reandroid/arsc/item/ResXmlID;
    .locals 1

    .line 33
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ResXmlString;->getResXmlID()Lcom/reandroid/arsc/item/ResXmlID;

    move-result-object v0

    if-nez v0, :cond_0

    .line 35
    const-class v0, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/item/ResXmlString;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->getResXmlIDMap()Lcom/reandroid/arsc/chunk/xml/ResXmlIDMap;

    move-result-object v0

    .line 36
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlIDMap;->getResXmlIDArray()Lcom/reandroid/arsc/list/ResXmlIDList;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/list/ResXmlIDList;->createNext()Lcom/reandroid/arsc/base/Block;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/item/ResXmlID;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/item/ResXmlString;->linkResourceIdInternal(Lcom/reandroid/arsc/item/ResXmlID;)V

    .line 37
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ResXmlString;->getResXmlID()Lcom/reandroid/arsc/item/ResXmlID;

    move-result-object p0

    return-object p0

    :cond_0
    return-object v0
.end method

.method public getReferencesSize()I
    .locals 1

    .line 143
    invoke-super {p0}, Lcom/reandroid/arsc/item/StringItem;->getReferencesSize()I

    move-result v0

    .line 144
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ResXmlString;->getResXmlID()Lcom/reandroid/arsc/item/ResXmlID;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 145
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ResXmlID;->hasReference()Z

    move-result p0

    if-eqz p0, :cond_0

    add-int/lit8 v0, v0, 0x1

    :cond_0
    return v0
.end method

.method public getResXmlID()Lcom/reandroid/arsc/item/ResXmlID;
    .locals 0

    .line 42
    iget-object p0, p0, Lcom/reandroid/arsc/item/ResXmlString;->mResXmlID:Lcom/reandroid/arsc/item/ResXmlID;

    return-object p0
.end method

.method public getResourceId()I
    .locals 0

    .line 48
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ResXmlString;->getResXmlID()Lcom/reandroid/arsc/item/ResXmlID;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 52
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ResXmlID;->get()I

    move-result p0

    return p0
.end method

.method public hasNamespacePrefix()Z
    .locals 0

    .line 101
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ResXmlString;->getNamespacePrefix()Lcom/reandroid/arsc/item/ResXmlString;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public hasReference()Z
    .locals 1

    .line 132
    invoke-super {p0}, Lcom/reandroid/arsc/item/StringItem;->hasReference()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x1

    return p0

    .line 135
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ResXmlString;->getResXmlID()Lcom/reandroid/arsc/item/ResXmlID;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 137
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ResXmlID;->hasReference()Z

    move-result p0

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public hasResourceId()Z
    .locals 0

    .line 45
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ResXmlString;->getResourceId()I

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public linkNamespacePrefixInternal(Lcom/reandroid/arsc/item/ResXmlString;)V
    .locals 1

    if-eq p1, p0, :cond_3

    if-eqz p1, :cond_2

    .line 120
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ResXmlString;->getNamespacePrefix()Lcom/reandroid/arsc/item/ResXmlString;

    move-result-object v0

    if-ne v0, p1, :cond_0

    return-void

    :cond_0
    if-nez v0, :cond_1

    .line 127
    iput-object p1, p0, Lcom/reandroid/arsc/item/ResXmlString;->namespacePrefix:Lcom/reandroid/arsc/item/ResXmlString;

    return-void

    .line 125
    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Uri string item is already linked"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 118
    :cond_2
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "Can not link null namespace prefix"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 115
    :cond_3
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Cyclic link of namespace prefix"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public linkResourceIdInternal(Lcom/reandroid/arsc/item/ResXmlID;)V
    .locals 1

    if-eqz p1, :cond_2

    .line 75
    iget-object v0, p0, Lcom/reandroid/arsc/item/ResXmlString;->mResXmlID:Lcom/reandroid/arsc/item/ResXmlID;

    if-ne v0, p1, :cond_0

    return-void

    :cond_0
    if-nez v0, :cond_1

    .line 81
    iput-object p1, p0, Lcom/reandroid/arsc/item/ResXmlString;->mResXmlID:Lcom/reandroid/arsc/item/ResXmlID;

    .line 82
    invoke-virtual {p1, p0}, Lcom/reandroid/arsc/item/ResXmlID;->setResXmlStringInternal(Lcom/reandroid/arsc/item/ResXmlString;)V

    return-void

    .line 79
    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Resource id string item is already linked"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 73
    :cond_2
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "Can not link null id item"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public merge(Lcom/reandroid/arsc/item/StringItem;)Z
    .locals 1

    .line 153
    invoke-super {p0, p1}, Lcom/reandroid/arsc/item/StringItem;->merge(Lcom/reandroid/arsc/item/StringItem;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 156
    :cond_0
    check-cast p1, Lcom/reandroid/arsc/item/ResXmlString;

    .line 157
    invoke-virtual {p1}, Lcom/reandroid/arsc/item/ResXmlString;->getResourceId()I

    move-result p1

    if-eqz p1, :cond_1

    .line 159
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ResXmlString;->getOrCreateResXmlID()Lcom/reandroid/arsc/item/ResXmlID;

    move-result-object p0

    .line 160
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/ResXmlID;->set(I)V

    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method public setResourceId(I)V
    .locals 0

    if-nez p1, :cond_0

    .line 56
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ResXmlString;->unLinkResourceIdInternal()V

    return-void

    .line 58
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ResXmlString;->getOrCreateResXmlID()Lcom/reandroid/arsc/item/ResXmlID;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/ResXmlID;->set(I)V

    return-void
.end method

.method public unLinkResourceIdInternal()V
    .locals 2

    .line 65
    iget-object v0, p0, Lcom/reandroid/arsc/item/ResXmlString;->mResXmlID:Lcom/reandroid/arsc/item/ResXmlID;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 67
    iput-object v1, p0, Lcom/reandroid/arsc/item/ResXmlString;->mResXmlID:Lcom/reandroid/arsc/item/ResXmlID;

    .line 68
    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/item/ResXmlID;->setResXmlStringInternal(Lcom/reandroid/arsc/item/ResXmlString;)V

    :cond_0
    return-void
.end method
