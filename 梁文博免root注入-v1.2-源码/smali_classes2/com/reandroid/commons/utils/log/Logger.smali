.class public abstract Lcom/reandroid/commons/utils/log/Logger;
.super Ljava/lang/Object;


# static fields
.field private static final INTERVAL:J = 0x7d0L

.field private static final MAX_TRACE:I = 0xa

.field private static final TRACE_TAB1:Ljava/lang/String; = "    "

.field private static final TRACE_TAB2:Ljava/lang/String; = "        "

.field private static final TYPE_ERROR:Ljava/lang/String; = "E"

.field private static final TYPE_INFO:Ljava/lang/String; = "I"

.field private static final TYPE_WARN:Ljava/lang/String; = "W"

.field private static final UPDATE_CONSOLE_INTERVAL:J = 0xfa0L

.field private static sInstance:Lcom/reandroid/commons/utils/log/Logger;


# instance fields
.field private final elapsedTime:Lcom/reandroid/commons/utils/ElapsedTime;

.field private enable:Z

.field private hideTime:Z

.field private final logTime:Lcom/reandroid/commons/utils/ElapsedTime;

.field private mConsoleWidth:I

.field private final subLoggers:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/reandroid/commons/utils/log/Logger;",
            ">;"
        }
    .end annotation
.end field

.field private final widthCheckTime:Lcom/reandroid/commons/utils/ElapsedTime;


# direct methods
.method constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/reandroid/commons/utils/log/Logger;->enable:Z

    new-instance v0, Lcom/reandroid/commons/utils/ElapsedTime;

    invoke-direct {v0}, Lcom/reandroid/commons/utils/ElapsedTime;-><init>()V

    iput-object v0, p0, Lcom/reandroid/commons/utils/log/Logger;->elapsedTime:Lcom/reandroid/commons/utils/ElapsedTime;

    new-instance v0, Lcom/reandroid/commons/utils/ElapsedTime;

    invoke-direct {v0}, Lcom/reandroid/commons/utils/ElapsedTime;-><init>()V

    iput-object v0, p0, Lcom/reandroid/commons/utils/log/Logger;->logTime:Lcom/reandroid/commons/utils/ElapsedTime;

    new-instance v0, Lcom/reandroid/commons/utils/ElapsedTime;

    invoke-direct {v0}, Lcom/reandroid/commons/utils/ElapsedTime;-><init>()V

    iput-object v0, p0, Lcom/reandroid/commons/utils/log/Logger;->widthCheckTime:Lcom/reandroid/commons/utils/ElapsedTime;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/reandroid/commons/utils/log/Logger;->subLoggers:Ljava/util/List;

    return-void
.end method

.method public static addFileLogger(Ljava/io/File;)V
    .locals 1

    invoke-static {p0}, Lcom/reandroid/commons/utils/log/FileLogger;->create(Ljava/io/File;)Lcom/reandroid/commons/utils/log/FileLogger;

    move-result-object p0

    invoke-static {}, Lcom/reandroid/commons/utils/log/Logger;->getLogger()Lcom/reandroid/commons/utils/log/Logger;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/reandroid/commons/utils/log/Logger;->addSubLogger(Lcom/reandroid/commons/utils/log/Logger;)V

    return-void
.end method

.method private appendStackTrace(Ljava/lang/StringBuilder;Ljava/lang/StackTraceElement;)V
    .locals 0

    if-nez p2, :cond_0

    return-void

    :cond_0
    const/16 p0, 0xa

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string p0, "        "

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "at "

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p2}, Ljava/lang/StackTraceElement;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void
.end method

.method private appendStackTraces(Ljava/lang/StringBuilder;Ljava/lang/Throwable;)V
    .locals 2

    invoke-virtual {p2}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/reandroid/commons/utils/log/Logger;->appendStackTraces(Ljava/lang/StringBuilder;[Ljava/lang/StackTraceElement;)V

    invoke-virtual {p2}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object p2

    if-nez p2, :cond_0

    return-void

    :cond_0
    const/16 v0, 0xa

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "    "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "Caused by: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v0, 0x20

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/reandroid/commons/utils/log/Logger;->appendStackTraces(Ljava/lang/StringBuilder;[Ljava/lang/StackTraceElement;)V

    return-void
.end method

.method private appendStackTraces(Ljava/lang/StringBuilder;[Ljava/lang/StackTraceElement;)V
    .locals 3

    if-eqz p2, :cond_1

    array-length v0, p2

    const/16 v1, 0xa

    if-le v0, v1, :cond_0

    move v0, v1

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget-object v2, p2, v1

    invoke-direct {p0, p1, v2}, Lcom/reandroid/commons/utils/log/Logger;->appendStackTrace(Ljava/lang/StringBuilder;Ljava/lang/StackTraceElement;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private buildLine(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/commons/utils/log/Logger;->isHideTime()Z

    move-result v1

    if-nez v1, :cond_0

    iget-object p0, p0, Lcom/reandroid/commons/utils/log/Logger;->elapsedTime:Lcom/reandroid/commons/utils/ElapsedTime;

    invoke-virtual {p0}, Lcom/reandroid/commons/utils/ElapsedTime;->now()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p0, 0x20

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_0
    if-eqz p1, :cond_1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ": "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-object v0
.end method

.method public static clearFileLoggers()V
    .locals 4

    invoke-static {}, Lcom/reandroid/commons/utils/log/Logger;->getLogger()Lcom/reandroid/commons/utils/log/Logger;

    move-result-object v0

    new-instance v1, Ljava/util/ArrayList;

    iget-object v2, v0, Lcom/reandroid/commons/utils/log/Logger;->subLoggers:Ljava/util/List;

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/commons/utils/log/Logger;

    instance-of v3, v2, Lcom/reandroid/commons/utils/log/FileLogger;

    if-eqz v3, :cond_0

    check-cast v2, Lcom/reandroid/commons/utils/log/FileLogger;

    invoke-virtual {v2}, Lcom/reandroid/commons/utils/log/FileLogger;->onShutdown()V

    iget-object v3, v0, Lcom/reandroid/commons/utils/log/Logger;->subLoggers:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-void
.end method

.method public static e(Ljava/lang/String;)V
    .locals 1

    invoke-static {}, Lcom/reandroid/commons/utils/log/Logger;->getLogger()Lcom/reandroid/commons/utils/log/Logger;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/reandroid/commons/utils/log/Logger;->error(Ljava/lang/String;)V

    return-void
.end method

.method public static e(Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 1

    invoke-static {}, Lcom/reandroid/commons/utils/log/Logger;->getLogger()Lcom/reandroid/commons/utils/log/Logger;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcom/reandroid/commons/utils/log/Logger;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public static e(Ljava/lang/Throwable;)V
    .locals 1

    invoke-static {}, Lcom/reandroid/commons/utils/log/Logger;->getLogger()Lcom/reandroid/commons/utils/log/Logger;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/reandroid/commons/utils/log/Logger;->error(Ljava/lang/Throwable;)V

    return-void
.end method

.method public static enableStdLogger(Z)V
    .locals 4

    invoke-static {}, Lcom/reandroid/commons/utils/log/Logger;->getLogger()Lcom/reandroid/commons/utils/log/Logger;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1}, Lcom/reandroid/commons/utils/log/Logger;->setEnable(ZZ)V

    iget-object v0, v0, Lcom/reandroid/commons/utils/log/Logger;->subLoggers:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/commons/utils/log/Logger;

    instance-of v3, v2, Lcom/reandroid/commons/utils/log/StdLogger;

    if-nez v3, :cond_0

    invoke-virtual {v2, p0, v1}, Lcom/reandroid/commons/utils/log/Logger;->setEnable(ZZ)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public static getLogger()Lcom/reandroid/commons/utils/log/Logger;
    .locals 2

    sget-object v0, Lcom/reandroid/commons/utils/log/Logger;->sInstance:Lcom/reandroid/commons/utils/log/Logger;

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    const-class v0, Lcom/reandroid/commons/utils/log/Logger;

    monitor-enter v0

    :try_start_0
    invoke-static {}, Lcom/reandroid/commons/utils/log/StdLogger;->getInstance()Lcom/reandroid/commons/utils/log/StdLogger;

    move-result-object v1

    sput-object v1, Lcom/reandroid/commons/utils/log/Logger;->sInstance:Lcom/reandroid/commons/utils/log/Logger;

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

.method public static i(Ljava/lang/String;)V
    .locals 1

    invoke-static {}, Lcom/reandroid/commons/utils/log/Logger;->getLogger()Lcom/reandroid/commons/utils/log/Logger;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/reandroid/commons/utils/log/Logger;->info(Ljava/lang/String;)V

    return-void
.end method

.method public static sameLine(Ljava/lang/String;)V
    .locals 1

    invoke-static {}, Lcom/reandroid/commons/utils/log/Logger;->getLogger()Lcom/reandroid/commons/utils/log/Logger;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/reandroid/commons/utils/log/Logger;->onSameLine(Ljava/lang/String;)V

    return-void
.end method

.method public static timely(Ljava/lang/String;)V
    .locals 1

    invoke-static {}, Lcom/reandroid/commons/utils/log/Logger;->getLogger()Lcom/reandroid/commons/utils/log/Logger;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/reandroid/commons/utils/log/Logger;->every2Second(Ljava/lang/String;)V

    return-void
.end method

.method public static timelySameLine(Ljava/lang/String;)V
    .locals 1

    invoke-static {}, Lcom/reandroid/commons/utils/log/Logger;->getLogger()Lcom/reandroid/commons/utils/log/Logger;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/reandroid/commons/utils/log/Logger;->every2SecondSameLine(Ljava/lang/String;)V

    return-void
.end method

.method private updateConsoleWidth()V
    .locals 1

    iget-object v0, p0, Lcom/reandroid/commons/utils/log/Logger;->widthCheckTime:Lcom/reandroid/commons/utils/ElapsedTime;

    invoke-virtual {v0}, Lcom/reandroid/commons/utils/ElapsedTime;->reset()V

    invoke-static {}, Lcom/reandroid/commons/utils/log/ConsoleUtil;->getConsoleWidth()I

    move-result v0

    iput v0, p0, Lcom/reandroid/commons/utils/log/Logger;->mConsoleWidth:I

    if-gtz v0, :cond_0

    const/16 v0, 0x50

    iput v0, p0, Lcom/reandroid/commons/utils/log/Logger;->mConsoleWidth:I

    :cond_0
    return-void
.end method

.method public static w(Ljava/lang/String;)V
    .locals 1

    invoke-static {}, Lcom/reandroid/commons/utils/log/Logger;->getLogger()Lcom/reandroid/commons/utils/log/Logger;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/reandroid/commons/utils/log/Logger;->warn(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public addSubLogger(Lcom/reandroid/commons/utils/log/Logger;)V
    .locals 1

    if-eqz p1, :cond_0

    if-eq p1, p0, :cond_0

    iget-object v0, p0, Lcom/reandroid/commons/utils/log/Logger;->subLoggers:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object p0, p0, Lcom/reandroid/commons/utils/log/Logger;->subLoggers:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method checkConsoleWidth()I
    .locals 3

    iget v0, p0, Lcom/reandroid/commons/utils/log/Logger;->mConsoleWidth:I

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/reandroid/commons/utils/log/Logger;->updateConsoleWidth()V

    iget p0, p0, Lcom/reandroid/commons/utils/log/Logger;->mConsoleWidth:I

    return p0

    :cond_0
    invoke-static {}, Lcom/reandroid/commons/utils/log/ConsoleUtil;->getSucceedOnce()Ljava/lang/Boolean;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_1

    iget p0, p0, Lcom/reandroid/commons/utils/log/Logger;->mConsoleWidth:I

    return p0

    :cond_1
    iget-object v0, p0, Lcom/reandroid/commons/utils/log/Logger;->widthCheckTime:Lcom/reandroid/commons/utils/ElapsedTime;

    const-wide/16 v1, 0xfa0

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/commons/utils/ElapsedTime;->isExpired(J)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-direct {p0}, Lcom/reandroid/commons/utils/log/Logger;->updateConsoleWidth()V

    :cond_2
    iget p0, p0, Lcom/reandroid/commons/utils/log/Logger;->mConsoleWidth:I

    return p0
.end method

.method public error(Ljava/lang/String;)V
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/commons/utils/log/Logger;->isEnable()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "E"

    invoke-direct {p0, v0, p1}, Lcom/reandroid/commons/utils/log/Logger;->buildLine(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/commons/utils/log/Logger;->writeLine(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/reandroid/commons/utils/log/Logger;->subLoggers:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/commons/utils/log/Logger;

    invoke-virtual {v0, p1}, Lcom/reandroid/commons/utils/log/Logger;->error(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public error(Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 4

    invoke-virtual {p0}, Lcom/reandroid/commons/utils/log/Logger;->isEnable()Z

    move-result v0

    if-eqz v0, :cond_3

    const-string v0, "E"

    if-eqz p1, :cond_0

    invoke-direct {p0, v0, p1}, Lcom/reandroid/commons/utils/log/Logger;->buildLine(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    goto :goto_0

    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    :goto_0
    if-eqz p2, :cond_2

    if-nez p1, :cond_1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/reandroid/commons/utils/log/Logger;->buildLine(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    goto :goto_1

    :cond_1
    const/16 v0, 0x20

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_1
    invoke-direct {p0, v1, p2}, Lcom/reandroid/commons/utils/log/Logger;->appendStackTraces(Ljava/lang/StringBuilder;Ljava/lang/Throwable;)V

    :cond_2
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/commons/utils/log/Logger;->writeLine(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/reandroid/commons/utils/log/Logger;->subLoggers:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/commons/utils/log/Logger;

    invoke-virtual {v0, p1, p2}, Lcom/reandroid/commons/utils/log/Logger;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_2

    :cond_3
    return-void
.end method

.method public error(Ljava/lang/Throwable;)V
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/commons/utils/log/Logger;->isEnable()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/commons/utils/log/Logger;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public every2Second(Ljava/lang/String;)V
    .locals 3

    invoke-virtual {p0}, Lcom/reandroid/commons/utils/log/Logger;->isEnable()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/reandroid/commons/utils/log/Logger;->logTime:Lcom/reandroid/commons/utils/ElapsedTime;

    const-wide/16 v1, 0x7d0

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/commons/utils/ElapsedTime;->isExpired(J)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/reandroid/commons/utils/log/Logger;->logTime:Lcom/reandroid/commons/utils/ElapsedTime;

    invoke-virtual {v0}, Lcom/reandroid/commons/utils/ElapsedTime;->reset()V

    const/4 v0, 0x0

    invoke-direct {p0, v0, p1}, Lcom/reandroid/commons/utils/log/Logger;->buildLine(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/commons/utils/log/Logger;->writeLine(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/reandroid/commons/utils/log/Logger;->subLoggers:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/commons/utils/log/Logger;

    invoke-virtual {v0, p1}, Lcom/reandroid/commons/utils/log/Logger;->info(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public every2SecondSameLine(Ljava/lang/String;)V
    .locals 3

    invoke-virtual {p0}, Lcom/reandroid/commons/utils/log/Logger;->isEnable()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/reandroid/commons/utils/log/Logger;->logTime:Lcom/reandroid/commons/utils/ElapsedTime;

    const-wide/16 v1, 0x7d0

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/commons/utils/ElapsedTime;->isExpired(J)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/reandroid/commons/utils/log/Logger;->logTime:Lcom/reandroid/commons/utils/ElapsedTime;

    invoke-virtual {v0}, Lcom/reandroid/commons/utils/ElapsedTime;->reset()V

    const/4 v0, 0x0

    invoke-direct {p0, v0, p1}, Lcom/reandroid/commons/utils/log/Logger;->buildLine(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/commons/utils/log/Logger;->writeSameLine(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/reandroid/commons/utils/log/Logger;->subLoggers:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/commons/utils/log/Logger;

    invoke-virtual {v0, p1}, Lcom/reandroid/commons/utils/log/Logger;->writeSameLine(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public info(Ljava/lang/String;)V
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/commons/utils/log/Logger;->isEnable()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "I"

    invoke-direct {p0, v0, p1}, Lcom/reandroid/commons/utils/log/Logger;->buildLine(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/commons/utils/log/Logger;->writeLine(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/reandroid/commons/utils/log/Logger;->subLoggers:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/commons/utils/log/Logger;

    invoke-virtual {v0, p1}, Lcom/reandroid/commons/utils/log/Logger;->info(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public isEnable()Z
    .locals 0

    iget-boolean p0, p0, Lcom/reandroid/commons/utils/log/Logger;->enable:Z

    return p0
.end method

.method public isHideTime()Z
    .locals 0

    iget-boolean p0, p0, Lcom/reandroid/commons/utils/log/Logger;->hideTime:Z

    return p0
.end method

.method public onSameLine(Ljava/lang/String;)V
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/commons/utils/log/Logger;->isEnable()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    invoke-direct {p0, v0, p1}, Lcom/reandroid/commons/utils/log/Logger;->buildLine(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/commons/utils/log/Logger;->writeSameLine(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/reandroid/commons/utils/log/Logger;->subLoggers:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/commons/utils/log/Logger;

    invoke-virtual {v0, p1}, Lcom/reandroid/commons/utils/log/Logger;->onSameLine(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public setEnable(Z)V
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/reandroid/commons/utils/log/Logger;->setEnable(ZZ)V

    return-void
.end method

.method public setEnable(ZZ)V
    .locals 1

    iput-boolean p1, p0, Lcom/reandroid/commons/utils/log/Logger;->enable:Z

    if-eqz p2, :cond_0

    iget-object p0, p0, Lcom/reandroid/commons/utils/log/Logger;->subLoggers:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/reandroid/commons/utils/log/Logger;

    const/4 v0, 0x1

    invoke-virtual {p2, p1, v0}, Lcom/reandroid/commons/utils/log/Logger;->setEnable(ZZ)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public setHideTime(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/reandroid/commons/utils/log/Logger;->hideTime:Z

    return-void
.end method

.method public warn(Ljava/lang/String;)V
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/commons/utils/log/Logger;->isEnable()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "W"

    invoke-direct {p0, v0, p1}, Lcom/reandroid/commons/utils/log/Logger;->buildLine(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/commons/utils/log/Logger;->writeLine(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/reandroid/commons/utils/log/Logger;->subLoggers:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/commons/utils/log/Logger;

    invoke-virtual {v0, p1}, Lcom/reandroid/commons/utils/log/Logger;->warn(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public abstract writeLine(Ljava/lang/String;)V
.end method

.method public abstract writeSameLine(Ljava/lang/String;)V
.end method
