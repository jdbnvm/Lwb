.class Lcom/reandroid/arsc/chunk/TableBlock$3;
.super Lcom/reandroid/utils/collection/IterableIterator;
.source "TableBlock.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reandroid/arsc/chunk/TableBlock;->getEntries(IZ)Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/utils/collection/IterableIterator<",
        "Lcom/reandroid/arsc/chunk/PackageBlock;",
        "Lcom/reandroid/arsc/value/Entry;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/reandroid/arsc/chunk/TableBlock;

.field final synthetic val$entryId:I

.field final synthetic val$skipNull:Z

.field final synthetic val$typeId:I


# direct methods
.method constructor <init>(Lcom/reandroid/arsc/chunk/TableBlock;Ljava/util/Iterator;IIZ)V
    .locals 0

    .line 317
    iput-object p1, p0, Lcom/reandroid/arsc/chunk/TableBlock$3;->this$0:Lcom/reandroid/arsc/chunk/TableBlock;

    iput p3, p0, Lcom/reandroid/arsc/chunk/TableBlock$3;->val$typeId:I

    iput p4, p0, Lcom/reandroid/arsc/chunk/TableBlock$3;->val$entryId:I

    iput-boolean p5, p0, Lcom/reandroid/arsc/chunk/TableBlock$3;->val$skipNull:Z

    invoke-direct {p0, p2}, Lcom/reandroid/utils/collection/IterableIterator;-><init>(Ljava/util/Iterator;)V

    return-void
.end method


# virtual methods
.method public iterator(Lcom/reandroid/arsc/chunk/PackageBlock;)Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/arsc/chunk/PackageBlock;",
            ")",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/value/Entry;",
            ">;"
        }
    .end annotation

    .line 320
    invoke-super {p0}, Lcom/reandroid/utils/collection/IterableIterator;->getCountValue()I

    move-result v0

    if-lez v0, :cond_0

    .line 321
    invoke-super {p0}, Lcom/reandroid/utils/collection/IterableIterator;->stop()V

    const/4 p0, 0x0

    return-object p0

    .line 324
    :cond_0
    iget v0, p0, Lcom/reandroid/arsc/chunk/TableBlock$3;->val$typeId:I

    iget v1, p0, Lcom/reandroid/arsc/chunk/TableBlock$3;->val$entryId:I

    iget-boolean p0, p0, Lcom/reandroid/arsc/chunk/TableBlock$3;->val$skipNull:Z

    invoke-virtual {p1, v0, v1, p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getEntries(IIZ)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic iterator(Ljava/lang/Object;)Ljava/util/Iterator;
    .locals 0

    .line 317
    check-cast p1, Lcom/reandroid/arsc/chunk/PackageBlock;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/TableBlock$3;->iterator(Lcom/reandroid/arsc/chunk/PackageBlock;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method
