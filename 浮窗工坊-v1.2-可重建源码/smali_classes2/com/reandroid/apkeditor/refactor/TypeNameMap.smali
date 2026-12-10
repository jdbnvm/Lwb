.class public Lcom/reandroid/apkeditor/refactor/TypeNameMap;
.super Ljava/lang/Object;
.source "TypeNameMap.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/reandroid/apkeditor/refactor/TypeNameMap$TypeName;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/reandroid/apkeditor/refactor/TypeNameMap$TypeName;",
        ">;"
    }
.end annotation


# instance fields
.field private final map:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/reandroid/apkeditor/refactor/TypeNameMap$TypeName;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/reandroid/apkeditor/refactor/TypeNameMap;->map:Ljava/util/Map;

    return-void
.end method

.method static synthetic access$000(Ljava/lang/String;)I
    .locals 0

    .line 23
    invoke-static {p0}, Lcom/reandroid/apkeditor/refactor/TypeNameMap;->decodeHex(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method private static decodeHex(Ljava/lang/String;)I
    .locals 2

    .line 128
    invoke-static {p0}, Ljava/lang/Long;->decode(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    long-to-int p0, v0

    return p0
.end method


# virtual methods
.method public add(ILjava/lang/String;)V
    .locals 1

    .line 68
    new-instance v0, Lcom/reandroid/apkeditor/refactor/TypeNameMap$TypeName;

    invoke-direct {v0, p1, p2}, Lcom/reandroid/apkeditor/refactor/TypeNameMap$TypeName;-><init>(ILjava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/reandroid/apkeditor/refactor/TypeNameMap;->add(Lcom/reandroid/apkeditor/refactor/TypeNameMap$TypeName;)V

    return-void
.end method

.method public add(Lcom/reandroid/apkeditor/refactor/TypeNameMap$TypeName;)V
    .locals 2

    .line 71
    iget-object v0, p0, Lcom/reandroid/apkeditor/refactor/TypeNameMap;->map:Ljava/util/Map;

    invoke-virtual {p1}, Lcom/reandroid/apkeditor/refactor/TypeNameMap$TypeName;->getPackageTypeId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 72
    iget-object p0, p0, Lcom/reandroid/apkeditor/refactor/TypeNameMap;->map:Ljava/util/Map;

    invoke-virtual {p1}, Lcom/reandroid/apkeditor/refactor/TypeNameMap$TypeName;->getPackageTypeId()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p0, v0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public add(Lcom/reandroid/xml/XMLDocument;)V
    .locals 1

    .line 58
    invoke-virtual {p1}, Lcom/reandroid/xml/XMLDocument;->getDocumentElement()Lcom/reandroid/xml/XMLElement;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 62
    invoke-virtual {p1}, Lcom/reandroid/xml/XMLElement;->getElements()Ljava/util/Iterator;

    move-result-object p1

    .line 63
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 64
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/xml/XMLElement;

    invoke-static {v0}, Lcom/reandroid/apkeditor/refactor/TypeNameMap$TypeName;->fromXMLElement(Lcom/reandroid/xml/XMLElement;)Lcom/reandroid/apkeditor/refactor/TypeNameMap$TypeName;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/apkeditor/refactor/TypeNameMap;->add(Lcom/reandroid/apkeditor/refactor/TypeNameMap$TypeName;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public compare(Lcom/reandroid/apkeditor/refactor/TypeNameMap$TypeName;Lcom/reandroid/apkeditor/refactor/TypeNameMap$TypeName;)I
    .locals 0

    .line 76
    invoke-virtual {p1, p2}, Lcom/reandroid/apkeditor/refactor/TypeNameMap$TypeName;->compareTo(Lcom/reandroid/apkeditor/refactor/TypeNameMap$TypeName;)I

    move-result p0

    return p0
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 23
    check-cast p1, Lcom/reandroid/apkeditor/refactor/TypeNameMap$TypeName;

    check-cast p2, Lcom/reandroid/apkeditor/refactor/TypeNameMap$TypeName;

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/apkeditor/refactor/TypeNameMap;->compare(Lcom/reandroid/apkeditor/refactor/TypeNameMap$TypeName;Lcom/reandroid/apkeditor/refactor/TypeNameMap$TypeName;)I

    move-result p0

    return p0
.end method

.method public contains(I)Z
    .locals 1

    const/high16 v0, -0x10000

    and-int/2addr p1, v0

    .line 38
    iget-object p0, p0, Lcom/reandroid/apkeditor/refactor/TypeNameMap;->map:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public contains(Ljava/lang/String;)Z
    .locals 1

    .line 29
    iget-object p0, p0, Lcom/reandroid/apkeditor/refactor/TypeNameMap;->map:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/apkeditor/refactor/TypeNameMap$TypeName;

    .line 30
    invoke-virtual {v0}, Lcom/reandroid/apkeditor/refactor/TypeNameMap$TypeName;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public count()I
    .locals 0

    .line 55
    iget-object p0, p0, Lcom/reandroid/apkeditor/refactor/TypeNameMap;->map:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->size()I

    move-result p0

    return p0
.end method

.method public listTypeNames()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/reandroid/apkeditor/refactor/TypeNameMap$TypeName;",
            ">;"
        }
    .end annotation

    .line 50
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/reandroid/apkeditor/refactor/TypeNameMap;->map:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 51
    invoke-interface {v0, p0}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    return-object v0
.end method

.method public toXMLDocument()Lcom/reandroid/xml/XMLDocument;
    .locals 3

    .line 41
    new-instance v0, Lcom/reandroid/xml/XMLDocument;

    invoke-direct {v0}, Lcom/reandroid/xml/XMLDocument;-><init>()V

    .line 42
    new-instance v1, Lcom/reandroid/xml/XMLElement;

    const-string v2, "resources"

    invoke-direct {v1, v2}, Lcom/reandroid/xml/XMLElement;-><init>(Ljava/lang/String;)V

    .line 43
    invoke-virtual {v0, v1}, Lcom/reandroid/xml/XMLDocument;->setDocumentElement(Lcom/reandroid/xml/XMLElement;)V

    .line 44
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/refactor/TypeNameMap;->listTypeNames()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/apkeditor/refactor/TypeNameMap$TypeName;

    .line 45
    invoke-virtual {v2}, Lcom/reandroid/apkeditor/refactor/TypeNameMap$TypeName;->toXMLElement()Lcom/reandroid/xml/XMLElement;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/reandroid/xml/XMLElement;->add(Lcom/reandroid/xml/XMLNode;)Z

    goto :goto_0

    :cond_0
    return-object v0
.end method
