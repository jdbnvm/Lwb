.class public Lcom/reandroid/dex/model/DexSource$ZipDexSource;
.super Lcom/reandroid/dex/model/DexSource$DexSourceImpl;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/dex/model/DexSource;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ZipDexSource"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Lcom/reandroid/dex/model/DexSource$DexSourceImpl<",
        "TT;>;"
    }
.end annotation


# instance fields
.field private final name:Ljava/lang/String;

.field private final zipEntryMap:Lcom/reandroid/archive/ZipEntryMap;


# direct methods
.method public constructor <init>(Lcom/reandroid/archive/ZipEntryMap;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Lcom/reandroid/dex/model/DexSource$DexSourceImpl;-><init>()V

    iput-object p1, p0, Lcom/reandroid/dex/model/DexSource$ZipDexSource;->zipEntryMap:Lcom/reandroid/archive/ZipEntryMap;

    iput-object p2, p0, Lcom/reandroid/dex/model/DexSource$ZipDexSource;->name:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lcom/reandroid/archive/ZipEntryMap;Ljava/lang/String;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/archive/ZipEntryMap;",
            "Ljava/lang/String;",
            "TT;)V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Lcom/reandroid/dex/model/DexSource$ZipDexSource;-><init>(Lcom/reandroid/archive/ZipEntryMap;Ljava/lang/String;)V

    invoke-virtual {p0, p3}, Lcom/reandroid/dex/model/DexSource$ZipDexSource;->set(Ljava/lang/Object;)V

    return-void
.end method

.method private getPath(I)Ljava/lang/String;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexSource$ZipDexSource;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/io/FileUtil;->getParent(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p1}, Lcom/reandroid/dex/model/DexFile;->getDexName(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/io/FileUtil;->combineUnixPath(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public createNext()Lcom/reandroid/dex/model/DexSource$ZipDexSource;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/model/DexSource$ZipDexSource<",
            "TT;>;"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexSource$ZipDexSource;->isClosed()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexSource$ZipDexSource;->getDexFileNumber()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    invoke-direct {p0, v0}, Lcom/reandroid/dex/model/DexSource$ZipDexSource;->getPath(I)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/reandroid/dex/model/DexSource$ZipDexSource;->zipEntryMap:Lcom/reandroid/archive/ZipEntryMap;

    :goto_0
    invoke-virtual {v2, v1}, Lcom/reandroid/archive/ZipEntryMap;->contains(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    add-int/lit8 v0, v0, 0x1

    invoke-direct {p0, v0}, Lcom/reandroid/dex/model/DexSource$ZipDexSource;->getPath(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_1
    new-instance p0, Lcom/reandroid/dex/model/DexSource$ZipDexSource;

    invoke-direct {p0, v2, v1}, Lcom/reandroid/dex/model/DexSource$ZipDexSource;-><init>(Lcom/reandroid/archive/ZipEntryMap;Ljava/lang/String;)V

    return-object p0
.end method

.method public bridge synthetic createNext()Lcom/reandroid/dex/model/DexSource;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexSource$ZipDexSource;->createNext()Lcom/reandroid/dex/model/DexSource$ZipDexSource;

    move-result-object p0

    return-object p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/model/DexSource$ZipDexSource;->name:Ljava/lang/String;

    return-object p0
.end method

.method onDelete()Z
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexSource$ZipDexSource;->isClosed()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    iget-object v0, p0, Lcom/reandroid/dex/model/DexSource$ZipDexSource;->zipEntryMap:Lcom/reandroid/archive/ZipEntryMap;

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexSource$ZipDexSource;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/reandroid/archive/ZipEntryMap;->remove(Ljava/lang/String;)Lcom/reandroid/archive/InputSource;

    const/4 p0, 0x1

    return p0
.end method

.method public openStream()Ljava/io/InputStream;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexSource$ZipDexSource;->isClosed()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/reandroid/dex/model/DexSource$ZipDexSource;->zipEntryMap:Lcom/reandroid/archive/ZipEntryMap;

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexSource$ZipDexSource;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/archive/ZipEntryMap;->getInputSource(Ljava/lang/String;)Lcom/reandroid/archive/InputSource;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/reandroid/archive/InputSource;->openStream()Ljava/io/InputStream;

    move-result-object p0

    return-object p0

    :cond_0
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Zip input source not found: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexSource$ZipDexSource;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Closed: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexSource$ZipDexSource;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/reandroid/dex/model/DexSource$ZipDexSource;->zipEntryMap:Lcom/reandroid/archive/ZipEntryMap;

    invoke-virtual {v1}, Lcom/reandroid/archive/ZipEntryMap;->getModuleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexSource$ZipDexSource;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public write([B)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexSource$ZipDexSource;->isClosed()Z

    move-result v0

    if-nez v0, :cond_0

    new-instance v0, Lcom/reandroid/archive/ByteInputSource;

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexSource$ZipDexSource;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, p1, v1}, Lcom/reandroid/archive/ByteInputSource;-><init>([BLjava/lang/String;)V

    iget-object p0, p0, Lcom/reandroid/dex/model/DexSource$ZipDexSource;->zipEntryMap:Lcom/reandroid/archive/ZipEntryMap;

    invoke-virtual {p0, v0}, Lcom/reandroid/archive/ZipEntryMap;->add(Lcom/reandroid/archive/InputSource;)V

    return-void

    :cond_0
    new-instance p1, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Closed: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexSource$ZipDexSource;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
