.class Lcom/reandroid/dex/model/DexClassRepository$7;
.super Lcom/reandroid/utils/collection/IterableIterator;
.source "DexClassRepository.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reandroid/dex/model/DexClassRepository;->getClonedItems(Lcom/reandroid/dex/sections/SectionType;)Ljava/util/Iterator;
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


# direct methods
.method constructor <init>(Lcom/reandroid/dex/model/DexClassRepository;Ljava/util/Iterator;)V
    .locals 0

    .line 170
    iput-object p1, p0, Lcom/reandroid/dex/model/DexClassRepository$7;->this$0:Lcom/reandroid/dex/model/DexClassRepository;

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

    .line 173
    invoke-virtual {p1}, Lcom/reandroid/dex/sections/Section;->clonedIterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic iterator(Ljava/lang/Object;)Ljava/util/Iterator;
    .locals 0

    .line 170
    check-cast p1, Lcom/reandroid/dex/sections/Section;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/DexClassRepository$7;->iterator(Lcom/reandroid/dex/sections/Section;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method
