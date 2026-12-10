.class public Lcom/reandroid/commons/utils/log/FileLogger;
.super Lcom/reandroid/commons/utils/log/WriterLogger;
.source "FileLogger.java"


# static fields
.field private static final MAX_LINES:I = 0x61a8


# instance fields
.field private mFile:Ljava/io/File;

.field private final mLock:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Ljava/io/File;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 23
    invoke-static {p1}, Lcom/reandroid/commons/utils/log/FileLogger;->createWriter(Ljava/io/File;)Ljava/io/Writer;

    move-result-object v0

    invoke-static {p1}, Lcom/reandroid/commons/utils/log/FileLogger;->countLines(Ljava/io/File;)I

    move-result v1

    invoke-direct {p0, v0, v1}, Lcom/reandroid/commons/utils/log/WriterLogger;-><init>(Ljava/io/Writer;I)V

    .line 19
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/reandroid/commons/utils/log/FileLogger;->mLock:Ljava/lang/Object;

    .line 24
    iput-object p1, p0, Lcom/reandroid/commons/utils/log/FileLogger;->mFile:Ljava/io/File;

    return-void
.end method

.method private static buildNumberFileName(Ljava/lang/String;ILjava/lang/String;)Ljava/lang/String;
    .locals 1

    const/16 v0, 0x2710

    if-ge p1, v0, :cond_0

    .line 203
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "%04d"

    invoke-static {v0, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 205
    :cond_0
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    .line 207
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "_"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static countContentLines(Ljava/io/File;)I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p0, :cond_2

    .line 117
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 121
    :cond_0
    new-instance v0, Ljava/io/InputStreamReader;

    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v0, v2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    .line 122
    new-instance p0, Ljava/io/BufferedReader;

    invoke-direct {p0, v0}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 123
    :goto_0
    invoke-virtual {p0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 126
    :cond_1
    invoke-virtual {p0}, Ljava/io/BufferedReader;->close()V

    return v1

    .line 115
    :cond_2
    new-instance p0, Ljava/io/IOException;

    const-string v0, "file == null"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static countLines(Ljava/io/File;)I
    .locals 0

    .line 108
    :try_start_0
    invoke-static {p0}, Lcom/reandroid/commons/utils/log/FileLogger;->countContentLines(Ljava/io/File;)I

    move-result p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    const/4 p0, 0x0

    return p0
.end method

.method public static create(Ljava/io/File;)Lcom/reandroid/commons/utils/log/FileLogger;
    .locals 1

    .line 83
    :try_start_0
    invoke-static {p0}, Lcom/reandroid/commons/utils/log/FileLogger;->getLastNumberedFile(Ljava/io/File;)Ljava/io/File;

    move-result-object p0

    .line 84
    invoke-static {p0}, Lcom/reandroid/commons/utils/log/FileLogger;->prepare(Ljava/io/File;)Ljava/io/File;

    move-result-object p0

    .line 85
    new-instance v0, Lcom/reandroid/commons/utils/log/FileLogger;

    invoke-direct {v0, p0}, Lcom/reandroid/commons/utils/log/FileLogger;-><init>(Ljava/io/File;)V

    const/4 p0, 0x1

    .line 86
    invoke-virtual {v0, p0}, Lcom/reandroid/commons/utils/log/FileLogger;->setEnable(Z)V

    .line 87
    invoke-virtual {v0, p0}, Lcom/reandroid/commons/utils/log/FileLogger;->setIgnoreSameLine(Z)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private static createWriter(Ljava/io/File;)Ljava/io/Writer;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 79
    new-instance v0, Ljava/io/OutputStreamWriter;

    invoke-static {p0}, Lcom/reandroid/utils/io/FileUtil;->outputStream(Ljava/io/File;)Ljava/io/OutputStream;

    move-result-object p0

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, p0, v1}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/nio/charset/Charset;)V

    return-object v0
.end method

.method private static getLastNum(Ljava/io/File;)I
    .locals 2

    .line 186
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    .line 187
    const-string v0, "."

    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x0

    if-lez v0, :cond_0

    .line 189
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 191
    :cond_0
    const-string v0, "^.+_([0-9]{1,6})$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    .line 192
    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 193
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result v0

    if-nez v0, :cond_1

    return v1

    :cond_1
    const/4 v0, 0x1

    .line 196
    invoke-virtual {p0, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    .line 197
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method private static getLastNum(Ljava/lang/String;)I
    .locals 1

    .line 220
    const-string v0, "^.+_([0-9]{1,6})$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    .line 221
    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 222
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 v0, 0x1

    .line 225
    invoke-virtual {p0, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    .line 226
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public static getLastNumberedFile(Ljava/io/File;)Ljava/io/File;
    .locals 9

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 150
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 153
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    .line 155
    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x0

    if-lez v1, :cond_1

    .line 157
    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    .line 158
    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 156
    :cond_1
    const-string v3, ""

    .line 160
    :goto_0
    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    .line 161
    invoke-virtual {v1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    if-nez v1, :cond_3

    :cond_2
    return-object p0

    .line 165
    :cond_3
    invoke-static {v0}, Lcom/reandroid/commons/utils/log/FileLogger;->getLastNum(Ljava/lang/String;)I

    move-result v4

    add-int/lit8 v4, v4, 0x1

    .line 166
    invoke-static {v0}, Lcom/reandroid/commons/utils/log/FileLogger;->removeLastNum(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 168
    array-length v5, v1

    :goto_1
    if-ge v2, v5, :cond_5

    aget-object v6, v1, v2

    .line 169
    invoke-virtual {v6}, Ljava/io/File;->isFile()Z

    move-result v7

    if-eqz v7, :cond_4

    .line 172
    invoke-virtual {v6}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    .line 173
    invoke-virtual {v7, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_4

    invoke-virtual {v7, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_4

    .line 176
    invoke-static {v6}, Lcom/reandroid/commons/utils/log/FileLogger;->getLastNum(Ljava/io/File;)I

    move-result v7

    if-le v7, v4, :cond_4

    move-object p0, v6

    move v4, v7

    :cond_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_5
    return-object p0
.end method

.method public static getNextNumberedFile(Ljava/io/File;)Ljava/io/File;
    .locals 4

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 134
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    .line 136
    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v1

    if-lez v1, :cond_1

    .line 138
    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    .line 139
    invoke-virtual {v0, v3, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 137
    :cond_1
    const-string v2, ""

    .line 141
    :goto_0
    invoke-static {v0}, Lcom/reandroid/commons/utils/log/FileLogger;->getLastNum(Ljava/lang/String;)I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    .line 142
    invoke-static {v0}, Lcom/reandroid/commons/utils/log/FileLogger;->removeLastNum(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 143
    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p0

    .line 144
    new-instance v3, Ljava/io/File;

    invoke-static {v0, v1, v2}, Lcom/reandroid/commons/utils/log/FileLogger;->buildNumberFileName(Ljava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v3, p0, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v3
.end method

.method public static prepare(Ljava/io/File;)Ljava/io/File;
    .locals 2

    .line 94
    invoke-static {p0}, Lcom/reandroid/utils/io/FileUtil;->ensureParentDirectory(Ljava/io/File;)V

    .line 95
    invoke-static {p0}, Lcom/reandroid/commons/utils/log/FileLogger;->countLines(Ljava/io/File;)I

    move-result v0

    const/16 v1, 0x61a8

    if-lt v0, v1, :cond_0

    .line 99
    invoke-static {p0}, Lcom/reandroid/commons/utils/log/FileLogger;->getNextNumberedFile(Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    .line 100
    invoke-virtual {p0, v0}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    :cond_0
    return-object p0

    .line 104
    :cond_1
    invoke-static {v0}, Lcom/reandroid/commons/utils/log/FileLogger;->prepare(Ljava/io/File;)Ljava/io/File;

    move-result-object p0

    return-object p0
.end method

.method private static removeLastNum(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 210
    const-string v0, "^.+(_[0-9]{1,6})$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    .line 211
    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 212
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-nez v1, :cond_0

    return-object p0

    :cond_0
    const/4 v1, 0x1

    .line 215
    invoke-virtual {v0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    .line 216
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr v1, v0

    const/4 v0, 0x0

    .line 217
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 2

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    if-eqz p1, :cond_1

    .line 64
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    if-ne v0, v1, :cond_1

    .line 67
    invoke-virtual {p0}, Lcom/reandroid/commons/utils/log/FileLogger;->getFile()Ljava/io/File;

    move-result-object p0

    check-cast p1, Lcom/reandroid/commons/utils/log/FileLogger;

    invoke-virtual {p1}, Lcom/reandroid/commons/utils/log/FileLogger;->getFile()Ljava/io/File;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public getFile()Ljava/io/File;
    .locals 0

    .line 28
    iget-object p0, p0, Lcom/reandroid/commons/utils/log/FileLogger;->mFile:Ljava/io/File;

    return-object p0
.end method

.method public hashCode()I
    .locals 0

    .line 71
    invoke-virtual {p0}, Lcom/reandroid/commons/utils/log/FileLogger;->getFile()Ljava/io/File;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/ObjectsUtil;->hash(Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method onTotalCount(Ljava/io/Writer;I)V
    .locals 1

    const/16 v0, 0x61a8

    if-lt p2, v0, :cond_0

    .line 50
    invoke-virtual {p0}, Lcom/reandroid/commons/utils/log/FileLogger;->getFile()Ljava/io/File;

    move-result-object p2

    invoke-static {p2}, Lcom/reandroid/commons/utils/log/FileLogger;->getLastNumberedFile(Ljava/io/File;)Ljava/io/File;

    move-result-object p2

    .line 51
    invoke-static {p2}, Lcom/reandroid/commons/utils/log/FileLogger;->getNextNumberedFile(Ljava/io/File;)Ljava/io/File;

    move-result-object p2

    .line 53
    :try_start_0
    invoke-virtual {p0, p2}, Lcom/reandroid/commons/utils/log/FileLogger;->setFile(Ljava/io/File;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 54
    invoke-virtual {p1}, Ljava/io/Writer;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void
.end method

.method public setFile(Ljava/io/File;)Z
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "// Previous file: "

    .line 31
    invoke-virtual {p0}, Lcom/reandroid/commons/utils/log/FileLogger;->getFile()Ljava/io/File;

    move-result-object v1

    .line 32
    invoke-static {v1, p1}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 p0, 0x0

    return p0

    .line 35
    :cond_0
    iget-object v2, p0, Lcom/reandroid/commons/utils/log/FileLogger;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 36
    :try_start_0
    invoke-static {p1}, Lcom/reandroid/commons/utils/log/FileLogger;->createWriter(Ljava/io/File;)Ljava/io/Writer;

    move-result-object v3

    .line 37
    invoke-super {p0, v3}, Lcom/reandroid/commons/utils/log/WriterLogger;->setWriter(Ljava/io/Writer;)V

    .line 38
    invoke-super {p0}, Lcom/reandroid/commons/utils/log/WriterLogger;->resetCount()V

    .line 39
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 40
    invoke-virtual {v3}, Ljava/io/Writer;->flush()V

    .line 41
    iput-object p1, p0, Lcom/reandroid/commons/utils/log/FileLogger;->mFile:Ljava/io/File;

    const/4 p0, 0x1

    .line 42
    monitor-exit v2

    return p0

    .line 43
    :goto_0
    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :catchall_0
    move-exception p0

    goto :goto_0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 75
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "FileLogger{"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/commons/utils/log/FileLogger;->getFile()Ljava/io/File;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    const/16 v0, 0x7d

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
