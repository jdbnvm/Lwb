.class public Lcom/reandroid/dex/model/DexMergeOptions;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/reandroid/dex/sections/MergeOptions;


# instance fields
.field private mergeStartDexFile:I

.field private final mergedSet:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/reandroid/dex/key/TypeKey;",
            ">;"
        }
    .end annotation
.end field

.field private final relocate:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/reandroid/dex/model/DexMergeOptions;-><init>(Z)V

    return-void
.end method

.method public constructor <init>(Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lcom/reandroid/dex/model/DexMergeOptions;->relocate:Z

    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    iput-object p1, p0, Lcom/reandroid/dex/model/DexMergeOptions;->mergedSet:Ljava/util/Set;

    return-void
.end method


# virtual methods
.method public getMergeStartDexFile()I
    .locals 0

    iget p0, p0, Lcom/reandroid/dex/model/DexMergeOptions;->mergeStartDexFile:I

    return p0
.end method

.method public onCreateNext(Lcom/reandroid/dex/sections/DexLayoutBlock;)Lcom/reandroid/dex/sections/DexLayoutBlock;
    .locals 3

    invoke-static {p1}, Lcom/reandroid/dex/model/DexLayout;->findDexFile(Lcom/reandroid/dex/sections/DexLayoutBlock;)Lcom/reandroid/dex/model/DexLayout;

    move-result-object p1

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexLayout;->getDexFile()Lcom/reandroid/dex/model/DexFile;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/dex/model/DexFile;->getDexDirectory()Lcom/reandroid/dex/model/DexDirectory;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Lcom/reandroid/dex/model/DexDirectory;->getLast()Lcom/reandroid/dex/model/DexFile;

    move-result-object v2

    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexLayout;->getDexFile()Lcom/reandroid/dex/model/DexFile;

    move-result-object p1

    if-ne v2, p1, :cond_1

    invoke-virtual {v1}, Lcom/reandroid/dex/model/DexDirectory;->createDefault()Lcom/reandroid/dex/model/DexFile;

    move-result-object p1

    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexFile;->getIndex()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/model/DexMergeOptions;->setMergeStartDexFile(I)V

    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexFile;->getFirst()Lcom/reandroid/dex/model/DexLayout;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexLayout;->getDexLayoutBlock()Lcom/reandroid/dex/sections/DexLayoutBlock;

    move-result-object p0

    return-object p0

    :cond_1
    return-object v0
.end method

.method public onDexFull(Lcom/reandroid/dex/sections/DexLayoutBlock;Lcom/reandroid/dex/id/ClassId;)V
    .locals 1

    invoke-static {p2}, Lcom/reandroid/dex/model/DexLayout;->findDexFile(Lcom/reandroid/dex/id/ClassId;)Lcom/reandroid/dex/model/DexLayout;

    move-result-object p2

    if-eqz p2, :cond_0

    invoke-static {p1}, Lcom/reandroid/dex/model/DexLayout;->findDexFile(Lcom/reandroid/dex/sections/DexLayoutBlock;)Lcom/reandroid/dex/model/DexLayout;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/reandroid/dex/model/DexLayout;->getDexFile()Lcom/reandroid/dex/model/DexFile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/model/DexFile;->getDexDirectory()Lcom/reandroid/dex/model/DexDirectory;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p2}, Lcom/reandroid/dex/model/DexLayout;->getDexFile()Lcom/reandroid/dex/model/DexFile;

    move-result-object p2

    invoke-virtual {p2}, Lcom/reandroid/dex/model/DexFile;->getDexDirectory()Lcom/reandroid/dex/model/DexDirectory;

    move-result-object p2

    if-eq v0, p2, :cond_0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/DexMergeOptions;->onCreateNext(Lcom/reandroid/dex/sections/DexLayoutBlock;)Lcom/reandroid/dex/sections/DexLayoutBlock;

    :cond_0
    return-void
.end method

.method public onDuplicate(Lcom/reandroid/dex/id/ClassId;)V
    .locals 1

    iget-boolean v0, p0, Lcom/reandroid/dex/model/DexMergeOptions;->relocate:Z

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lcom/reandroid/dex/id/ClassId;->removeSelf()V

    :cond_0
    iget-object p0, p0, Lcom/reandroid/dex/model/DexMergeOptions;->mergedSet:Ljava/util/Set;

    invoke-virtual {p1}, Lcom/reandroid/dex/id/ClassId;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public onMergeError(Lcom/reandroid/dex/sections/DexLayoutBlock;Lcom/reandroid/dex/id/ClassId;Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public onMergeError(Lcom/reandroid/dex/sections/DexLayoutBlock;Lcom/reandroid/dex/sections/SectionList;Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public onMergeSuccess(Lcom/reandroid/dex/id/ClassId;Lcom/reandroid/dex/key/TypeKey;)V
    .locals 0

    iget-boolean p1, p0, Lcom/reandroid/dex/model/DexMergeOptions;->relocate:Z

    if-nez p1, :cond_0

    iget-object p0, p0, Lcom/reandroid/dex/model/DexMergeOptions;->mergedSet:Ljava/util/Set;

    invoke-interface {p0, p2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method public relocateClass()Z
    .locals 0

    iget-boolean p0, p0, Lcom/reandroid/dex/model/DexMergeOptions;->relocate:Z

    return p0
.end method

.method public setMergeStartDexFile(I)V
    .locals 0

    iput p1, p0, Lcom/reandroid/dex/model/DexMergeOptions;->mergeStartDexFile:I

    return-void
.end method

.method public skipMerging(Lcom/reandroid/dex/id/ClassId;Lcom/reandroid/dex/key/TypeKey;)Z
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/model/DexMergeOptions;->mergedSet:Ljava/util/Set;

    invoke-interface {p0, p2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method
