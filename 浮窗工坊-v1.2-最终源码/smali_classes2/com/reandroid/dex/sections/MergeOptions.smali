.class public interface abstract Lcom/reandroid/dex/sections/MergeOptions;
.super Ljava/lang/Object;
.source "MergeOptions.java"


# static fields
.field public static final DEFAULT:Lcom/reandroid/dex/sections/MergeOptions;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 60
    new-instance v0, Lcom/reandroid/dex/sections/MergeOptions$1;

    invoke-direct {v0}, Lcom/reandroid/dex/sections/MergeOptions$1;-><init>()V

    sput-object v0, Lcom/reandroid/dex/sections/MergeOptions;->DEFAULT:Lcom/reandroid/dex/sections/MergeOptions;

    return-void
.end method


# virtual methods
.method public getMergeStartDexFile()I
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public isEmptyDexFile(Lcom/reandroid/dex/sections/DexContainerBlock;)Z
    .locals 2

    const/4 v0, 0x1

    if-eqz p1, :cond_1

    .line 49
    invoke-virtual {p1}, Lcom/reandroid/dex/sections/DexContainerBlock;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    .line 52
    invoke-virtual {p1}, Lcom/reandroid/dex/sections/DexContainerBlock;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/sections/DexLayoutBlock;

    .line 53
    invoke-interface {p0, v1}, Lcom/reandroid/dex/sections/MergeOptions;->isEmptyDexFile(Lcom/reandroid/dex/sections/DexLayoutBlock;)Z

    move-result v1

    if-nez v1, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_1
    return v0
.end method

.method public isEmptyDexFile(Lcom/reandroid/dex/sections/DexLayoutBlock;)Z
    .locals 3

    const/4 v0, 0x1

    if-eqz p1, :cond_1

    .line 37
    invoke-virtual {p1}, Lcom/reandroid/dex/sections/DexLayoutBlock;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    .line 40
    sget-object v1, Lcom/reandroid/dex/sections/SectionType;->CLASS_ID:Lcom/reandroid/dex/sections/SectionType;

    invoke-virtual {p1, v1}, Lcom/reandroid/dex/sections/DexLayoutBlock;->getSection(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/Section;

    move-result-object p1

    .line 41
    invoke-virtual {p1}, Lcom/reandroid/dex/sections/Section;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/id/ClassId;

    .line 42
    invoke-virtual {v1}, Lcom/reandroid/dex/id/ClassId;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v2

    invoke-interface {p0, v1, v2}, Lcom/reandroid/dex/sections/MergeOptions;->skipMerging(Lcom/reandroid/dex/id/ClassId;Lcom/reandroid/dex/key/TypeKey;)Z

    move-result v1

    if-nez v1, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_1
    return v0
.end method

.method public abstract onCreateNext(Lcom/reandroid/dex/sections/DexLayoutBlock;)Lcom/reandroid/dex/sections/DexLayoutBlock;
.end method

.method public abstract onDexFull(Lcom/reandroid/dex/sections/DexLayoutBlock;Lcom/reandroid/dex/id/ClassId;)V
.end method

.method public abstract onDuplicate(Lcom/reandroid/dex/id/ClassId;)V
.end method

.method public abstract onMergeError(Lcom/reandroid/dex/sections/DexLayoutBlock;Lcom/reandroid/dex/id/ClassId;Ljava/lang/String;)V
.end method

.method public abstract onMergeError(Lcom/reandroid/dex/sections/DexLayoutBlock;Lcom/reandroid/dex/sections/SectionList;Ljava/lang/String;)V
.end method

.method public abstract onMergeSuccess(Lcom/reandroid/dex/id/ClassId;Lcom/reandroid/dex/key/TypeKey;)V
.end method

.method public abstract relocateClass()Z
.end method

.method public setMergeStartDexFile(I)V
    .locals 0

    return-void
.end method

.method public abstract skipMerging(Lcom/reandroid/dex/id/ClassId;Lcom/reandroid/dex/key/TypeKey;)Z
.end method
