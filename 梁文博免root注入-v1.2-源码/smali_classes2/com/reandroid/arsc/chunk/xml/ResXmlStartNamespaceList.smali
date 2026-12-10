.class public Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;
.super Lcom/reandroid/arsc/chunk/xml/ResXmlChunkList;

# interfaces
.implements Lcom/reandroid/json/JSONConvert;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/arsc/chunk/xml/ResXmlChunkList<",
        "Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;",
        ">;",
        "Lcom/reandroid/json/JSONConvert<",
        "Lcom/reandroid/json/JSONArray;",
        ">;"
    }
.end annotation


# instance fields
.field private final endNamespaceList:Lcom/reandroid/arsc/container/BlockList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/arsc/container/BlockList<",
            "Lcom/reandroid/arsc/chunk/xml/ResXmlEndNamespace;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/reandroid/arsc/container/BlockList;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/arsc/container/BlockList<",
            "Lcom/reandroid/arsc/chunk/xml/ResXmlEndNamespace;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlChunkList;-><init>()V

    iput-object p1, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;->endNamespaceList:Lcom/reandroid/arsc/container/BlockList;

    return-void
.end method

.method private containsPrefix(Ljava/lang/String;)Z
    .locals 4

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;->size()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_1

    invoke-virtual {p0, v2}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v3

    check-cast v3, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;

    invoke-virtual {v3}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;->getPrefix()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method private containsPrefixEveryWhere(Ljava/lang/String;)Z
    .locals 1

    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;->document()Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->recursiveElements()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getNamespaceList()Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;

    move-result-object v0

    invoke-direct {v0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;->containsPrefix(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method private createLocal(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;
    .locals 0

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    if-nez p2, :cond_1

    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;->generateUniquePrefix()Ljava/lang/String;

    move-result-object p2

    :cond_1
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;->createNext(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;

    move-result-object p0

    return-object p0
.end method

.method private document()Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;
    .locals 0

    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;->element()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getParentDocument()Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;

    move-result-object p0

    return-object p0
.end method

.method private element()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;
    .locals 1

    const-class v0, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    return-object p0
.end method

.method private ensureNamespace(Ljava/lang/String;Ljava/lang/String;I)V
    .locals 1

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;->get(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;

    move-result-object v0

    if-nez v0, :cond_0

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;->createNext(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;

    move-result-object p0

    invoke-interface {p0, p3}, Lcom/reandroid/arsc/chunk/xml/ResXmlNamespace;->setLineNumber(I)V

    :cond_0
    return-void
.end method

.method private ensureUniqueUri()V
    .locals 1

    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;->document()Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->recursiveElements()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getNamespaceList()Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;

    move-result-object v0

    invoke-direct {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;->ensureUniqueUriLocal()V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private ensureUniqueUriLocal()V
    .locals 3

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v2

    check-cast v2, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;

    invoke-virtual {v2}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;->ensureUniqueUri()V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private generateUniquePrefix()Ljava/lang/String;
    .locals 3

    const/4 v0, 0x1

    :goto_0
    const/16 v1, 0x2710

    if-ge v0, v1, :cond_1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "ns"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;->containsPrefixEveryWhere(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    return-object v1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Failed to generate unique prefix, trials = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private getLocal(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;
    .locals 6

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_3

    invoke-virtual {p0, v2}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v3

    check-cast v3, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;

    invoke-virtual {v3}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;->getUri()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-virtual {v3}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;->getPrefix()Ljava/lang/String;

    move-result-object v4

    invoke-static {p2, v4}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    if-eqz v0, :cond_1

    invoke-virtual {v3}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;->getReferencedCount()I

    move-result v4

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;->getReferencedCount()I

    move-result v5

    if-le v4, v5, :cond_2

    :cond_1
    move-object v0, v3

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    return-object v0
.end method

.method private getLocalForUriReference(I)Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;
    .locals 5

    const/4 v0, -0x1

    const/4 v1, 0x0

    if-ne p1, v0, :cond_0

    return-object v1

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;->size()I

    move-result v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_2

    invoke-virtual {p0, v2}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v3

    check-cast v3, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;

    invoke-virtual {v3}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;->getUriReference()I

    move-result v4

    if-ne p1, v4, :cond_1

    return-object v3

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return-object v1
.end method


# virtual methods
.method public bridge synthetic clear()V
    .locals 0

    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlChunkList;->clear()V

    return-void
.end method

.method public clearUndefined()V
    .locals 1

    new-instance v0, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;->removeIf(Ljava/util/function/Predicate;)Z

    return-void
.end method

.method public clearUnused()V
    .locals 1

    new-instance v0, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList$$ExternalSyntheticLambda1;-><init>()V

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;->removeIf(Ljava/util/function/Predicate;)Z

    return-void
.end method

.method public bridge synthetic createNext()Lcom/reandroid/arsc/base/Block;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;->createNext()Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;

    move-result-object p0

    return-object p0
.end method

.method public createNext()Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;
    .locals 2

    new-instance v0, Lcom/reandroid/arsc/chunk/xml/ResXmlEndNamespace;

    invoke-direct {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEndNamespace;-><init>()V

    new-instance v1, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;

    invoke-direct {v1, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;-><init>(Lcom/reandroid/arsc/chunk/xml/ResXmlEndNamespace;)V

    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlEndNamespace;->setStart(Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;)V

    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;->add(Lcom/reandroid/arsc/base/Block;)Z

    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;->endNamespaceList:Lcom/reandroid/arsc/container/BlockList;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/container/BlockList;->add(Lcom/reandroid/arsc/base/Block;)Z

    return-object v1
.end method

.method public createNext(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;
    .locals 0

    if-eqz p1, :cond_0

    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;->ensureUniqueUri()V

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;->createNext()Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;

    move-result-object p0

    if-nez p1, :cond_1

    if-nez p2, :cond_1

    return-object p0

    :cond_1
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;->set(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method

.method public fromJson(Lcom/reandroid/json/JSONArray;)V
    .locals 4

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Lcom/reandroid/json/JSONArray;->length()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    invoke-virtual {p1, v1}, Lcom/reandroid/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_1

    instance-of v3, v2, Lcom/reandroid/json/JSONObject;

    if-eqz v3, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;->createNext()Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;

    move-result-object v3

    check-cast v2, Lcom/reandroid/json/JSONObject;

    invoke-virtual {v3, v2}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;->fromJson(Lcom/reandroid/json/JSONObject;)V

    goto :goto_1

    :cond_0
    new-instance p0, Lcom/reandroid/json/JSONException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Expecting JSONObject but found: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/reandroid/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method public bridge synthetic fromJson(Lcom/reandroid/json/JSONItem;)V
    .locals 0

    check-cast p1, Lcom/reandroid/json/JSONArray;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;->fromJson(Lcom/reandroid/json/JSONArray;)V

    return-void
.end method

.method public get(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;
    .locals 3

    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;->element()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getDescendingParentsWithSelf()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    invoke-virtual {v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getNamespaceList()Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;

    move-result-object v1

    invoke-direct {v1, p1, p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;->getLocal(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {v1, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;->isBetterThan(Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;)Z

    move-result v2

    if-eqz v2, :cond_0

    move-object v0, v1

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public getForPrefix(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlNamespace;
    .locals 3

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;->getVisibleNamespaces()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/chunk/xml/ResXmlNamespace;

    invoke-interface {v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlNamespace;->getPrefix()Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, v2}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    if-eqz v0, :cond_1

    invoke-interface {v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlNamespace;->getUri()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/reandroid/common/Namespace;->isValidUri(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    :cond_1
    move-object v0, v1

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method public getForUri(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlNamespace;
    .locals 3

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;->getVisibleNamespaces()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/chunk/xml/ResXmlNamespace;

    invoke-interface {v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlNamespace;->getUri()Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, v2}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    if-eqz v0, :cond_1

    invoke-interface {v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlNamespace;->getPrefix()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/reandroid/common/Namespace;->isValidPrefix(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    :cond_1
    move-object v0, v1

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method public getForUriReference(I)Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;
    .locals 1

    const/4 v0, -0x1

    if-eq p1, v0, :cond_1

    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;->element()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getParentElementsWithSelf()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getNamespaceList()Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;

    move-result-object v0

    invoke-direct {v0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;->getLocalForUriReference(I)Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public getNamespaces()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/chunk/xml/ResXmlNamespace;",
            ">;"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/ObjectsUtil;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Iterator;

    return-object p0
.end method

.method public getOrCreate(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;
    .locals 1

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;->get(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;

    move-result-object v0

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;->element()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getRootElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getNamespaceList()Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;

    move-result-object p0

    invoke-direct {p0, p1, p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;->createLocal(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;

    move-result-object p0

    return-object p0

    :cond_0
    return-object v0
.end method

.method public getOrCreateForPrefix(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlNamespace;
    .locals 1

    invoke-static {p1}, Lcom/reandroid/utils/StringsUtil;->isBlank(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;->getForPrefix(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlNamespace;

    move-result-object v0

    if-eqz v0, :cond_1

    return-object v0

    :cond_1
    sget-object v0, Lcom/reandroid/common/Namespace;->PREFIX_ANDROID:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    sget-object v0, Lcom/reandroid/common/Namespace;->URI_ANDROID:Ljava/lang/String;

    goto :goto_0

    :cond_2
    sget-object v0, Lcom/reandroid/common/Namespace;->URI_RES_AUTO:Ljava/lang/String;

    :goto_0
    invoke-virtual {p0, v0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;->getOrCreate(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;

    move-result-object p0

    return-object p0
.end method

.method public getVisibleNamespaces()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;",
            ">;"
        }
    .end annotation

    new-instance v0, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList$1;

    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;->element()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getDescendingParentsWithSelf()Ljava/util/Iterator;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList$1;-><init>(Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;Ljava/util/Iterator;)V

    return-object v0
.end method

.method public isEmpty()Z
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;->size()I

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public merge(Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;)V
    .locals 4

    if-eq p1, p0, :cond_0

    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;->createNext()Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;

    move-result-object v2

    invoke-virtual {p1, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v3

    check-cast v3, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;

    invoke-virtual {v2, v3}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;->merge(Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public bridge synthetic onPreRemove(Lcom/reandroid/arsc/base/Block;)V
    .locals 0

    check-cast p1, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;->onPreRemove(Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;)V

    return-void
.end method

.method public bridge synthetic onPreRemove(Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;)V
    .locals 0

    check-cast p1, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;->onPreRemove(Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;)V

    return-void
.end method

.method public onPreRemove(Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;)V
    .locals 0

    invoke-super {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlChunkList;->onPreRemove(Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;)V

    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;->endNamespaceList:Lcom/reandroid/arsc/container/BlockList;

    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;->getEnd()Lcom/reandroid/arsc/chunk/xml/ResXmlEndNamespace;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/container/BlockList;->remove(Lcom/reandroid/arsc/base/Block;)Z

    return-void
.end method

.method protected onRefreshed()V
    .locals 0

    invoke-super {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlChunkList;->onRefreshed()V

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;->clearUndefined()V

    return-void
.end method

.method public parse(Lorg/xmlpull/v1/XmlPullParser;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    move-result v0

    invoke-interface {p1, v0}, Lorg/xmlpull/v1/XmlPullParser;->getNamespaceCount(I)I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_0

    invoke-interface {p1, v2}, Lorg/xmlpull/v1/XmlPullParser;->getNamespaceUri(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {p1, v2}, Lorg/xmlpull/v1/XmlPullParser;->getNamespacePrefix(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getLineNumber()I

    move-result v5

    invoke-direct {p0, v3, v4, v5}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;->ensureNamespace(Ljava/lang/String;Ljava/lang/String;I)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeCount()I

    move-result v0

    move v2, v1

    :goto_1
    if-ge v2, v0, :cond_2

    invoke-interface {p1, v2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/reandroid/xml/XMLUtil;->splitPrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_1

    invoke-static {v3}, Lcom/reandroid/xml/XMLUtil;->splitName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {p1, v2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v4}, Lcom/reandroid/common/Namespace;->isValidNamespace(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-direct {p0, v5, v3, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;->ensureNamespace(Ljava/lang/String;Ljava/lang/String;I)V

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_2
    return-void
.end method

.method public sort(Ljava/util/Comparator;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Comparator<",
            "-",
            "Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;",
            ">;)Z"
        }
    .end annotation

    invoke-super {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlChunkList;->sort(Ljava/util/Comparator;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;->endNamespaceList:Lcom/reandroid/arsc/container/BlockList;

    invoke-static {}, Lcom/reandroid/utils/CompareUtil;->getComparableComparator()Ljava/util/Comparator;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/container/BlockList;->sort(Ljava/util/Comparator;)Z

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public sort(Ljava/util/Comparator;Lcom/reandroid/utils/collection/Swappable;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Comparator<",
            "-",
            "Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespace;",
            ">;",
            "Lcom/reandroid/utils/collection/Swappable;",
            ")Z"
        }
    .end annotation

    invoke-super {p0, p1, p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlChunkList;->sort(Ljava/util/Comparator;Lcom/reandroid/utils/collection/Swappable;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;->endNamespaceList:Lcom/reandroid/arsc/container/BlockList;

    invoke-static {}, Lcom/reandroid/utils/CompareUtil;->getComparableComparator()Ljava/util/Comparator;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/container/BlockList;->sort(Ljava/util/Comparator;)Z

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public toJson()Lcom/reandroid/json/JSONArray;
    .locals 0

    invoke-static {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;->toJsonArray(Lcom/reandroid/arsc/container/BlockList;)Lcom/reandroid/json/JSONArray;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic toJson()Lcom/reandroid/json/JSONItem;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartNamespaceList;->toJson()Lcom/reandroid/json/JSONArray;

    move-result-object p0

    return-object p0
.end method
