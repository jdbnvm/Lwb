.class Lcom/reandroid/arsc/chunk/TableBlock$1;
.super Lcom/reandroid/utils/collection/IterableIterator;
.source "TableBlock.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reandroid/arsc/chunk/TableBlock;->getResources()Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/utils/collection/IterableIterator<",
        "Lcom/reandroid/arsc/chunk/PackageBlock;",
        "Lcom/reandroid/arsc/model/ResourceEntry;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/reandroid/arsc/chunk/TableBlock;


# direct methods
.method constructor <init>(Lcom/reandroid/arsc/chunk/TableBlock;Ljava/util/Iterator;)V
    .locals 0

    .line 94
    iput-object p1, p0, Lcom/reandroid/arsc/chunk/TableBlock$1;->this$0:Lcom/reandroid/arsc/chunk/TableBlock;

    invoke-direct {p0, p2}, Lcom/reandroid/utils/collection/IterableIterator;-><init>(Ljava/util/Iterator;)V

    return-void
.end method


# virtual methods
.method public iterator(Lcom/reandroid/arsc/chunk/PackageBlock;)Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/arsc/chunk/PackageBlock;",
            ")",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/model/ResourceEntry;",
            ">;"
        }
    .end annotation

    .line 97
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/PackageBlock;->getResources()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic iterator(Ljava/lang/Object;)Ljava/util/Iterator;
    .locals 0

    .line 94
    check-cast p1, Lcom/reandroid/arsc/chunk/PackageBlock;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/TableBlock$1;->iterator(Lcom/reandroid/arsc/chunk/PackageBlock;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method
