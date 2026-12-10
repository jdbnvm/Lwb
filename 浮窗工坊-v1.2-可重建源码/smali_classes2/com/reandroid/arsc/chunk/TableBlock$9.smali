.class Lcom/reandroid/arsc/chunk/TableBlock$9;
.super Lcom/reandroid/utils/collection/FilterIterator;
.source "TableBlock.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reandroid/arsc/chunk/TableBlock;->getAllPackages(I)Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/utils/collection/FilterIterator<",
        "Lcom/reandroid/arsc/chunk/PackageBlock;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/reandroid/arsc/chunk/TableBlock;

.field final synthetic val$packageId:I


# direct methods
.method constructor <init>(Lcom/reandroid/arsc/chunk/TableBlock;Ljava/util/Iterator;I)V
    .locals 0

    .line 408
    iput-object p1, p0, Lcom/reandroid/arsc/chunk/TableBlock$9;->this$0:Lcom/reandroid/arsc/chunk/TableBlock;

    iput p3, p0, Lcom/reandroid/arsc/chunk/TableBlock$9;->val$packageId:I

    invoke-direct {p0, p2}, Lcom/reandroid/utils/collection/FilterIterator;-><init>(Ljava/util/Iterator;)V

    return-void
.end method


# virtual methods
.method public test(Lcom/reandroid/arsc/chunk/PackageBlock;)Z
    .locals 0

    .line 411
    iget p0, p0, Lcom/reandroid/arsc/chunk/TableBlock$9;->val$packageId:I

    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/PackageBlock;->getId()I

    move-result p1

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public bridge synthetic test(Ljava/lang/Object;)Z
    .locals 0

    .line 408
    check-cast p1, Lcom/reandroid/arsc/chunk/PackageBlock;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/TableBlock$9;->test(Lcom/reandroid/arsc/chunk/PackageBlock;)Z

    move-result p0

    return p0
.end method
