.class Lcom/reandroid/dex/model/DexClassRepository$13;
.super Lcom/reandroid/utils/collection/IterableIterator;
.source "DexClassRepository.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reandroid/dex/model/DexClassRepository;->findEquivalentMethods(Lcom/reandroid/dex/key/MethodKey;Z)Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/utils/collection/IterableIterator<",
        "Lcom/reandroid/dex/model/DexMethod;",
        "Lcom/reandroid/dex/key/MethodKey;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/reandroid/dex/model/DexClassRepository;


# direct methods
.method constructor <init>(Lcom/reandroid/dex/model/DexClassRepository;Ljava/util/Iterator;)V
    .locals 0

    .line 484
    iput-object p1, p0, Lcom/reandroid/dex/model/DexClassRepository$13;->this$0:Lcom/reandroid/dex/model/DexClassRepository;

    invoke-direct {p0, p2}, Lcom/reandroid/utils/collection/IterableIterator;-><init>(Ljava/util/Iterator;)V

    return-void
.end method


# virtual methods
.method public iterator(Lcom/reandroid/dex/model/DexMethod;)Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/model/DexMethod;",
            ")",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/key/MethodKey;",
            ">;"
        }
    .end annotation

    .line 487
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexMethod;->getDeclared()Lcom/reandroid/dex/model/DexMethod;

    move-result-object p0

    .line 488
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethod;->getKey()Lcom/reandroid/dex/key/MethodKey;

    move-result-object p1

    .line 489
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethod;->getOverridingKeys()Ljava/util/Iterator;

    move-result-object p0

    .line 488
    invoke-static {p1, p0}, Lcom/reandroid/utils/collection/CombiningIterator;->singleOne(Ljava/lang/Object;Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic iterator(Ljava/lang/Object;)Ljava/util/Iterator;
    .locals 0

    .line 484
    check-cast p1, Lcom/reandroid/dex/model/DexMethod;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/DexClassRepository$13;->iterator(Lcom/reandroid/dex/model/DexMethod;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method
