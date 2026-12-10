.class Lcom/reandroid/dex/model/DexClassRepository$14;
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
        "Lcom/reandroid/dex/key/MethodKey;",
        "Lcom/reandroid/dex/key/MethodKey;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/reandroid/dex/model/DexClassRepository;


# direct methods
.method constructor <init>(Lcom/reandroid/dex/model/DexClassRepository;Ljava/util/Iterator;)V
    .locals 0

    .line 493
    iput-object p1, p0, Lcom/reandroid/dex/model/DexClassRepository$14;->this$0:Lcom/reandroid/dex/model/DexClassRepository;

    invoke-direct {p0, p2}, Lcom/reandroid/utils/collection/IterableIterator;-><init>(Ljava/util/Iterator;)V

    return-void
.end method


# virtual methods
.method public iterator(Lcom/reandroid/dex/key/MethodKey;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/MethodKey;",
            ")",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/key/MethodKey;",
            ">;"
        }
    .end annotation

    .line 496
    iget-object p0, p0, Lcom/reandroid/dex/model/DexClassRepository$14;->this$0:Lcom/reandroid/dex/model/DexClassRepository;

    const/4 v0, 0x0

    invoke-interface {p0, p1, v0}, Lcom/reandroid/dex/model/DexClassRepository;->findEquivalentMethods(Lcom/reandroid/dex/key/MethodKey;Z)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic iterator(Ljava/lang/Object;)Ljava/util/Iterator;
    .locals 0

    .line 493
    check-cast p1, Lcom/reandroid/dex/key/MethodKey;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/DexClassRepository$14;->iterator(Lcom/reandroid/dex/key/MethodKey;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method
