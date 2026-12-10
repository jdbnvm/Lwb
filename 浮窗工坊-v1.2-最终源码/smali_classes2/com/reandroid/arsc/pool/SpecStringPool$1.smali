.class Lcom/reandroid/arsc/pool/SpecStringPool$1;
.super Lcom/reandroid/utils/collection/IterableIterator;
.source "SpecStringPool.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reandroid/arsc/pool/SpecStringPool;->getEntries(ILjava/lang/String;)Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/utils/collection/IterableIterator<",
        "Lcom/reandroid/arsc/item/SpecString;",
        "Lcom/reandroid/arsc/value/Entry;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/reandroid/arsc/pool/SpecStringPool;

.field final synthetic val$typeId:I


# direct methods
.method constructor <init>(Lcom/reandroid/arsc/pool/SpecStringPool;Ljava/util/Iterator;I)V
    .locals 0

    .line 53
    iput-object p1, p0, Lcom/reandroid/arsc/pool/SpecStringPool$1;->this$0:Lcom/reandroid/arsc/pool/SpecStringPool;

    iput p3, p0, Lcom/reandroid/arsc/pool/SpecStringPool$1;->val$typeId:I

    invoke-direct {p0, p2}, Lcom/reandroid/utils/collection/IterableIterator;-><init>(Ljava/util/Iterator;)V

    return-void
.end method


# virtual methods
.method public iterator(Lcom/reandroid/arsc/item/SpecString;)Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/arsc/item/SpecString;",
            ")",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/value/Entry;",
            ">;"
        }
    .end annotation

    .line 56
    iget p0, p0, Lcom/reandroid/arsc/pool/SpecStringPool$1;->val$typeId:I

    invoke-virtual {p1, p0}, Lcom/reandroid/arsc/item/SpecString;->getEntries(I)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic iterator(Ljava/lang/Object;)Ljava/util/Iterator;
    .locals 0

    .line 53
    check-cast p1, Lcom/reandroid/arsc/item/SpecString;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/pool/SpecStringPool$1;->iterator(Lcom/reandroid/arsc/item/SpecString;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method
