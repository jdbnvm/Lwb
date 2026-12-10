.class public Lcom/reandroid/dex/resource/RType;
.super Lcom/reandroid/dex/resource/RTypeItem;
.source "RType.java"

# interfaces
.implements Ljava/lang/Iterable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/resource/RTypeItem;",
        "Ljava/lang/Iterable<",
        "Lcom/reandroid/dex/resource/REntry;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Lcom/reandroid/dex/model/DexClass;)V
    .locals 0

    .line 30
    invoke-direct {p0, p1}, Lcom/reandroid/dex/resource/RTypeItem;-><init>(Lcom/reandroid/dex/model/DexClass;)V

    return-void
.end method

.method private isEntriesValid()Z
    .locals 3

    .line 61
    invoke-virtual {p0}, Lcom/reandroid/dex/resource/RType;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/resource/REntry;

    .line 62
    invoke-virtual {v1}, Lcom/reandroid/dex/resource/REntry;->isValid()Z

    move-result v1

    if-nez v1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method


# virtual methods
.method public appendJavaEntries(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 71
    invoke-virtual {p0}, Lcom/reandroid/dex/resource/RType;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/resource/REntry;

    .line 72
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->newLine()V

    .line 73
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/resource/REntry;->appendJava(Lcom/reandroid/dex/smali/SmaliWriter;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method create(Lcom/reandroid/dex/model/DexField;)Lcom/reandroid/dex/resource/REntry;
    .locals 0

    .line 42
    new-instance p0, Lcom/reandroid/dex/resource/REntry;

    invoke-direct {p0, p1}, Lcom/reandroid/dex/resource/REntry;-><init>(Lcom/reandroid/dex/model/DexField;)V

    return-object p0
.end method

.method public isEmpty()Z
    .locals 0

    .line 39
    invoke-virtual {p0}, Lcom/reandroid/dex/resource/RType;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public isValid()Z
    .locals 3

    .line 46
    invoke-virtual {p0}, Lcom/reandroid/dex/resource/RType;->getDexClass()Lcom/reandroid/dex/model/DexClass;

    move-result-object v0

    .line 47
    invoke-virtual {v0}, Lcom/reandroid/dex/model/DexClass;->getInstanceFields()Ljava/util/Iterator;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    return v2

    .line 50
    :cond_0
    invoke-virtual {v0}, Lcom/reandroid/dex/model/DexClass;->declaredMethods()Ljava/util/Iterator;

    move-result-object v0

    .line 51
    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 52
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/model/DexMethod;

    .line 53
    invoke-virtual {v1}, Lcom/reandroid/dex/model/DexMethod;->isConstructor()Z

    move-result v1

    if-nez v1, :cond_1

    return v2

    .line 57
    :cond_2
    invoke-direct {p0}, Lcom/reandroid/dex/resource/RType;->isEntriesValid()Z

    move-result p0

    return p0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/resource/REntry;",
            ">;"
        }
    .end annotation

    .line 35
    invoke-virtual {p0}, Lcom/reandroid/dex/resource/RType;->getDexClass()Lcom/reandroid/dex/model/DexClass;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/model/DexClass;->getStaticFields()Ljava/util/Iterator;

    move-result-object v0

    new-instance v1, Lcom/reandroid/dex/resource/RType$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/reandroid/dex/resource/RType$$ExternalSyntheticLambda0;-><init>(Lcom/reandroid/dex/resource/RType;)V

    invoke-static {v0, v1}, Lcom/reandroid/utils/collection/ComputeIterator;->of(Ljava/util/Iterator;Ljava/util/function/Function;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method
