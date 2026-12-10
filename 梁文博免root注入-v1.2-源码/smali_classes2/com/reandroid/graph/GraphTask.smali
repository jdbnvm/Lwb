.class public abstract Lcom/reandroid/graph/GraphTask;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/reandroid/common/DiagnosticsReporter;


# instance fields
.field private reporter:Lcom/reandroid/common/DiagnosticsReporter;

.field private reporterTag:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/reandroid/graph/GraphTask;->reporterTag:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public abstract apply()V
.end method

.method public debug(Ljava/lang/String;)V
    .locals 3

    invoke-virtual {p0}, Lcom/reandroid/graph/GraphTask;->isDebugEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/graph/GraphTask;->getReporter()Lcom/reandroid/common/DiagnosticsReporter;

    move-result-object v0

    if-eqz v0, :cond_0

    new-instance v1, Lcom/reandroid/common/DiagnosticMessage$StringMessage;

    sget-object v2, Lcom/reandroid/common/DiagnosticMessage$Type;->DEBUG:Lcom/reandroid/common/DiagnosticMessage$Type;

    invoke-virtual {p0}, Lcom/reandroid/graph/GraphTask;->getReporterTag()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, v2, p0, p1}, Lcom/reandroid/common/DiagnosticMessage$StringMessage;-><init>(Lcom/reandroid/common/DiagnosticMessage$Type;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Lcom/reandroid/common/DiagnosticsReporter;->report(Lcom/reandroid/common/DiagnosticMessage;)V

    :cond_0
    return-void
.end method

.method public getReporter()Lcom/reandroid/common/DiagnosticsReporter;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/graph/GraphTask;->reporter:Lcom/reandroid/common/DiagnosticsReporter;

    return-object p0
.end method

.method public getReporterTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/graph/GraphTask;->reporterTag:Ljava/lang/String;

    return-object p0
.end method

.method public info(Ljava/lang/String;)V
    .locals 3

    invoke-virtual {p0}, Lcom/reandroid/graph/GraphTask;->getReporter()Lcom/reandroid/common/DiagnosticsReporter;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/reandroid/common/DiagnosticsReporter;->isReportEnabled()Z

    move-result v1

    if-eqz v1, :cond_0

    new-instance v1, Lcom/reandroid/common/DiagnosticMessage$StringMessage;

    sget-object v2, Lcom/reandroid/common/DiagnosticMessage$Type;->INFO:Lcom/reandroid/common/DiagnosticMessage$Type;

    invoke-virtual {p0}, Lcom/reandroid/graph/GraphTask;->getReporterTag()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, v2, p0, p1}, Lcom/reandroid/common/DiagnosticMessage$StringMessage;-><init>(Lcom/reandroid/common/DiagnosticMessage$Type;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Lcom/reandroid/common/DiagnosticsReporter;->report(Lcom/reandroid/common/DiagnosticMessage;)V

    :cond_0
    return-void
.end method

.method public isDebugEnabled()Z
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/graph/GraphTask;->getReporter()Lcom/reandroid/common/DiagnosticsReporter;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/graph/GraphTask;->isReportEnabled()Z

    move-result p0

    if-eqz p0, :cond_0

    invoke-interface {v0}, Lcom/reandroid/common/DiagnosticsReporter;->isDebugEnabled()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    return v1
.end method

.method public isReportEnabled()Z
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/graph/GraphTask;->getReporter()Lcom/reandroid/common/DiagnosticsReporter;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lcom/reandroid/common/DiagnosticsReporter;->isReportEnabled()Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isVerboseEnabled()Z
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/graph/GraphTask;->getReporter()Lcom/reandroid/common/DiagnosticsReporter;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/graph/GraphTask;->isReportEnabled()Z

    move-result p0

    if-eqz p0, :cond_0

    invoke-interface {v0}, Lcom/reandroid/common/DiagnosticsReporter;->isVerboseEnabled()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    return v1
.end method

.method public report(Lcom/reandroid/common/DiagnosticMessage;)V
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/graph/GraphTask;->getReporter()Lcom/reandroid/common/DiagnosticsReporter;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lcom/reandroid/common/DiagnosticsReporter;->isReportEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0, p1}, Lcom/reandroid/common/DiagnosticsReporter;->report(Lcom/reandroid/common/DiagnosticMessage;)V

    :cond_0
    return-void
.end method

.method public setReporter(Lcom/reandroid/common/DiagnosticsReporter;)Lcom/reandroid/graph/GraphTask;
    .locals 0

    if-eq p1, p0, :cond_0

    iput-object p1, p0, Lcom/reandroid/graph/GraphTask;->reporter:Lcom/reandroid/common/DiagnosticsReporter;

    return-object p0

    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Can not set reporter to itself"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public setReporterTag(Ljava/lang/String;)Lcom/reandroid/graph/GraphTask;
    .locals 0

    iput-object p1, p0, Lcom/reandroid/graph/GraphTask;->reporterTag:Ljava/lang/String;

    return-object p0
.end method

.method public verbose(Ljava/lang/String;)V
    .locals 3

    invoke-virtual {p0}, Lcom/reandroid/graph/GraphTask;->isVerboseEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/graph/GraphTask;->getReporter()Lcom/reandroid/common/DiagnosticsReporter;

    move-result-object v0

    if-eqz v0, :cond_0

    new-instance v1, Lcom/reandroid/common/DiagnosticMessage$StringMessage;

    sget-object v2, Lcom/reandroid/common/DiagnosticMessage$Type;->VERBOSE:Lcom/reandroid/common/DiagnosticMessage$Type;

    invoke-virtual {p0}, Lcom/reandroid/graph/GraphTask;->getReporterTag()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, v2, p0, p1}, Lcom/reandroid/common/DiagnosticMessage$StringMessage;-><init>(Lcom/reandroid/common/DiagnosticMessage$Type;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Lcom/reandroid/common/DiagnosticsReporter;->report(Lcom/reandroid/common/DiagnosticMessage;)V

    :cond_0
    return-void
.end method

.method public warn(Ljava/lang/String;)V
    .locals 3

    invoke-virtual {p0}, Lcom/reandroid/graph/GraphTask;->getReporter()Lcom/reandroid/common/DiagnosticsReporter;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/reandroid/common/DiagnosticsReporter;->isReportEnabled()Z

    move-result v1

    if-eqz v1, :cond_0

    new-instance v1, Lcom/reandroid/common/DiagnosticMessage$StringMessage;

    sget-object v2, Lcom/reandroid/common/DiagnosticMessage$Type;->WARN:Lcom/reandroid/common/DiagnosticMessage$Type;

    invoke-virtual {p0}, Lcom/reandroid/graph/GraphTask;->getReporterTag()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, v2, p0, p1}, Lcom/reandroid/common/DiagnosticMessage$StringMessage;-><init>(Lcom/reandroid/common/DiagnosticMessage$Type;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Lcom/reandroid/common/DiagnosticsReporter;->report(Lcom/reandroid/common/DiagnosticMessage;)V

    :cond_0
    return-void
.end method
