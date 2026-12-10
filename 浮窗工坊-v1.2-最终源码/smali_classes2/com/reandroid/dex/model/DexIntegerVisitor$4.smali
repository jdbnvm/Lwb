.class final Lcom/reandroid/dex/model/DexIntegerVisitor$4;
.super Lcom/reandroid/utils/collection/IterableIterator;
.source "DexIntegerVisitor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reandroid/dex/model/DexIntegerVisitor;->iterator(Lcom/reandroid/dex/data/EncodedArray;)Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/utils/collection/IterableIterator<",
        "Lcom/reandroid/dex/value/DexValueBlock<",
        "*>;",
        "Lcom/reandroid/arsc/item/IntegerReference;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>(Ljava/util/Iterator;)V
    .locals 0

    .line 76
    invoke-direct {p0, p1}, Lcom/reandroid/utils/collection/IterableIterator;-><init>(Ljava/util/Iterator;)V

    return-void
.end method


# virtual methods
.method public iterator(Lcom/reandroid/dex/value/DexValueBlock;)Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/value/DexValueBlock<",
            "*>;)",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/item/IntegerReference;",
            ">;"
        }
    .end annotation

    .line 79
    invoke-static {p1}, Lcom/reandroid/dex/model/DexIntegerVisitor;->iterator(Lcom/reandroid/dex/value/DexValueBlock;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic iterator(Ljava/lang/Object;)Ljava/util/Iterator;
    .locals 0

    .line 76
    check-cast p1, Lcom/reandroid/dex/value/DexValueBlock;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/DexIntegerVisitor$4;->iterator(Lcom/reandroid/dex/value/DexValueBlock;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method
