.class public Lcom/reandroid/dex/dexopt/ProfileMetadataFile;
.super Lcom/reandroid/dex/dexopt/ProfileFile;
.source "ProfileMetadataFile.java"


# instance fields
.field public final body:Lcom/reandroid/dex/dexopt/ProfileMetadataBody;

.field public final magic:Lcom/reandroid/dex/dexopt/ProfileMagic;

.field public final version:Lcom/reandroid/dex/dexopt/ProfileVersion;


# direct methods
.method public constructor <init>()V
    .locals 7

    const/4 v0, 0x6

    .line 34
    invoke-direct {p0, v0}, Lcom/reandroid/dex/dexopt/ProfileFile;-><init>(I)V

    .line 35
    new-instance v0, Lcom/reandroid/dex/dexopt/ProfileMagic;

    invoke-direct {v0}, Lcom/reandroid/dex/dexopt/ProfileMagic;-><init>()V

    iput-object v0, p0, Lcom/reandroid/dex/dexopt/ProfileMetadataFile;->magic:Lcom/reandroid/dex/dexopt/ProfileMagic;

    .line 36
    new-instance v1, Lcom/reandroid/dex/dexopt/ProfileVersion;

    invoke-direct {v1}, Lcom/reandroid/dex/dexopt/ProfileVersion;-><init>()V

    .line 37
    iput-object v1, p0, Lcom/reandroid/dex/dexopt/ProfileMetadataFile;->version:Lcom/reandroid/dex/dexopt/ProfileVersion;

    .line 38
    new-instance v2, Lcom/reandroid/dex/dexopt/ByteOrShortItem;

    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileMetadataFile;->version()Lcom/reandroid/dex/dexopt/ProfileVersion;

    move-result-object v3

    invoke-virtual {v3}, Lcom/reandroid/dex/dexopt/ProfileVersion;->isMetadataV001()Lcom/reandroid/arsc/item/BooleanReference;

    move-result-object v3

    invoke-direct {v2, v3}, Lcom/reandroid/dex/dexopt/ByteOrShortItem;-><init>(Lcom/reandroid/arsc/item/BooleanReference;)V

    .line 39
    invoke-virtual {v1}, Lcom/reandroid/dex/dexopt/ProfileVersion;->newBodySize()Lcom/reandroid/arsc/item/IntegerItem;

    move-result-object v3

    .line 40
    invoke-virtual {v1}, Lcom/reandroid/dex/dexopt/ProfileVersion;->newBodySize()Lcom/reandroid/arsc/item/IntegerItem;

    move-result-object v4

    .line 41
    new-instance v5, Lcom/reandroid/dex/dexopt/ProfileMetadataBody;

    invoke-direct {v5, v1, v2, v3, v4}, Lcom/reandroid/dex/dexopt/ProfileMetadataBody;-><init>(Lcom/reandroid/dex/dexopt/ProfileVersion;Lcom/reandroid/arsc/item/IntegerReference;Lcom/reandroid/arsc/item/IntegerReference;Lcom/reandroid/arsc/item/IntegerReference;)V

    iput-object v5, p0, Lcom/reandroid/dex/dexopt/ProfileMetadataFile;->body:Lcom/reandroid/dex/dexopt/ProfileMetadataBody;

    const/4 v6, 0x0

    .line 43
    invoke-virtual {p0, v6, v0}, Lcom/reandroid/dex/dexopt/ProfileMetadataFile;->addChild(ILcom/reandroid/arsc/base/Block;)V

    const/4 v6, 0x1

    .line 44
    invoke-virtual {p0, v6, v1}, Lcom/reandroid/dex/dexopt/ProfileMetadataFile;->addChild(ILcom/reandroid/arsc/base/Block;)V

    const/4 v6, 0x2

    .line 45
    invoke-virtual {p0, v6, v2}, Lcom/reandroid/dex/dexopt/ProfileMetadataFile;->addChild(ILcom/reandroid/arsc/base/Block;)V

    const/4 v2, 0x3

    .line 46
    invoke-virtual {p0, v2, v3}, Lcom/reandroid/dex/dexopt/ProfileMetadataFile;->addChild(ILcom/reandroid/arsc/base/Block;)V

    const/4 v2, 0x4

    .line 47
    invoke-virtual {p0, v2, v4}, Lcom/reandroid/dex/dexopt/ProfileMetadataFile;->addChild(ILcom/reandroid/arsc/base/Block;)V

    const/4 v2, 0x5

    .line 48
    invoke-virtual {p0, v2, v5}, Lcom/reandroid/dex/dexopt/ProfileMetadataFile;->addChild(ILcom/reandroid/arsc/base/Block;)V

    .line 50
    sget p0, Lcom/reandroid/dex/dexopt/ProfileMagic;->MAGIC_PROFM:I

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/dexopt/ProfileMagic;->set(I)V

    .line 51
    sget p0, Lcom/reandroid/dex/dexopt/ProfileVersion;->METADATA_V001_N:I

    invoke-virtual {v1, p0}, Lcom/reandroid/dex/dexopt/ProfileVersion;->set(I)V

    return-void
.end method

.method public static read(Ljava/io/File;)Lcom/reandroid/dex/dexopt/ProfileMetadataFile;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 77
    new-instance v0, Lcom/reandroid/dex/dexopt/ProfileMetadataFile;

    invoke-direct {v0}, Lcom/reandroid/dex/dexopt/ProfileMetadataFile;-><init>()V

    .line 78
    new-instance v1, Lcom/reandroid/arsc/io/BlockReader;

    invoke-direct {v1, p0}, Lcom/reandroid/arsc/io/BlockReader;-><init>(Ljava/io/File;)V

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/dexopt/ProfileMetadataFile;->readBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    return-object v0
.end method

.method public static read(Ljava/io/InputStream;)Lcom/reandroid/dex/dexopt/ProfileMetadataFile;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 82
    new-instance v0, Lcom/reandroid/dex/dexopt/ProfileMetadataFile;

    invoke-direct {v0}, Lcom/reandroid/dex/dexopt/ProfileMetadataFile;-><init>()V

    .line 83
    new-instance v1, Lcom/reandroid/arsc/io/BlockReader;

    invoke-direct {v1, p0}, Lcom/reandroid/arsc/io/BlockReader;-><init>(Ljava/io/InputStream;)V

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/dexopt/ProfileMetadataFile;->readBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    return-object v0
.end method


# virtual methods
.method public bridge synthetic body()Lcom/reandroid/dex/dexopt/ProfileBody;
    .locals 0

    .line 27
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileMetadataFile;->body()Lcom/reandroid/dex/dexopt/ProfileMetadataBody;

    move-result-object p0

    return-object p0
.end method

.method public body()Lcom/reandroid/dex/dexopt/ProfileMetadataBody;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/reandroid/dex/dexopt/ProfileMetadataFile;->body:Lcom/reandroid/dex/dexopt/ProfileMetadataBody;

    return-object p0
.end method

.method public bridge synthetic get(Ljava/lang/String;)Lcom/reandroid/dex/dexopt/ProfileData;
    .locals 0

    .line 27
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dexopt/ProfileMetadataFile;->get(Ljava/lang/String;)Lcom/reandroid/dex/dexopt/ProfileMetadata;

    move-result-object p0

    return-object p0
.end method

.method public get(Ljava/lang/String;)Lcom/reandroid/dex/dexopt/ProfileMetadata;
    .locals 0

    .line 69
    invoke-super {p0, p1}, Lcom/reandroid/dex/dexopt/ProfileFile;->get(Ljava/lang/String;)Lcom/reandroid/dex/dexopt/ProfileData;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/dexopt/ProfileMetadata;

    return-object p0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/dexopt/ProfileMetadata;",
            ">;"
        }
    .end annotation

    .line 73
    invoke-super {p0}, Lcom/reandroid/dex/dexopt/ProfileFile;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/ObjectsUtil;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Iterator;

    return-object p0
.end method

.method public magic()Lcom/reandroid/dex/dexopt/ProfileMagic;
    .locals 0

    .line 56
    iget-object p0, p0, Lcom/reandroid/dex/dexopt/ProfileMetadataFile;->magic:Lcom/reandroid/dex/dexopt/ProfileMagic;

    return-object p0
.end method

.method public version()Lcom/reandroid/dex/dexopt/ProfileVersion;
    .locals 0

    .line 60
    iget-object p0, p0, Lcom/reandroid/dex/dexopt/ProfileMetadataFile;->version:Lcom/reandroid/dex/dexopt/ProfileVersion;

    return-object p0
.end method
