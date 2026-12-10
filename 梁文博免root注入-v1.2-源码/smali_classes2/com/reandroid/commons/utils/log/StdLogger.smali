.class public Lcom/reandroid/commons/utils/log/StdLogger;
.super Lcom/reandroid/commons/utils/log/Logger;


# static fields
.field private static sInstance:Lcom/reandroid/commons/utils/log/StdLogger;


# instance fields
.field private final mLock:Ljava/lang/Object;

.field private mSameLine:Z

.field private final printStream:Ljava/io/PrintStream;


# direct methods
.method private constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lcom/reandroid/commons/utils/log/Logger;-><init>()V

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/reandroid/commons/utils/log/StdLogger;->mLock:Ljava/lang/Object;

    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    iput-object v0, p0, Lcom/reandroid/commons/utils/log/StdLogger;->printStream:Ljava/io/PrintStream;

    return-void
.end method

.method static getInstance()Lcom/reandroid/commons/utils/log/StdLogger;
    .locals 3

    sget-object v0, Lcom/reandroid/commons/utils/log/StdLogger;->sInstance:Lcom/reandroid/commons/utils/log/StdLogger;

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    const-class v0, Lcom/reandroid/commons/utils/log/StdLogger;

    monitor-enter v0

    :try_start_0
    new-instance v1, Lcom/reandroid/commons/utils/log/StdLogger;

    invoke-direct {v1}, Lcom/reandroid/commons/utils/log/StdLogger;-><init>()V

    sput-object v1, Lcom/reandroid/commons/utils/log/StdLogger;->sInstance:Lcom/reandroid/commons/utils/log/StdLogger;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lcom/reandroid/commons/utils/log/StdLogger;->setEnable(Z)V

    sget-object v1, Lcom/reandroid/commons/utils/log/StdLogger;->sInstance:Lcom/reandroid/commons/utils/log/StdLogger;

    monitor-exit v0

    return-object v1

    :goto_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    :catchall_0
    move-exception v1

    goto :goto_0
.end method


# virtual methods
.method public writeLine(Ljava/lang/String;)V
    .locals 2

    iget-object v0, p0, Lcom/reandroid/commons/utils/log/StdLogger;->mLock:Ljava/lang/Object;

    monitor-enter v0

    if-nez p1, :cond_0

    :try_start_0
    const-string p1, "null"

    :cond_0
    iget-boolean v1, p0, Lcom/reandroid/commons/utils/log/StdLogger;->mSameLine:Z

    if-eqz v1, :cond_1

    const-string v1, " "

    invoke-virtual {p0, v1}, Lcom/reandroid/commons/utils/log/StdLogger;->writeSameLine(Ljava/lang/String;)V

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/reandroid/commons/utils/log/StdLogger;->mSameLine:Z

    :cond_1
    iget-object p0, p0, Lcom/reandroid/commons/utils/log/StdLogger;->printStream:Ljava/io/PrintStream;

    invoke-virtual {p0, p1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    monitor-exit v0

    return-void

    :goto_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :catchall_0
    move-exception p0

    goto :goto_0
.end method

.method public writeSameLine(Ljava/lang/String;)V
    .locals 8

    iget-object v0, p0, Lcom/reandroid/commons/utils/log/StdLogger;->mLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    invoke-static {}, Lcom/reandroid/commons/utils/log/ConsoleUtil;->isConsole()Z

    move-result v1

    if-nez v1, :cond_0

    monitor-exit v0

    return-void

    :cond_0
    if-nez p1, :cond_1

    const-string p1, "null"

    :cond_1
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/reandroid/commons/utils/log/StdLogger;->mSameLine:Z

    invoke-virtual {p0}, Lcom/reandroid/commons/utils/log/StdLogger;->checkConsoleWidth()I

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const/16 v4, 0xd

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/4 v5, 0x0

    move v6, v5

    :goto_0
    const/16 v7, 0x20

    if-ge v6, v2, :cond_2

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_2
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    sub-int/2addr v2, v1

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-le v1, v2, :cond_3

    invoke-virtual {p1, v5, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    :cond_3
    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/reandroid/commons/utils/log/StdLogger;->printStream:Ljava/io/PrintStream;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    monitor-exit v0

    return-void

    :goto_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :catchall_0
    move-exception p0

    goto :goto_1
.end method
