.class public Lcom/reandroid/commons/utils/ElapsedTime;
.super Ljava/lang/Object;
.source "ElapsedTime.java"


# instance fields
.field private mIsPaused:Z

.field private previous:J

.field private startTime:J


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 10
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/reandroid/commons/utils/ElapsedTime;->startTime:J

    return-void
.end method

.method private getDiff()J
    .locals 4

    .line 58
    iget-boolean v0, p0, Lcom/reandroid/commons/utils/ElapsedTime;->mIsPaused:Z

    if-eqz v0, :cond_0

    const-wide/16 v0, 0x0

    return-wide v0

    .line 61
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/reandroid/commons/utils/ElapsedTime;->startTime:J

    sub-long/2addr v0, v2

    return-wide v0
.end method

.method private msToDisplayTime(JZZ)Ljava/lang/String;
    .locals 8

    .line 64
    sget-object p0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {p0, p1, p2}, Ljava/util/concurrent/TimeUnit;->toHours(J)J

    move-result-wide v0

    .line 65
    sget-object p0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    sget-object v2, Ljava/util/concurrent/TimeUnit;->HOURS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v2, v0, v1}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v2

    sub-long v2, p1, v2

    invoke-virtual {p0, v2, v3}, Ljava/util/concurrent/TimeUnit;->toMinutes(J)J

    move-result-wide v2

    .line 66
    sget-object p0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    sget-object v4, Ljava/util/concurrent/TimeUnit;->HOURS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v4, v0, v1}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v4

    sub-long v4, p1, v4

    sget-object v6, Ljava/util/concurrent/TimeUnit;->MINUTES:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v6, v2, v3}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v6

    sub-long/2addr v4, v6

    invoke-virtual {p0, v4, v5}, Ljava/util/concurrent/TimeUnit;->toSeconds(J)J

    move-result-wide v4

    .line 67
    const-string p0, "%02d:%02d:%02d"

    if-nez p3, :cond_0

    .line 68
    sget-object p1, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p3

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p4

    filled-new-array {p2, p3, p4}, [Ljava/lang/Object;

    move-result-object p2

    invoke-static {p1, p0, p2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 70
    :cond_0
    sget-object p3, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    sget-object v6, Ljava/util/concurrent/TimeUnit;->HOURS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v6, v0, v1}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v6

    sub-long/2addr p1, v6

    sget-object v6, Ljava/util/concurrent/TimeUnit;->MINUTES:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v6, v2, v3}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v6

    sub-long/2addr p1, v6

    sget-object v6, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v6, v4, v5}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v6

    sub-long/2addr p1, v6

    invoke-virtual {p3, p1, p2}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide p1

    const-wide/16 v6, 0xa

    cmp-long p3, v2, v6

    if-gez p3, :cond_1

    const/4 p3, 0x1

    goto :goto_0

    :cond_1
    const/4 p3, 0x0

    :goto_0
    if-eqz p4, :cond_4

    const-wide/16 v6, 0x0

    cmp-long p4, v0, v6

    if-nez p4, :cond_2

    cmp-long v6, v2, v6

    if-nez v6, :cond_2

    .line 74
    sget-object p0, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p3

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    filled-new-array {p3, p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string p2, "%02d.%03d"

    invoke-static {p0, p2, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2
    if-nez p4, :cond_4

    if-eqz p3, :cond_3

    .line 78
    sget-object p0, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p3

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p4

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    filled-new-array {p3, p4, p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string p2, "%02d:%02d.%03d"

    invoke-static {p0, p2, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 80
    :cond_3
    sget-object p0, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    filled-new-array {p1, p2}, [Ljava/lang/Object;

    move-result-object p1

    const-string p2, "%02d:%02d"

    invoke-static {p0, p2, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_4
    if-eqz p3, :cond_5

    .line 84
    sget-object p0, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p3

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p4

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    filled-new-array {p3, p4, v0, p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string p2, "%02d:%02d:%02d.%03d"

    invoke-static {p0, p2, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 86
    :cond_5
    sget-object p1, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p3

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p4

    filled-new-array {p2, p3, p4}, [Ljava/lang/Object;

    move-result-object p2

    invoke-static {p1, p0, p2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public elapsed()J
    .locals 4

    .line 55
    invoke-direct {p0}, Lcom/reandroid/commons/utils/ElapsedTime;->getDiff()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/reandroid/commons/utils/ElapsedTime;->previous:J

    add-long/2addr v0, v2

    return-wide v0
.end method

.method public isExpired(J)Z
    .locals 2

    .line 25
    invoke-virtual {p0}, Lcom/reandroid/commons/utils/ElapsedTime;->elapsed()J

    move-result-wide v0

    cmp-long p0, v0, p1

    if-ltz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isPaused()Z
    .locals 0

    .line 51
    iget-boolean p0, p0, Lcom/reandroid/commons/utils/ElapsedTime;->mIsPaused:Z

    return p0
.end method

.method public now()Ljava/lang/String;
    .locals 1

    const/4 v0, 0x1

    .line 18
    invoke-virtual {p0, v0}, Lcom/reandroid/commons/utils/ElapsedTime;->now(Z)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public now(Z)Ljava/lang/String;
    .locals 3

    .line 21
    invoke-virtual {p0}, Lcom/reandroid/commons/utils/ElapsedTime;->elapsed()J

    move-result-wide v0

    const/4 v2, 0x1

    .line 22
    invoke-direct {p0, v0, v1, v2, p1}, Lcom/reandroid/commons/utils/ElapsedTime;->msToDisplayTime(JZZ)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public pause()V
    .locals 2

    .line 37
    iget-boolean v0, p0, Lcom/reandroid/commons/utils/ElapsedTime;->mIsPaused:Z

    if-eqz v0, :cond_0

    return-void

    .line 40
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/commons/utils/ElapsedTime;->elapsed()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/reandroid/commons/utils/ElapsedTime;->previous:J

    const/4 v0, 0x1

    .line 41
    iput-boolean v0, p0, Lcom/reandroid/commons/utils/ElapsedTime;->mIsPaused:Z

    return-void
.end method

.method public remaining(J)Ljava/lang/String;
    .locals 2

    .line 28
    invoke-virtual {p0}, Lcom/reandroid/commons/utils/ElapsedTime;->elapsed()J

    move-result-wide v0

    sub-long/2addr p1, v0

    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-gez v0, :cond_0

    .line 31
    const-string p0, "--:--"

    return-object p0

    :cond_0
    const/4 v0, 0x1

    .line 33
    invoke-direct {p0, p1, p2, v0, v0}, Lcom/reandroid/commons/utils/ElapsedTime;->msToDisplayTime(JZZ)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public reset()V
    .locals 2

    .line 14
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/reandroid/commons/utils/ElapsedTime;->startTime:J

    const-wide/16 v0, 0x0

    .line 15
    iput-wide v0, p0, Lcom/reandroid/commons/utils/ElapsedTime;->previous:J

    return-void
.end method

.method public resume()V
    .locals 2

    .line 44
    iget-boolean v0, p0, Lcom/reandroid/commons/utils/ElapsedTime;->mIsPaused:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 47
    iput-boolean v0, p0, Lcom/reandroid/commons/utils/ElapsedTime;->mIsPaused:Z

    .line 48
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/reandroid/commons/utils/ElapsedTime;->startTime:J

    return-void
.end method
