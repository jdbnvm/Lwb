.class public abstract Lcom/reandroid/apkeditor/protect/Confuser;
.super Ljava/lang/Object;
.source "Confuser.java"

# interfaces
.implements Lcom/reandroid/apk/APKLogger;


# instance fields
.field private filePaths:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final logTag:Ljava/lang/String;

.field private final protector:Lcom/reandroid/apkeditor/protect/Protector;


# direct methods
.method public constructor <init>(Lcom/reandroid/apkeditor/protect/Protector;Ljava/lang/String;)V
    .locals 0

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    iput-object p1, p0, Lcom/reandroid/apkeditor/protect/Confuser;->protector:Lcom/reandroid/apkeditor/protect/Protector;

    .line 35
    iput-object p2, p0, Lcom/reandroid/apkeditor/protect/Confuser;->logTag:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public abstract confuse()V
.end method

.method public containsFilePath(Ljava/lang/String;)Z
    .locals 0

    .line 42
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/protect/Confuser;->getFilePaths()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public getApkModule()Lcom/reandroid/apk/ApkModule;
    .locals 0

    .line 75
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/protect/Confuser;->getProtector()Lcom/reandroid/apkeditor/protect/Protector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/apkeditor/protect/Protector;->getApkModule()Lcom/reandroid/apk/ApkModule;

    move-result-object p0

    return-object p0
.end method

.method public getFilePaths()Ljava/util/Set;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 50
    iget-object v0, p0, Lcom/reandroid/apkeditor/protect/Confuser;->filePaths:Ljava/util/Set;

    if-nez v0, :cond_0

    .line 52
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/protect/Confuser;->getApkModule()Lcom/reandroid/apk/ApkModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/apk/ApkModule;->getZipEntryMap()Lcom/reandroid/archive/ZipEntryMap;

    move-result-object v0

    .line 55
    invoke-virtual {v0}, Lcom/reandroid/archive/ZipEntryMap;->iterator()Ljava/util/Iterator;

    move-result-object v1

    new-instance v2, Lcom/reandroid/apkeditor/protect/Confuser$$ExternalSyntheticLambda0;

    invoke-direct {v2}, Lcom/reandroid/apkeditor/protect/Confuser$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v1, v2}, Lcom/reandroid/utils/collection/ComputeIterator;->of(Ljava/util/Iterator;Ljava/util/function/Function;)Ljava/util/Iterator;

    move-result-object v1

    .line 54
    invoke-static {v1}, Lcom/reandroid/utils/collection/CollectionUtil;->toHashSet(Ljava/util/Iterator;)Ljava/util/HashSet;

    move-result-object v1

    iput-object v1, p0, Lcom/reandroid/apkeditor/protect/Confuser;->filePaths:Ljava/util/Set;

    .line 57
    invoke-virtual {v0}, Lcom/reandroid/archive/ZipEntryMap;->iterator()Ljava/util/Iterator;

    move-result-object v0

    new-instance v2, Lcom/reandroid/apkeditor/protect/Confuser$$ExternalSyntheticLambda1;

    invoke-direct {v2}, Lcom/reandroid/apkeditor/protect/Confuser$$ExternalSyntheticLambda1;-><init>()V

    invoke-static {v0, v2}, Lcom/reandroid/utils/collection/ComputeIterator;->of(Ljava/util/Iterator;Ljava/util/function/Function;)Ljava/util/Iterator;

    move-result-object v0

    .line 56
    invoke-static {v0}, Lcom/reandroid/utils/collection/CollectionUtil;->toHashSet(Ljava/util/Iterator;)Ljava/util/HashSet;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 60
    :cond_0
    iget-object p0, p0, Lcom/reandroid/apkeditor/protect/Confuser;->filePaths:Ljava/util/Set;

    return-object p0
.end method

.method public getOptions()Lcom/reandroid/apkeditor/protect/ProtectorOptions;
    .locals 0

    .line 72
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/protect/Confuser;->getProtector()Lcom/reandroid/apkeditor/protect/Protector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/apkeditor/protect/Protector;->getOptions()Lcom/reandroid/apkeditor/protect/ProtectorOptions;

    move-result-object p0

    return-object p0
.end method

.method public getProtector()Lcom/reandroid/apkeditor/protect/Protector;
    .locals 0

    .line 69
    iget-object p0, p0, Lcom/reandroid/apkeditor/protect/Confuser;->protector:Lcom/reandroid/apkeditor/protect/Protector;

    return-object p0
.end method

.method public isKeepAllTypes()Z
    .locals 0

    .line 66
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/protect/Confuser;->getOptions()Lcom/reandroid/apkeditor/protect/ProtectorOptions;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/apkeditor/protect/ProtectorOptions;->isKeepAllTypes()Z

    move-result p0

    return p0
.end method

.method public isKeepType(Ljava/lang/String;)Z
    .locals 0

    .line 63
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/protect/Confuser;->getOptions()Lcom/reandroid/apkeditor/protect/ProtectorOptions;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/apkeditor/protect/ProtectorOptions;->isKeepType(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public logError(Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 0

    .line 84
    iget-object p0, p0, Lcom/reandroid/apkeditor/protect/Confuser;->protector:Lcom/reandroid/apkeditor/protect/Protector;

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/apkeditor/protect/Protector;->logError(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public logMessage(Ljava/lang/String;)V
    .locals 2

    .line 80
    iget-object v0, p0, Lcom/reandroid/apkeditor/protect/Confuser;->protector:Lcom/reandroid/apkeditor/protect/Protector;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p0, p0, Lcom/reandroid/apkeditor/protect/Confuser;->logTag:Ljava/lang/String;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/reandroid/apkeditor/protect/Protector;->logMessage(Ljava/lang/String;)V

    return-void
.end method

.method public logVerbose(Ljava/lang/String;)V
    .locals 0

    .line 88
    iget-object p0, p0, Lcom/reandroid/apkeditor/protect/Confuser;->protector:Lcom/reandroid/apkeditor/protect/Protector;

    invoke-virtual {p0, p1}, Lcom/reandroid/apkeditor/protect/Protector;->logVerbose(Ljava/lang/String;)V

    return-void
.end method

.method public onPathChanged(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 45
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/protect/Confuser;->getFilePaths()Ljava/util/Set;

    move-result-object v0

    .line 46
    invoke-interface {v0, p2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 47
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " -> "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/apkeditor/protect/Confuser;->logVerbose(Ljava/lang/String;)V

    return-void
.end method
