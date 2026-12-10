.class Lcom/reandroid/arsc/chunk/TableBlock$5;
.super Lcom/reandroid/utils/collection/FilterIterator;
.source "TableBlock.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reandroid/arsc/chunk/TableBlock;->getPackages(Ljava/lang/String;)Ljava/util/Iterator;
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

.field final synthetic val$packageName:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/reandroid/arsc/chunk/TableBlock;Ljava/util/Iterator;Ljava/lang/String;)V
    .locals 0

    .line 341
    iput-object p1, p0, Lcom/reandroid/arsc/chunk/TableBlock$5;->this$0:Lcom/reandroid/arsc/chunk/TableBlock;

    iput-object p3, p0, Lcom/reandroid/arsc/chunk/TableBlock$5;->val$packageName:Ljava/lang/String;

    invoke-direct {p0, p2}, Lcom/reandroid/utils/collection/FilterIterator;-><init>(Ljava/util/Iterator;)V

    return-void
.end method


# virtual methods
.method public test(Lcom/reandroid/arsc/chunk/PackageBlock;)Z
    .locals 1

    .line 344
    iget-object v0, p0, Lcom/reandroid/arsc/chunk/TableBlock$5;->val$packageName:Ljava/lang/String;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_0

    .line 345
    iget-object p0, p0, Lcom/reandroid/arsc/chunk/TableBlock$5;->val$packageName:Ljava/lang/String;

    invoke-virtual {p1, p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->packageNameMatches(Ljava/lang/String;)Z

    move-result p0

    return p0

    .line 347
    :cond_0
    iget-object p0, p0, Lcom/reandroid/arsc/chunk/TableBlock$5;->this$0:Lcom/reandroid/arsc/chunk/TableBlock;

    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/PackageBlock;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object p1

    if-ne p0, p1, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public bridge synthetic test(Ljava/lang/Object;)Z
    .locals 0

    .line 341
    check-cast p1, Lcom/reandroid/arsc/chunk/PackageBlock;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/TableBlock$5;->test(Lcom/reandroid/arsc/chunk/PackageBlock;)Z

    move-result p0

    return p0
.end method
