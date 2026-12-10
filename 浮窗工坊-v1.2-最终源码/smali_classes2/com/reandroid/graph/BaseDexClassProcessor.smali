.class public abstract Lcom/reandroid/graph/BaseDexClassProcessor;
.super Lcom/reandroid/graph/GraphTask;
.source "BaseDexClassProcessor.java"


# instance fields
.field private final classRepository:Lcom/reandroid/dex/model/DexClassRepository;


# direct methods
.method public constructor <init>(Lcom/reandroid/dex/model/DexClassRepository;)V
    .locals 0

    .line 29
    invoke-direct {p0}, Lcom/reandroid/graph/GraphTask;-><init>()V

    .line 30
    iput-object p1, p0, Lcom/reandroid/graph/BaseDexClassProcessor;->classRepository:Lcom/reandroid/dex/model/DexClassRepository;

    return-void
.end method


# virtual methods
.method public getClassRepository()Lcom/reandroid/dex/model/DexClassRepository;
    .locals 0

    .line 37
    iget-object p0, p0, Lcom/reandroid/graph/BaseDexClassProcessor;->classRepository:Lcom/reandroid/dex/model/DexClassRepository;

    return-object p0
.end method

.method public getDexClasses(Ljava/util/function/Predicate;)Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "-",
            "Lcom/reandroid/dex/model/DexClass;",
            ">;)",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexClass;",
            ">;"
        }
    .end annotation

    .line 34
    invoke-virtual {p0}, Lcom/reandroid/graph/BaseDexClassProcessor;->getClassRepository()Lcom/reandroid/dex/model/DexClassRepository;

    move-result-object p0

    invoke-interface {p0}, Lcom/reandroid/dex/model/DexClassRepository;->getDexClasses()Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/reandroid/utils/collection/FilterIterator;->of(Ljava/util/Iterator;Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method
