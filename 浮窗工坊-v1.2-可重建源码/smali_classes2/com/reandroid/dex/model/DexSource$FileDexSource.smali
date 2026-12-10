.class public Lcom/reandroid/dex/model/DexSource$FileDexSource;
.super Lcom/reandroid/dex/model/DexSource$DexSourceImpl;
.source "DexSource.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/dex/model/DexSource;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "FileDexSource"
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
.field private final file:Ljava/io/File;


# direct methods
.method public constructor <init>(Ljava/io/File;)V
    .locals 0

    .line 132
    invoke-direct {p0}, Lcom/reandroid/dex/model/DexSource$DexSourceImpl;-><init>()V

    .line 133
    iput-object p1, p0, Lcom/reandroid/dex/model/DexSource$FileDexSource;->file:Ljava/io/File;

    return-void
.end method

.method private getFile(I)Ljava/io/File;
    .locals 1

    .line 199
    invoke-static {p1}, Lcom/reandroid/dex/model/DexFile;->getDexName(I)Ljava/lang/String;

    move-result-object p1

    .line 200
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexSource$FileDexSource;->getFile()Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p0

    if-nez p0, :cond_0

    .line 203
    new-instance p0, Ljava/io/File;

    invoke-direct {p0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    return-object p0

    .line 205
    :cond_0
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method


# virtual methods
.method public createNext()Lcom/reandroid/dex/model/DexSource$FileDexSource;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/model/DexSource$FileDexSource<",
            "TT;>;"
        }
    .end annotation

    .line 187
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexSource$FileDexSource;->isClosed()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 190
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexSource$FileDexSource;->getDexFileNumber()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    .line 191
    invoke-direct {p0, v0}, Lcom/reandroid/dex/model/DexSource$FileDexSource;->getFile(I)Ljava/io/File;

    move-result-object v1

    .line 192
    :goto_0
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_1

    add-int/lit8 v0, v0, 0x1

    .line 194
    invoke-direct {p0, v0}, Lcom/reandroid/dex/model/DexSource$FileDexSource;->getFile(I)Ljava/io/File;

    move-result-object v1

    goto :goto_0

    .line 196
    :cond_1
    new-instance p0, Lcom/reandroid/dex/model/DexSource$FileDexSource;

    invoke-direct {p0, v1}, Lcom/reandroid/dex/model/DexSource$FileDexSource;-><init>(Ljava/io/File;)V

    return-object p0
.end method

.method public bridge synthetic createNext()Lcom/reandroid/dex/model/DexSource;
    .locals 0

    .line 127
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexSource$FileDexSource;->createNext()Lcom/reandroid/dex/model/DexSource$FileDexSource;

    move-result-object p0

    return-object p0
.end method

.method public getFile()Ljava/io/File;
    .locals 0

    .line 137
    iget-object p0, p0, Lcom/reandroid/dex/model/DexSource$FileDexSource;->file:Ljava/io/File;

    return-object p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    .line 147
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexSource$FileDexSource;->getFile()Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getSimpleName()Ljava/lang/String;
    .locals 0

    .line 142
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexSource$FileDexSource;->getFile()Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public initializeNew()Lcom/reandroid/dex/model/DexSource;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/model/DexSource<",
            "TT;>;"
        }
    .end annotation

    const/4 p0, 0x0

    return-object p0
.end method

.method onDelete()Z
    .locals 1

    .line 152
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexSource$FileDexSource;->isClosed()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 155
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexSource$FileDexSource;->getFile()Ljava/io/File;

    move-result-object p0

    .line 156
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 157
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    move-result p0

    return p0

    :cond_1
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

    .line 164
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexSource$FileDexSource;->isClosed()Z

    move-result v0

    if-nez v0, :cond_0

    .line 167
    new-instance v0, Ljava/io/FileInputStream;

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexSource$FileDexSource;->getFile()Ljava/io/File;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    return-object v0

    .line 165
    :cond_0
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Closed: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexSource$FileDexSource;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public write([B)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 172
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexSource$FileDexSource;->isClosed()Z

    move-result v0

    if-nez v0, :cond_0

    .line 175
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexSource$FileDexSource;->getFile()Ljava/io/File;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/io/FileUtil;->outputStream(Ljava/io/File;)Ljava/io/OutputStream;

    move-result-object p0

    const/4 v0, 0x0

    .line 176
    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1}, Ljava/io/OutputStream;->write([BII)V

    .line 177
    invoke-virtual {p0}, Ljava/io/OutputStream;->close()V

    return-void

    .line 173
    :cond_0
    new-instance p1, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Closed: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexSource$FileDexSource;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
