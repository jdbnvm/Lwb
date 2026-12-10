.class Lcom/reandroid/dex/model/DexClassRepository$4;
.super Lcom/reandroid/utils/collection/IterableIterator;
.source "DexClassRepository.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reandroid/dex/model/DexClassRepository;->searchImplementations(Lcom/reandroid/dex/key/TypeKey;)Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/utils/collection/IterableIterator<",
        "Lcom/reandroid/dex/model/DexClassModule;",
        "Lcom/reandroid/dex/model/DexClass;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/reandroid/dex/model/DexClassRepository;

.field final synthetic val$typeKey:Lcom/reandroid/dex/key/TypeKey;


# direct methods
.method constructor <init>(Lcom/reandroid/dex/model/DexClassRepository;Ljava/util/Iterator;Lcom/reandroid/dex/key/TypeKey;)V
    .locals 0

    .line 144
    iput-object p1, p0, Lcom/reandroid/dex/model/DexClassRepository$4;->this$0:Lcom/reandroid/dex/model/DexClassRepository;

    iput-object p3, p0, Lcom/reandroid/dex/model/DexClassRepository$4;->val$typeKey:Lcom/reandroid/dex/key/TypeKey;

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
            "Lcom/reandroid/dex/model/DexClass;",
            ">;"
        }
    .end annotation

    .line 147
    iget-object p0, p0, Lcom/reandroid/dex/model/DexClassRepository$4;->val$typeKey:Lcom/reandroid/dex/key/TypeKey;

    invoke-interface {p1, p0}, Lcom/reandroid/dex/model/DexClassModule;->getImplementClasses(Lcom/reandroid/dex/key/TypeKey;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic iterator(Ljava/lang/Object;)Ljava/util/Iterator;
    .locals 0

    .line 144
    check-cast p1, Lcom/reandroid/dex/model/DexClassModule;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/DexClassRepository$4;->iterator(Lcom/reandroid/dex/model/DexClassModule;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method
