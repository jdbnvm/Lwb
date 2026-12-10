.class Lcom/reandroid/arsc/chunk/TableBlock$8;
.super Lcom/reandroid/utils/collection/IterableIterator;
.source "TableBlock.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reandroid/arsc/chunk/TableBlock;->getAllPackages(Lcom/reandroid/arsc/chunk/PackageBlock;)Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/utils/collection/IterableIterator<",
        "Lcom/reandroid/arsc/chunk/TableBlock;",
        "Lcom/reandroid/arsc/chunk/PackageBlock;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/reandroid/arsc/chunk/TableBlock;


# direct methods
.method constructor <init>(Lcom/reandroid/arsc/chunk/TableBlock;Ljava/util/Iterator;)V
    .locals 0

    .line 400
    iput-object p1, p0, Lcom/reandroid/arsc/chunk/TableBlock$8;->this$0:Lcom/reandroid/arsc/chunk/TableBlock;

    invoke-direct {p0, p2}, Lcom/reandroid/utils/collection/IterableIterator;-><init>(Ljava/util/Iterator;)V

    return-void
.end method


# virtual methods
.method public iterator(Lcom/reandroid/arsc/chunk/TableBlock;)Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/arsc/chunk/TableBlock;",
            ")",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/chunk/PackageBlock;",
            ">;"
        }
    .end annotation

    .line 403
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/TableBlock;->getPackages()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic iterator(Ljava/lang/Object;)Ljava/util/Iterator;
    .locals 0

    .line 400
    check-cast p1, Lcom/reandroid/arsc/chunk/TableBlock;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/TableBlock$8;->iterator(Lcom/reandroid/arsc/chunk/TableBlock;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method
