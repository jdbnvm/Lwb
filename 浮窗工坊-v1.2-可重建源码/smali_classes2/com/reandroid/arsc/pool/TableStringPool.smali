.class public Lcom/reandroid/arsc/pool/TableStringPool;
.super Lcom/reandroid/arsc/pool/StringPool;
.source "TableStringPool.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/arsc/pool/StringPool<",
        "Lcom/reandroid/arsc/item/TableString;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Z)V
    .locals 1

    .line 34
    new-instance v0, Lcom/reandroid/arsc/pool/TableStringPool$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/reandroid/arsc/pool/TableStringPool$$ExternalSyntheticLambda0;-><init>()V

    invoke-direct {p0, p1, v0}, Lcom/reandroid/arsc/pool/StringPool;-><init>(ZLcom/reandroid/arsc/item/StringCreator;)V

    return-void
.end method

.method public static readFromTable(Ljava/io/InputStream;)Lcom/reandroid/arsc/pool/TableStringPool;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 57
    new-instance v0, Lcom/reandroid/arsc/header/TableHeader;

    invoke-direct {v0}, Lcom/reandroid/arsc/header/TableHeader;-><init>()V

    .line 58
    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/header/TableHeader;->readBytes(Ljava/io/InputStream;)I

    .line 59
    invoke-virtual {v0}, Lcom/reandroid/arsc/header/TableHeader;->getChunkType()Lcom/reandroid/arsc/chunk/ChunkType;

    move-result-object v1

    sget-object v2, Lcom/reandroid/arsc/chunk/ChunkType;->TABLE:Lcom/reandroid/arsc/chunk/ChunkType;

    if-ne v1, v2, :cond_1

    .line 62
    new-instance v0, Lcom/reandroid/arsc/chunk/UnknownChunk;

    invoke-direct {v0}, Lcom/reandroid/arsc/chunk/UnknownChunk;-><init>()V

    .line 63
    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/chunk/UnknownChunk;->readBytes(Ljava/io/InputStream;)I

    .line 64
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/UnknownChunk;->getHeaderBlock()Lcom/reandroid/arsc/header/HeaderBlock;

    move-result-object p0

    .line 65
    invoke-virtual {p0}, Lcom/reandroid/arsc/header/HeaderBlock;->getChunkType()Lcom/reandroid/arsc/chunk/ChunkType;

    move-result-object p0

    sget-object v1, Lcom/reandroid/arsc/chunk/ChunkType;->STRING:Lcom/reandroid/arsc/chunk/ChunkType;

    if-ne p0, v1, :cond_0

    .line 68
    new-instance p0, Lcom/reandroid/arsc/io/BlockReader;

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/UnknownChunk;->getBytes()[B

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/reandroid/arsc/io/BlockReader;-><init>([B)V

    .line 69
    new-instance v0, Lcom/reandroid/arsc/pool/TableStringPool;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lcom/reandroid/arsc/pool/TableStringPool;-><init>(Z)V

    .line 70
    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/pool/TableStringPool;->readBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    .line 71
    invoke-virtual {p0}, Lcom/reandroid/arsc/io/BlockReader;->close()V

    return-object v0

    .line 66
    :cond_0
    new-instance p0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Not StringPool chunk: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 60
    :cond_1
    new-instance p0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Not TableBlock: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public getOrCreate(Lorg/xmlpull/v1/XmlPullParser;)Lcom/reandroid/arsc/item/TableString;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 41
    invoke-static {p1}, Lcom/reandroid/xml/StyleDocument;->parseNext(Lorg/xmlpull/v1/XmlPullParser;)Lcom/reandroid/xml/StyleDocument;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/pool/TableStringPool;->getOrCreate(Lcom/reandroid/xml/StyleDocument;)Lcom/reandroid/arsc/item/StringItem;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/item/TableString;

    return-object p0
.end method

.method public getOrCreateStyled(Ljava/lang/String;)Lcom/reandroid/arsc/item/TableString;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 38
    invoke-static {p1}, Lcom/reandroid/xml/StyleDocument;->parseStyledString(Ljava/lang/String;)Lcom/reandroid/xml/StyleDocument;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/pool/TableStringPool;->getOrCreate(Lcom/reandroid/xml/StyleDocument;)Lcom/reandroid/arsc/item/StringItem;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/item/TableString;

    return-object p0
.end method

.method linkStrings()V
    .locals 1

    .line 45
    invoke-super {p0}, Lcom/reandroid/arsc/pool/StringPool;->linkStrings()V

    .line 46
    const-class v0, Lcom/reandroid/arsc/chunk/TableBlock;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/pool/TableStringPool;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/chunk/TableBlock;

    if-eqz v0, :cond_0

    .line 48
    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/chunk/TableBlock;->linkTableStringsInternal(Lcom/reandroid/arsc/pool/TableStringPool;)V

    :cond_0
    return-void
.end method
