.class public Lcom/reandroid/dex/dexopt/ProfileDataFile;
.super Lcom/reandroid/dex/dexopt/ProfileFile;


# instance fields
.field private final body:Lcom/reandroid/dex/dexopt/ProfileDataBody;

.field private final magic:Lcom/reandroid/dex/dexopt/ProfileMagic;

.field private final version:Lcom/reandroid/dex/dexopt/ProfileVersion;


# direct methods
.method public constructor <init>()V
    .locals 7

    const/4 v0, 0x6

    invoke-direct {p0, v0}, Lcom/reandroid/dex/dexopt/ProfileFile;-><init>(I)V

    new-instance v0, Lcom/reandroid/dex/dexopt/ProfileMagic;

    invoke-direct {v0}, Lcom/reandroid/dex/dexopt/ProfileMagic;-><init>()V

    iput-object v0, p0, Lcom/reandroid/dex/dexopt/ProfileDataFile;->magic:Lcom/reandroid/dex/dexopt/ProfileMagic;

    new-instance v1, Lcom/reandroid/dex/dexopt/ProfileVersion;

    invoke-direct {v1}, Lcom/reandroid/dex/dexopt/ProfileVersion;-><init>()V

    iput-object v1, p0, Lcom/reandroid/dex/dexopt/ProfileDataFile;->version:Lcom/reandroid/dex/dexopt/ProfileVersion;

    new-instance v2, Lcom/reandroid/arsc/item/ByteItem;

    invoke-direct {v2}, Lcom/reandroid/arsc/item/ByteItem;-><init>()V

    invoke-virtual {v1}, Lcom/reandroid/dex/dexopt/ProfileVersion;->newBodySize()Lcom/reandroid/arsc/item/IntegerItem;

    move-result-object v3

    invoke-virtual {v1}, Lcom/reandroid/dex/dexopt/ProfileVersion;->newBodySize()Lcom/reandroid/arsc/item/IntegerItem;

    move-result-object v4

    new-instance v5, Lcom/reandroid/dex/dexopt/ProfileDataBody;

    invoke-direct {v5, v1, v2, v3, v4}, Lcom/reandroid/dex/dexopt/ProfileDataBody;-><init>(Lcom/reandroid/dex/dexopt/ProfileVersion;Lcom/reandroid/arsc/item/IntegerReference;Lcom/reandroid/arsc/item/IntegerReference;Lcom/reandroid/arsc/item/IntegerReference;)V

    iput-object v5, p0, Lcom/reandroid/dex/dexopt/ProfileDataFile;->body:Lcom/reandroid/dex/dexopt/ProfileDataBody;

    const/4 v6, 0x0

    invoke-virtual {p0, v6, v0}, Lcom/reandroid/dex/dexopt/ProfileDataFile;->addChild(ILcom/reandroid/arsc/base/Block;)V

    const/4 v6, 0x1

    invoke-virtual {p0, v6, v1}, Lcom/reandroid/dex/dexopt/ProfileDataFile;->addChild(ILcom/reandroid/arsc/base/Block;)V

    const/4 v6, 0x2

    invoke-virtual {p0, v6, v2}, Lcom/reandroid/dex/dexopt/ProfileDataFile;->addChild(ILcom/reandroid/arsc/base/Block;)V

    const/4 v2, 0x3

    invoke-virtual {p0, v2, v3}, Lcom/reandroid/dex/dexopt/ProfileDataFile;->addChild(ILcom/reandroid/arsc/base/Block;)V

    const/4 v2, 0x4

    invoke-virtual {p0, v2, v4}, Lcom/reandroid/dex/dexopt/ProfileDataFile;->addChild(ILcom/reandroid/arsc/base/Block;)V

    const/4 v2, 0x5

    invoke-virtual {p0, v2, v5}, Lcom/reandroid/dex/dexopt/ProfileDataFile;->addChild(ILcom/reandroid/arsc/base/Block;)V

    sget p0, Lcom/reandroid/dex/dexopt/ProfileMagic;->MAGIC_PROF:I

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/dexopt/ProfileMagic;->set(I)V

    sget p0, Lcom/reandroid/dex/dexopt/ProfileVersion;->V010_P:I

    invoke-virtual {v1, p0}, Lcom/reandroid/dex/dexopt/ProfileVersion;->set(I)V

    return-void
.end method

.method static synthetic lambda$updateChecksum$0(Lcom/reandroid/archive/ZipEntryMap;Ljava/lang/String;)Z
    .locals 0

    invoke-virtual {p0, p1}, Lcom/reandroid/archive/ZipEntryMap;->contains(Ljava/lang/String;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public static read(Ljava/io/File;)Lcom/reandroid/dex/dexopt/ProfileDataFile;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Lcom/reandroid/dex/dexopt/ProfileDataFile;

    invoke-direct {v0}, Lcom/reandroid/dex/dexopt/ProfileDataFile;-><init>()V

    new-instance v1, Lcom/reandroid/arsc/io/BlockReader;

    invoke-direct {v1, p0}, Lcom/reandroid/arsc/io/BlockReader;-><init>(Ljava/io/File;)V

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/dexopt/ProfileDataFile;->readBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    return-object v0
.end method

.method public static read(Ljava/io/InputStream;)Lcom/reandroid/dex/dexopt/ProfileDataFile;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Lcom/reandroid/dex/dexopt/ProfileDataFile;

    invoke-direct {v0}, Lcom/reandroid/dex/dexopt/ProfileDataFile;-><init>()V

    new-instance v1, Lcom/reandroid/arsc/io/BlockReader;

    invoke-direct {v1, p0}, Lcom/reandroid/arsc/io/BlockReader;-><init>(Ljava/io/InputStream;)V

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/dexopt/ProfileDataFile;->readBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    return-object v0
.end method

.method public static update(Lcom/reandroid/archive/ZipEntryMap;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    sget-object v0, Lcom/reandroid/dex/dexopt/ProfileDataFile;->PATH_PROF:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/reandroid/archive/ZipEntryMap;->getInputSource(Ljava/lang/String;)Lcom/reandroid/archive/InputSource;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {v0}, Lcom/reandroid/archive/InputSource;->openStream()Ljava/io/InputStream;

    move-result-object v1

    invoke-static {v1}, Lcom/reandroid/dex/dexopt/ProfileDataFile;->read(Ljava/io/InputStream;)Lcom/reandroid/dex/dexopt/ProfileDataFile;

    move-result-object v1

    invoke-virtual {v1, p0}, Lcom/reandroid/dex/dexopt/ProfileDataFile;->updateChecksum(Lcom/reandroid/archive/ZipEntryMap;)V

    invoke-virtual {v1}, Lcom/reandroid/dex/dexopt/ProfileDataFile;->refresh()V

    new-instance v2, Lcom/reandroid/archive/ByteInputSource;

    invoke-virtual {v1}, Lcom/reandroid/dex/dexopt/ProfileDataFile;->getBytes()[B

    move-result-object v1

    sget-object v3, Lcom/reandroid/dex/dexopt/ProfileDataFile;->PATH_PROF:Ljava/lang/String;

    invoke-direct {v2, v1, v3}, Lcom/reandroid/archive/ByteInputSource;-><init>([BLjava/lang/String;)V

    invoke-virtual {v2, v0}, Lcom/reandroid/archive/InputSource;->copyAttributes(Lcom/reandroid/archive/InputSource;)V

    invoke-virtual {p0, v2}, Lcom/reandroid/archive/ZipEntryMap;->add(Lcom/reandroid/archive/InputSource;)V

    return-void
.end method


# virtual methods
.method public bridge synthetic body()Lcom/reandroid/dex/dexopt/ProfileBody;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileDataFile;->body()Lcom/reandroid/dex/dexopt/ProfileDataBody;

    move-result-object p0

    return-object p0
.end method

.method public body()Lcom/reandroid/dex/dexopt/ProfileDataBody;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/dexopt/ProfileDataFile;->body:Lcom/reandroid/dex/dexopt/ProfileDataBody;

    return-object p0
.end method

.method public get(Ljava/lang/String;)Lcom/reandroid/dex/dexopt/DexProfileData;
    .locals 0

    invoke-super {p0, p1}, Lcom/reandroid/dex/dexopt/ProfileFile;->get(Ljava/lang/String;)Lcom/reandroid/dex/dexopt/ProfileData;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/dexopt/DexProfileData;

    return-object p0
.end method

.method public bridge synthetic get(Ljava/lang/String;)Lcom/reandroid/dex/dexopt/ProfileData;
    .locals 0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dexopt/ProfileDataFile;->get(Ljava/lang/String;)Lcom/reandroid/dex/dexopt/DexProfileData;

    move-result-object p0

    return-object p0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/dexopt/DexProfileData;",
            ">;"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileDataFile;->body()Lcom/reandroid/dex/dexopt/ProfileDataBody;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileDataBody;->iterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public magic()Lcom/reandroid/dex/dexopt/ProfileMagic;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/dexopt/ProfileDataFile;->magic:Lcom/reandroid/dex/dexopt/ProfileMagic;

    return-object p0
.end method

.method public updateChecksum(Lcom/reandroid/archive/ZipEntryMap;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Lcom/reandroid/dex/dexopt/ProfileDataFile$$ExternalSyntheticLambda0;

    invoke-direct {v0, p1}, Lcom/reandroid/dex/dexopt/ProfileDataFile$$ExternalSyntheticLambda0;-><init>(Lcom/reandroid/archive/ZipEntryMap;)V

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/dexopt/ProfileDataFile;->removeIfName(Ljava/util/function/Predicate;)Z

    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileDataFile;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/dexopt/DexProfileData;

    invoke-virtual {v0}, Lcom/reandroid/dex/dexopt/DexProfileData;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/reandroid/archive/ZipEntryMap;->getInputSource(Ljava/lang/String;)Lcom/reandroid/archive/InputSource;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/archive/InputSource;->getCrc()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/dex/dexopt/DexProfileData;->setChecksum(J)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public updateFileChecksum(Ljava/io/File;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/dexopt/ProfileDataFile;->get(Ljava/lang/String;)Lcom/reandroid/dex/dexopt/DexProfileData;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-static {p1}, Lcom/reandroid/utils/Crc32;->of(Ljava/io/File;)J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/dex/dexopt/DexProfileData;->setChecksum(J)V

    :cond_0
    return-void
.end method

.method public version()Lcom/reandroid/dex/dexopt/ProfileVersion;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/dexopt/ProfileDataFile;->version:Lcom/reandroid/dex/dexopt/ProfileVersion;

    return-object p0
.end method
