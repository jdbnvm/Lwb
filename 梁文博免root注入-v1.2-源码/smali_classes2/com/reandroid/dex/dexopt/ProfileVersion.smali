.class public Lcom/reandroid/dex/dexopt/ProfileVersion;
.super Lcom/reandroid/arsc/item/BlockItem;


# static fields
.field public static final METADATA_V001_N:I

.field public static final METADATA_V002:I

.field public static final V001_N:I

.field public static final V005_O:I

.field public static final V009_O_MR1:I

.field public static final V010_P:I

.field public static final V015_S:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const v0, 0x353130

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/dex/dexopt/ProfileVersion;->V015_S:I

    const v0, 0x303130

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/dex/dexopt/ProfileVersion;->V010_P:I

    const v0, 0x393030

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/dex/dexopt/ProfileVersion;->V009_O_MR1:I

    const v0, 0x353030

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/dex/dexopt/ProfileVersion;->V005_O:I

    const v0, 0x313030

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v1

    sput v1, Lcom/reandroid/dex/dexopt/ProfileVersion;->V001_N:I

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/dex/dexopt/ProfileVersion;->METADATA_V001_N:I

    const v0, 0x323030

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/dex/dexopt/ProfileVersion;->METADATA_V002:I

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x4

    invoke-direct {p0, v0}, Lcom/reandroid/arsc/item/BlockItem;-><init>(I)V

    return-void
.end method

.method public static isSupported(I)Z
    .locals 1

    sget v0, Lcom/reandroid/dex/dexopt/ProfileVersion;->V010_P:I

    if-eq p0, v0, :cond_0

    sget v0, Lcom/reandroid/dex/dexopt/ProfileVersion;->METADATA_V002:I

    if-eq p0, v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method


# virtual methods
.method public get()I
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileVersion;->getBytesInternal()[B

    move-result-object p0

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/reandroid/arsc/base/Block;->getInteger([BI)I

    move-result p0

    return p0
.end method

.method hasDeflatedBody()Z
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileVersion;->get()I

    move-result p0

    sget v0, Lcom/reandroid/dex/dexopt/ProfileVersion;->V010_P:I

    if-eq p0, v0, :cond_0

    sget v0, Lcom/reandroid/dex/dexopt/ProfileVersion;->METADATA_V001_N:I

    if-eq p0, v0, :cond_0

    sget v0, Lcom/reandroid/dex/dexopt/ProfileVersion;->METADATA_V002:I

    if-eq p0, v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public isDeflatedBody()Lcom/reandroid/arsc/item/BooleanReference;
    .locals 1

    new-instance v0, Lcom/reandroid/dex/dexopt/ProfileVersion$3;

    invoke-direct {v0, p0}, Lcom/reandroid/dex/dexopt/ProfileVersion$3;-><init>(Lcom/reandroid/dex/dexopt/ProfileVersion;)V

    return-object v0
.end method

.method public isMetadataV001()Lcom/reandroid/arsc/item/BooleanReference;
    .locals 1

    new-instance v0, Lcom/reandroid/dex/dexopt/ProfileVersion$2;

    invoke-direct {v0, p0}, Lcom/reandroid/dex/dexopt/ProfileVersion$2;-><init>(Lcom/reandroid/dex/dexopt/ProfileVersion;)V

    return-object v0
.end method

.method public name()Ljava/lang/String;
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileVersion;->get()I

    move-result v0

    sget v1, Lcom/reandroid/dex/dexopt/ProfileVersion;->V015_S:I

    if-ne v0, v1, :cond_0

    const-string p0, "V015_S"

    return-object p0

    :cond_0
    sget v1, Lcom/reandroid/dex/dexopt/ProfileVersion;->V010_P:I

    if-ne v0, v1, :cond_1

    const-string p0, "V010_P"

    return-object p0

    :cond_1
    sget v1, Lcom/reandroid/dex/dexopt/ProfileVersion;->V009_O_MR1:I

    if-ne v0, v1, :cond_2

    const-string p0, "V009_O_MR1"

    return-object p0

    :cond_2
    sget v1, Lcom/reandroid/dex/dexopt/ProfileVersion;->V005_O:I

    if-ne v0, v1, :cond_3

    const-string p0, "V005_O"

    return-object p0

    :cond_3
    sget v1, Lcom/reandroid/dex/dexopt/ProfileVersion;->V001_N:I

    if-ne v0, v1, :cond_4

    const-class v1, Lcom/reandroid/dex/dexopt/ProfileDataFile;

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/dexopt/ProfileVersion;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_4

    const-string p0, "V001_N"

    return-object p0

    :cond_4
    sget v1, Lcom/reandroid/dex/dexopt/ProfileVersion;->METADATA_V001_N:I

    if-ne v0, v1, :cond_5

    const-class v1, Lcom/reandroid/dex/dexopt/ProfileMetadataFile;

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/dexopt/ProfileVersion;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_5

    const-string p0, "METADATA_V001_N"

    return-object p0

    :cond_5
    sget p0, Lcom/reandroid/dex/dexopt/ProfileVersion;->METADATA_V002:I

    if-ne v0, p0, :cond_6

    const-string p0, "METADATA_V002"

    return-object p0

    :cond_6
    invoke-static {v0}, Lcom/reandroid/utils/HexUtil;->toHex8(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public name(Ljava/lang/String;)V
    .locals 2

    const-string v0, "V015_S"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    sget p1, Lcom/reandroid/dex/dexopt/ProfileVersion;->V015_S:I

    goto :goto_0

    :cond_0
    const-string v0, "V010_P"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    sget p1, Lcom/reandroid/dex/dexopt/ProfileVersion;->V010_P:I

    goto :goto_0

    :cond_1
    const-string v0, "V009_O_MR1"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    sget p1, Lcom/reandroid/dex/dexopt/ProfileVersion;->V009_O_MR1:I

    goto :goto_0

    :cond_2
    const-string v0, "V005_O"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    sget p1, Lcom/reandroid/dex/dexopt/ProfileVersion;->V005_O:I

    goto :goto_0

    :cond_3
    const-string v0, "V001_N"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    sget p1, Lcom/reandroid/dex/dexopt/ProfileVersion;->V001_N:I

    goto :goto_0

    :cond_4
    const-string v0, "METADATA_V001_N"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    sget p1, Lcom/reandroid/dex/dexopt/ProfileVersion;->METADATA_V001_N:I

    goto :goto_0

    :cond_5
    const-string v0, "METADATA_V002"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    sget p1, Lcom/reandroid/dex/dexopt/ProfileVersion;->METADATA_V002:I

    :goto_0
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dexopt/ProfileVersion;->set(I)V

    return-void

    :cond_6
    new-instance p0, Ljava/lang/RuntimeException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unknown version name: \'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\'"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public newBodySize()Lcom/reandroid/arsc/item/IntegerItem;
    .locals 1

    new-instance v0, Lcom/reandroid/dex/dexopt/ProfileVersion$1;

    invoke-direct {v0, p0}, Lcom/reandroid/dex/dexopt/ProfileVersion$1;-><init>(Lcom/reandroid/dex/dexopt/ProfileVersion;)V

    return-object v0
.end method

.method public onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-super {p0, p1}, Lcom/reandroid/arsc/item/BlockItem;->onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileVersion;->get()I

    move-result p1

    invoke-static {p1}, Lcom/reandroid/dex/dexopt/ProfileVersion;->isSupported(I)Z

    move-result p1

    if-eqz p1, :cond_0

    return-void

    :cond_0
    new-instance p1, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unsupported version: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileVersion;->get()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileVersion;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ")"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public set(I)V
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileVersion;->getBytesInternal()[B

    move-result-object p0

    const/4 v0, 0x0

    invoke-static {p0, v0, p1}, Lcom/reandroid/arsc/base/Block;->putInteger([BII)V

    return-void
.end method

.method public set([B)V
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileVersion;->getBytesInternal()[B

    move-result-object p0

    const/4 v0, 0x4

    const/4 v1, 0x0

    invoke-static {p1, v1, p0, v1, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileVersion;->name()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
