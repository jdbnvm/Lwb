.class Lcom/reandroid/dex/model/DexClassRepository$5;
.super Lcom/reandroid/utils/collection/IterableIterator;
.source "DexClassRepository.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reandroid/dex/model/DexClassRepository;->getSections(Lcom/reandroid/dex/sections/SectionType;)Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/utils/collection/IterableIterator<",
        "Lcom/reandroid/dex/model/DexClassModule;",
        "Lcom/reandroid/dex/sections/Section<",
        "TT;>;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/reandroid/dex/model/DexClassRepository;

.field final synthetic val$sectionType:Lcom/reandroid/dex/sections/SectionType;


# direct methods
.method constructor <init>(Lcom/reandroid/dex/model/DexClassRepository;Ljava/util/Iterator;Lcom/reandroid/dex/sections/SectionType;)V
    .locals 0

    .line 154
    iput-object p1, p0, Lcom/reandroid/dex/model/DexClassRepository$5;->this$0:Lcom/reandroid/dex/model/DexClassRepository;

    iput-object p3, p0, Lcom/reandroid/dex/model/DexClassRepository$5;->val$sectionType:Lcom/reandroid/dex/sections/SectionType;

    invoke-direct {p0, p2}, Lcom/reandroid/utils/collection/IterableIterator;-><init>(Ljava/util/Iterator;)V

    return-void
.end method


# virtual methods
.method public iterator(Lcom/reandroid/dex/model/DexClassModule;)Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/model/DexClassModule;",
            ")",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/sections/Section<",
            "TT;>;>;"
        }
    .end annotation

    .line 157
    iget-object p0, p0, Lcom/reandroid/dex/model/DexClassRepository$5;->val$sectionType:Lcom/reandroid/dex/sections/SectionType;

    invoke-interface {p1, p0}, Lcom/reandroid/dex/model/DexClassModule;->getSections(Lcom/reandroid/dex/sections/SectionType;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic iterator(Ljava/lang/Object;)Ljava/util/Iterator;
    .locals 0

    .line 154
    check-cast p1, Lcom/reandroid/dex/model/DexClassModule;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/DexClassRepository$5;->iterator(Lcom/reandroid/dex/model/DexClassModule;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method
