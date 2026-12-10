.class public Lcom/reandroid/archive/ArchiveInfo;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/reandroid/archive/writer/HeaderInterceptor;
.implements Lcom/reandroid/json/JSONConvert;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/reandroid/archive/writer/HeaderInterceptor;",
        "Lcom/reandroid/json/JSONConvert<",
        "Lcom/reandroid/json/JSONObject;",
        ">;"
    }
.end annotation


# static fields
.field public static final JSON_FILE:Ljava/lang/String;

.field public static final NAME_cehVersionMadeBy:Ljava/lang/String;

.field public static final NAME_dosTime:Ljava/lang/String;

.field public static final NAME_lfhVersionMadeBy:Ljava/lang/String;

.field public static final NAME_platform:Ljava/lang/String;

.field public static final NAME_versionExtract:Ljava/lang/String;


# instance fields
.field private cehVersionMadeBy:I

.field private dosTime:J

.field private lfhVersionMadeBy:I

.field private versionExtract:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-string v0, "archive-info.json"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/archive/ArchiveInfo;->JSON_FILE:Ljava/lang/String;

    const-string v0, "dos_time"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/archive/ArchiveInfo;->NAME_dosTime:Ljava/lang/String;

    const-string v0, "ceh_version_made_by"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/archive/ArchiveInfo;->NAME_cehVersionMadeBy:Ljava/lang/String;

    const-string v0, "lfh_version_made_by"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/archive/ArchiveInfo;->NAME_lfhVersionMadeBy:Ljava/lang/String;

    const-string v0, "version_extract"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/archive/ArchiveInfo;->NAME_versionExtract:Ljava/lang/String;

    const-string v0, "platform"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/archive/ArchiveInfo;->NAME_platform:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static apk()Lcom/reandroid/archive/ArchiveInfo;
    .locals 3

    new-instance v0, Lcom/reandroid/archive/ArchiveInfo;

    invoke-direct {v0}, Lcom/reandroid/archive/ArchiveInfo;-><init>()V

    const-wide/32 v1, 0x2210821

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/archive/ArchiveInfo;->setDosTime(J)V

    const/16 v1, 0x300

    invoke-virtual {v0, v1}, Lcom/reandroid/archive/ArchiveInfo;->setCehVersionMadeBy(I)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/reandroid/archive/ArchiveInfo;->setLfhVersionMadeBy(I)V

    invoke-virtual {v0, v1}, Lcom/reandroid/archive/ArchiveInfo;->setVersionExtract(I)V

    return-object v0
.end method

.method public static build(Lcom/reandroid/archive/io/ArchiveFileEntrySource;)Lcom/reandroid/archive/ArchiveInfo;
    .locals 3

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/archive/io/ArchiveFileEntrySource;->getArchiveEntry()Lcom/reandroid/archive/ArchiveEntry;

    move-result-object p0

    new-instance v0, Lcom/reandroid/archive/ArchiveInfo;

    invoke-direct {v0}, Lcom/reandroid/archive/ArchiveInfo;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/archive/ArchiveEntry;->getDosTime()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/archive/ArchiveInfo;->setDosTime(J)V

    invoke-virtual {p0}, Lcom/reandroid/archive/ArchiveEntry;->getCentralEntryHeader()Lcom/reandroid/archive/block/CentralEntryHeader;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/archive/block/CentralEntryHeader;->getVersionMadeBy()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/reandroid/archive/ArchiveInfo;->setCehVersionMadeBy(I)V

    invoke-virtual {p0}, Lcom/reandroid/archive/ArchiveEntry;->getLocalFileHeader()Lcom/reandroid/archive/block/LocalFileHeader;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/archive/block/LocalFileHeader;->getVersionMadeBy()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/reandroid/archive/ArchiveInfo;->setLfhVersionMadeBy(I)V

    invoke-virtual {p0}, Lcom/reandroid/archive/ArchiveEntry;->getCentralEntryHeader()Lcom/reandroid/archive/block/CentralEntryHeader;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/archive/block/CentralEntryHeader;->getVersionExtract()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/reandroid/archive/ArchiveInfo;->setVersionExtract(I)V

    return-object v0
.end method

.method public static build(Ljava/util/Iterator;)Lcom/reandroid/archive/ArchiveInfo;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/archive/InputSource;",
            ">;)",
            "Lcom/reandroid/archive/ArchiveInfo;"
        }
    .end annotation

    invoke-static {p0}, Lcom/reandroid/archive/ArchiveInfo;->pick(Ljava/util/Iterator;)Lcom/reandroid/archive/io/ArchiveFileEntrySource;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/archive/ArchiveInfo;->build(Lcom/reandroid/archive/io/ArchiveFileEntrySource;)Lcom/reandroid/archive/ArchiveInfo;

    move-result-object p0

    return-object p0
.end method

.method public static build([Lcom/reandroid/archive/InputSource;)Lcom/reandroid/archive/ArchiveInfo;
    .locals 0

    invoke-static {p0}, Lcom/reandroid/archive/ArchiveInfo;->pick([Lcom/reandroid/archive/InputSource;)Lcom/reandroid/archive/io/ArchiveFileEntrySource;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/archive/ArchiveInfo;->build(Lcom/reandroid/archive/io/ArchiveFileEntrySource;)Lcom/reandroid/archive/ArchiveInfo;

    move-result-object p0

    return-object p0
.end method

.method private static pick(Ljava/util/Iterator;)Lcom/reandroid/archive/io/ArchiveFileEntrySource;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/archive/InputSource;",
            ">;)",
            "Lcom/reandroid/archive/io/ArchiveFileEntrySource;"
        }
    .end annotation

    const/4 v0, 0x0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/archive/InputSource;

    instance-of v2, v1, Lcom/reandroid/archive/io/ArchiveFileEntrySource;

    if-eqz v2, :cond_0

    move-object v0, v1

    check-cast v0, Lcom/reandroid/archive/io/ArchiveFileEntrySource;

    invoke-virtual {v1}, Lcom/reandroid/archive/InputSource;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "META-INF/"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    :cond_1
    return-object v0
.end method

.method private static pick([Lcom/reandroid/archive/InputSource;)Lcom/reandroid/archive/io/ArchiveFileEntrySource;
    .locals 5

    array-length v0, p0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_1

    aget-object v3, p0, v2

    instance-of v4, v3, Lcom/reandroid/archive/io/ArchiveFileEntrySource;

    if-eqz v4, :cond_0

    move-object v1, v3

    check-cast v1, Lcom/reandroid/archive/io/ArchiveFileEntrySource;

    invoke-virtual {v3}, Lcom/reandroid/archive/InputSource;->getName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "META-INF/"

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_0

    return-object v1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-object v1
.end method

.method public static readJson(Ljava/io/File;)Lcom/reandroid/archive/ArchiveInfo;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-nez v0, :cond_0

    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/reandroid/archive/ArchiveInfo;->JSON_FILE:Ljava/lang/String;

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object p0, v0

    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-nez v0, :cond_1

    const/4 p0, 0x0

    return-object p0

    :cond_1
    new-instance v0, Lcom/reandroid/archive/ArchiveInfo;

    invoke-direct {v0}, Lcom/reandroid/archive/ArchiveInfo;-><init>()V

    new-instance v1, Lcom/reandroid/json/JSONObject;

    invoke-direct {v1, p0}, Lcom/reandroid/json/JSONObject;-><init>(Ljava/io/File;)V

    invoke-virtual {v0, v1}, Lcom/reandroid/archive/ArchiveInfo;->fromJson(Lcom/reandroid/json/JSONObject;)V

    return-object v0
.end method

.method public static zip()Lcom/reandroid/archive/ArchiveInfo;
    .locals 3

    new-instance v0, Lcom/reandroid/archive/ArchiveInfo;

    invoke-direct {v0}, Lcom/reandroid/archive/ArchiveInfo;-><init>()V

    const-wide/32 v1, 0x210000

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/archive/ArchiveInfo;->setDosTime(J)V

    const/16 v1, 0x14

    invoke-virtual {v0, v1}, Lcom/reandroid/archive/ArchiveInfo;->setCehVersionMadeBy(I)V

    invoke-virtual {v0, v1}, Lcom/reandroid/archive/ArchiveInfo;->setLfhVersionMadeBy(I)V

    invoke-virtual {v0, v1}, Lcom/reandroid/archive/ArchiveInfo;->setVersionExtract(I)V

    return-object v0
.end method


# virtual methods
.method public bridge synthetic fromJson(Lcom/reandroid/json/JSONItem;)V
    .locals 0

    check-cast p1, Lcom/reandroid/json/JSONObject;

    invoke-virtual {p0, p1}, Lcom/reandroid/archive/ArchiveInfo;->fromJson(Lcom/reandroid/json/JSONObject;)V

    return-void
.end method

.method public fromJson(Lcom/reandroid/json/JSONObject;)V
    .locals 3

    sget-object v0, Lcom/reandroid/archive/ArchiveInfo;->NAME_dosTime:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/reandroid/archive/ArchiveInfo;->getDosTime()J

    move-result-wide v1

    invoke-virtual {p1, v0, v1, v2}, Lcom/reandroid/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/archive/ArchiveInfo;->setDosTime(J)V

    sget-object v0, Lcom/reandroid/archive/ArchiveInfo;->NAME_cehVersionMadeBy:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/reandroid/archive/ArchiveInfo;->getCehVersionMadeBy()I

    move-result v1

    invoke-virtual {p1, v0, v1}, Lcom/reandroid/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/archive/ArchiveInfo;->setCehVersionMadeBy(I)V

    sget-object v0, Lcom/reandroid/archive/ArchiveInfo;->NAME_lfhVersionMadeBy:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/reandroid/archive/ArchiveInfo;->getLfhVersionMadeBy()I

    move-result v1

    invoke-virtual {p1, v0, v1}, Lcom/reandroid/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/archive/ArchiveInfo;->setLfhVersionMadeBy(I)V

    sget-object v0, Lcom/reandroid/archive/ArchiveInfo;->NAME_versionExtract:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/reandroid/archive/ArchiveInfo;->getVersionExtract()I

    move-result v1

    invoke-virtual {p1, v0, v1}, Lcom/reandroid/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/archive/ArchiveInfo;->setVersionExtract(I)V

    return-void
.end method

.method public getCehVersionMadeBy()I
    .locals 0

    iget p0, p0, Lcom/reandroid/archive/ArchiveInfo;->cehVersionMadeBy:I

    return p0
.end method

.method public getDosTime()J
    .locals 2

    iget-wide v0, p0, Lcom/reandroid/archive/ArchiveInfo;->dosTime:J

    return-wide v0
.end method

.method public getLfhVersionMadeBy()I
    .locals 0

    iget p0, p0, Lcom/reandroid/archive/ArchiveInfo;->lfhVersionMadeBy:I

    return p0
.end method

.method public getVersionExtract()I
    .locals 0

    iget p0, p0, Lcom/reandroid/archive/ArchiveInfo;->versionExtract:I

    return p0
.end method

.method public onWriteCeh(Lcom/reandroid/archive/block/CentralEntryHeader;)V
    .locals 4

    invoke-virtual {p0}, Lcom/reandroid/archive/ArchiveInfo;->getDosTime()J

    move-result-wide v0

    const-wide/16 v2, -0x1

    cmp-long v2, v0, v2

    if-eqz v2, :cond_0

    invoke-virtual {p1, v0, v1}, Lcom/reandroid/archive/block/CentralEntryHeader;->setDosTime(J)V

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/archive/ArchiveInfo;->getCehVersionMadeBy()I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_1

    invoke-virtual {p1, v0}, Lcom/reandroid/archive/block/CentralEntryHeader;->setVersionMadeBy(I)V

    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/archive/ArchiveInfo;->getVersionExtract()I

    move-result p0

    if-eq p0, v1, :cond_2

    invoke-virtual {p1, p0}, Lcom/reandroid/archive/block/CentralEntryHeader;->setVersionExtract(I)V

    :cond_2
    return-void
.end method

.method public onWriteDD(Lcom/reandroid/archive/block/DataDescriptor;)V
    .locals 0

    return-void
.end method

.method public onWriteLfh(Lcom/reandroid/archive/block/LocalFileHeader;)V
    .locals 4

    invoke-virtual {p0}, Lcom/reandroid/archive/ArchiveInfo;->getDosTime()J

    move-result-wide v0

    const-wide/16 v2, -0x1

    cmp-long v2, v0, v2

    if-eqz v2, :cond_0

    invoke-virtual {p1, v0, v1}, Lcom/reandroid/archive/block/LocalFileHeader;->setDosTime(J)V

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/archive/ArchiveInfo;->getLfhVersionMadeBy()I

    move-result p0

    const/4 v0, -0x1

    if-eq p0, v0, :cond_1

    invoke-virtual {p1, p0}, Lcom/reandroid/archive/block/LocalFileHeader;->setVersionMadeBy(I)V

    :cond_1
    return-void
.end method

.method public setCehVersionMadeBy(I)V
    .locals 0

    iput p1, p0, Lcom/reandroid/archive/ArchiveInfo;->cehVersionMadeBy:I

    return-void
.end method

.method public setDosTime(J)V
    .locals 0

    iput-wide p1, p0, Lcom/reandroid/archive/ArchiveInfo;->dosTime:J

    return-void
.end method

.method public setLfhVersionMadeBy(I)V
    .locals 0

    iput p1, p0, Lcom/reandroid/archive/ArchiveInfo;->lfhVersionMadeBy:I

    return-void
.end method

.method public setVersionExtract(I)V
    .locals 0

    iput p1, p0, Lcom/reandroid/archive/ArchiveInfo;->versionExtract:I

    return-void
.end method

.method public bridge synthetic toJson()Lcom/reandroid/json/JSONItem;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/archive/ArchiveInfo;->toJson()Lcom/reandroid/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method public toJson()Lcom/reandroid/json/JSONObject;
    .locals 4

    new-instance v0, Lcom/reandroid/json/JSONObject;

    invoke-direct {v0}, Lcom/reandroid/json/JSONObject;-><init>()V

    sget-object v1, Lcom/reandroid/archive/ArchiveInfo;->NAME_dosTime:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/reandroid/archive/ArchiveInfo;->getDosTime()J

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;J)Lcom/reandroid/json/JSONObject;

    sget-object v1, Lcom/reandroid/archive/ArchiveInfo;->NAME_cehVersionMadeBy:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/reandroid/archive/ArchiveInfo;->getCehVersionMadeBy()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;I)Lcom/reandroid/json/JSONObject;

    sget-object v1, Lcom/reandroid/archive/ArchiveInfo;->NAME_lfhVersionMadeBy:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/reandroid/archive/ArchiveInfo;->getLfhVersionMadeBy()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;I)Lcom/reandroid/json/JSONObject;

    sget-object v1, Lcom/reandroid/archive/ArchiveInfo;->NAME_versionExtract:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/reandroid/archive/ArchiveInfo;->getVersionExtract()I

    move-result p0

    invoke-virtual {v0, v1, p0}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;I)Lcom/reandroid/json/JSONObject;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/archive/ArchiveInfo;->toJson()Lcom/reandroid/json/JSONObject;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public write(Ljava/io/File;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/archive/ArchiveInfo;->toJson()Lcom/reandroid/json/JSONObject;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/json/JSONObject;->write(Ljava/io/File;)V

    return-void
.end method

.method public writeToDirectory(Ljava/io/File;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/reandroid/archive/ArchiveInfo;->JSON_FILE:Ljava/lang/String;

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/reandroid/archive/ArchiveInfo;->write(Ljava/io/File;)V

    return-void
.end method
