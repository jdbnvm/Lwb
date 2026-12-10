.class public interface abstract Lcom/reandroid/xml/base/Node;
.super Ljava/lang/Object;
.source "Node.java"

# interfaces
.implements Lcom/reandroid/xml/base/XmlSerializable;
.implements Lcom/reandroid/xml/base/XmlReader;


# virtual methods
.method public getColumnNumber()I
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public abstract getLineNumber()I
.end method

.method public abstract getParentNode()Lcom/reandroid/xml/base/Node;
.end method

.method public setColumnNumber(I)V
    .locals 0

    return-void
.end method

.method public abstract setLineNumber(I)V
.end method

.method public toXmlString()Ljava/lang/String;
    .locals 1

    const/4 v0, 0x1

    .line 34
    invoke-interface {p0, v0}, Lcom/reandroid/xml/base/Node;->toXmlString(Z)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public toXmlString(Z)Ljava/lang/String;
    .locals 0

    .line 38
    :try_start_0
    invoke-static {p0, p1}, Lcom/reandroid/xml/base/XmlSerializable;->toXmlString(Lcom/reandroid/xml/base/XmlSerializable;Z)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    const/4 p0, 0x0

    return-object p0
.end method
