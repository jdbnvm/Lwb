.class public Lcom/reandroid/archive/writer/HeaderInterceptorChain;
.super Ljava/lang/Object;
.source "HeaderInterceptorChain.java"

# interfaces
.implements Lcom/reandroid/archive/writer/HeaderInterceptor;


# instance fields
.field private archiveInfo:Lcom/reandroid/archive/ArchiveInfo;

.field private dataDescriptorFactory:Lcom/reandroid/archive/writer/DataDescriptorFactory;

.field private headerInterceptor:Lcom/reandroid/archive/writer/HeaderInterceptor;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static createDefault()Lcom/reandroid/archive/writer/HeaderInterceptorChain;
    .locals 2

    .line 100
    new-instance v0, Lcom/reandroid/archive/writer/HeaderInterceptorChain;

    invoke-direct {v0}, Lcom/reandroid/archive/writer/HeaderInterceptorChain;-><init>()V

    .line 101
    invoke-static {}, Lcom/reandroid/archive/ArchiveInfo;->apk()Lcom/reandroid/archive/ArchiveInfo;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/archive/writer/HeaderInterceptorChain;->setArchiveInfo(Lcom/reandroid/archive/ArchiveInfo;)V

    .line 102
    sget-object v1, Lcom/reandroid/archive/writer/DataDescriptorFactory;->NO_ACTION:Lcom/reandroid/archive/writer/DataDescriptorFactory;

    invoke-virtual {v0, v1}, Lcom/reandroid/archive/writer/HeaderInterceptorChain;->setDataDescriptorFactory(Lcom/reandroid/archive/writer/DataDescriptorFactory;)V

    return-object v0
.end method


# virtual methods
.method public getArchiveInfo()Lcom/reandroid/archive/ArchiveInfo;
    .locals 0

    .line 45
    iget-object p0, p0, Lcom/reandroid/archive/writer/HeaderInterceptorChain;->archiveInfo:Lcom/reandroid/archive/ArchiveInfo;

    return-object p0
.end method

.method public getDataDescriptorFactory()Lcom/reandroid/archive/writer/DataDescriptorFactory;
    .locals 1

    .line 33
    iget-object v0, p0, Lcom/reandroid/archive/writer/HeaderInterceptorChain;->dataDescriptorFactory:Lcom/reandroid/archive/writer/DataDescriptorFactory;

    if-nez v0, :cond_0

    .line 35
    sget-object v0, Lcom/reandroid/archive/writer/DataDescriptorFactory;->NO_ACTION:Lcom/reandroid/archive/writer/DataDescriptorFactory;

    .line 36
    iput-object v0, p0, Lcom/reandroid/archive/writer/HeaderInterceptorChain;->dataDescriptorFactory:Lcom/reandroid/archive/writer/DataDescriptorFactory;

    :cond_0
    return-object v0
.end method

.method public getHeaderInterceptor()Lcom/reandroid/archive/writer/HeaderInterceptor;
    .locals 0

    .line 61
    iget-object p0, p0, Lcom/reandroid/archive/writer/HeaderInterceptorChain;->headerInterceptor:Lcom/reandroid/archive/writer/HeaderInterceptor;

    return-object p0
.end method

.method public isDisabled()Z
    .locals 1

    .line 52
    invoke-virtual {p0}, Lcom/reandroid/archive/writer/HeaderInterceptorChain;->getArchiveInfo()Lcom/reandroid/archive/ArchiveInfo;

    move-result-object v0

    if-nez v0, :cond_0

    .line 53
    invoke-virtual {p0}, Lcom/reandroid/archive/writer/HeaderInterceptorChain;->getHeaderInterceptor()Lcom/reandroid/archive/writer/HeaderInterceptor;

    move-result-object v0

    if-nez v0, :cond_0

    .line 54
    invoke-virtual {p0}, Lcom/reandroid/archive/writer/HeaderInterceptorChain;->getDataDescriptorFactory()Lcom/reandroid/archive/writer/DataDescriptorFactory;

    move-result-object p0

    sget-object v0, Lcom/reandroid/archive/writer/DataDescriptorFactory;->NO_ACTION:Lcom/reandroid/archive/writer/DataDescriptorFactory;

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public onWriteCeh(Lcom/reandroid/archive/block/CentralEntryHeader;)V
    .locals 1

    .line 89
    invoke-virtual {p0}, Lcom/reandroid/archive/writer/HeaderInterceptorChain;->getArchiveInfo()Lcom/reandroid/archive/ArchiveInfo;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 91
    invoke-interface {v0, p1}, Lcom/reandroid/archive/writer/HeaderInterceptor;->onWriteCeh(Lcom/reandroid/archive/block/CentralEntryHeader;)V

    .line 93
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/archive/writer/HeaderInterceptorChain;->getHeaderInterceptor()Lcom/reandroid/archive/writer/HeaderInterceptor;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 95
    invoke-interface {p0, p1}, Lcom/reandroid/archive/writer/HeaderInterceptor;->onWriteCeh(Lcom/reandroid/archive/block/CentralEntryHeader;)V

    :cond_1
    return-void
.end method

.method public onWriteDD(Lcom/reandroid/archive/block/DataDescriptor;)V
    .locals 1

    .line 78
    invoke-virtual {p0}, Lcom/reandroid/archive/writer/HeaderInterceptorChain;->getArchiveInfo()Lcom/reandroid/archive/ArchiveInfo;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 80
    invoke-interface {v0, p1}, Lcom/reandroid/archive/writer/HeaderInterceptor;->onWriteDD(Lcom/reandroid/archive/block/DataDescriptor;)V

    .line 82
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/archive/writer/HeaderInterceptorChain;->getHeaderInterceptor()Lcom/reandroid/archive/writer/HeaderInterceptor;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 84
    invoke-interface {p0, p1}, Lcom/reandroid/archive/writer/HeaderInterceptor;->onWriteDD(Lcom/reandroid/archive/block/DataDescriptor;)V

    :cond_1
    return-void
.end method

.method public onWriteLfh(Lcom/reandroid/archive/block/LocalFileHeader;)V
    .locals 1

    .line 65
    invoke-virtual {p0}, Lcom/reandroid/archive/writer/HeaderInterceptorChain;->getDataDescriptorFactory()Lcom/reandroid/archive/writer/DataDescriptorFactory;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/reandroid/archive/writer/DataDescriptorFactory;->createDataDescriptor(Lcom/reandroid/archive/block/LocalFileHeader;)V

    .line 66
    invoke-virtual {p0}, Lcom/reandroid/archive/writer/HeaderInterceptorChain;->getArchiveInfo()Lcom/reandroid/archive/ArchiveInfo;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 68
    invoke-interface {v0, p1}, Lcom/reandroid/archive/writer/HeaderInterceptor;->onWriteLfh(Lcom/reandroid/archive/block/LocalFileHeader;)V

    .line 70
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/archive/writer/HeaderInterceptorChain;->getHeaderInterceptor()Lcom/reandroid/archive/writer/HeaderInterceptor;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 72
    invoke-interface {p0, p1}, Lcom/reandroid/archive/writer/HeaderInterceptor;->onWriteLfh(Lcom/reandroid/archive/block/LocalFileHeader;)V

    :cond_1
    return-void
.end method

.method public setArchiveInfo(Lcom/reandroid/archive/ArchiveInfo;)V
    .locals 0

    .line 48
    iput-object p1, p0, Lcom/reandroid/archive/writer/HeaderInterceptorChain;->archiveInfo:Lcom/reandroid/archive/ArchiveInfo;

    return-void
.end method

.method public setDataDescriptorFactory(Lcom/reandroid/archive/writer/DataDescriptorFactory;)V
    .locals 0

    .line 41
    iput-object p1, p0, Lcom/reandroid/archive/writer/HeaderInterceptorChain;->dataDescriptorFactory:Lcom/reandroid/archive/writer/DataDescriptorFactory;

    return-void
.end method

.method public setHeaderInterceptor(Lcom/reandroid/archive/writer/HeaderInterceptor;)V
    .locals 0

    .line 58
    iput-object p1, p0, Lcom/reandroid/archive/writer/HeaderInterceptorChain;->headerInterceptor:Lcom/reandroid/archive/writer/HeaderInterceptor;

    return-void
.end method
