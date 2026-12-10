.class Lcom/reandroid/dex/model/DexClassRepository$9;
.super Lcom/reandroid/utils/collection/IterableIterator;
.source "DexClassRepository.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reandroid/dex/model/DexClassRepository;->getItemsIf(Lcom/reandroid/dex/sections/SectionType;Ljava/util/function/Predicate;)Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/utils/collection/IterableIterator<",
        "Lcom/reandroid/dex/sections/Section<",
        "TT;>;TT;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/reandroid/dex/model/DexClassRepository;

.field final synthetic val$predicate:Ljava/util/function/Predicate;


# direct methods
.method constructor <init>(Lcom/reandroid/dex/model/DexClassRepository;Ljava/util/Iterator;Ljava/util/function/Predicate;)V
    .locals 0

    .line 198
    iput-object p1, p0, Lcom/reandroid/dex/model/DexClassRepository$9;->this$0:Lcom/reandroid/dex/model/DexClassRepository;

    iput-object p3, p0, Lcom/reandroid/dex/model/DexClassRepository$9;->val$predicate:Ljava/util/function/Predicate;

    invoke-direct {p0, p2}, Lcom/reandroid/utils/collection/IterableIterator;-><init>(Ljava/util/Iterator;)V

    return-void
.end method


# virtual methods
.method public iterator(Lcom/reandroid/dex/sections/Section;)Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/sections/Section<",
            "TT;>;)",
            "Ljava/util/Iterator<",
            "TT;>;"
        }
    .end annotation

    .line 201
    iget-object p0, p0, Lcom/reandroid/dex/model/DexClassRepository$9;->val$predicate:Ljava/util/function/Predicate;

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/sections/Section;->iterator(Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic iterator(Ljava/lang/Object;)Ljava/util/Iterator;
    .locals 0

    .line 198
    check-cast p1, Lcom/reandroid/dex/sections/Section;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/DexClassRepository$9;->iterator(Lcom/reandroid/dex/sections/Section;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method
