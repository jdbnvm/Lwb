.class public Lcom/reandroid/xml/XMLNamespace;
.super Ljava/lang/Object;
.source "XMLNamespace.java"

# interfaces
.implements Lcom/reandroid/common/Namespace;
.implements Ljava/lang/Cloneable;


# instance fields
.field private prefix:Ljava/lang/String;

.field private uri:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    iput-object p1, p0, Lcom/reandroid/xml/XMLNamespace;->uri:Ljava/lang/String;

    .line 28
    iput-object p2, p0, Lcom/reandroid/xml/XMLNamespace;->prefix:Ljava/lang/String;

    return-void
.end method

.method static looksNamespace(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 0

    if-eqz p1, :cond_0

    .line 58
    const-string p1, "xmlns:"

    invoke-virtual {p0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public getPrefix()Ljava/lang/String;
    .locals 0

    .line 47
    iget-object p0, p0, Lcom/reandroid/xml/XMLNamespace;->prefix:Ljava/lang/String;

    return-object p0
.end method

.method public getUri()Ljava/lang/String;
    .locals 0

    .line 40
    iget-object p0, p0, Lcom/reandroid/xml/XMLNamespace;->uri:Ljava/lang/String;

    return-object p0
.end method

.method public isEqual(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 1

    .line 53
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLNamespace;->getUri()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 54
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLNamespace;->getPrefix()Ljava/lang/String;

    move-result-object p0

    invoke-static {p2, p0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method newCopy(Lcom/reandroid/xml/XMLNode;)Lcom/reandroid/xml/XMLNamespace;
    .locals 2

    .line 32
    new-instance v0, Lcom/reandroid/xml/XMLNamespace;

    invoke-virtual {p0}, Lcom/reandroid/xml/XMLNamespace;->getUri()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lcom/reandroid/xml/XMLNamespace;->getPrefix()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Lcom/reandroid/xml/XMLNamespace;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 33
    instance-of p0, p1, Lcom/reandroid/xml/XMLElement;

    if-eqz p0, :cond_0

    .line 34
    check-cast p1, Lcom/reandroid/xml/XMLElement;

    invoke-virtual {p1, v0}, Lcom/reandroid/xml/XMLElement;->addNamespace(Lcom/reandroid/xml/XMLNamespace;)V

    :cond_0
    return-object v0
.end method

.method public setPrefix(Ljava/lang/String;)V
    .locals 0

    .line 50
    iput-object p1, p0, Lcom/reandroid/xml/XMLNamespace;->prefix:Ljava/lang/String;

    return-void
.end method

.method public setUri(Ljava/lang/String;)V
    .locals 0

    .line 43
    iput-object p1, p0, Lcom/reandroid/xml/XMLNamespace;->uri:Ljava/lang/String;

    return-void
.end method
