.class public Lcom/reandroid/dex/header/Magic;
.super Lcom/reandroid/dex/header/HeaderPiece;
.source "Magic.java"


# static fields
.field public static final DEFAULT_BYTES:[B


# instance fields
.field private disableVerification:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x4

    .line 57
    new-array v0, v0, [B

    fill-array-data v0, :array_0

    sput-object v0, Lcom/reandroid/dex/header/Magic;->DEFAULT_BYTES:[B

    return-void

    nop

    :array_0
    .array-data 1
        0x64t
        0x65t
        0x78t
        0xat
    .end array-data
.end method

.method public constructor <init>()V
    .locals 1

    .line 29
    invoke-direct {p0}, Lcom/reandroid/dex/header/HeaderPiece;-><init>()V

    .line 30
    sget-object v0, Lcom/reandroid/dex/header/Magic;->DEFAULT_BYTES:[B

    invoke-virtual {v0}, [B->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    invoke-super {p0, v0}, Lcom/reandroid/dex/header/HeaderPiece;->set([B)V

    return-void
.end method


# virtual methods
.method public isDisableVerification()Z
    .locals 0

    .line 41
    iget-boolean p0, p0, Lcom/reandroid/dex/header/Magic;->disableVerification:Z

    return p0
.end method

.method public isValid()Z
    .locals 1

    .line 37
    invoke-virtual {p0}, Lcom/reandroid/dex/header/Magic;->getBytesInternal()[B

    move-result-object p0

    sget-object v0, Lcom/reandroid/dex/header/Magic;->DEFAULT_BYTES:[B

    invoke-static {p0, v0}, Lcom/reandroid/arsc/item/ByteArray;->equals([B[B)Z

    move-result p0

    return p0
.end method

.method public onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 49
    invoke-super {p0, p1}, Lcom/reandroid/dex/header/HeaderPiece;->onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    .line 50
    invoke-virtual {p0}, Lcom/reandroid/dex/header/Magic;->isDisableVerification()Z

    move-result p1

    if-nez p1, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/header/Magic;->isValid()Z

    move-result p1

    if-nez p1, :cond_0

    .line 51
    new-instance p1, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid dex magic: \'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 52
    invoke-virtual {p0}, Lcom/reandroid/dex/header/Magic;->getBytesInternal()[B

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/HexUtil;->toHexString([B)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "\', expecting \'"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-object v0, Lcom/reandroid/dex/header/Magic;->DEFAULT_BYTES:[B

    .line 53
    invoke-static {v0}, Lcom/reandroid/utils/HexUtil;->toHexString([B)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "\'"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_0
    return-void
.end method

.method public reset()V
    .locals 1

    .line 34
    sget-object v0, Lcom/reandroid/dex/header/Magic;->DEFAULT_BYTES:[B

    invoke-virtual {v0}, [B->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    invoke-super {p0, v0}, Lcom/reandroid/dex/header/HeaderPiece;->set([B)V

    return-void
.end method

.method public setDisableVerification(Z)V
    .locals 0

    .line 44
    iput-boolean p1, p0, Lcom/reandroid/dex/header/Magic;->disableVerification:Z

    return-void
.end method

.method public bridge synthetic toString()Ljava/lang/String;
    .locals 0

    .line 24
    invoke-super {p0}, Lcom/reandroid/dex/header/HeaderPiece;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
