.class public Lcom/reandroid/xml/XMLAttribute;
.super Lcom/reandroid/xml/XMLNode;
.source "XMLAttribute.java"

# interfaces
.implements Lcom/reandroid/xml/base/Attribute;


# instance fields
.field private mName:Ljava/lang/String;

.field private mNamespace:Lcom/reandroid/xml/XMLNamespace;

.field private mValue:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 33
    invoke-direct {p0}, Lcom/reandroid/xml/XMLNode;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 36
    invoke-direct {p0}, Lcom/reandroid/xml/XMLAttribute;-><init>()V

    .line 37
    iput-object p1, p0, Lcom/reandroid/xml/XMLAttribute;->mName:Ljava/lang/String;

    .line 38
    iput-object p2, p0, Lcom/reandroid/xml/XMLAttribute;->mValue:Ljava/lang/String;

    return-void
.end method

.method static decodeValue(Ljava/lang/String;)Ljava/lang/Object;
    .locals 1

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 225
    :cond_0
    const-string v0, "true"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 226
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p0

    .line 228
    :cond_1
    const-string v0, "false"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 229
    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object p0

    .line 231
    :cond_2
    const-string v0, "f"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 233
    :try_start_0
    invoke-static {p0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 237
    :catch_0
    :cond_3
    const-string v0, "0x"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 239
    :try_start_1
    invoke-static {p0}, Ljava/lang/Long;->decode(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v0

    .line 240
    invoke-virtual {v0}, Ljava/lang/Long;->intValue()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :cond_4
    return-object p0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 2

    if-ne p1, p0, :cond_0

    const/4 p0, 0x1

    return p0

    .line 209
    :cond_0
    instance-of v0, p1, Lcom/reandroid/xml/XMLAttribute;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 210
    check-cast p1, Lcom/reandroid/xml/XMLAttribute;

    .line 211
    invoke-virtual {p0, v1}, Lcom/reandroid/xml/XMLAttribute;->getName(Z)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, v1}, Lcom/reandroid/xml/XMLAttribute;->getName(Z)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_1
    return v1
.end method

.method public equalsName(Ljava/lang/String;)Z
    .locals 3

    const/4 v0, 0x0

    if-nez p1, :cond_1

    .line 46
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLAttribute;->getName()Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    return v0

    .line 48
    :cond_1
    invoke-static {p1}, Lcom/reandroid/xml/XMLUtil;->splitPrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 49
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLAttribute;->getPrefix()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v0

    .line 52
    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLAttribute;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    .line 55
    invoke-virtual {p0, v0}, Lcom/reandroid/xml/XMLAttribute;->getName(Z)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getName(Z)Ljava/lang/String;
    .locals 1

    .line 58
    iget-object v0, p0, Lcom/reandroid/xml/XMLAttribute;->mName:Ljava/lang/String;

    if-eqz p1, :cond_0

    if-eqz v0, :cond_0

    .line 62
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLAttribute;->getPrefix()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 64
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

.method public bridge synthetic getNamespace()Lcom/reandroid/common/Namespace;
    .locals 0

    .line 26
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLAttribute;->getNamespace()Lcom/reandroid/xml/XMLNamespace;

    move-result-object p0

    return-object p0
.end method

.method public getNamespace()Lcom/reandroid/xml/XMLNamespace;
    .locals 0

    .line 69
    iget-object p0, p0, Lcom/reandroid/xml/XMLAttribute;->mNamespace:Lcom/reandroid/xml/XMLNamespace;

    return-object p0
.end method

.method public getParentNode()Lcom/reandroid/xml/XMLElement;
    .locals 0

    .line 42
    invoke-super {p0}, Lcom/reandroid/xml/XMLNode;->getParentNode()Lcom/reandroid/xml/XMLNode;

    move-result-object p0

    check-cast p0, Lcom/reandroid/xml/XMLElement;

    return-object p0
.end method

.method public bridge synthetic getParentNode()Lcom/reandroid/xml/XMLNode;
    .locals 0

    .line 26
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLAttribute;->getParentNode()Lcom/reandroid/xml/XMLElement;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getParentNode()Lcom/reandroid/xml/base/Element;
    .locals 0

    .line 26
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLAttribute;->getParentNode()Lcom/reandroid/xml/XMLElement;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getParentNode()Lcom/reandroid/xml/base/Node;
    .locals 0

    .line 26
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLAttribute;->getParentNode()Lcom/reandroid/xml/XMLElement;

    move-result-object p0

    return-object p0
.end method

.method public getPrefix()Ljava/lang/String;
    .locals 2

    .line 94
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLAttribute;->getNamespace()Lcom/reandroid/xml/XMLNamespace;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 96
    invoke-virtual {v0}, Lcom/reandroid/xml/XMLNamespace;->getPrefix()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 98
    :cond_0
    iget-object p0, p0, Lcom/reandroid/xml/XMLAttribute;->mName:Ljava/lang/String;

    const/16 v0, 0x3a

    .line 99
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-lez v0, :cond_1

    const/4 v1, 0x0

    .line 101
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public getValueAsEncoded()Ljava/lang/Object;
    .locals 1

    const/4 v0, 0x1

    .line 120
    invoke-virtual {p0, v0}, Lcom/reandroid/xml/XMLAttribute;->getValueAsString(Z)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/xml/XMLAttribute;->decodeValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public getValueAsString()Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    .line 106
    invoke-virtual {p0, v0}, Lcom/reandroid/xml/XMLAttribute;->getValueAsString(Z)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getValueAsString(Z)Ljava/lang/String;
    .locals 1

    .line 109
    iget-object v0, p0, Lcom/reandroid/xml/XMLAttribute;->mValue:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 112
    const-string v0, ""

    iput-object v0, p0, Lcom/reandroid/xml/XMLAttribute;->mValue:Ljava/lang/String;

    :cond_0
    if-eqz p1, :cond_1

    const/4 p0, 0x1

    .line 115
    invoke-static {v0, p0}, Lcom/reandroid/xml/XMLUtil;->escapeXmlChars(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    return-object v0
.end method

.method public hashCode()I
    .locals 1

    const/4 v0, 0x0

    .line 202
    invoke-virtual {p0, v0}, Lcom/reandroid/xml/XMLAttribute;->getName(Z)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/ObjectsUtil;->hash(Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public serialize(Lorg/xmlpull/v1/XmlSerializer;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 185
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLAttribute;->getUri()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/xml/XMLAttribute;->getName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {p0, v2}, Lcom/reandroid/xml/XMLAttribute;->getValueAsString(Z)Ljava/lang/String;

    move-result-object p0

    invoke-interface {p1, v0, v1, p0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    return-void
.end method

.method set(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/xml/XMLAttribute;
    .locals 0

    .line 128
    iput-object p1, p0, Lcom/reandroid/xml/XMLAttribute;->mName:Ljava/lang/String;

    .line 129
    iput-object p2, p0, Lcom/reandroid/xml/XMLAttribute;->mValue:Ljava/lang/String;

    return-object p0
.end method

.method setFrom(Lcom/reandroid/xml/XMLAttribute;)V
    .locals 2

    const/4 v0, 0x1

    .line 123
    invoke-virtual {p1, v0}, Lcom/reandroid/xml/XMLAttribute;->getName(Z)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    .line 124
    invoke-virtual {p1, v1}, Lcom/reandroid/xml/XMLAttribute;->getValueAsString(Z)Ljava/lang/String;

    move-result-object v1

    .line 123
    invoke-virtual {p0, v0, v1}, Lcom/reandroid/xml/XMLAttribute;->set(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/xml/XMLAttribute;

    .line 125
    invoke-virtual {p1}, Lcom/reandroid/xml/XMLAttribute;->getNamespace()Lcom/reandroid/xml/XMLNamespace;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/xml/XMLAttribute;->setNamespaceFrom(Lcom/reandroid/common/Namespace;)V

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 133
    invoke-virtual {p0, v0, v0, p1}, Lcom/reandroid/xml/XMLAttribute;->setName(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setName(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 136
    invoke-virtual {p0, p1, v0, p2}, Lcom/reandroid/xml/XMLAttribute;->setName(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setName(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 139
    invoke-static {p3}, Lcom/reandroid/xml/XMLUtil;->splitName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/reandroid/xml/XMLAttribute;->mName:Ljava/lang/String;

    .line 140
    invoke-static {p2}, Lcom/reandroid/xml/XMLUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 141
    invoke-static {p3}, Lcom/reandroid/xml/XMLUtil;->splitPrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 143
    :cond_0
    invoke-static {p1}, Lcom/reandroid/xml/XMLUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    move-object p1, v1

    .line 146
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLAttribute;->getParentNode()Lcom/reandroid/xml/XMLElement;

    move-result-object v0

    if-eqz v0, :cond_6

    if-eqz p1, :cond_3

    if-eqz p2, :cond_2

    .line 152
    invoke-virtual {v0, p1, p2}, Lcom/reandroid/xml/XMLElement;->getOrCreateXMLNamespace(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/xml/XMLNamespace;

    move-result-object v1

    goto :goto_0

    .line 154
    :cond_2
    invoke-virtual {v0, p1}, Lcom/reandroid/xml/XMLElement;->getXMLNamespaceByUri(Ljava/lang/String;)Lcom/reandroid/xml/XMLNamespace;

    move-result-object v1

    if-nez v1, :cond_4

    .line 156
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Namespace not found for uri: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_3
    if-eqz p2, :cond_4

    .line 159
    invoke-virtual {v0, p2}, Lcom/reandroid/xml/XMLElement;->getXMLNamespaceByPrefix(Ljava/lang/String;)Lcom/reandroid/xml/XMLNamespace;

    move-result-object v1

    if-nez v1, :cond_4

    .line 161
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "Namespace not found for prefix: "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_4
    :goto_0
    if-eqz v1, :cond_5

    .line 165
    invoke-virtual {p0, v1}, Lcom/reandroid/xml/XMLAttribute;->setNamespace(Lcom/reandroid/common/Namespace;)V

    .line 167
    :cond_5
    iput-object p3, p0, Lcom/reandroid/xml/XMLAttribute;->mName:Ljava/lang/String;

    return-void

    .line 148
    :cond_6
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Parent element is null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public setNamespace(Lcom/reandroid/common/Namespace;)V
    .locals 0

    .line 72
    check-cast p1, Lcom/reandroid/xml/XMLNamespace;

    iput-object p1, p0, Lcom/reandroid/xml/XMLAttribute;->mNamespace:Lcom/reandroid/xml/XMLNamespace;

    return-void
.end method

.method public setNamespace(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 87
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLAttribute;->getParentNode()Lcom/reandroid/xml/XMLElement;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 91
    invoke-virtual {v0, p1, p2}, Lcom/reandroid/xml/XMLElement;->getOrCreateXMLNamespace(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/xml/XMLNamespace;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/xml/XMLAttribute;->setNamespace(Lcom/reandroid/common/Namespace;)V

    return-void

    .line 89
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Parent element is null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public setNamespaceFrom(Lcom/reandroid/common/Namespace;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 78
    invoke-interface {p1}, Lcom/reandroid/common/Namespace;->getUri()Ljava/lang/String;

    move-result-object v0

    .line 79
    invoke-interface {p1}, Lcom/reandroid/common/Namespace;->getPrefix()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    move-object p1, v0

    .line 84
    :goto_0
    invoke-virtual {p0, v0, p1}, Lcom/reandroid/xml/XMLAttribute;->setNamespace(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setPrefix(Ljava/lang/String;)V
    .locals 1

    .line 173
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLAttribute;->getPrefix()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 176
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLAttribute;->getParentNode()Lcom/reandroid/xml/XMLElement;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 180
    invoke-virtual {v0, p1}, Lcom/reandroid/xml/XMLElement;->getXMLNamespaceByPrefix(Ljava/lang/String;)Lcom/reandroid/xml/XMLNamespace;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/xml/XMLAttribute;->setNamespace(Lcom/reandroid/common/Namespace;)V

    return-void

    .line 178
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Parent element is null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public setValue(Ljava/lang/String;)V
    .locals 0

    .line 170
    iput-object p1, p0, Lcom/reandroid/xml/XMLAttribute;->mValue:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 218
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Lcom/reandroid/xml/XMLAttribute;->getName(Z)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "=\""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/xml/XMLAttribute;->getValueAsString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "\""

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method write(Ljava/lang/Appendable;ZZ)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 189
    invoke-virtual {p0, v0}, Lcom/reandroid/xml/XMLAttribute;->getName(Z)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/lang/Appendable;->append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;

    const/16 v0, 0x3d

    .line 190
    invoke-interface {p1, v0}, Ljava/lang/Appendable;->append(C)Ljava/lang/Appendable;

    const/16 v0, 0x22

    if-eqz p2, :cond_0

    .line 192
    invoke-interface {p1, v0}, Ljava/lang/Appendable;->append(C)Ljava/lang/Appendable;

    .line 194
    :cond_0
    invoke-virtual {p0, p3}, Lcom/reandroid/xml/XMLAttribute;->getValueAsString(Z)Ljava/lang/String;

    move-result-object p0

    invoke-interface {p1, p0}, Ljava/lang/Appendable;->append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;

    if-eqz p2, :cond_1

    .line 196
    invoke-interface {p1, v0}, Ljava/lang/Appendable;->append(C)Ljava/lang/Appendable;

    :cond_1
    return-void
.end method
