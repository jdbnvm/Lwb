.class public Lcom/reandroid/xml/XMLDocDeclaration;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/reandroid/xml/base/XmlReader;
.implements Lcom/reandroid/xml/base/XmlSerializable;


# instance fields
.field private encoding:Ljava/lang/String;

.field private standalone:Ljava/lang/Boolean;

.field private version:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public clear()V
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/reandroid/xml/XMLDocDeclaration;->version(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/reandroid/xml/XMLDocDeclaration;->encoding(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/reandroid/xml/XMLDocDeclaration;->standalone(Ljava/lang/Boolean;)V

    return-void
.end method

.method public encoding()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/xml/XMLDocDeclaration;->encoding:Ljava/lang/String;

    return-object p0
.end method

.method public encoding(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/reandroid/xml/XMLDocDeclaration;->encoding:Ljava/lang/String;

    return-void
.end method

.method public get(Ljava/lang/String;)Ljava/lang/Object;
    .locals 1

    const-string v0, "version"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    sget-object v0, Lcom/reandroid/xml/XMLUtil;->PROPERTY_XMLDECL_VERSION:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "encoding"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/xml/XMLDocDeclaration;->encoding()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const-string v0, "standalone"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, Lcom/reandroid/xml/XMLUtil;->PROPERTY_XMLDECL_STANDALONE:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    const/4 p0, 0x0

    return-object p0

    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLDocDeclaration;->standalone()Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLDocDeclaration;->getVersion()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getVersion()Ljava/lang/String;
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/xml/XMLDocDeclaration;->version()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/xml/XMLDocDeclaration;->isValid()Z

    move-result p0

    if-eqz p0, :cond_0

    const-string p0, "1.0"

    return-object p0

    :cond_0
    return-object v0
.end method

.method public isValid()Z
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/xml/XMLDocDeclaration;->version()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/xml/XMLDocDeclaration;->encoding()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/xml/XMLDocDeclaration;->standalone()Ljava/lang/Boolean;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public parse(Lorg/xmlpull/v1/XmlPullParser;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/xml/XMLDocDeclaration;->clear()V

    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v0

    if-nez v0, :cond_0

    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->nextToken()I

    :cond_0
    sget-object v0, Lcom/reandroid/xml/XMLUtil;->PROPERTY_XMLDECL_VERSION:Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/reandroid/xml/XMLUtil;->getPropertySafe(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/reandroid/xml/XMLDocDeclaration;->version(Ljava/lang/String;)V

    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getInputEncoding()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/xml/XMLDocDeclaration;->encoding(Ljava/lang/String;)V

    sget-object v0, Lcom/reandroid/xml/XMLUtil;->PROPERTY_XMLDECL_STANDALONE:Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/reandroid/xml/XMLUtil;->getPropertySafe(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Lcom/reandroid/xml/XMLDocDeclaration;->standalone(Ljava/lang/Boolean;)V

    return-void
.end method

.method public serialize(Lorg/xmlpull/v1/XmlSerializer;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/xml/XMLDocDeclaration;->isValid()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/xml/XMLDocDeclaration;->encoding()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/xml/XMLDocDeclaration;->standalone()Ljava/lang/Boolean;

    move-result-object p0

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlSerializer;->startDocument(Ljava/lang/String;Ljava/lang/Boolean;)V

    :cond_0
    return-void
.end method

.method public set(Ljava/lang/String;Ljava/lang/Object;)V
    .locals 1

    const-string v0, "version"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    sget-object v0, Lcom/reandroid/xml/XMLUtil;->PROPERTY_XMLDECL_VERSION:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "encoding"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    check-cast p2, Ljava/lang/String;

    invoke-virtual {p0, p2}, Lcom/reandroid/xml/XMLDocDeclaration;->encoding(Ljava/lang/String;)V

    return-void

    :cond_0
    const-string v0, "standalone"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, Lcom/reandroid/xml/XMLUtil;->PROPERTY_XMLDECL_STANDALONE:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    return-void

    :cond_1
    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p0, p2}, Lcom/reandroid/xml/XMLDocDeclaration;->standalone(Ljava/lang/Boolean;)V

    return-void

    :cond_2
    check-cast p2, Ljava/lang/String;

    invoke-virtual {p0, p2}, Lcom/reandroid/xml/XMLDocDeclaration;->version(Ljava/lang/String;)V

    return-void
.end method

.method public standalone()Ljava/lang/Boolean;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/xml/XMLDocDeclaration;->standalone:Ljava/lang/Boolean;

    return-object p0
.end method

.method public standalone(Ljava/lang/Boolean;)V
    .locals 0

    iput-object p1, p0, Lcom/reandroid/xml/XMLDocDeclaration;->standalone:Ljava/lang/Boolean;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    invoke-virtual {p0}, Lcom/reandroid/xml/XMLDocDeclaration;->isValid()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "<?xml version=\'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/xml/XMLDocDeclaration;->getVersion()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/reandroid/xml/XMLDocDeclaration;->encoding()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_1

    const-string v3, " encoding=\'"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLDocDeclaration;->standalone()Ljava/lang/Boolean;

    move-result-object p0

    if-eqz p0, :cond_2

    const-string v2, " standalone=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_2
    const-string p0, " ?>"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public version()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/xml/XMLDocDeclaration;->version:Ljava/lang/String;

    return-object p0
.end method

.method public version(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/reandroid/xml/XMLDocDeclaration;->version:Ljava/lang/String;

    return-void
.end method
