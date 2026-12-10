.class Lcom/reandroid/arsc/chunk/TableBlock$4;
.super Lcom/reandroid/utils/collection/IterableIterator;
.source "TableBlock.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reandroid/arsc/chunk/TableBlock;->getEntries(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Iterator;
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

.field final synthetic val$name:Ljava/lang/String;

.field final synthetic val$type:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/reandroid/arsc/chunk/TableBlock;Ljava/util/Iterator;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 329
    iput-object p1, p0, Lcom/reandroid/arsc/chunk/TableBlock$4;->this$0:Lcom/reandroid/arsc/chunk/TableBlock;

    iput-object p3, p0, Lcom/reandroid/arsc/chunk/TableBlock$4;->val$type:Ljava/lang/String;

    iput-object p4, p0, Lcom/reandroid/arsc/chunk/TableBlock$4;->val$name:Ljava/lang/String;

    invoke-direct {p0, p2}, Lcom/reandroid/utils/collection/IterableIterator;-><init>(Ljava/util/Iterator;)V

    return-void
.end method


# virtual methods
.method public iterator(Lcom/reandroid/arsc/chunk/PackageBlock;)Ljava/util/Iterator;
    .locals 1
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

    .line 332
    invoke-super {p0}, Lcom/reandroid/utils/collection/IterableIterator;->getCountValue()I

    move-result v0

    if-lez v0, :cond_0

    .line 333
    invoke-super {p0}, Lcom/reandroid/utils/collection/IterableIterator;->stop()V

    const/4 p0, 0x0

    return-object p0

    .line 336
    :cond_0
    iget-object v0, p0, Lcom/reandroid/arsc/chunk/TableBlock$4;->val$type:Ljava/lang/String;

    iget-object p0, p0, Lcom/reandroid/arsc/chunk/TableBlock$4;->val$name:Ljava/lang/String;

    invoke-virtual {p1, v0, p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getEntries(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic iterator(Ljava/lang/Object;)Ljava/util/Iterator;
    .locals 0

    .line 329
    check-cast p1, Lcom/reandroid/arsc/chunk/PackageBlock;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/TableBlock$4;->iterator(Lcom/reandroid/arsc/chunk/PackageBlock;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method
