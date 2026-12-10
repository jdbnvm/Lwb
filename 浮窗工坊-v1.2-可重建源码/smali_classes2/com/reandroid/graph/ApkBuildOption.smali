.class public Lcom/reandroid/graph/ApkBuildOption;
.super Ljava/lang/Object;
.source "ApkBuildOption.java"


# instance fields
.field private cleanAnnotations:Z

.field private keepClassesFilter:Ljava/util/function/Predicate;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Predicate<",
            "-",
            "Lcom/reandroid/dex/key/TypeKey;",
            ">;"
        }
    .end annotation
.end field

.field private final keepClassesList:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/reandroid/dex/key/TypeKey;",
            ">;"
        }
    .end annotation
.end field

.field private mMergeOption:Lcom/reandroid/arsc/refactor/ResourceMergeOption;

.field private minifyClasses:Z

.field private minifyFields:Z

.field private minifyMethods:Z

.field private minifyResources:Z

.field private processClassNamesOnStrings:Z


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 31
    iput-boolean v0, p0, Lcom/reandroid/graph/ApkBuildOption;->minifyResources:Z

    .line 32
    iput-boolean v0, p0, Lcom/reandroid/graph/ApkBuildOption;->minifyClasses:Z

    .line 33
    iput-boolean v0, p0, Lcom/reandroid/graph/ApkBuildOption;->minifyFields:Z

    const/4 v1, 0x0

    .line 34
    iput-boolean v1, p0, Lcom/reandroid/graph/ApkBuildOption;->minifyMethods:Z

    .line 36
    iput-boolean v0, p0, Lcom/reandroid/graph/ApkBuildOption;->cleanAnnotations:Z

    .line 38
    iput-boolean v0, p0, Lcom/reandroid/graph/ApkBuildOption;->processClassNamesOnStrings:Z

    .line 42
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/reandroid/graph/ApkBuildOption;->keepClassesList:Ljava/util/Set;

    return-void
.end method


# virtual methods
.method public addKeepClasses(Lcom/reandroid/dex/key/TypeKey;)V
    .locals 0

    .line 123
    iget-object p0, p0, Lcom/reandroid/graph/ApkBuildOption;->keepClassesList:Ljava/util/Set;

    invoke-virtual {p1}, Lcom/reandroid/dex/key/TypeKey;->getDeclaring()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public clearKeepClasses()V
    .locals 0

    .line 120
    iget-object p0, p0, Lcom/reandroid/graph/ApkBuildOption;->keepClassesList:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->clear()V

    return-void
.end method

.method public getKeepClasses()Ljava/util/function/Predicate;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/function/Predicate<",
            "-",
            "Lcom/reandroid/dex/key/TypeKey;",
            ">;"
        }
    .end annotation

    .line 102
    invoke-virtual {p0}, Lcom/reandroid/graph/ApkBuildOption;->getKeepClassesFilter()Ljava/util/function/Predicate;

    move-result-object v0

    .line 103
    invoke-virtual {p0}, Lcom/reandroid/graph/ApkBuildOption;->getKeepClassesListFilter()Ljava/util/function/Predicate;

    move-result-object p0

    .line 102
    invoke-static {v0, p0}, Lcom/reandroid/utils/collection/CollectionUtil;->orFilter(Ljava/util/function/Predicate;Ljava/util/function/Predicate;)Ljava/util/function/Predicate;

    move-result-object p0

    return-object p0
.end method

.method public getKeepClassesFilter()Ljava/util/function/Predicate;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/function/Predicate<",
            "-",
            "Lcom/reandroid/dex/key/TypeKey;",
            ">;"
        }
    .end annotation

    .line 106
    iget-object p0, p0, Lcom/reandroid/graph/ApkBuildOption;->keepClassesFilter:Ljava/util/function/Predicate;

    return-object p0
.end method

.method public getKeepClassesListFilter()Ljava/util/function/Predicate;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/function/Predicate<",
            "-",
            "Lcom/reandroid/dex/key/TypeKey;",
            ">;"
        }
    .end annotation

    .line 113
    iget-object p0, p0, Lcom/reandroid/graph/ApkBuildOption;->keepClassesList:Ljava/util/Set;

    .line 114
    invoke-interface {p0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 115
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Lcom/reandroid/graph/ApkBuildOption$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/reandroid/graph/ApkBuildOption$$ExternalSyntheticLambda0;-><init>(Ljava/util/Set;)V

    return-object v0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getResourceMergeOption()Lcom/reandroid/arsc/refactor/ResourceMergeOption;
    .locals 1

    .line 90
    iget-object v0, p0, Lcom/reandroid/graph/ApkBuildOption;->mMergeOption:Lcom/reandroid/arsc/refactor/ResourceMergeOption;

    if-nez v0, :cond_0

    .line 92
    new-instance v0, Lcom/reandroid/arsc/refactor/ResourceMergeOption;

    invoke-direct {v0}, Lcom/reandroid/arsc/refactor/ResourceMergeOption;-><init>()V

    .line 93
    iput-object v0, p0, Lcom/reandroid/graph/ApkBuildOption;->mMergeOption:Lcom/reandroid/arsc/refactor/ResourceMergeOption;

    :cond_0
    return-object v0
.end method

.method public isCleanAnnotations()Z
    .locals 0

    .line 75
    iget-boolean p0, p0, Lcom/reandroid/graph/ApkBuildOption;->cleanAnnotations:Z

    return p0
.end method

.method public isMinifyClasses()Z
    .locals 0

    .line 55
    iget-boolean p0, p0, Lcom/reandroid/graph/ApkBuildOption;->minifyClasses:Z

    return p0
.end method

.method public isMinifyFields()Z
    .locals 0

    .line 62
    iget-boolean p0, p0, Lcom/reandroid/graph/ApkBuildOption;->minifyFields:Z

    return p0
.end method

.method public isMinifyMethods()Z
    .locals 0

    .line 68
    iget-boolean p0, p0, Lcom/reandroid/graph/ApkBuildOption;->minifyMethods:Z

    return p0
.end method

.method public isMinifyResources()Z
    .locals 0

    .line 49
    iget-boolean p0, p0, Lcom/reandroid/graph/ApkBuildOption;->minifyResources:Z

    return p0
.end method

.method public isProcessClassNamesOnStrings()Z
    .locals 0

    .line 82
    iget-boolean p0, p0, Lcom/reandroid/graph/ApkBuildOption;->processClassNamesOnStrings:Z

    return p0
.end method

.method public readKeepClassesList(Ljava/io/File;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 126
    invoke-static {p1}, Lcom/reandroid/dex/smali/SmaliReader;->of(Ljava/io/File;)Lcom/reandroid/dex/smali/SmaliReader;

    move-result-object p1

    .line 127
    iget-object p0, p0, Lcom/reandroid/graph/ApkBuildOption;->keepClassesList:Ljava/util/Set;

    .line 128
    :goto_0
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->finished()Z

    move-result v0

    if-nez v0, :cond_0

    .line 129
    invoke-static {p1}, Lcom/reandroid/dex/key/TypeKey;->read(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/key/TypeKey;->getDeclaring()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 130
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    goto :goto_0

    :cond_0
    return-void
.end method

.method public readKeepResourceNameList(Ljava/io/File;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 134
    invoke-virtual {p0}, Lcom/reandroid/graph/ApkBuildOption;->getResourceMergeOption()Lcom/reandroid/arsc/refactor/ResourceMergeOption;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/refactor/ResourceMergeOption;->readKeepResourceNameList(Ljava/io/File;)V

    return-void
.end method

.method public setCleanAnnotations(Z)V
    .locals 0

    .line 78
    iput-boolean p1, p0, Lcom/reandroid/graph/ApkBuildOption;->cleanAnnotations:Z

    return-void
.end method

.method public setKeepClassesFilter(Ljava/util/function/Predicate;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "-",
            "Lcom/reandroid/dex/key/TypeKey;",
            ">;)V"
        }
    .end annotation

    .line 109
    iput-object p1, p0, Lcom/reandroid/graph/ApkBuildOption;->keepClassesFilter:Ljava/util/function/Predicate;

    return-void
.end method

.method public setMinifyClasses(Z)V
    .locals 0

    .line 58
    iput-boolean p1, p0, Lcom/reandroid/graph/ApkBuildOption;->minifyClasses:Z

    return-void
.end method

.method public setMinifyFields(Z)V
    .locals 0

    .line 65
    iput-boolean p1, p0, Lcom/reandroid/graph/ApkBuildOption;->minifyFields:Z

    return-void
.end method

.method public setMinifyMethods(Z)V
    .locals 0

    .line 71
    iput-boolean p1, p0, Lcom/reandroid/graph/ApkBuildOption;->minifyMethods:Z

    return-void
.end method

.method public setMinifyResources(Z)V
    .locals 0

    .line 52
    iput-boolean p1, p0, Lcom/reandroid/graph/ApkBuildOption;->minifyResources:Z

    return-void
.end method

.method public setProcessClassNamesOnStrings(Z)V
    .locals 0

    .line 85
    iput-boolean p1, p0, Lcom/reandroid/graph/ApkBuildOption;->processClassNamesOnStrings:Z

    return-void
.end method

.method public setResourceMergeOption(Lcom/reandroid/arsc/refactor/ResourceMergeOption;)V
    .locals 0

    .line 98
    iput-object p1, p0, Lcom/reandroid/graph/ApkBuildOption;->mMergeOption:Lcom/reandroid/arsc/refactor/ResourceMergeOption;

    return-void
.end method
