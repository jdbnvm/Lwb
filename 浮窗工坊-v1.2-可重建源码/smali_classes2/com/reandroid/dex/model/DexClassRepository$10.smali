.class Lcom/reandroid/dex/model/DexClassRepository$10;
.super Lcom/reandroid/utils/collection/IterableIterator;
.source "DexClassRepository.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reandroid/dex/model/DexClassRepository;->getDeclaredMethods()Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/utils/collection/IterableIterator<",
        "Lcom/reandroid/dex/model/DexClass;",
        "Lcom/reandroid/dex/model/DexMethod;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/reandroid/dex/model/DexClassRepository;


# direct methods
.method constructor <init>(Lcom/reandroid/dex/model/DexClassRepository;Ljava/util/Iterator;)V
    .locals 0

    .line 387
    iput-object p1, p0, Lcom/reandroid/dex/model/DexClassRepository$10;->this$0:Lcom/reandroid/dex/model/DexClassRepository;

    invoke-direct {p0, p2}, Lcom/reandroid/utils/collection/IterableIterator;-><init>(Ljava/util/Iterator;)V

    return-void
.end method


# virtual methods
.method public iterator(Lcom/reandroid/dex/model/DexClass;)Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/model/DexClass;",
            ")",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexMethod;",
            ">;"
        }
    .end annotation

    .line 390
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexClass;->declaredMethods()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic iterator(Ljava/lang/Object;)Ljava/util/Iterator;
    .locals 0

    .line 387
    check-cast p1, Lcom/reandroid/dex/model/DexClass;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/DexClassRepository$10;->iterator(Lcom/reandroid/dex/model/DexClass;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method
