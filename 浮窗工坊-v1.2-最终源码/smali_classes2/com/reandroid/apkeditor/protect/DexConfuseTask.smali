.class public abstract Lcom/reandroid/apkeditor/protect/DexConfuseTask;
.super Ljava/lang/Object;
.source "DexConfuseTask.java"

# interfaces
.implements Lcom/reandroid/apk/APKLogger;


# instance fields
.field private logTag:Ljava/lang/String;

.field private logger:Lcom/reandroid/apk/APKLogger;

.field private mTotalCount:J


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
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

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/reandroid/apkeditor/protect/DexConfuseTask;->logTag:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    iput-object p1, p0, Lcom/reandroid/apkeditor/protect/DexConfuseTask;->logTag:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public addCount()V
    .locals 4

    .line 62
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/protect/DexConfuseTask;->getTotalCount()J

    move-result-wide v0

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/apkeditor/protect/DexConfuseTask;->setTotalCount(J)V

    return-void
.end method

.method public apply(Lcom/reandroid/dex/model/DexClass;)Z
    .locals 2

    .line 43
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexClass;->edit()V

    .line 44
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexClass;->declaredMethods()Ljava/util/Iterator;

    move-result-object p1

    const/4 v0, 0x0

    .line 45
    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 46
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/model/DexMethod;

    invoke-virtual {p0, v1}, Lcom/reandroid/apkeditor/protect/DexConfuseTask;->apply(Lcom/reandroid/dex/model/DexMethod;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 47
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/protect/DexConfuseTask;->addCount()V

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method public abstract apply(Lcom/reandroid/dex/model/DexMethod;)Z
.end method

.method public abstract confuseLevel()I
.end method

.method public getTotalCount()J
    .locals 2

    .line 56
    iget-wide v0, p0, Lcom/reandroid/apkeditor/protect/DexConfuseTask;->mTotalCount:J

    return-wide v0
.end method

.method public isEnabled(I)Z
    .locals 0

    .line 39
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/protect/DexConfuseTask;->confuseLevel()I

    move-result p0

    if-lt p1, p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public logError(Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 2

    .line 85
    iget-object v0, p0, Lcom/reandroid/apkeditor/protect/DexConfuseTask;->logger:Lcom/reandroid/apk/APKLogger;

    if-eqz v0, :cond_0

    .line 87
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p0, p0, Lcom/reandroid/apkeditor/protect/DexConfuseTask;->logTag:Ljava/lang/String;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0, p2}, Lcom/reandroid/apk/APKLogger;->logError(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_0
    return-void
.end method

.method public logMessage(Ljava/lang/String;)V
    .locals 2

    .line 78
    iget-object v0, p0, Lcom/reandroid/apkeditor/protect/DexConfuseTask;->logger:Lcom/reandroid/apk/APKLogger;

    if-eqz v0, :cond_0

    .line 80
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p0, p0, Lcom/reandroid/apkeditor/protect/DexConfuseTask;->logTag:Ljava/lang/String;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0}, Lcom/reandroid/apk/APKLogger;->logMessage(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public logSummary()V
    .locals 3

    .line 66
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "total = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/apkeditor/protect/DexConfuseTask;->getTotalCount()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/apkeditor/protect/DexConfuseTask;->logMessage(Ljava/lang/String;)V

    return-void
.end method

.method public logVerbose(Ljava/lang/String;)V
    .locals 0

    .line 92
    iget-object p0, p0, Lcom/reandroid/apkeditor/protect/DexConfuseTask;->logger:Lcom/reandroid/apk/APKLogger;

    if-eqz p0, :cond_0

    .line 94
    invoke-interface {p0, p1}, Lcom/reandroid/apk/APKLogger;->logVerbose(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public setLogTag(Ljava/lang/String;)V
    .locals 0

    .line 69
    iput-object p1, p0, Lcom/reandroid/apkeditor/protect/DexConfuseTask;->logTag:Ljava/lang/String;

    return-void
.end method

.method public setLogger(Lcom/reandroid/apk/APKLogger;)Lcom/reandroid/apkeditor/protect/DexConfuseTask;
    .locals 0

    .line 72
    iput-object p1, p0, Lcom/reandroid/apkeditor/protect/DexConfuseTask;->logger:Lcom/reandroid/apk/APKLogger;

    return-object p0
.end method

.method public setTotalCount(J)V
    .locals 0

    .line 59
    iput-wide p1, p0, Lcom/reandroid/apkeditor/protect/DexConfuseTask;->mTotalCount:J

    return-void
.end method
