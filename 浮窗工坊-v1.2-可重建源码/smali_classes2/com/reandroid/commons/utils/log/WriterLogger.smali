.class public Lcom/reandroid/commons/utils/log/WriterLogger;
.super Lcom/reandroid/commons/utils/log/Logger;
.source "WriterLogger.java"

# interfaces
.implements Lcom/reandroid/commons/utils/ShutdownHook$ShutdownListener;


# static fields
.field private static final CHECK_LINE_INTERVAL:I = 0x64


# instance fields
.field private ignoreSameLine:Z

.field private initialLinesCount:I

.field private mLineCount:I

.field private final mLock:Ljava/lang/Object;

.field private mWriter:Ljava/io/Writer;

.field private mWrittenOnce:Z


# direct methods
.method public constructor <init>(Ljava/io/Writer;)V
    .locals 1

    const/4 v0, 0x0

    .line 23
    invoke-direct {p0, p1, v0}, Lcom/reandroid/commons/utils/log/WriterLogger;-><init>(Ljava/io/Writer;I)V

    return-void
.end method

.method public constructor <init>(Ljava/io/Writer;I)V
    .locals 1

    .line 17
    invoke-direct {p0}, Lcom/reandroid/commons/utils/log/Logger;-><init>()V

    .line 10
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/reandroid/commons/utils/log/WriterLogger;->mLock:Ljava/lang/Object;

    .line 18
    iput-object p1, p0, Lcom/reandroid/commons/utils/log/WriterLogger;->mWriter:Ljava/io/Writer;

    .line 19
    iput p2, p0, Lcom/reandroid/commons/utils/log/WriterLogger;->initialLinesCount:I

    .line 20
    sget-object p1, Lcom/reandroid/commons/utils/ShutdownHook;->INS:Lcom/reandroid/commons/utils/ShutdownHook;

    invoke-virtual {p1, p0}, Lcom/reandroid/commons/utils/ShutdownHook;->addListener(Lcom/reandroid/commons/utils/ShutdownHook$ShutdownListener;)V

    return-void
.end method

.method private checkLineCount(Ljava/io/Writer;)V
    .locals 2

    .line 105
    invoke-virtual {p0}, Lcom/reandroid/commons/utils/log/WriterLogger;->getTotalLineCount()I

    move-result v0

    if-eqz v0, :cond_0

    .line 109
    rem-int/lit8 v1, v0, 0x64

    if-eqz v1, :cond_1

    :cond_0
    return-void

    .line 112
    :cond_1
    invoke-virtual {p0, p1, v0}, Lcom/reandroid/commons/utils/log/WriterLogger;->onTotalCount(Ljava/io/Writer;I)V

    return-void
.end method

.method private write(Ljava/lang/String;)V
    .locals 4

    .line 81
    iget-object v0, p0, Lcom/reandroid/commons/utils/log/WriterLogger;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 82
    :try_start_0
    invoke-virtual {p0}, Lcom/reandroid/commons/utils/log/WriterLogger;->getWriter()Ljava/io/Writer;

    move-result-object v1

    if-nez v1, :cond_0

    .line 84
    monitor-exit v0

    return-void

    :cond_0
    if-nez p1, :cond_1

    .line 87
    const-string p1, "null"
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 90
    :cond_1
    :try_start_1
    iget-boolean v2, p0, Lcom/reandroid/commons/utils/log/WriterLogger;->mWrittenOnce:Z

    const/4 v3, 0x1

    if-nez v2, :cond_2

    .line 91
    const-string v2, "\n"

    invoke-virtual {v1, v2}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 92
    invoke-virtual {p0}, Lcom/reandroid/commons/utils/log/WriterLogger;->getStartLine()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 93
    iput-boolean v3, p0, Lcom/reandroid/commons/utils/log/WriterLogger;->mWrittenOnce:Z

    .line 95
    :cond_2
    const-string v2, "\n"

    invoke-virtual {v1, v2}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 96
    invoke-virtual {v1, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 97
    iget p1, p0, Lcom/reandroid/commons/utils/log/WriterLogger;->mLineCount:I

    add-int/2addr p1, v3

    iput p1, p0, Lcom/reandroid/commons/utils/log/WriterLogger;->mLineCount:I

    .line 98
    invoke-virtual {v1}, Ljava/io/Writer;->flush()V

    .line 99
    invoke-direct {p0, v1}, Lcom/reandroid/commons/utils/log/WriterLogger;->checkLineCount(Ljava/io/Writer;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 102
    :catch_0
    :try_start_2
    monitor-exit v0

    return-void

    :goto_0
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0

    :catchall_0
    move-exception p0

    goto :goto_0
.end method


# virtual methods
.method public getInitialLinesCount()I
    .locals 0

    .line 48
    iget p0, p0, Lcom/reandroid/commons/utils/log/WriterLogger;->initialLinesCount:I

    return p0
.end method

.method public getLineCount()I
    .locals 0

    .line 45
    iget p0, p0, Lcom/reandroid/commons/utils/log/WriterLogger;->mLineCount:I

    return p0
.end method

.method getStartLine()Ljava/lang/String;
    .locals 2

    .line 118
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/reandroid/commons/utils/StringUtil;->toReadableDate(J)Ljava/lang/String;

    move-result-object p0

    .line 119
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\n  // Log start << "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " >>  //\n  ------------------------------------------"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getTotalLineCount()I
    .locals 1

    .line 42
    invoke-virtual {p0}, Lcom/reandroid/commons/utils/log/WriterLogger;->getInitialLinesCount()I

    move-result v0

    invoke-virtual {p0}, Lcom/reandroid/commons/utils/log/WriterLogger;->getLineCount()I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public getWriter()Ljava/io/Writer;
    .locals 1

    .line 72
    iget-object v0, p0, Lcom/reandroid/commons/utils/log/WriterLogger;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 73
    :try_start_0
    iget-object p0, p0, Lcom/reandroid/commons/utils/log/WriterLogger;->mWriter:Ljava/io/Writer;

    monitor-exit v0

    return-object p0

    .line 74
    :goto_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :catchall_0
    move-exception p0

    goto :goto_0
.end method

.method public isIgnoreSameLine()Z
    .locals 0

    .line 58
    iget-boolean p0, p0, Lcom/reandroid/commons/utils/log/WriterLogger;->ignoreSameLine:Z

    return p0
.end method

.method public onShutdown()V
    .locals 2

    .line 28
    iget-object v0, p0, Lcom/reandroid/commons/utils/log/WriterLogger;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 29
    :try_start_0
    iget-object v1, p0, Lcom/reandroid/commons/utils/log/WriterLogger;->mWriter:Ljava/io/Writer;

    if-nez v1, :cond_0

    .line 31
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    .line 34
    :cond_0
    :try_start_1
    invoke-virtual {v1}, Ljava/io/Writer;->flush()V

    .line 35
    invoke-virtual {v1}, Ljava/io/Writer;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catch_0
    const/4 v1, 0x0

    .line 38
    :try_start_2
    iput-object v1, p0, Lcom/reandroid/commons/utils/log/WriterLogger;->mWriter:Ljava/io/Writer;

    .line 39
    monitor-exit v0

    return-void

    :goto_0
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0

    :catchall_0
    move-exception p0

    goto :goto_0
.end method

.method onTotalCount(Ljava/io/Writer;I)V
    .locals 0

    return-void
.end method

.method public resetCount()V
    .locals 1

    const/4 v0, 0x0

    .line 51
    iput v0, p0, Lcom/reandroid/commons/utils/log/WriterLogger;->initialLinesCount:I

    .line 52
    iput v0, p0, Lcom/reandroid/commons/utils/log/WriterLogger;->mLineCount:I

    return-void
.end method

.method public setIgnoreSameLine(Z)V
    .locals 0

    .line 55
    iput-boolean p1, p0, Lcom/reandroid/commons/utils/log/WriterLogger;->ignoreSameLine:Z

    return-void
.end method

.method public setWriter(Ljava/io/Writer;)V
    .locals 0

    .line 77
    iput-object p1, p0, Lcom/reandroid/commons/utils/log/WriterLogger;->mWriter:Ljava/io/Writer;

    return-void
.end method

.method public writeLine(Ljava/lang/String;)V
    .locals 0

    .line 62
    invoke-direct {p0, p1}, Lcom/reandroid/commons/utils/log/WriterLogger;->write(Ljava/lang/String;)V

    return-void
.end method

.method public writeSameLine(Ljava/lang/String;)V
    .locals 1

    .line 66
    invoke-virtual {p0}, Lcom/reandroid/commons/utils/log/WriterLogger;->isIgnoreSameLine()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 69
    :cond_0
    invoke-direct {p0, p1}, Lcom/reandroid/commons/utils/log/WriterLogger;->write(Ljava/lang/String;)V

    return-void
.end method
