.class public Lcom/reandroid/dex/dexopt/ProfileMagic;
.super Lcom/reandroid/arsc/item/BlockItem;
.source "ProfileMagic.java"

# interfaces
.implements Lcom/reandroid/arsc/item/IntegerReference;


# static fields
.field public static final MAGIC_PROF:I

.field public static final MAGIC_PROFM:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const v0, 0x6f7270

    .line 73
    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/dex/dexopt/ProfileMagic;->MAGIC_PROF:I

    const v0, 0x6d7270

    .line 74
    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/dex/dexopt/ProfileMagic;->MAGIC_PROFM:I

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 34
    sget v0, Lcom/reandroid/dex/dexopt/ProfileMagic;->MAGIC_PROF:I

    invoke-direct {p0, v0}, Lcom/reandroid/dex/dexopt/ProfileMagic;-><init>(I)V

    return-void
.end method

.method public constructor <init>(I)V
    .locals 1

    const/4 v0, 0x4

    .line 30
    invoke-direct {p0, v0}, Lcom/reandroid/arsc/item/BlockItem;-><init>(I)V

    .line 31
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dexopt/ProfileMagic;->set(I)V

    return-void
.end method


# virtual methods
.method public get()I
    .locals 1

    .line 46
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileMagic;->getBytesInternal()[B

    move-result-object p0

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/reandroid/arsc/base/Block;->getInteger([BI)I

    move-result p0

    return p0
.end method

.method public isProf()Z
    .locals 1

    .line 38
    sget v0, Lcom/reandroid/dex/dexopt/ProfileMagic;->MAGIC_PROF:I

    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileMagic;->get()I

    move-result p0

    if-ne v0, p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isProfM()Z
    .locals 1

    .line 41
    sget v0, Lcom/reandroid/dex/dexopt/ProfileMagic;->MAGIC_PROFM:I

    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileMagic;->get()I

    move-result p0

    if-ne v0, p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 54
    invoke-super {p0, p1}, Lcom/reandroid/arsc/item/BlockItem;->onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    .line 55
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileMagic;->get()I

    move-result p1

    .line 56
    sget v0, Lcom/reandroid/dex/dexopt/ProfileMagic;->MAGIC_PROF:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ne p1, v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    const-class v3, Lcom/reandroid/dex/dexopt/ProfileDataFile;

    invoke-virtual {p0, v3}, Lcom/reandroid/dex/dexopt/ProfileMagic;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_1

    move v1, v2

    :cond_1
    if-eq v0, v1, :cond_2

    return-void

    .line 57
    :cond_2
    new-instance p0, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid magic: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lcom/reandroid/utils/HexUtil;->toHex8(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public set(I)V
    .locals 1

    .line 50
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileMagic;->getBytesInternal()[B

    move-result-object p0

    const/4 v0, 0x0

    invoke-static {p0, v0, p1}, Lcom/reandroid/arsc/base/Block;->putInteger([BII)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 63
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileMagic;->get()I

    move-result v0

    .line 64
    sget v1, Lcom/reandroid/dex/dexopt/ProfileMagic;->MAGIC_PROF:I

    if-ne v0, v1, :cond_0

    .line 65
    const-string p0, "pro\\0"

    return-object p0

    .line 67
    :cond_0
    sget v1, Lcom/reandroid/dex/dexopt/ProfileMagic;->MAGIC_PROFM:I

    if-ne v0, v1, :cond_1

    .line 68
    const-string p0, "prm\\0"

    return-object p0

    .line 70
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileMagic;->getBytesInternal()[B

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/HexUtil;->toHexString([B)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
