.class Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;
.super Lcom/reandroid/arsc/chunk/Chunk;
.source "BaseXmlChunk.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/arsc/chunk/Chunk<",
        "Lcom/reandroid/arsc/header/XmlNodeHeader;",
        ">;"
    }
.end annotation


# static fields
.field public static final NULL_REFERENCE:I


# instance fields
.field private final mNamespaceReference:Lcom/reandroid/arsc/item/IntegerItem;

.field private final mStringReference:Lcom/reandroid/arsc/item/IntegerItem;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, -0x1

    .line 202
    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->NULL_REFERENCE:I

    return-void
.end method

.method constructor <init>(Lcom/reandroid/arsc/chunk/ChunkType;I)V
    .locals 1

    .line 43
    new-instance v0, Lcom/reandroid/arsc/container/SingleBlockContainer;

    invoke-direct {v0}, Lcom/reandroid/arsc/container/SingleBlockContainer;-><init>()V

    invoke-direct {p0, p1, v0, p2}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;-><init>(Lcom/reandroid/arsc/chunk/ChunkType;Lcom/reandroid/arsc/container/SingleBlockContainer;I)V

    return-void
.end method

.method constructor <init>(Lcom/reandroid/arsc/chunk/ChunkType;Lcom/reandroid/arsc/container/SingleBlockContainer;I)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/arsc/chunk/ChunkType;",
            "Lcom/reandroid/arsc/container/SingleBlockContainer<",
            "Lcom/reandroid/arsc/base/Block;",
            ">;I)V"
        }
    .end annotation

    .line 34
    new-instance v0, Lcom/reandroid/arsc/header/XmlNodeHeader;

    invoke-direct {v0, p1}, Lcom/reandroid/arsc/header/XmlNodeHeader;-><init>(Lcom/reandroid/arsc/chunk/ChunkType;)V

    add-int/lit8 p3, p3, 0x2

    invoke-direct {p0, v0, p2, p3}, Lcom/reandroid/arsc/chunk/Chunk;-><init>(Lcom/reandroid/arsc/header/HeaderBlock;Lcom/reandroid/arsc/container/SingleBlockContainer;I)V

    .line 36
    new-instance p1, Lcom/reandroid/arsc/item/IntegerItem;

    sget p2, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->NULL_REFERENCE:I

    invoke-direct {p1, p2}, Lcom/reandroid/arsc/item/IntegerItem;-><init>(I)V

    iput-object p1, p0, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->mNamespaceReference:Lcom/reandroid/arsc/item/IntegerItem;

    .line 37
    new-instance p3, Lcom/reandroid/arsc/item/IntegerItem;

    invoke-direct {p3, p2}, Lcom/reandroid/arsc/item/IntegerItem;-><init>(I)V

    iput-object p3, p0, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->mStringReference:Lcom/reandroid/arsc/item/IntegerItem;

    .line 39
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->addChild(Lcom/reandroid/arsc/base/Block;)V

    .line 40
    invoke-virtual {p0, p3}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->addChild(Lcom/reandroid/arsc/base/Block;)V

    return-void
.end method

.method private linkStringReference(Lcom/reandroid/arsc/item/IntegerItem;)V
    .locals 1

    .line 61
    invoke-virtual {p1}, Lcom/reandroid/arsc/item/IntegerItem;->get()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->getResXmlString(I)Lcom/reandroid/arsc/item/ResXmlString;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 63
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/ResXmlString;->addReference(Lcom/reandroid/arsc/item/ReferenceItem;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public getComment()Ljava/lang/String;
    .locals 1

    .line 171
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->getCommentReference()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getCommentReference()I
    .locals 0

    .line 88
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->getHeaderBlock()Lcom/reandroid/arsc/header/HeaderBlock;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/header/XmlNodeHeader;

    invoke-virtual {p0}, Lcom/reandroid/arsc/header/XmlNodeHeader;->getCommentReference()Lcom/reandroid/arsc/item/IntegerItem;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/IntegerItem;->get()I

    move-result p0

    return p0
.end method

.method public getLineNumber()I
    .locals 0

    .line 76
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->getHeaderBlock()Lcom/reandroid/arsc/header/HeaderBlock;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/header/XmlNodeHeader;

    invoke-virtual {p0}, Lcom/reandroid/arsc/header/XmlNodeHeader;->getLineNumber()Lcom/reandroid/arsc/item/IntegerItem;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/IntegerItem;->get()I

    move-result p0

    return p0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 165
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->getStringReference()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method getNamespaceReference()I
    .locals 0

    .line 99
    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->mNamespaceReference:Lcom/reandroid/arsc/item/IntegerItem;

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/IntegerItem;->get()I

    move-result p0

    return p0
.end method

.method public getNodeElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;
    .locals 1

    .line 186
    const-class v0, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    return-object p0
.end method

.method getOrCreateString(Ljava/lang/String;)Lcom/reandroid/arsc/item/ResXmlString;
    .locals 0

    .line 150
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->getStringPool()Lcom/reandroid/arsc/pool/ResXmlStringPool;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 154
    :cond_0
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/pool/ResXmlStringPool;->getOrCreate(Ljava/lang/String;)Lcom/reandroid/arsc/item/ResXmlString;

    move-result-object p0

    return-object p0
.end method

.method getOrCreateStringReference(Ljava/lang/String;)I
    .locals 0

    .line 157
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->getOrCreateString(Ljava/lang/String;)Lcom/reandroid/arsc/item/ResXmlString;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 159
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ResXmlString;->getIndex()I

    move-result p0

    return p0

    .line 161
    :cond_0
    sget p0, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->NULL_REFERENCE:I

    return p0
.end method

.method getResXmlString(I)Lcom/reandroid/arsc/item/ResXmlString;
    .locals 2

    .line 133
    sget v0, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->NULL_REFERENCE:I

    const/4 v1, 0x0

    if-ne p1, v0, :cond_0

    return-object v1

    .line 136
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->getStringPool()Lcom/reandroid/arsc/pool/ResXmlStringPool;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 138
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/pool/ResXmlStringPool;->get(I)Lcom/reandroid/arsc/item/StringItem;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/item/ResXmlString;

    return-object p0

    :cond_1
    return-object v1
.end method

.method getString(I)Ljava/lang/String;
    .locals 0

    .line 143
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->getResXmlString(I)Lcom/reandroid/arsc/item/ResXmlString;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 145
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ResXmlString;->get()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method getStringPool()Lcom/reandroid/arsc/pool/ResXmlStringPool;
    .locals 1

    .line 120
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->getParent()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    :goto_0
    if-eqz p0, :cond_2

    .line 122
    instance-of v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;

    if-eqz v0, :cond_0

    .line 123
    check-cast p0, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->getStringPool()Lcom/reandroid/arsc/pool/ResXmlStringPool;

    move-result-object p0

    return-object p0

    .line 125
    :cond_0
    instance-of v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    if-eqz v0, :cond_1

    .line 126
    check-cast p0, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getStringPool()Lcom/reandroid/arsc/pool/ResXmlStringPool;

    move-result-object p0

    return-object p0

    .line 128
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/arsc/base/Block;->getParent()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    return-object p0
.end method

.method getStringReference()I
    .locals 0

    .line 110
    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->mStringReference:Lcom/reandroid/arsc/item/IntegerItem;

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/IntegerItem;->get()I

    move-result p0

    return p0
.end method

.method public getUri()Ljava/lang/String;
    .locals 1

    .line 168
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->getNamespaceReference()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method linkStringReferences()V
    .locals 1

    .line 56
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->getHeaderBlock()Lcom/reandroid/arsc/header/HeaderBlock;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/header/XmlNodeHeader;

    invoke-virtual {v0}, Lcom/reandroid/arsc/header/XmlNodeHeader;->getCommentReference()Lcom/reandroid/arsc/item/IntegerItem;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->linkStringReference(Lcom/reandroid/arsc/item/IntegerItem;)V

    .line 57
    iget-object v0, p0, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->mNamespaceReference:Lcom/reandroid/arsc/item/IntegerItem;

    invoke-direct {p0, v0}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->linkStringReference(Lcom/reandroid/arsc/item/IntegerItem;)V

    .line 58
    iget-object v0, p0, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->mStringReference:Lcom/reandroid/arsc/item/IntegerItem;

    invoke-direct {p0, v0}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->linkStringReference(Lcom/reandroid/arsc/item/IntegerItem;)V

    return-void
.end method

.method protected onChunkRefreshed()V
    .locals 0

    return-void
.end method

.method onPreRemove()V
    .locals 2

    .line 47
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->getStringPool()Lcom/reandroid/arsc/pool/ResXmlStringPool;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 51
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->getHeaderBlock()Lcom/reandroid/arsc/header/HeaderBlock;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/header/XmlNodeHeader;

    invoke-virtual {v1}, Lcom/reandroid/arsc/header/XmlNodeHeader;->getCommentReference()Lcom/reandroid/arsc/item/IntegerItem;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/pool/ResXmlStringPool;->removeReference(Lcom/reandroid/arsc/item/ReferenceItem;)Lcom/reandroid/arsc/item/StringItem;

    .line 52
    iget-object v1, p0, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->mNamespaceReference:Lcom/reandroid/arsc/item/IntegerItem;

    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/pool/ResXmlStringPool;->removeReference(Lcom/reandroid/arsc/item/ReferenceItem;)Lcom/reandroid/arsc/item/StringItem;

    .line 53
    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->mStringReference:Lcom/reandroid/arsc/item/IntegerItem;

    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/pool/ResXmlStringPool;->removeReference(Lcom/reandroid/arsc/item/ReferenceItem;)Lcom/reandroid/arsc/item/StringItem;

    return-void
.end method

.method public setComment(Ljava/lang/String;)V
    .locals 1

    if-eqz p1, :cond_1

    .line 174
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_1

    .line 177
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->getComment()Ljava/lang/String;

    move-result-object v0

    .line 178
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 181
    :cond_0
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->getOrCreateString(Ljava/lang/String;)Lcom/reandroid/arsc/item/ResXmlString;

    move-result-object p1

    .line 182
    invoke-virtual {p1}, Lcom/reandroid/arsc/item/ResXmlString;->getIndex()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->setCommentReference(I)V

    return-void

    .line 175
    :cond_1
    sget p1, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->NULL_REFERENCE:I

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->setCommentReference(I)V

    return-void
.end method

.method public setCommentReference(I)V
    .locals 2

    .line 79
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->getCommentReference()I

    move-result v0

    if-ne p1, v0, :cond_0

    return-void

    .line 82
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->getHeaderBlock()Lcom/reandroid/arsc/header/HeaderBlock;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/header/XmlNodeHeader;

    invoke-virtual {v0}, Lcom/reandroid/arsc/header/XmlNodeHeader;->getCommentReference()Lcom/reandroid/arsc/item/IntegerItem;

    move-result-object v0

    .line 83
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->unLinkStringReference(Lcom/reandroid/arsc/item/IntegerItem;)V

    .line 84
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->getHeaderBlock()Lcom/reandroid/arsc/header/HeaderBlock;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/header/XmlNodeHeader;

    invoke-virtual {v1}, Lcom/reandroid/arsc/header/XmlNodeHeader;->getCommentReference()Lcom/reandroid/arsc/item/IntegerItem;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/reandroid/arsc/item/IntegerItem;->set(I)V

    .line 85
    invoke-direct {p0, v0}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->linkStringReference(Lcom/reandroid/arsc/item/IntegerItem;)V

    return-void
.end method

.method public setLineNumber(I)V
    .locals 0

    .line 73
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->getHeaderBlock()Lcom/reandroid/arsc/header/HeaderBlock;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/header/XmlNodeHeader;

    invoke-virtual {p0}, Lcom/reandroid/arsc/header/XmlNodeHeader;->getLineNumber()Lcom/reandroid/arsc/item/IntegerItem;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/IntegerItem;->set(I)V

    return-void
.end method

.method setNamespaceReference(I)V
    .locals 1

    .line 91
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->getNamespaceReference()I

    move-result v0

    if-ne p1, v0, :cond_0

    return-void

    .line 94
    :cond_0
    iget-object v0, p0, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->mNamespaceReference:Lcom/reandroid/arsc/item/IntegerItem;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->unLinkStringReference(Lcom/reandroid/arsc/item/IntegerItem;)V

    .line 95
    iget-object v0, p0, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->mNamespaceReference:Lcom/reandroid/arsc/item/IntegerItem;

    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/item/IntegerItem;->set(I)V

    .line 96
    iget-object p1, p0, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->mNamespaceReference:Lcom/reandroid/arsc/item/IntegerItem;

    invoke-direct {p0, p1}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->linkStringReference(Lcom/reandroid/arsc/item/IntegerItem;)V

    return-void
.end method

.method setString(Ljava/lang/String;)V
    .locals 1

    .line 113
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->getStringPool()Lcom/reandroid/arsc/pool/ResXmlStringPool;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 115
    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/pool/ResXmlStringPool;->getOrCreate(Ljava/lang/String;)Lcom/reandroid/arsc/item/ResXmlString;

    move-result-object p1

    .line 116
    invoke-virtual {p1}, Lcom/reandroid/arsc/item/ResXmlString;->getIndex()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->setStringReference(I)V

    :cond_0
    return-void
.end method

.method setStringReference(I)V
    .locals 1

    .line 102
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->getStringReference()I

    move-result v0

    if-ne p1, v0, :cond_0

    return-void

    .line 105
    :cond_0
    iget-object v0, p0, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->mStringReference:Lcom/reandroid/arsc/item/IntegerItem;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->unLinkStringReference(Lcom/reandroid/arsc/item/IntegerItem;)V

    .line 106
    iget-object v0, p0, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->mStringReference:Lcom/reandroid/arsc/item/IntegerItem;

    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/item/IntegerItem;->set(I)V

    .line 107
    iget-object p1, p0, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->mStringReference:Lcom/reandroid/arsc/item/IntegerItem;

    invoke-direct {p0, p1}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->linkStringReference(Lcom/reandroid/arsc/item/IntegerItem;)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 194
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->getHeaderBlock()Lcom/reandroid/arsc/header/HeaderBlock;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/header/XmlNodeHeader;

    invoke-virtual {v0}, Lcom/reandroid/arsc/header/XmlNodeHeader;->getChunkType()Lcom/reandroid/arsc/chunk/ChunkType;

    move-result-object v0

    if-nez v0, :cond_0

    .line 196
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/Chunk;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 198
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/ChunkType;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ": line="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->getLineNumber()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " {"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 199
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "}"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method unLinkStringReference(Lcom/reandroid/arsc/item/IntegerItem;)V
    .locals 1

    .line 67
    invoke-virtual {p1}, Lcom/reandroid/arsc/item/IntegerItem;->get()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/BaseXmlChunk;->getResXmlString(I)Lcom/reandroid/arsc/item/ResXmlString;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 69
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/ResXmlString;->removeReference(Lcom/reandroid/arsc/item/ReferenceItem;)V

    :cond_0
    return-void
.end method
