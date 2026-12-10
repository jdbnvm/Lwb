.class Lcom/reandroid/dex/model/DexClassRepository$16;
.super Lcom/reandroid/utils/collection/IterableIterator;
.source "DexClassRepository.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reandroid/dex/model/DexClassRepository;->getMarkers()Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/utils/collection/IterableIterator<",
        "Lcom/reandroid/dex/model/DexClassModule;",
        "Lcom/reandroid/dex/sections/Marker;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/reandroid/dex/model/DexClassRepository;


# direct methods
.method constructor <init>(Lcom/reandroid/dex/model/DexClassRepository;Ljava/util/Iterator;)V
    .locals 0

    .line 515
    iput-object p1, p0, Lcom/reandroid/dex/model/DexClassRepository$16;->this$0:Lcom/reandroid/dex/model/DexClassRepository;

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
            "Lcom/reandroid/dex/sections/Marker;",
            ">;"
        }
    .end annotation

    .line 518
    invoke-interface {p1}, Lcom/reandroid/dex/model/DexClassModule;->getMarkers()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic iterator(Ljava/lang/Object;)Ljava/util/Iterator;
    .locals 0

    .line 515
    check-cast p1, Lcom/reandroid/dex/model/DexClassModule;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/DexClassRepository$16;->iterator(Lcom/reandroid/dex/model/DexClassModule;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method
