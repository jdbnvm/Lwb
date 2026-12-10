.class public Lcom/reandroid/dex/resource/DeclareStyleable$Attr;
.super Ljava/lang/Object;
.source "DeclareStyleable.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/dex/resource/DeclareStyleable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Attr"
.end annotation


# instance fields
.field private final format:Ljava/lang/String;

.field private final id:I

.field private final name:Ljava/lang/String;

.field private final parent:Lcom/reandroid/dex/resource/DeclareStyleable;


# direct methods
.method public constructor <init>(Lcom/reandroid/dex/resource/DeclareStyleable;ILjava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 122
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 123
    iput-object p1, p0, Lcom/reandroid/dex/resource/DeclareStyleable$Attr;->parent:Lcom/reandroid/dex/resource/DeclareStyleable;

    .line 124
    iput p2, p0, Lcom/reandroid/dex/resource/DeclareStyleable$Attr;->id:I

    .line 125
    iput-object p3, p0, Lcom/reandroid/dex/resource/DeclareStyleable$Attr;->name:Ljava/lang/String;

    .line 126
    iput-object p4, p0, Lcom/reandroid/dex/resource/DeclareStyleable$Attr;->format:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_1

    .line 175
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-ne v2, v3, :cond_1

    .line 178
    check-cast p1, Lcom/reandroid/dex/resource/DeclareStyleable$Attr;

    .line 179
    iget p0, p0, Lcom/reandroid/dex/resource/DeclareStyleable$Attr;->id:I

    iget p1, p1, Lcom/reandroid/dex/resource/DeclareStyleable$Attr;->id:I

    if-ne p0, p1, :cond_1

    return v0

    :cond_1
    return v1
.end method

.method public getFormat()Ljava/lang/String;
    .locals 0

    .line 139
    iget-object p0, p0, Lcom/reandroid/dex/resource/DeclareStyleable$Attr;->format:Ljava/lang/String;

    return-object p0
.end method

.method public getFormatFlags()I
    .locals 0

    .line 142
    invoke-virtual {p0}, Lcom/reandroid/dex/resource/DeclareStyleable$Attr;->getFormat()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/arsc/value/AttributeDataFormat;->parseValueTypes(Ljava/lang/String;)[Lcom/reandroid/arsc/value/AttributeDataFormat;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/arsc/value/AttributeDataFormat;->sum([Lcom/reandroid/arsc/value/AttributeDataFormat;)I

    move-result p0

    return p0
.end method

.method public getId()I
    .locals 0

    .line 133
    iget p0, p0, Lcom/reandroid/dex/resource/DeclareStyleable$Attr;->id:I

    return p0
.end method

.method public getIndex()I
    .locals 1

    .line 145
    invoke-virtual {p0}, Lcom/reandroid/dex/resource/DeclareStyleable$Attr;->getParent()Lcom/reandroid/dex/resource/DeclareStyleable;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/resource/DeclareStyleable;->getAttrList()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p0}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    .line 136
    iget-object p0, p0, Lcom/reandroid/dex/resource/DeclareStyleable$Attr;->name:Ljava/lang/String;

    return-object p0
.end method

.method public getParent()Lcom/reandroid/dex/resource/DeclareStyleable;
    .locals 0

    .line 130
    iget-object p0, p0, Lcom/reandroid/dex/resource/DeclareStyleable$Attr;->parent:Lcom/reandroid/dex/resource/DeclareStyleable;

    return-object p0
.end method

.method public hashCode()I
    .locals 0

    .line 183
    iget p0, p0, Lcom/reandroid/dex/resource/DeclareStyleable$Attr;->id:I

    return p0
.end method

.method public serialize(Lorg/xmlpull/v1/XmlSerializer;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 161
    const-string v1, "attr"

    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    const/4 v2, 0x0

    .line 163
    invoke-static {p1, v2}, Lcom/reandroid/apk/XmlHelper;->setIndent(Lorg/xmlpull/v1/XmlSerializer;Z)V

    .line 164
    const-string v2, "name"

    invoke-virtual {p0}, Lcom/reandroid/dex/resource/DeclareStyleable$Attr;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-interface {p1, v0, v2, v3}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 165
    sget-object v2, Lcom/reandroid/dex/resource/DeclareStyleable;->NAME_format:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/reandroid/dex/resource/DeclareStyleable$Attr;->getFormat()Ljava/lang/String;

    move-result-object p0

    invoke-interface {p1, v0, v2, p0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    const/4 p0, 0x1

    .line 166
    invoke-static {p1, p0}, Lcom/reandroid/apk/XmlHelper;->setIndent(Lorg/xmlpull/v1/XmlSerializer;Z)V

    .line 168
    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    return-void
.end method

.method public toResourceName()Lcom/reandroid/arsc/model/ResourceName;
    .locals 3

    .line 148
    invoke-virtual {p0}, Lcom/reandroid/dex/resource/DeclareStyleable$Attr;->getName()Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x3a

    .line 150
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-lez v0, :cond_0

    const/4 v1, 0x0

    .line 152
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    add-int/lit8 v0, v0, 0x1

    .line 153
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 155
    :goto_0
    new-instance v0, Lcom/reandroid/arsc/model/ResourceName;

    const-string v2, "attr"

    invoke-direct {v0, v1, v2, p0}, Lcom/reandroid/arsc/model/ResourceName;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 187
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "id="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/reandroid/dex/resource/DeclareStyleable$Attr;->id:I

    invoke-static {v1}, Lcom/reandroid/utils/HexUtil;->toHex8(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", name=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/reandroid/dex/resource/DeclareStyleable$Attr;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\', format=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object p0, p0, Lcom/reandroid/dex/resource/DeclareStyleable$Attr;->format:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const/16 v0, 0x27

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
