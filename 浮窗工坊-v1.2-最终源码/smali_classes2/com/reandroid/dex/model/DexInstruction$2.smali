.class Lcom/reandroid/dex/model/DexInstruction$2;
.super Lcom/reandroid/utils/collection/IterableIterator;
.source "DexInstruction.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reandroid/dex/model/DexInstruction;->getTargetingCatches()Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/utils/collection/IterableIterator<",
        "Lcom/reandroid/dex/model/DexTry;",
        "Lcom/reandroid/dex/model/DexCatch;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/reandroid/dex/model/DexInstruction;

.field final synthetic val$address:I


# direct methods
.method constructor <init>(Lcom/reandroid/dex/model/DexInstruction;Ljava/util/Iterator;I)V
    .locals 0

    .line 744
    iput-object p1, p0, Lcom/reandroid/dex/model/DexInstruction$2;->this$0:Lcom/reandroid/dex/model/DexInstruction;

    iput p3, p0, Lcom/reandroid/dex/model/DexInstruction$2;->val$address:I

    invoke-direct {p0, p2}, Lcom/reandroid/utils/collection/IterableIterator;-><init>(Ljava/util/Iterator;)V

    return-void
.end method


# virtual methods
.method public iterator(Lcom/reandroid/dex/model/DexTry;)Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/model/DexTry;",
            ")",
            "Ljava/util/Iterator<",
            "+",
            "Lcom/reandroid/dex/model/DexCatch;",
            ">;"
        }
    .end annotation

    .line 747
    iget p0, p0, Lcom/reandroid/dex/model/DexInstruction$2;->val$address:I

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/model/DexTry;->getCatchesAt(I)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic iterator(Ljava/lang/Object;)Ljava/util/Iterator;
    .locals 0

    .line 744
    check-cast p1, Lcom/reandroid/dex/model/DexTry;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/DexInstruction$2;->iterator(Lcom/reandroid/dex/model/DexTry;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method
