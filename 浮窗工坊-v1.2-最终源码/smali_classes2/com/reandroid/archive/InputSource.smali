.class public abstract Lcom/reandroid/archive/InputSource;
.super Ljava/lang/Object;
.source "InputSource.java"


# static fields
.field public static final ALIAS_COMPARATOR:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "-",
            "Lcom/reandroid/archive/InputSource;",
            ">;"
        }
    .end annotation
.end field

.field private static final ANDROID_MANIFEST:Ljava/lang/String;

.field private static final ASSETS:Ljava/lang/String; = "assets"

.field private static final LAST_ORDER:I = 0xa

.field private static final LIB:Ljava/lang/String; = "lib"

.field private static final META_INF:Ljava/lang/String; = "meta-inf"

.field private static final ORDER_android_manifest:I = 0x0

.field private static final ORDER_assets:I = 0x6

.field private static final ORDER_classes:I = 0x3

.field private static final ORDER_lib:I = 0x4

.field private static final ORDER_meta_inf:I = 0x2

.field private static final ORDER_res:I = 0x5

.field private static final ORDER_resources:I = 0x1

.field private static final RES:Ljava/lang/String; = "res"

.field private static final RESOURCES:Ljava/lang/String;


# instance fields
.field private alias:Ljava/lang/String;

.field private mCrc:J

.field private mLength:J

.field private method:I

.field private final name:Ljava/lang/String;

.field private sort:I

.field private splitAlias:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 289
    new-instance v0, Lcom/reandroid/archive/InputSource$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/reandroid/archive/InputSource$$ExternalSyntheticLambda0;-><init>()V

    sput-object v0, Lcom/reandroid/archive/InputSource;->ALIAS_COMPARATOR:Ljava/util/Comparator;

    .line 291
    sget-object v0, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->FILE_NAME:Ljava/lang/String;

    invoke-static {v0}, Lcom/reandroid/utils/StringsUtil;->toLowercase(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/archive/InputSource;->ANDROID_MANIFEST:Ljava/lang/String;

    .line 292
    sget-object v0, Lcom/reandroid/arsc/chunk/TableBlock;->FILE_NAME:Ljava/lang/String;

    invoke-static {v0}, Lcom/reandroid/utils/StringsUtil;->toLowercase(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/archive/InputSource;->RESOURCES:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    sget v0, Lcom/reandroid/archive/Archive;->DEFLATED:I

    iput v0, p0, Lcom/reandroid/archive/InputSource;->method:I

    const/4 v0, -0x1

    .line 35
    iput v0, p0, Lcom/reandroid/archive/InputSource;->sort:I

    .line 39
    iput-object p1, p0, Lcom/reandroid/archive/InputSource;->name:Ljava/lang/String;

    .line 40
    invoke-static {p1}, Lcom/reandroid/archive/ArchiveUtil;->sanitizePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/reandroid/archive/InputSource;->alias:Ljava/lang/String;

    return-void
.end method

.method private calculateCrc()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 178
    new-instance v0, Lcom/reandroid/utils/Crc32OutputStream;

    invoke-direct {v0}, Lcom/reandroid/utils/Crc32OutputStream;-><init>()V

    .line 179
    invoke-virtual {p0, v0}, Lcom/reandroid/archive/InputSource;->write(Ljava/io/OutputStream;)J

    .line 180
    invoke-virtual {v0}, Lcom/reandroid/utils/Crc32OutputStream;->getValue()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/reandroid/archive/InputSource;->mCrc:J

    .line 181
    invoke-virtual {v0}, Lcom/reandroid/utils/Crc32OutputStream;->getLength()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/reandroid/archive/InputSource;->mLength:J

    return-void
.end method

.method private static compareAlias(Lcom/reandroid/archive/InputSource;Lcom/reandroid/archive/InputSource;)I
    .locals 2

    .line 253
    invoke-direct {p0}, Lcom/reandroid/archive/InputSource;->getSplitAlias()[Ljava/lang/String;

    move-result-object p0

    .line 254
    invoke-direct {p1}, Lcom/reandroid/archive/InputSource;->getSplitAlias()[Ljava/lang/String;

    move-result-object p1

    .line 255
    invoke-static {p0}, Lcom/reandroid/archive/InputSource;->getSortOrder([Ljava/lang/String;)I

    move-result v0

    .line 256
    invoke-static {p1}, Lcom/reandroid/archive/InputSource;->getSortOrder([Ljava/lang/String;)I

    move-result v1

    if-eq v0, v1, :cond_0

    .line 258
    invoke-static {v0, v1}, Lcom/reandroid/utils/CompareUtil;->compare(II)I

    move-result p0

    return p0

    :cond_0
    const/4 v1, 0x3

    if-ne v0, v1, :cond_1

    const/4 v0, 0x0

    .line 261
    aget-object p0, p0, v0

    aget-object p1, p1, v0

    invoke-static {p0, p1}, Lcom/reandroid/archive/InputSource;->compareDex(Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0

    .line 263
    :cond_1
    invoke-static {p0, p1}, Lcom/reandroid/utils/StringsUtil;->compare([Ljava/lang/String;[Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public static compareDex(Ljava/lang/String;Ljava/lang/String;)I
    .locals 0

    .line 204
    invoke-static {p0}, Lcom/reandroid/archive/InputSource;->getDexNumber(Ljava/lang/String;)I

    move-result p0

    .line 205
    invoke-static {p1}, Lcom/reandroid/archive/InputSource;->getDexNumber(Ljava/lang/String;)I

    move-result p1

    if-ne p0, p1, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    if-gez p0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    if-gez p1, :cond_2

    const/4 p0, -0x1

    return p0

    .line 215
    :cond_2
    invoke-static {p0, p1}, Ljava/lang/Integer;->compare(II)I

    move-result p0

    return p0
.end method

.method static compareSortOrAlias(Lcom/reandroid/archive/InputSource;Lcom/reandroid/archive/InputSource;)I
    .locals 4

    if-ne p0, p1, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 v0, 0x1

    if-nez p0, :cond_1

    return v0

    :cond_1
    const/4 v1, -0x1

    if-nez p1, :cond_2

    return v1

    .line 275
    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/archive/InputSource;->getSort()I

    move-result v2

    .line 276
    invoke-virtual {p0}, Lcom/reandroid/archive/InputSource;->getSort()I

    move-result v3

    if-ne v2, v1, :cond_3

    if-ne v3, v1, :cond_3

    .line 278
    invoke-static {p0, p1}, Lcom/reandroid/archive/InputSource;->compareAlias(Lcom/reandroid/archive/InputSource;Lcom/reandroid/archive/InputSource;)I

    move-result p0

    return p0

    :cond_3
    if-ne v2, v1, :cond_4

    return v0

    :cond_4
    if-ne v3, v1, :cond_5

    return v1

    .line 286
    :cond_5
    invoke-static {v2, v3}, Ljava/lang/Integer;->compare(II)I

    move-result p0

    return p0
.end method

.method public static getDexNumber(Ljava/lang/String;)I
    .locals 4

    .line 185
    const-string v0, "classes.dex"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 190
    :cond_0
    const-string v0, "classes"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, -0x1

    if-eqz v1, :cond_1

    const-string v1, ".dex"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 193
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    sub-int/2addr v3, v1

    invoke-virtual {p0, v0, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 195
    :try_start_0
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    if-lez p0, :cond_1

    return p0

    :catch_0
    :cond_1
    return v2
.end method

.method private static getSortOrder([Ljava/lang/String;)I
    .locals 4

    .line 218
    array-length v0, p0

    const/16 v1, 0xa

    if-nez v0, :cond_0

    return v1

    :cond_0
    const/4 v2, 0x0

    .line 222
    aget-object p0, p0, v2

    .line 223
    invoke-static {p0}, Lcom/reandroid/utils/StringsUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    return v1

    :cond_1
    const/4 v3, 0x1

    if-eq v0, v3, :cond_6

    .line 227
    const-string v0, "meta-inf"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 p0, 0x2

    return p0

    .line 230
    :cond_2
    const-string v0, "lib"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const/4 p0, 0x4

    return p0

    .line 233
    :cond_3
    const-string v0, "res"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    const/4 p0, 0x5

    return p0

    .line 236
    :cond_4
    const-string v0, "assets"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_5

    const/4 p0, 0x6

    return p0

    :cond_5
    return v1

    .line 241
    :cond_6
    sget-object v0, Lcom/reandroid/archive/InputSource;->ANDROID_MANIFEST:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    return v2

    .line 244
    :cond_7
    sget-object v0, Lcom/reandroid/archive/InputSource;->RESOURCES:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    return v3

    .line 247
    :cond_8
    const-string v0, "classes"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_9

    const-string v0, ".dex"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_9

    const/4 p0, 0x3

    return p0

    :cond_9
    return v1
.end method

.method private getSplitAlias()[Ljava/lang/String;
    .locals 2

    .line 105
    iget-object v0, p0, Lcom/reandroid/archive/InputSource;->splitAlias:[Ljava/lang/String;

    if-nez v0, :cond_0

    .line 106
    invoke-virtual {p0}, Lcom/reandroid/archive/InputSource;->getAlias()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/utils/StringsUtil;->toLowercase(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x2f

    .line 107
    invoke-static {v0, v1}, Lcom/reandroid/utils/StringsUtil;->split(Ljava/lang/String;C)[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/reandroid/archive/InputSource;->splitAlias:[Ljava/lang/String;

    :cond_0
    return-object v0
.end method

.method private write(Ljava/io/OutputStream;Ljava/io/InputStream;)J
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const v0, 0xfa000

    .line 133
    new-array v0, v0, [B

    const-wide/16 v1, 0x0

    .line 135
    :goto_0
    invoke-virtual {p2, v0}, Ljava/io/InputStream;->read([B)I

    move-result v3

    if-lez v3, :cond_0

    const/4 v4, 0x0

    .line 136
    invoke-virtual {p1, v0, v4, v3}, Ljava/io/OutputStream;->write([BII)V

    int-to-long v3, v3

    add-long/2addr v1, v3

    goto :goto_0

    .line 139
    :cond_0
    invoke-virtual {p0, p2}, Lcom/reandroid/archive/InputSource;->close(Ljava/io/InputStream;)V

    return-wide v1
.end method


# virtual methods
.method public close(Ljava/io/InputStream;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 112
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    return-void
.end method

.method public copyAttributes(Lcom/reandroid/archive/InputSource;)V
    .locals 1

    if-eqz p1, :cond_0

    if-eq p1, p0, :cond_0

    .line 60
    invoke-virtual {p1}, Lcom/reandroid/archive/InputSource;->getSort()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/archive/InputSource;->setSort(I)V

    .line 61
    invoke-virtual {p1}, Lcom/reandroid/archive/InputSource;->getMethod()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/archive/InputSource;->setMethod(I)V

    .line 62
    invoke-virtual {p1}, Lcom/reandroid/archive/InputSource;->getAlias()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/archive/InputSource;->setAlias(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public disposeInputSource()V
    .locals 0

    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 1

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    return p0

    .line 163
    :cond_0
    instance-of v0, p1, Lcom/reandroid/archive/InputSource;

    if-nez v0, :cond_1

    const/4 p0, 0x0

    return p0

    .line 166
    :cond_1
    check-cast p1, Lcom/reandroid/archive/InputSource;

    .line 167
    invoke-virtual {p0}, Lcom/reandroid/archive/InputSource;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/archive/InputSource;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public getAlias()Ljava/lang/String;
    .locals 1

    .line 83
    iget-object v0, p0, Lcom/reandroid/archive/InputSource;->alias:Ljava/lang/String;

    if-eqz v0, :cond_0

    return-object v0

    .line 86
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/archive/InputSource;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getBytes(I)[B
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 44
    invoke-virtual {p0}, Lcom/reandroid/archive/InputSource;->openStream()Ljava/io/InputStream;

    move-result-object v0

    .line 45
    new-array v1, p1, [B

    const/4 v2, 0x0

    .line 46
    invoke-virtual {v0, v1, v2, p1}, Ljava/io/InputStream;->read([BII)I

    .line 47
    invoke-virtual {p0, v0}, Lcom/reandroid/archive/InputSource;->close(Ljava/io/InputStream;)V

    return-object v1
.end method

.method public getCrc()J
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 152
    iget-wide v0, p0, Lcom/reandroid/archive/InputSource;->mCrc:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    .line 153
    invoke-direct {p0}, Lcom/reandroid/archive/InputSource;->calculateCrc()V

    .line 155
    :cond_0
    iget-wide v0, p0, Lcom/reandroid/archive/InputSource;->mCrc:J

    return-wide v0
.end method

.method public getExtension()Ljava/lang/String;
    .locals 0

    .line 102
    invoke-virtual {p0}, Lcom/reandroid/archive/InputSource;->getAlias()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/io/FileUtil;->getExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getLength()J
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 146
    iget-wide v0, p0, Lcom/reandroid/archive/InputSource;->mLength:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    .line 147
    invoke-direct {p0}, Lcom/reandroid/archive/InputSource;->calculateCrc()V

    .line 149
    :cond_0
    iget-wide v0, p0, Lcom/reandroid/archive/InputSource;->mLength:J

    return-wide v0
.end method

.method public getMethod()I
    .locals 0

    .line 76
    iget p0, p0, Lcom/reandroid/archive/InputSource;->method:I

    return p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    .line 143
    iget-object p0, p0, Lcom/reandroid/archive/InputSource;->name:Ljava/lang/String;

    return-object p0
.end method

.method public getParentPath()Ljava/lang/String;
    .locals 0

    .line 99
    invoke-virtual {p0}, Lcom/reandroid/archive/InputSource;->getAlias()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/io/FileUtil;->getParent(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getSimpleName()Ljava/lang/String;
    .locals 0

    .line 93
    invoke-virtual {p0}, Lcom/reandroid/archive/InputSource;->getAlias()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/io/FileUtil;->getFileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getSimpleNameWoExtension()Ljava/lang/String;
    .locals 0

    .line 96
    invoke-virtual {p0}, Lcom/reandroid/archive/InputSource;->getAlias()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/io/FileUtil;->getNameWoExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getSort()I
    .locals 0

    .line 53
    iget p0, p0, Lcom/reandroid/archive/InputSource;->sort:I

    return p0
.end method

.method public hashCode()I
    .locals 0

    .line 171
    invoke-virtual {p0}, Lcom/reandroid/archive/InputSource;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result p0

    return p0
.end method

.method public isUncompressed()Z
    .locals 1

    .line 66
    invoke-virtual {p0}, Lcom/reandroid/archive/InputSource;->getMethod()I

    move-result p0

    sget v0, Lcom/reandroid/archive/Archive;->DEFLATED:I

    if-eq p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public abstract openStream()Ljava/io/InputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public setAlias(Ljava/lang/String;)V
    .locals 0

    .line 89
    iput-object p1, p0, Lcom/reandroid/archive/InputSource;->alias:Ljava/lang/String;

    const/4 p1, 0x0

    .line 90
    iput-object p1, p0, Lcom/reandroid/archive/InputSource;->splitAlias:[Ljava/lang/String;

    return-void
.end method

.method public setMethod(I)V
    .locals 0

    .line 79
    iput p1, p0, Lcom/reandroid/archive/InputSource;->method:I

    return-void
.end method

.method public setSort(I)V
    .locals 0

    .line 56
    iput p1, p0, Lcom/reandroid/archive/InputSource;->sort:I

    return-void
.end method

.method public setUncompressed(Z)V
    .locals 0

    if-eqz p1, :cond_0

    .line 70
    sget p1, Lcom/reandroid/archive/Archive;->STORED:I

    iput p1, p0, Lcom/reandroid/archive/InputSource;->method:I

    return-void

    .line 72
    :cond_0
    sget p1, Lcom/reandroid/archive/Archive;->DEFLATED:I

    iput p1, p0, Lcom/reandroid/archive/InputSource;->method:I

    return-void
.end method

.method public toFile(Ljava/io/File;)Ljava/io/File;
    .locals 2

    .line 115
    invoke-virtual {p0}, Lcom/reandroid/archive/InputSource;->getAlias()Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x2f

    .line 116
    sget-char v1, Ljava/io/File;->separatorChar:C

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    .line 117
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1, p0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 175
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ": "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/archive/InputSource;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public write(Ljava/io/OutputStream;)J
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 129
    invoke-virtual {p0}, Lcom/reandroid/archive/InputSource;->openStream()Ljava/io/InputStream;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/reandroid/archive/InputSource;->write(Ljava/io/OutputStream;Ljava/io/InputStream;)J

    move-result-wide p0

    return-wide p0
.end method

.method public write(Ljava/io/File;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 120
    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    .line 121
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    .line 122
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 124
    :cond_0
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 125
    invoke-virtual {p0, v0}, Lcom/reandroid/archive/InputSource;->write(Ljava/io/OutputStream;)J

    .line 126
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    return-void
.end method
