.class public Lcom/reandroid/dex/dexopt/ProfileVersion;
.super Lcom/reandroid/arsc/item/BlockItem;
.source "ProfileVersion.java"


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

    .line 151
    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/dex/dexopt/ProfileVersion;->V015_S:I

    const v0, 0x303130

    .line 152
    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/dex/dexopt/ProfileVersion;->V010_P:I

    const v0, 0x393030

    .line 153
    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/dex/dexopt/ProfileVersion;->V009_O_MR1:I

    const v0, 0x353030

    .line 154
    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/dex/dexopt/ProfileVersion;->V005_O:I

    const v0, 0x313030

    .line 155
    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v1

    sput v1, Lcom/reandroid/dex/dexopt/ProfileVersion;->V001_N:I

    .line 156
    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/dex/dexopt/ProfileVersion;->METADATA_V001_N:I

    const v0, 0x323030

    .line 157
    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/dex/dexopt/ProfileVersion;->METADATA_V002:I

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x4

    .line 31
    invoke-direct {p0, v0}, Lcom/reandroid/arsc/item/BlockItem;-><init>(I)V

    return-void
.end method

.method public static isSupported(I)Z
    .locals 1

    .line 148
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

    .line 35
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileVersion;->getBytesInternal()[B

    move-result-object p0

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/reandroid/arsc/base/Block;->getInteger([BI)I

    move-result p0

    return p0
.end method

.method hasDeflatedBody()Z
    .locals 1

    .line 100
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileVersion;->get()I

    move-result p0

    .line 101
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

    .line 127
    new-instance v0, Lcom/reandroid/dex/dexopt/ProfileVersion$3;

    invoke-direct {v0, p0}, Lcom/reandroid/dex/dexopt/ProfileVersion$3;-><init>(Lcom/reandroid/dex/dexopt/ProfileVersion;)V

    return-object v0
.end method

.method public isMetadataV001()Lcom/reandroid/arsc/item/BooleanReference;
    .locals 1

    .line 112
    new-instance v0, Lcom/reandroid/dex/dexopt/ProfileVersion$2;

    invoke-direct {v0, p0}, Lcom/reandroid/dex/dexopt/ProfileVersion$2;-><init>(Lcom/reandroid/dex/dexopt/ProfileVersion;)V

    return-object v0
.end method

.method public name()Ljava/lang/String;
    .locals 2

    .line 44
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileVersion;->get()I

    move-result v0

    .line 45
    sget v1, Lcom/reandroid/dex/dexopt/ProfileVersion;->V015_S:I

    if-ne v0, v1, :cond_0

    .line 46
    const-string p0, "V015_S"

    return-object p0

    .line 48
    :cond_0
    sget v1, Lcom/reandroid/dex/dexopt/ProfileVersion;->V010_P:I

    if-ne v0, v1, :cond_1

    .line 49
    const-string p0, "V010_P"

    return-object p0

    .line 51
    :cond_1
    sget v1, Lcom/reandroid/dex/dexopt/ProfileVersion;->V009_O_MR1:I

    if-ne v0, v1, :cond_2

    .line 52
    const-string p0, "V009_O_MR1"

    return-object p0

    .line 54
    :cond_2
    sget v1, Lcom/reandroid/dex/dexopt/ProfileVersion;->V005_O:I

    if-ne v0, v1, :cond_3

    .line 55
    const-string p0, "V005_O"

    return-object p0

    .line 57
    :cond_3
    sget v1, Lcom/reandroid/dex/dexopt/ProfileVersion;->V001_N:I

    if-ne v0, v1, :cond_4

    const-class v1, Lcom/reandroid/dex/dexopt/ProfileDataFile;

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/dexopt/ProfileVersion;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_4

    .line 58
    const-string p0, "V001_N"

    return-object p0

    .line 60
    :cond_4
    sget v1, Lcom/reandroid/dex/dexopt/ProfileVersion;->METADATA_V001_N:I

    if-ne v0, v1, :cond_5

    const-class v1, Lcom/reandroid/dex/dexopt/ProfileMetadataFile;

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/dexopt/ProfileVersion;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_5

    .line 61
    const-string p0, "METADATA_V001_N"

    return-object p0

    .line 63
    :cond_5
    sget p0, Lcom/reandroid/dex/dexopt/ProfileVersion;->METADATA_V002:I

    if-ne v0, p0, :cond_6

    .line 64
    const-string p0, "METADATA_V002"

    return-object p0

    .line 66
    :cond_6
    invoke-static {v0}, Lcom/reandroid/utils/HexUtil;->toHex8(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public name(Ljava/lang/String;)V
    .locals 2

    .line 70
    const-string v0, "V015_S"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 71
    sget p1, Lcom/reandroid/dex/dexopt/ProfileVersion;->V015_S:I

    goto :goto_0

    .line 72
    :cond_0
    const-string v0, "V010_P"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 73
    sget p1, Lcom/reandroid/dex/dexopt/ProfileVersion;->V010_P:I

    goto :goto_0

    .line 74
    :cond_1
    const-string v0, "V009_O_MR1"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 75
    sget p1, Lcom/reandroid/dex/dexopt/ProfileVersion;->V009_O_MR1:I

    goto :goto_0

    .line 76
    :cond_2
    const-string v0, "V005_O"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 77
    sget p1, Lcom/reandroid/dex/dexopt/ProfileVersion;->V005_O:I

    goto :goto_0

    .line 78
    :cond_3
    const-string v0, "V001_N"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 79
    sget p1, Lcom/reandroid/dex/dexopt/ProfileVersion;->V001_N:I

    goto :goto_0

    .line 80
    :cond_4
    const-string v0, "METADATA_V001_N"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 81
    sget p1, Lcom/reandroid/dex/dexopt/ProfileVersion;->METADATA_V001_N:I

    goto :goto_0

    .line 82
    :cond_5
    const-string v0, "METADATA_V002"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 83
    sget p1, Lcom/reandroid/dex/dexopt/ProfileVersion;->METADATA_V002:I

    .line 87
    :goto_0
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dexopt/ProfileVersion;->set(I)V

    return-void

    .line 85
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

    .line 104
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

    .line 92
    invoke-super {p0, p1}, Lcom/reandroid/arsc/item/BlockItem;->onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    .line 93
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileVersion;->get()I

    move-result p1

    invoke-static {p1}, Lcom/reandroid/dex/dexopt/ProfileVersion;->isSupported(I)Z

    move-result p1

    if-eqz p1, :cond_0

    return-void

    .line 94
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

    .line 95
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

    .line 38
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileVersion;->getBytesInternal()[B

    move-result-object p0

    const/4 v0, 0x0

    invoke-static {p0, v0, p1}, Lcom/reandroid/arsc/base/Block;->putInteger([BII)V

    return-void
.end method

.method public set([B)V
    .locals 2

    .line 41
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileVersion;->getBytesInternal()[B

    move-result-object p0

    const/4 v0, 0x4

    const/4 v1, 0x0

    invoke-static {p1, v1, p0, v1, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 143
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileVersion;->name()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
