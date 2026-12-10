.class public Lcom/reandroid/dex/model/DalvikUtil;
.super Ljava/lang/Object;
.source "DalvikUtil.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static cleanMissingMembers(Lcom/reandroid/dex/model/DexClass;)I
    .locals 4

    .line 34
    invoke-static {p0}, Lcom/reandroid/dex/dalvik/DalvikMemberClass;->of(Lcom/reandroid/dex/program/AnnotatedProgram;)Lcom/reandroid/dex/dalvik/DalvikMemberClass;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 36
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->getClassRepository()Lcom/reandroid/dex/model/DexClassRepository;

    move-result-object v2

    .line 37
    new-instance v3, Lcom/reandroid/dex/model/DalvikUtil$$ExternalSyntheticLambda0;

    invoke-direct {v3, v2}, Lcom/reandroid/dex/model/DalvikUtil$$ExternalSyntheticLambda0;-><init>(Lcom/reandroid/dex/model/DexClassRepository;)V

    invoke-virtual {v0, v3}, Lcom/reandroid/dex/dalvik/DalvikMemberClass;->removeIf(Ljava/util/function/Predicate;)V

    .line 38
    invoke-virtual {v0}, Lcom/reandroid/dex/dalvik/DalvikMemberClass;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 39
    invoke-virtual {v0}, Lcom/reandroid/dex/dalvik/DalvikMemberClass;->getAnnotationType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/model/DexClass;->removeAnnotation(Lcom/reandroid/dex/key/TypeKey;)Z

    :cond_0
    return v1
.end method

.method public static cleanMissingMembers(Lcom/reandroid/dex/model/DexClassRepository;)I
    .locals 2

    .line 26
    invoke-interface {p0}, Lcom/reandroid/dex/model/DexClassRepository;->getDexClasses()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    .line 27
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 28
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/model/DexClass;

    invoke-static {v1}, Lcom/reandroid/dex/model/DalvikUtil;->cleanMissingMembers(Lcom/reandroid/dex/model/DexClass;)I

    move-result v1

    add-int/2addr v0, v1

    goto :goto_0

    :cond_0
    return v0
.end method

.method static synthetic lambda$cleanMissingMembers$0(Lcom/reandroid/dex/model/DexClassRepository;Lcom/reandroid/dex/key/TypeKey;)Z
    .locals 0

    .line 37
    invoke-interface {p0, p1}, Lcom/reandroid/dex/model/DexClassRepository;->containsClass(Lcom/reandroid/dex/key/TypeKey;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method
