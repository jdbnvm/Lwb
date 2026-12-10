.class public Lcom/reandroid/arsc/pool/ResXmlStringPool;
.super Lcom/reandroid/arsc/pool/StringPool;
.source "ResXmlStringPool.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/arsc/pool/StringPool<",
        "Lcom/reandroid/arsc/item/ResXmlString;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Z)V
    .locals 2

    .line 32
    new-instance v0, Lcom/reandroid/arsc/pool/ResXmlStringPool$$ExternalSyntheticLambda4;

    invoke-direct {v0}, Lcom/reandroid/arsc/pool/ResXmlStringPool$$ExternalSyntheticLambda4;-><init>()V

    const/4 v1, 0x0

    invoke-direct {p0, p1, v1, v0}, Lcom/reandroid/arsc/pool/StringPool;-><init>(ZZLcom/reandroid/arsc/item/StringCreator;)V

    return-void
.end method

.method private getResXmlIDMap()Lcom/reandroid/arsc/chunk/xml/ResXmlIDMap;
    .locals 1

    .line 108
    const-class v0, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/pool/ResXmlStringPool;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;

    if-eqz p0, :cond_0

    .line 110
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->getResXmlIDMap()Lcom/reandroid/arsc/chunk/xml/ResXmlIDMap;

    move-result-object p0

    return-object p0

    .line 112
    :cond_0
    invoke-static {}, Lcom/reandroid/utils/ObjectsUtil;->getNull()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/chunk/xml/ResXmlIDMap;

    return-object p0
.end method

.method static synthetic lambda$getNamespaceString$2(Ljava/lang/String;Ljava/lang/String;Lcom/reandroid/arsc/item/ResXmlString;)Z
    .locals 0

    .line 69
    invoke-virtual {p2, p0, p1}, Lcom/reandroid/arsc/item/ResXmlString;->equalsNamespace(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$getOrCreate$0(Ljava/lang/String;Lcom/reandroid/arsc/item/ResXmlString;)Z
    .locals 1

    .line 46
    invoke-virtual {p1}, Lcom/reandroid/arsc/item/ResXmlString;->getXml()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 47
    invoke-virtual {p1}, Lcom/reandroid/arsc/item/ResXmlString;->hasResourceId()Z

    move-result p0

    if-nez p0, :cond_0

    .line 50
    invoke-virtual {p1}, Lcom/reandroid/arsc/item/ResXmlString;->hasStyle()Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method static synthetic lambda$getOrCreate$1(ILjava/lang/String;Lcom/reandroid/arsc/item/ResXmlString;)Z
    .locals 0

    .line 61
    invoke-virtual {p2, p0, p1}, Lcom/reandroid/arsc/item/ResXmlString;->equalsValue(ILjava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$getOrCreateNamespaceString$3(Lcom/reandroid/arsc/item/ResXmlString;)Z
    .locals 1

    .line 77
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ResXmlString;->hasNamespacePrefix()Z

    move-result v0

    if-nez v0, :cond_0

    .line 78
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ResXmlString;->hasResourceId()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ResXmlString;->hasStyle()Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public getNamespaceString(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/item/ResXmlString;
    .locals 1

    .line 69
    new-instance v0, Lcom/reandroid/arsc/pool/ResXmlStringPool$$ExternalSyntheticLambda0;

    invoke-direct {v0, p1, p2}, Lcom/reandroid/arsc/pool/ResXmlStringPool$$ExternalSyntheticLambda0;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, p1, v0}, Lcom/reandroid/arsc/pool/ResXmlStringPool;->get(Ljava/lang/String;Ljava/util/function/Predicate;)Lcom/reandroid/arsc/item/StringItem;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/item/ResXmlString;

    return-object p0
.end method

.method public getOrCreate(ILjava/lang/String;)Lcom/reandroid/arsc/item/ResXmlString;
    .locals 1

    .line 60
    new-instance v0, Lcom/reandroid/arsc/pool/ResXmlStringPool$$ExternalSyntheticLambda3;

    invoke-direct {v0, p1, p2}, Lcom/reandroid/arsc/pool/ResXmlStringPool$$ExternalSyntheticLambda3;-><init>(ILjava/lang/String;)V

    invoke-virtual {p0, p2, v0}, Lcom/reandroid/arsc/pool/ResXmlStringPool;->get(Ljava/lang/String;Ljava/util/function/Predicate;)Lcom/reandroid/arsc/item/StringItem;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/item/ResXmlString;

    if-nez v0, :cond_0

    .line 63
    invoke-virtual {p0, p2}, Lcom/reandroid/arsc/pool/ResXmlStringPool;->createNewString(Ljava/lang/String;)Lcom/reandroid/arsc/item/StringItem;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/item/ResXmlString;

    .line 64
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/ResXmlString;->setResourceId(I)V

    return-object p0

    :cond_0
    return-object v0
.end method

.method public getOrCreate(Lcom/reandroid/xml/StyleDocument;)Lcom/reandroid/arsc/item/ResXmlString;
    .locals 2

    .line 41
    invoke-virtual {p1}, Lcom/reandroid/xml/StyleDocument;->getXml()Ljava/lang/String;

    move-result-object v0

    .line 42
    invoke-virtual {p1}, Lcom/reandroid/xml/StyleDocument;->hasElements()Z

    move-result v1

    if-nez v1, :cond_0

    const/4 p1, 0x0

    .line 43
    invoke-virtual {p0, p1, v0}, Lcom/reandroid/arsc/pool/ResXmlStringPool;->getOrCreate(ILjava/lang/String;)Lcom/reandroid/arsc/item/ResXmlString;

    move-result-object p0

    return-object p0

    .line 45
    :cond_0
    new-instance v1, Lcom/reandroid/arsc/pool/ResXmlStringPool$$ExternalSyntheticLambda1;

    invoke-direct {v1, v0}, Lcom/reandroid/arsc/pool/ResXmlStringPool$$ExternalSyntheticLambda1;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/arsc/pool/ResXmlStringPool;->get(Ljava/lang/String;Ljava/util/function/Predicate;)Lcom/reandroid/arsc/item/StringItem;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/item/ResXmlString;

    if-nez v0, :cond_1

    .line 53
    invoke-virtual {p0}, Lcom/reandroid/arsc/pool/ResXmlStringPool;->createNewString()Lcom/reandroid/arsc/item/StringItem;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/item/ResXmlString;

    .line 54
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/ResXmlString;->set(Lcom/reandroid/xml/StyleDocument;)V

    return-object p0

    :cond_1
    return-object v0
.end method

.method public getOrCreate(Ljava/lang/String;)Lcom/reandroid/arsc/item/ResXmlString;
    .locals 1

    const/4 v0, 0x0

    .line 37
    invoke-virtual {p0, v0, p1}, Lcom/reandroid/arsc/pool/ResXmlStringPool;->getOrCreate(ILjava/lang/String;)Lcom/reandroid/arsc/item/ResXmlString;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getOrCreate(Lcom/reandroid/xml/StyleDocument;)Lcom/reandroid/arsc/item/StringItem;
    .locals 0

    .line 29
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/pool/ResXmlStringPool;->getOrCreate(Lcom/reandroid/xml/StyleDocument;)Lcom/reandroid/arsc/item/ResXmlString;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getOrCreate(Ljava/lang/String;)Lcom/reandroid/arsc/item/StringItem;
    .locals 0

    .line 29
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/pool/ResXmlStringPool;->getOrCreate(Ljava/lang/String;)Lcom/reandroid/arsc/item/ResXmlString;

    move-result-object p0

    return-object p0
.end method

.method public getOrCreateNamespaceString(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/item/ResXmlString;
    .locals 2

    if-eqz p1, :cond_2

    if-eqz p2, :cond_2

    .line 72
    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 75
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/pool/ResXmlStringPool;->getNamespaceString(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/item/ResXmlString;

    move-result-object v0

    if-nez v0, :cond_0

    .line 77
    new-instance v0, Lcom/reandroid/arsc/pool/ResXmlStringPool$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lcom/reandroid/arsc/pool/ResXmlStringPool$$ExternalSyntheticLambda2;-><init>()V

    invoke-virtual {p0, p1, v0}, Lcom/reandroid/arsc/pool/ResXmlStringPool;->get(Ljava/lang/String;Ljava/util/function/Predicate;)Lcom/reandroid/arsc/item/StringItem;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/item/ResXmlString;

    if-eqz v0, :cond_0

    .line 80
    invoke-virtual {p0, p2}, Lcom/reandroid/arsc/pool/ResXmlStringPool;->getOrCreate(Ljava/lang/String;)Lcom/reandroid/arsc/item/ResXmlString;

    move-result-object v1

    .line 81
    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/item/ResXmlString;->linkNamespacePrefixInternal(Lcom/reandroid/arsc/item/ResXmlString;)V

    :cond_0
    if-nez v0, :cond_1

    .line 85
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/pool/ResXmlStringPool;->createNewString(Ljava/lang/String;)Lcom/reandroid/arsc/item/StringItem;

    move-result-object p1

    check-cast p1, Lcom/reandroid/arsc/item/ResXmlString;

    .line 86
    invoke-virtual {p0, p2}, Lcom/reandroid/arsc/pool/ResXmlStringPool;->getOrCreate(Ljava/lang/String;)Lcom/reandroid/arsc/item/ResXmlString;

    move-result-object p0

    .line 87
    invoke-virtual {p1, p0}, Lcom/reandroid/arsc/item/ResXmlString;->linkNamespacePrefixInternal(Lcom/reandroid/arsc/item/ResXmlString;)V

    return-object p1

    :cond_1
    return-object v0

    :cond_2
    const/4 p0, 0x0

    return-object p0
.end method

.method public linkResXmlIDMapInternal()V
    .locals 5

    .line 116
    invoke-direct {p0}, Lcom/reandroid/arsc/pool/ResXmlStringPool;->getResXmlIDMap()Lcom/reandroid/arsc/chunk/xml/ResXmlIDMap;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 120
    invoke-virtual {p0}, Lcom/reandroid/arsc/pool/ResXmlStringPool;->getStringsArray()Lcom/reandroid/arsc/list/StringItemList;

    move-result-object p0

    .line 121
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlIDMap;->size()I

    move-result v1

    invoke-virtual {p0}, Lcom/reandroid/arsc/list/StringItemList;->size()I

    move-result v2

    invoke-static {v1, v2}, Lcom/reandroid/utils/NumbersUtil;->min(II)I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    .line 123
    invoke-virtual {p0, v2}, Lcom/reandroid/arsc/list/StringItemList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v3

    check-cast v3, Lcom/reandroid/arsc/item/ResXmlString;

    .line 124
    invoke-virtual {v0, v2}, Lcom/reandroid/arsc/chunk/xml/ResXmlIDMap;->get(I)Lcom/reandroid/arsc/item/ResXmlID;

    move-result-object v4

    .line 125
    invoke-virtual {v3, v4}, Lcom/reandroid/arsc/item/ResXmlString;->linkResourceIdInternal(Lcom/reandroid/arsc/item/ResXmlID;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public onChunkLoaded()V
    .locals 0

    .line 131
    invoke-super {p0}, Lcom/reandroid/arsc/pool/StringPool;->onChunkLoaded()V

    .line 132
    invoke-virtual {p0}, Lcom/reandroid/arsc/pool/ResXmlStringPool;->linkResXmlIDMapInternal()V

    return-void
.end method

.method public onPreAddInternal(ILcom/reandroid/arsc/item/ResXmlString;)V
    .locals 2

    .line 94
    invoke-direct {p0}, Lcom/reandroid/arsc/pool/ResXmlStringPool;->getResXmlIDMap()Lcom/reandroid/arsc/chunk/xml/ResXmlIDMap;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlIDMap;->getResXmlIDArray()Lcom/reandroid/arsc/list/ResXmlIDList;

    move-result-object v0

    .line 95
    invoke-virtual {v0}, Lcom/reandroid/arsc/list/ResXmlIDList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    if-ge p1, v1, :cond_0

    .line 96
    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/list/ResXmlIDList;->createAt(I)Lcom/reandroid/arsc/base/Block;

    .line 98
    :cond_0
    invoke-super {p0, p1, p2}, Lcom/reandroid/arsc/pool/StringPool;->onPreAddInternal(ILcom/reandroid/arsc/item/StringItem;)V

    return-void
.end method

.method public bridge synthetic onPreAddInternal(ILcom/reandroid/arsc/item/StringItem;)V
    .locals 0

    .line 29
    check-cast p2, Lcom/reandroid/arsc/item/ResXmlString;

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/pool/ResXmlStringPool;->onPreAddInternal(ILcom/reandroid/arsc/item/ResXmlString;)V

    return-void
.end method

.method protected onPreRefresh()V
    .locals 0

    .line 137
    invoke-super {p0}, Lcom/reandroid/arsc/pool/StringPool;->onPreRefresh()V

    .line 138
    invoke-virtual {p0}, Lcom/reandroid/arsc/pool/ResXmlStringPool;->sort()V

    return-void
.end method

.method public onSortedInternal()V
    .locals 0

    .line 103
    invoke-super {p0}, Lcom/reandroid/arsc/pool/StringPool;->onSortedInternal()V

    .line 104
    invoke-direct {p0}, Lcom/reandroid/arsc/pool/ResXmlStringPool;->getResXmlIDMap()Lcom/reandroid/arsc/chunk/xml/ResXmlIDMap;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlIDMap;->getResXmlIDArray()Lcom/reandroid/arsc/list/ResXmlIDList;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/list/ResXmlIDList;->sort()Z

    return-void
.end method
