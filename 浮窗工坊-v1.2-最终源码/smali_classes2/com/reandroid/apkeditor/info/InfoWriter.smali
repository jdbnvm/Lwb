.class public abstract Lcom/reandroid/apkeditor/info/InfoWriter;
.super Ljava/lang/Object;
.source "InfoWriter.java"

# interfaces
.implements Ljava/io/Closeable;


# static fields
.field static final NAME_QUALIFIERS:Ljava/lang/String; = "qualifiers"

.field static final NAME_RESOURCE:Ljava/lang/String; = "resource"

.field static final TAG_BAG:Ljava/lang/String; = "bag"

.field static final TAG_CONFIG:Ljava/lang/String; = "config"

.field static final TAG_ITEM:Ljava/lang/String; = "item"

.field static final TAG_PUBLIC:Ljava/lang/String; = "public"

.field static final TAG_RESOURCES:Ljava/lang/String; = "resources"

.field static final TAG_RES_PACKAGES:Ljava/lang/String; = "resource-packages"

.field static final TAG_VALUE:Ljava/lang/String; = "value"


# instance fields
.field private final writer:Ljava/io/Writer;


# direct methods
.method public constructor <init>(Ljava/io/Writer;)V
    .locals 0

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    iput-object p1, p0, Lcom/reandroid/apkeditor/info/InfoWriter;->writer:Ljava/io/Writer;

    return-void
.end method

.method static getValueAsString(Lcom/reandroid/arsc/value/Value;)Ljava/lang/String;
    .locals 2

    .line 94
    invoke-interface {p0}, Lcom/reandroid/arsc/value/Value;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object v0

    .line 95
    sget-object v1, Lcom/reandroid/arsc/value/ValueType;->STRING:Lcom/reandroid/arsc/value/ValueType;

    if-ne v0, v1, :cond_0

    .line 96
    invoke-interface {p0}, Lcom/reandroid/arsc/value/Value;->getValueAsString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 98
    :cond_0
    invoke-interface {p0}, Lcom/reandroid/arsc/value/Value;->getData()I

    move-result v1

    invoke-static {v0, v1}, Lcom/reandroid/arsc/coder/ValueCoder;->decode(Lcom/reandroid/arsc/value/ValueType;I)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    return-object v1

    .line 102
    :cond_1
    sget-object v1, Lcom/reandroid/arsc/value/ValueType;->ATTRIBUTE:Lcom/reandroid/arsc/value/ValueType;

    if-ne v0, v1, :cond_2

    .line 103
    const-string v0, "?0x"

    invoke-interface {p0}, Lcom/reandroid/arsc/value/Value;->getData()I

    move-result p0

    invoke-static {v0, p0}, Lcom/reandroid/utils/HexUtil;->toHex8(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 105
    :cond_2
    sget-object v1, Lcom/reandroid/arsc/value/ValueType;->REFERENCE:Lcom/reandroid/arsc/value/ValueType;

    if-ne v0, v1, :cond_3

    .line 106
    const-string v0, "@0x"

    invoke-interface {p0}, Lcom/reandroid/arsc/value/Value;->getData()I

    move-result p0

    invoke-static {v0, p0}, Lcom/reandroid/utils/HexUtil;->toHex8(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 108
    :cond_3
    const-string v0, "0x"

    invoke-interface {p0}, Lcom/reandroid/arsc/value/Value;->getData()I

    move-result p0

    invoke-static {v0, p0}, Lcom/reandroid/utils/HexUtil;->toHex8(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static toBase64([B)Ljava/lang/String;
    .locals 1

    .line 111
    invoke-static {}, Ljava/util/Base64;->getEncoder()Ljava/util/Base64$Encoder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/util/Base64$Encoder;->encodeToString([B)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static toString(Ljava/lang/Object;)Ljava/lang/String;
    .locals 0

    if-eqz p0, :cond_0

    .line 89
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method static writeSpaces(Ljava/io/Writer;I)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p1, :cond_0

    const/16 v1, 0x20

    .line 116
    invoke-virtual {p0, v1}, Ljava/io/Writer;->append(C)Ljava/io/Writer;

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method public close()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 84
    iget-object p0, p0, Lcom/reandroid/apkeditor/info/InfoWriter;->writer:Ljava/io/Writer;

    invoke-virtual {p0}, Ljava/io/Writer;->close()V

    return-void
.end method

.method contains(Lcom/reandroid/arsc/container/SpecTypePair;Ljava/util/List;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/arsc/container/SpecTypePair;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    .line 74
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    .line 77
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/arsc/container/SpecTypePair;->getTypeName()Ljava/lang/String;

    move-result-object p0

    invoke-interface {p2, p0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public abstract flush()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public getWriter()Ljava/io/Writer;
    .locals 0

    .line 80
    iget-object p0, p0, Lcom/reandroid/apkeditor/info/InfoWriter;->writer:Ljava/io/Writer;

    return-object p0
.end method

.method public abstract writeArray(Ljava/lang/String;[Ljava/lang/Object;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract writeCertificates(Ljava/util/List;Z)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/reandroid/archive/block/CertificateBlock;",
            ">;Z)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public writeDexInfo(Lcom/reandroid/dex/model/DexDirectory;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 58
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexDirectory;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/model/DexFile;

    const/4 v1, 0x1

    .line 59
    invoke-virtual {p0, v0, v1}, Lcom/reandroid/apkeditor/info/InfoWriter;->writeDexInfo(Lcom/reandroid/dex/model/DexFile;Z)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public abstract writeDexInfo(Lcom/reandroid/dex/model/DexFile;Z)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract writeEntries(Ljava/lang/String;Ljava/util/List;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/reandroid/arsc/value/Entry;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract writeNameValue(Ljava/lang/String;Ljava/lang/Object;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract writePackageNames(Ljava/util/Collection;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lcom/reandroid/arsc/chunk/PackageBlock;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public writeResources(Lcom/reandroid/arsc/chunk/PackageBlock;Ljava/util/List;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/arsc/chunk/PackageBlock;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;Z)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 51
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/PackageBlock;->getResources()Ljava/util/Iterator;

    move-result-object p1

    .line 52
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_0

    .line 53
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/reandroid/arsc/model/ResourceEntry;

    .line 54
    invoke-virtual {p0, p2, p3}, Lcom/reandroid/apkeditor/info/InfoWriter;->writeResources(Lcom/reandroid/arsc/model/ResourceEntry;Z)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public abstract writeResources(Lcom/reandroid/arsc/model/ResourceEntry;Z)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public writeSignatureInfo(Lcom/reandroid/archive/block/ApkSignatureBlock;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-nez p1, :cond_0

    .line 45
    const-string p1, "certificates"

    const-string p2, "null"

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/apkeditor/info/InfoWriter;->writeNameValue(Ljava/lang/String;Ljava/lang/Object;)V

    return-void

    .line 47
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/archive/block/ApkSignatureBlock;->getCertificates()Ljava/util/Iterator;

    move-result-object p1

    invoke-static {p1}, Lcom/reandroid/utils/collection/CollectionUtil;->toList(Ljava/util/Iterator;)Ljava/util/List;

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/apkeditor/info/InfoWriter;->writeCertificates(Ljava/util/List;Z)V

    return-void
.end method

.method public abstract writeStringPool(Ljava/lang/String;Lcom/reandroid/arsc/pool/StringPool;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/reandroid/arsc/pool/StringPool<",
            "*>;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract writeXmlDocument(Ljava/lang/String;Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method
