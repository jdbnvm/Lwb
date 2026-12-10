.class public Lcom/reandroid/archive/block/SignatureInfo;
.super Lcom/reandroid/archive/block/LengthPrefixedBlock;
.source "SignatureInfo.java"

# interfaces
.implements Lcom/reandroid/arsc/io/BlockLoad;


# instance fields
.field private final idItem:Lcom/reandroid/arsc/item/IntegerItem;

.field private final schemeContainer:Lcom/reandroid/arsc/container/SingleBlockContainer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/arsc/container/SingleBlockContainer<",
            "Lcom/reandroid/archive/block/SignatureScheme;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 2

    const/4 v0, 0x2

    const/4 v1, 0x1

    .line 42
    invoke-direct {p0, v0, v1}, Lcom/reandroid/archive/block/LengthPrefixedBlock;-><init>(IZ)V

    .line 43
    new-instance v0, Lcom/reandroid/arsc/item/IntegerItem;

    invoke-direct {v0}, Lcom/reandroid/arsc/item/IntegerItem;-><init>()V

    iput-object v0, p0, Lcom/reandroid/archive/block/SignatureInfo;->idItem:Lcom/reandroid/arsc/item/IntegerItem;

    .line 44
    new-instance v1, Lcom/reandroid/arsc/container/SingleBlockContainer;

    invoke-direct {v1}, Lcom/reandroid/arsc/container/SingleBlockContainer;-><init>()V

    iput-object v1, p0, Lcom/reandroid/archive/block/SignatureInfo;->schemeContainer:Lcom/reandroid/arsc/container/SingleBlockContainer;

    .line 45
    invoke-virtual {p0, v0}, Lcom/reandroid/archive/block/SignatureInfo;->addChild(Lcom/reandroid/arsc/base/Block;)V

    .line 46
    invoke-virtual {p0, v1}, Lcom/reandroid/archive/block/SignatureInfo;->addChild(Lcom/reandroid/arsc/base/Block;)V

    .line 47
    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/item/IntegerItem;->setBlockLoad(Lcom/reandroid/arsc/io/BlockLoad;)V

    return-void
.end method

.method private onIdLoaded()V
    .locals 2

    .line 84
    invoke-virtual {p0}, Lcom/reandroid/archive/block/SignatureInfo;->getId()Lcom/reandroid/archive/block/SignatureId;

    move-result-object v0

    .line 86
    sget-object v1, Lcom/reandroid/archive/block/SignatureId;->V2:Lcom/reandroid/archive/block/SignatureId;

    if-ne v0, v1, :cond_0

    .line 87
    new-instance v0, Lcom/reandroid/archive/block/v2/SchemeV2;

    invoke-direct {v0}, Lcom/reandroid/archive/block/v2/SchemeV2;-><init>()V

    goto :goto_0

    .line 88
    :cond_0
    sget-object v1, Lcom/reandroid/archive/block/SignatureId;->V3:Lcom/reandroid/archive/block/SignatureId;

    if-ne v0, v1, :cond_1

    .line 89
    new-instance v0, Lcom/reandroid/archive/block/v3/SchemeV3;

    invoke-direct {v0}, Lcom/reandroid/archive/block/v3/SchemeV3;-><init>()V

    goto :goto_0

    .line 90
    :cond_1
    sget-object v1, Lcom/reandroid/archive/block/SignatureId;->V31:Lcom/reandroid/archive/block/SignatureId;

    if-ne v0, v1, :cond_2

    .line 91
    new-instance v0, Lcom/reandroid/archive/block/v3/SchemeV31;

    invoke-direct {v0}, Lcom/reandroid/archive/block/v3/SchemeV31;-><init>()V

    goto :goto_0

    .line 92
    :cond_2
    sget-object v1, Lcom/reandroid/archive/block/SignatureId;->STAMP_V1:Lcom/reandroid/archive/block/SignatureId;

    if-ne v0, v1, :cond_3

    .line 93
    new-instance v0, Lcom/reandroid/archive/block/stamp/SchemeStampV1;

    invoke-direct {v0}, Lcom/reandroid/archive/block/stamp/SchemeStampV1;-><init>()V

    goto :goto_0

    .line 94
    :cond_3
    sget-object v1, Lcom/reandroid/archive/block/SignatureId;->STAMP_V2:Lcom/reandroid/archive/block/SignatureId;

    if-ne v0, v1, :cond_4

    .line 95
    new-instance v0, Lcom/reandroid/archive/block/stamp/SchemeStampV2;

    invoke-direct {v0}, Lcom/reandroid/archive/block/stamp/SchemeStampV2;-><init>()V

    goto :goto_0

    .line 96
    :cond_4
    sget-object v1, Lcom/reandroid/archive/block/SignatureId;->PADDING:Lcom/reandroid/archive/block/SignatureId;

    if-ne v0, v1, :cond_5

    .line 97
    new-instance v0, Lcom/reandroid/archive/block/pad/SchemePadding;

    invoke-direct {v0}, Lcom/reandroid/archive/block/pad/SchemePadding;-><init>()V

    goto :goto_0

    .line 99
    :cond_5
    new-instance v1, Lcom/reandroid/archive/block/UnknownScheme;

    invoke-direct {v1, v0}, Lcom/reandroid/archive/block/UnknownScheme;-><init>(Lcom/reandroid/archive/block/SignatureId;)V

    move-object v0, v1

    .line 101
    :goto_0
    iget-object p0, p0, Lcom/reandroid/archive/block/SignatureInfo;->schemeContainer:Lcom/reandroid/arsc/container/SingleBlockContainer;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/container/SingleBlockContainer;->setItem(Lcom/reandroid/arsc/base/Block;)V

    return-void
.end method


# virtual methods
.method public getCertificates()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/archive/block/CertificateBlock;",
            ">;"
        }
    .end annotation

    .line 51
    invoke-virtual {p0}, Lcom/reandroid/archive/block/SignatureInfo;->getSignatureScheme()Lcom/reandroid/archive/block/SignatureScheme;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 53
    invoke-virtual {p0}, Lcom/reandroid/archive/block/SignatureScheme;->getCertificates()Ljava/util/Iterator;

    move-result-object p0

    return-object p0

    .line 55
    :cond_0
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0
.end method

.method public getId()Lcom/reandroid/archive/block/SignatureId;
    .locals 0

    .line 62
    invoke-virtual {p0}, Lcom/reandroid/archive/block/SignatureInfo;->getIdValue()I

    move-result p0

    invoke-static {p0}, Lcom/reandroid/archive/block/SignatureId;->valueOf(I)Lcom/reandroid/archive/block/SignatureId;

    move-result-object p0

    return-object p0
.end method

.method public getIdValue()I
    .locals 0

    .line 59
    iget-object p0, p0, Lcom/reandroid/archive/block/SignatureInfo;->idItem:Lcom/reandroid/arsc/item/IntegerItem;

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/IntegerItem;->get()I

    move-result p0

    return p0
.end method

.method public getSignatureScheme()Lcom/reandroid/archive/block/SignatureScheme;
    .locals 0

    .line 71
    iget-object p0, p0, Lcom/reandroid/archive/block/SignatureInfo;->schemeContainer:Lcom/reandroid/arsc/container/SingleBlockContainer;

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/SingleBlockContainer;->getItem()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/archive/block/SignatureScheme;

    return-object p0
.end method

.method public onBlockLoaded(Lcom/reandroid/arsc/io/BlockReader;Lcom/reandroid/arsc/base/Block;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 79
    iget-object p1, p0, Lcom/reandroid/archive/block/SignatureInfo;->idItem:Lcom/reandroid/arsc/item/IntegerItem;

    if-ne p2, p1, :cond_0

    .line 80
    invoke-direct {p0}, Lcom/reandroid/archive/block/SignatureInfo;->onIdLoaded()V

    :cond_0
    return-void
.end method

.method public read(Ljava/io/File;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 119
    new-instance v0, Lcom/reandroid/arsc/io/BlockReader;

    invoke-direct {v0, p1}, Lcom/reandroid/arsc/io/BlockReader;-><init>(Ljava/io/File;)V

    invoke-super {p0, v0}, Lcom/reandroid/archive/block/LengthPrefixedBlock;->readBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    return-void
.end method

.method public setId(I)V
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/reandroid/archive/block/SignatureInfo;->idItem:Lcom/reandroid/arsc/item/IntegerItem;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/IntegerItem;->set(I)V

    return-void
.end method

.method public setId(Lcom/reandroid/archive/block/SignatureId;)V
    .locals 0

    if-nez p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    .line 68
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/archive/block/SignatureId;->getId()I

    move-result p1

    :goto_0
    invoke-virtual {p0, p1}, Lcom/reandroid/archive/block/SignatureInfo;->setId(I)V

    return-void
.end method

.method public setSignatureScheme(Lcom/reandroid/archive/block/SignatureScheme;)V
    .locals 0

    .line 74
    iget-object p0, p0, Lcom/reandroid/archive/block/SignatureInfo;->schemeContainer:Lcom/reandroid/arsc/container/SingleBlockContainer;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/container/SingleBlockContainer;->setItem(Lcom/reandroid/arsc/base/Block;)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 123
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/archive/block/SignatureInfo;->getId()Lcom/reandroid/archive/block/SignatureId;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", scheme: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/archive/block/SignatureInfo;->getSignatureScheme()Lcom/reandroid/archive/block/SignatureScheme;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public writeRaw(Ljava/io/File;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 104
    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 105
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    .line 106
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 108
    :cond_0
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 109
    invoke-virtual {p0, v0}, Lcom/reandroid/archive/block/SignatureInfo;->writeBytes(Ljava/io/OutputStream;)I

    .line 110
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    return-void
.end method

.method public writeRawToDirectory(Ljava/io/File;)Ljava/io/File;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 113
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/archive/block/SignatureInfo;->getIndex()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/archive/block/SignatureInfo;->getId()Lcom/reandroid/archive/block/SignatureId;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/archive/block/SignatureId;->toFileName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 114
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p1, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 115
    invoke-virtual {p0, v1}, Lcom/reandroid/archive/block/SignatureInfo;->writeRaw(Ljava/io/File;)V

    return-object v1
.end method
