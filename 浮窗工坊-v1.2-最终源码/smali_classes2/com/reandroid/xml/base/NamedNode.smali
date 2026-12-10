.class public interface abstract Lcom/reandroid/xml/base/NamedNode;
.super Ljava/lang/Object;
.source "NamedNode.java"


# virtual methods
.method public abstract getName()Ljava/lang/String;
.end method

.method public getName(Z)Ljava/lang/String;
    .locals 1

    .line 30
    invoke-interface {p0}, Lcom/reandroid/xml/base/NamedNode;->getName()Ljava/lang/String;

    move-result-object v0

    if-eqz p1, :cond_0

    .line 32
    invoke-interface {p0}, Lcom/reandroid/xml/base/NamedNode;->getPrefix()Ljava/lang/String;

    move-result-object p0

    .line 33
    invoke-static {p0}, Lcom/reandroid/utils/StringsUtil;->isEmpty(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 34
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

.method public abstract getNamespace()Lcom/reandroid/common/Namespace;
.end method

.method public getPrefix()Ljava/lang/String;
    .locals 0

    .line 40
    invoke-interface {p0}, Lcom/reandroid/xml/base/NamedNode;->getNamespace()Lcom/reandroid/common/Namespace;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 42
    invoke-interface {p0}, Lcom/reandroid/common/Namespace;->getPrefix()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getUri()Ljava/lang/String;
    .locals 0

    .line 47
    invoke-interface {p0}, Lcom/reandroid/xml/base/NamedNode;->getNamespace()Lcom/reandroid/common/Namespace;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 49
    invoke-interface {p0}, Lcom/reandroid/common/Namespace;->getUri()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public abstract setName(Ljava/lang/String;)V
.end method

.method public abstract setNamespace(Lcom/reandroid/common/Namespace;)V
.end method
