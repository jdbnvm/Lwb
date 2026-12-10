.class public abstract Lcom/reandroid/archive/Archive;
.super Ljava/lang/Object;
.source "Archive.java"

# interfaces
.implements Ljava/io/Closeable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lcom/reandroid/archive/io/ZipInput;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/io/Closeable;"
    }
.end annotation


# static fields
.field public static final DEFLATED:I

.field private static final LOG_LARGE_FILE_SIZE:J = 0x1388000L

.field public static final STORED:I


# instance fields
.field private final apkSignatureBlock:Lcom/reandroid/archive/block/ApkSignatureBlock;

.field private final endRecord:Lcom/reandroid/archive/block/EndRecord;

.field private final entryList:[Lcom/reandroid/archive/ArchiveEntry;

.field private final zipInput:Lcom/reandroid/archive/io/ZipInput;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x0

    .line 253
    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/archive/Archive;->STORED:I

    const/16 v0, 0x8

    .line 254
    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/archive/Archive;->DEFLATED:I

    return-void
.end method

.method public constructor <init>(Lcom/reandroid/archive/io/ZipInput;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    iput-object p1, p0, Lcom/reandroid/archive/Archive;->zipInput:Lcom/reandroid/archive/io/ZipInput;

    .line 46
    new-instance v0, Lcom/reandroid/archive/model/CentralFileDirectory;

    invoke-direct {v0}, Lcom/reandroid/archive/model/CentralFileDirectory;-><init>()V

    .line 47
    invoke-virtual {v0, p1}, Lcom/reandroid/archive/model/CentralFileDirectory;->visit(Lcom/reandroid/archive/io/ZipInput;)V

    .line 48
    invoke-virtual {v0}, Lcom/reandroid/archive/model/CentralFileDirectory;->getEndRecord()Lcom/reandroid/archive/block/EndRecord;

    move-result-object v1

    iput-object v1, p0, Lcom/reandroid/archive/Archive;->endRecord:Lcom/reandroid/archive/block/EndRecord;

    .line 49
    new-instance v1, Lcom/reandroid/archive/model/LocalFileDirectory;

    invoke-direct {v1, v0}, Lcom/reandroid/archive/model/LocalFileDirectory;-><init>(Lcom/reandroid/archive/model/CentralFileDirectory;)V

    .line 50
    invoke-virtual {v1, p1}, Lcom/reandroid/archive/model/LocalFileDirectory;->visit(Lcom/reandroid/archive/io/ZipInput;)V

    .line 51
    invoke-virtual {v1}, Lcom/reandroid/archive/model/LocalFileDirectory;->buildArchiveEntryList()[Lcom/reandroid/archive/ArchiveEntry;

    move-result-object p1

    iput-object p1, p0, Lcom/reandroid/archive/Archive;->entryList:[Lcom/reandroid/archive/ArchiveEntry;

    .line 52
    invoke-virtual {v1}, Lcom/reandroid/archive/model/LocalFileDirectory;->getApkSigBlock()Lcom/reandroid/archive/block/ApkSignatureBlock;

    move-result-object p1

    iput-object p1, p0, Lcom/reandroid/archive/Archive;->apkSignatureBlock:Lcom/reandroid/archive/block/ApkSignatureBlock;

    return-void
.end method

.method private applyAttributes(Lcom/reandroid/archive/ArchiveEntry;Ljava/io/File;)V
    .locals 1

    .line 186
    invoke-virtual {p1}, Lcom/reandroid/archive/ArchiveEntry;->getFilePermissions()Lcom/reandroid/utils/io/FilePermissions;

    move-result-object p0

    .line 187
    invoke-virtual {p0}, Lcom/reandroid/utils/io/FilePermissions;->get()I

    move-result v0

    if-eqz v0, :cond_0

    .line 188
    invoke-virtual {p0, p2}, Lcom/reandroid/utils/io/FilePermissions;->apply(Ljava/io/File;)Z

    .line 190
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/archive/ArchiveEntry;->getDosTime()J

    move-result-wide p0

    invoke-static {p0, p1}, Lcom/reandroid/archive/Archive;->dosToJavaDate(J)Ljava/util/Date;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/Date;->getTime()J

    move-result-wide p0

    .line 191
    invoke-virtual {p2, p0, p1}, Ljava/io/File;->setLastModified(J)Z

    return-void
.end method

.method public static buildPathTree([Lcom/reandroid/archive/InputSource;)Lcom/reandroid/archive/PathTree;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Lcom/reandroid/archive/InputSource;",
            ">([TT1;)",
            "Lcom/reandroid/archive/PathTree<",
            "TT1;>;"
        }
    .end annotation

    .line 208
    invoke-static {}, Lcom/reandroid/archive/PathTree;->newRoot()Lcom/reandroid/archive/PathTree;

    move-result-object v0

    .line 209
    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    .line 211
    aget-object v3, p0, v2

    .line 212
    invoke-virtual {v3}, Lcom/reandroid/archive/InputSource;->getAlias()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4, v3}, Lcom/reandroid/archive/PathTree;->add(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/archive/PathTree;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public static dosToJavaDate(J)Ljava/util/Date;
    .locals 7

    .line 218
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    const/16 v1, 0x19

    shr-long v1, p0, v1

    const-wide/16 v3, 0x7f

    and-long/2addr v1, v3

    long-to-int v1, v1

    add-int/lit16 v1, v1, 0x7bc

    const/4 v2, 0x1

    .line 219
    invoke-virtual {v0, v2, v1}, Ljava/util/Calendar;->set(II)V

    const/16 v1, 0x15

    shr-long v3, p0, v1

    const-wide/16 v5, 0xf

    and-long/2addr v3, v5

    long-to-int v1, v3

    sub-int/2addr v1, v2

    const/4 v3, 0x2

    .line 220
    invoke-virtual {v0, v3, v1}, Ljava/util/Calendar;->set(II)V

    const/16 v1, 0x10

    shr-long v3, p0, v1

    long-to-int v1, v3

    and-int/lit8 v1, v1, 0x1f

    const/4 v3, 0x5

    .line 221
    invoke-virtual {v0, v3, v1}, Ljava/util/Calendar;->set(II)V

    const/16 v1, 0xb

    shr-long v4, p0, v1

    long-to-int v4, v4

    and-int/lit8 v4, v4, 0x1f

    .line 222
    invoke-virtual {v0, v1, v4}, Ljava/util/Calendar;->set(II)V

    shr-long v3, p0, v3

    long-to-int v1, v3

    and-int/lit8 v1, v1, 0x3f

    const/16 v3, 0xc

    .line 223
    invoke-virtual {v0, v3, v1}, Ljava/util/Calendar;->set(II)V

    shl-long/2addr p0, v2

    long-to-int p0, p0

    and-int/lit8 p0, p0, 0x3e

    const/16 p1, 0xd

    .line 224
    invoke-virtual {v0, p1, p0}, Ljava/util/Calendar;->set(II)V

    const/16 p0, 0xe

    const/4 p1, 0x0

    .line 225
    invoke-virtual {v0, p0, p1}, Ljava/util/Calendar;->set(II)V

    .line 226
    invoke-virtual {v0}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object p0

    return-object p0
.end method

.method private extractCompressed(Ljava/io/File;Lcom/reandroid/archive/ArchiveEntry;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 195
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 196
    invoke-virtual {p0, p2}, Lcom/reandroid/archive/Archive;->openInputStream(Lcom/reandroid/archive/ArchiveEntry;)Ljava/io/InputStream;

    move-result-object p0

    invoke-static {p0, v0}, Lcom/reandroid/utils/io/IOUtil;->writeAll(Ljava/io/InputStream;Ljava/io/OutputStream;)V

    return-void
.end method

.method public static javaToDosTime(J)J
    .locals 1

    .line 229
    new-instance v0, Ljava/util/Date;

    invoke-direct {v0, p0, p1}, Ljava/util/Date;-><init>(J)V

    invoke-static {v0}, Lcom/reandroid/archive/Archive;->javaToDosTime(Ljava/util/Date;)J

    move-result-wide p0

    return-wide p0
.end method

.method public static javaToDosTime(Ljava/util/Date;)J
    .locals 5

    const-wide/16 v0, 0x0

    if-eqz p0, :cond_1

    .line 232
    invoke-virtual {p0}, Ljava/util/Date;->getTime()J

    move-result-wide v2

    cmp-long v2, v2, v0

    if-eqz v2, :cond_1

    .line 235
    new-instance v2, Ljava/util/GregorianCalendar;

    invoke-direct {v2}, Ljava/util/GregorianCalendar;-><init>()V

    .line 236
    invoke-virtual {v2, p0}, Ljava/util/GregorianCalendar;->setTime(Ljava/util/Date;)V

    const/4 p0, 0x1

    .line 237
    invoke-virtual {v2, p0}, Ljava/util/GregorianCalendar;->get(I)I

    move-result v3

    const/16 v4, 0x7bc

    if-ge v3, v4, :cond_0

    return-wide v0

    :cond_0
    const/4 v0, 0x5

    .line 241
    invoke-virtual {v2, v0}, Ljava/util/GregorianCalendar;->get(I)I

    move-result v1

    const/4 v3, 0x2

    .line 242
    invoke-virtual {v2, v3}, Ljava/util/GregorianCalendar;->get(I)I

    move-result v3

    add-int/2addr v3, p0

    shl-int/2addr v3, v0

    or-int/2addr v3, v1

    .line 243
    invoke-virtual {v2, p0}, Ljava/util/GregorianCalendar;->get(I)I

    move-result v1

    sub-int/2addr v1, v4

    shl-int/lit8 v1, v1, 0x9

    or-int/2addr v1, v3

    const/16 v3, 0xd

    .line 244
    invoke-virtual {v2, v3}, Ljava/util/GregorianCalendar;->get(I)I

    move-result v3

    shr-int/2addr v3, p0

    const/16 p0, 0xc

    .line 245
    invoke-virtual {v2, p0}, Ljava/util/GregorianCalendar;->get(I)I

    move-result p0

    shl-int/2addr p0, v0

    or-int/2addr p0, v3

    const/16 v0, 0xb

    .line 246
    invoke-virtual {v2, v0}, Ljava/util/GregorianCalendar;->get(I)I

    move-result v2

    shl-int/2addr v2, v0

    or-int/2addr v2, p0

    int-to-long v0, v1

    const/16 p0, 0x10

    shl-long/2addr v0, p0

    int-to-long v2, v2

    or-long/2addr v0, v2

    :cond_1
    return-wide v0
.end method

.method private toFile(Ljava/io/File;Lcom/reandroid/archive/ArchiveEntry;)Ljava/io/File;
    .locals 1

    .line 199
    invoke-virtual {p2}, Lcom/reandroid/archive/ArchiveEntry;->getName()Ljava/lang/String;

    move-result-object p0

    const/16 p2, 0x2f

    sget-char v0, Ljava/io/File;->separatorChar:C

    invoke-virtual {p0, p2, v0}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    .line 200
    new-instance p2, Ljava/io/File;

    invoke-direct {p2, p1, p0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object p2
.end method


# virtual methods
.method public close()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 204
    iget-object p0, p0, Lcom/reandroid/archive/Archive;->zipInput:Lcom/reandroid/archive/io/ZipInput;

    invoke-virtual {p0}, Lcom/reandroid/archive/io/ZipInput;->close()V

    return-void
.end method

.method abstract createInputSource(Lcom/reandroid/archive/ArchiveEntry;)Lcom/reandroid/archive/InputSource;
.end method

.method public createZipEntryMap()Lcom/reandroid/archive/ZipEntryMap;
    .locals 1

    .line 56
    new-instance v0, Lcom/reandroid/archive/ZipEntryMap;

    invoke-virtual {p0}, Lcom/reandroid/archive/Archive;->mapEntrySource()Ljava/util/LinkedHashMap;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/reandroid/archive/ZipEntryMap;-><init>(Ljava/util/LinkedHashMap;)V

    return-object v0
.end method

.method public extract(Ljava/io/File;Lcom/reandroid/archive/ArchiveEntry;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 162
    invoke-virtual {p0, p1, p2, v0}, Lcom/reandroid/archive/Archive;->extract(Ljava/io/File;Lcom/reandroid/archive/ArchiveEntry;Lcom/reandroid/apk/APKLogger;)V

    return-void
.end method

.method public extract(Ljava/io/File;Lcom/reandroid/archive/ArchiveEntry;Lcom/reandroid/apk/APKLogger;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 165
    invoke-virtual {p2}, Lcom/reandroid/archive/ArchiveEntry;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 169
    :cond_0
    invoke-static {p1}, Lcom/reandroid/utils/io/FileUtil;->ensureParentDirectory(Ljava/io/File;)V

    if-eqz p3, :cond_1

    .line 171
    invoke-virtual {p2}, Lcom/reandroid/archive/ArchiveEntry;->getDataSize()J

    move-result-wide v0

    const-wide/32 v2, 0x1388000

    cmp-long v2, v0, v2

    if-lez v2, :cond_1

    .line 173
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Extracting ["

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 174
    invoke-static {v0, v1}, Lcom/reandroid/utils/io/FileUtil;->toReadableFileSize(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "] "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p2}, Lcom/reandroid/archive/ArchiveEntry;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 173
    invoke-interface {p3, v0}, Lcom/reandroid/apk/APKLogger;->logVerbose(Ljava/lang/String;)V

    .line 177
    :cond_1
    invoke-virtual {p2}, Lcom/reandroid/archive/ArchiveEntry;->getMethod()I

    move-result p3

    sget v0, Lcom/reandroid/archive/Archive;->STORED:I

    if-eq p3, v0, :cond_2

    .line 178
    invoke-direct {p0, p1, p2}, Lcom/reandroid/archive/Archive;->extractCompressed(Ljava/io/File;Lcom/reandroid/archive/ArchiveEntry;)V

    goto :goto_0

    .line 180
    :cond_2
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/archive/Archive;->extractStored(Ljava/io/File;Lcom/reandroid/archive/ArchiveEntry;)V

    .line 182
    :goto_0
    invoke-direct {p0, p2, p1}, Lcom/reandroid/archive/Archive;->applyAttributes(Lcom/reandroid/archive/ArchiveEntry;Ljava/io/File;)V

    return-void
.end method

.method public extractAll(Ljava/io/File;)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 143
    invoke-virtual {p0, p1, v0, v0}, Lcom/reandroid/archive/Archive;->extractAll(Ljava/io/File;Ljava/util/function/Predicate;Lcom/reandroid/apk/APKLogger;)I

    move-result p0

    return p0
.end method

.method public extractAll(Ljava/io/File;Lcom/reandroid/apk/APKLogger;)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 146
    invoke-virtual {p0, p1, v0, p2}, Lcom/reandroid/archive/Archive;->extractAll(Ljava/io/File;Ljava/util/function/Predicate;Lcom/reandroid/apk/APKLogger;)I

    move-result p0

    return p0
.end method

.method public extractAll(Ljava/io/File;Ljava/util/function/Predicate;)I
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/util/function/Predicate<",
            "Lcom/reandroid/archive/ArchiveEntry;",
            ">;)I"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 149
    invoke-virtual {p0, p1, p2, v0}, Lcom/reandroid/archive/Archive;->extractAll(Ljava/io/File;Ljava/util/function/Predicate;Lcom/reandroid/apk/APKLogger;)I

    move-result p0

    return p0
.end method

.method public extractAll(Ljava/io/File;Ljava/util/function/Predicate;Lcom/reandroid/apk/APKLogger;)I
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/util/function/Predicate<",
            "Lcom/reandroid/archive/ArchiveEntry;",
            ">;",
            "Lcom/reandroid/apk/APKLogger;",
            ")I"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 152
    invoke-virtual {p0, p2}, Lcom/reandroid/archive/Archive;->iterator(Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p2

    const/4 v0, 0x0

    .line 154
    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 155
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/archive/ArchiveEntry;

    .line 156
    invoke-direct {p0, p1, v1}, Lcom/reandroid/archive/Archive;->toFile(Ljava/io/File;Lcom/reandroid/archive/ArchiveEntry;)Ljava/io/File;

    move-result-object v2

    invoke-virtual {p0, v2, v1, p3}, Lcom/reandroid/archive/Archive;->extract(Ljava/io/File;Lcom/reandroid/archive/ArchiveEntry;Lcom/reandroid/apk/APKLogger;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return v0
.end method

.method abstract extractStored(Ljava/io/File;Lcom/reandroid/archive/ArchiveEntry;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public getApkSignatureBlock()Lcom/reandroid/archive/block/ApkSignatureBlock;
    .locals 0

    .line 136
    iget-object p0, p0, Lcom/reandroid/archive/Archive;->apkSignatureBlock:Lcom/reandroid/archive/block/ApkSignatureBlock;

    return-object p0
.end method

.method public getEndRecord()Lcom/reandroid/archive/block/EndRecord;
    .locals 0

    .line 139
    iget-object p0, p0, Lcom/reandroid/archive/Archive;->endRecord:Lcom/reandroid/archive/block/EndRecord;

    return-object p0
.end method

.method public getEntrySource(Ljava/lang/String;)Lcom/reandroid/archive/InputSource;
    .locals 6

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 99
    :cond_0
    iget-object v1, p0, Lcom/reandroid/archive/Archive;->entryList:[Lcom/reandroid/archive/ArchiveEntry;

    .line 100
    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_2

    .line 102
    aget-object v4, v1, v3

    .line 103
    invoke-virtual {v4}, Lcom/reandroid/archive/ArchiveEntry;->isDirectory()Z

    move-result v5

    if-nez v5, :cond_1

    .line 106
    invoke-virtual {v4}, Lcom/reandroid/archive/ArchiveEntry;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 107
    invoke-virtual {p0, v4}, Lcom/reandroid/archive/Archive;->createInputSource(Lcom/reandroid/archive/ArchiveEntry;)Lcom/reandroid/archive/InputSource;

    move-result-object p0

    return-object p0

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method public getFiles()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/archive/ArchiveEntry;",
            ">;"
        }
    .end annotation

    .line 124
    new-instance v0, Lcom/reandroid/archive/Archive$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/reandroid/archive/Archive$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {p0, v0}, Lcom/reandroid/archive/Archive;->iterator(Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getInputSources()[Lcom/reandroid/archive/InputSource;
    .locals 1

    .line 61
    new-instance v0, Lcom/reandroid/archive/Archive$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/reandroid/archive/Archive$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {p0, v0}, Lcom/reandroid/archive/Archive;->getInputSources(Ljava/util/function/Predicate;)[Lcom/reandroid/archive/InputSource;

    move-result-object p0

    return-object p0
.end method

.method public getInputSources(Ljava/util/function/Predicate;)[Lcom/reandroid/archive/InputSource;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "-",
            "Lcom/reandroid/archive/ArchiveEntry;",
            ">;)[",
            "Lcom/reandroid/archive/InputSource;"
        }
    .end annotation

    .line 64
    invoke-virtual {p0, p1}, Lcom/reandroid/archive/Archive;->iterator(Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p1

    new-instance v0, Lcom/reandroid/archive/Archive$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/reandroid/archive/Archive$$ExternalSyntheticLambda1;-><init>(Lcom/reandroid/archive/Archive;)V

    invoke-static {p1, v0}, Lcom/reandroid/utils/collection/ComputeIterator;->of(Ljava/util/Iterator;Ljava/util/function/Function;)Ljava/util/Iterator;

    move-result-object p0

    .line 65
    invoke-static {p0}, Lcom/reandroid/utils/collection/CollectionUtil;->toList(Ljava/util/Iterator;)Ljava/util/List;

    move-result-object p0

    .line 66
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p1

    new-array p1, p1, [Lcom/reandroid/archive/InputSource;

    invoke-interface {p0, p1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Lcom/reandroid/archive/InputSource;

    return-object p0
.end method

.method public getPathTree()Lcom/reandroid/archive/PathTree;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/archive/PathTree<",
            "Lcom/reandroid/archive/InputSource;",
            ">;"
        }
    .end annotation

    .line 70
    invoke-static {}, Lcom/reandroid/archive/PathTree;->newRoot()Lcom/reandroid/archive/PathTree;

    move-result-object v0

    .line 71
    invoke-virtual {p0}, Lcom/reandroid/archive/Archive;->getFiles()Ljava/util/Iterator;

    move-result-object v1

    .line 72
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 73
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/archive/ArchiveEntry;

    .line 74
    invoke-virtual {p0, v2}, Lcom/reandroid/archive/Archive;->createInputSource(Lcom/reandroid/archive/ArchiveEntry;)Lcom/reandroid/archive/InputSource;

    move-result-object v2

    .line 75
    invoke-virtual {v2}, Lcom/reandroid/archive/InputSource;->getAlias()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3, v2}, Lcom/reandroid/archive/PathTree;->add(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/archive/PathTree;

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public getZipInput()Lcom/reandroid/archive/io/ZipInput;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 91
    iget-object p0, p0, Lcom/reandroid/archive/Archive;->zipInput:Lcom/reandroid/archive/io/ZipInput;

    return-object p0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/archive/ArchiveEntry;",
            ">;"
        }
    .end annotation

    .line 127
    new-instance v0, Lcom/reandroid/utils/collection/ArrayIterator;

    iget-object p0, p0, Lcom/reandroid/archive/Archive;->entryList:[Lcom/reandroid/archive/ArchiveEntry;

    invoke-direct {v0, p0}, Lcom/reandroid/utils/collection/ArrayIterator;-><init>([Ljava/lang/Object;)V

    return-object v0
.end method

.method public iterator(Ljava/util/function/Predicate;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "-",
            "Lcom/reandroid/archive/ArchiveEntry;",
            ">;)",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/archive/ArchiveEntry;",
            ">;"
        }
    .end annotation

    .line 130
    new-instance v0, Lcom/reandroid/utils/collection/ArrayIterator;

    iget-object p0, p0, Lcom/reandroid/archive/Archive;->entryList:[Lcom/reandroid/archive/ArchiveEntry;

    invoke-direct {v0, p0, p1}, Lcom/reandroid/utils/collection/ArrayIterator;-><init>([Ljava/lang/Object;Ljava/util/function/Predicate;)V

    return-object v0
.end method

.method public mapEntrySource()Ljava/util/LinkedHashMap;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Lcom/reandroid/archive/InputSource;",
            ">;"
        }
    .end annotation

    .line 80
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-virtual {p0}, Lcom/reandroid/archive/Archive;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/LinkedHashMap;-><init>(I)V

    .line 81
    invoke-virtual {p0}, Lcom/reandroid/archive/Archive;->getFiles()Ljava/util/Iterator;

    move-result-object v1

    .line 82
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 83
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/archive/ArchiveEntry;

    .line 84
    invoke-virtual {p0, v2}, Lcom/reandroid/archive/Archive;->createInputSource(Lcom/reandroid/archive/ArchiveEntry;)Lcom/reandroid/archive/InputSource;

    move-result-object v2

    .line 85
    invoke-virtual {v2}, Lcom/reandroid/archive/InputSource;->getAlias()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public openInputStream(Lcom/reandroid/archive/ArchiveEntry;)Ljava/io/InputStream;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 116
    invoke-virtual {p0, p1}, Lcom/reandroid/archive/Archive;->openRawInputStream(Lcom/reandroid/archive/ArchiveEntry;)Ljava/io/InputStream;

    move-result-object p0

    .line 117
    invoke-virtual {p1}, Lcom/reandroid/archive/ArchiveEntry;->isCompressed()Z

    move-result p1

    if-nez p1, :cond_0

    return-object p0

    .line 120
    :cond_0
    new-instance p1, Ljava/util/zip/InflaterInputStream;

    new-instance v0, Ljava/util/zip/Inflater;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/zip/Inflater;-><init>(Z)V

    const v1, 0xfa000

    invoke-direct {p1, p0, v0, v1}, Ljava/util/zip/InflaterInputStream;-><init>(Ljava/io/InputStream;Ljava/util/zip/Inflater;I)V

    return-object p1
.end method

.method public openRawInputStream(Lcom/reandroid/archive/ArchiveEntry;)Ljava/io/InputStream;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 113
    iget-object p0, p0, Lcom/reandroid/archive/Archive;->zipInput:Lcom/reandroid/archive/io/ZipInput;

    invoke-virtual {p1}, Lcom/reandroid/archive/ArchiveEntry;->getFileOffset()J

    move-result-wide v0

    invoke-virtual {p1}, Lcom/reandroid/archive/ArchiveEntry;->getDataSize()J

    move-result-wide v2

    invoke-virtual {p0, v0, v1, v2, v3}, Lcom/reandroid/archive/io/ZipInput;->getInputStream(JJ)Ljava/io/InputStream;

    move-result-object p0

    return-object p0
.end method

.method public size()I
    .locals 0

    .line 133
    iget-object p0, p0, Lcom/reandroid/archive/Archive;->entryList:[Lcom/reandroid/archive/ArchiveEntry;

    array-length p0, p0

    return p0
.end method
