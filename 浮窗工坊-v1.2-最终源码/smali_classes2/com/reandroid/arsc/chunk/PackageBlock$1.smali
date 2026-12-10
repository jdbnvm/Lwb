.class Lcom/reandroid/arsc/chunk/PackageBlock$1;
.super Lcom/reandroid/utils/collection/IterableIterator;
.source "PackageBlock.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reandroid/arsc/chunk/PackageBlock;->getResources()Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/utils/collection/IterableIterator<",
        "Lcom/reandroid/arsc/container/SpecTypePair;",
        "Lcom/reandroid/arsc/model/ResourceEntry;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/reandroid/arsc/chunk/PackageBlock;


# direct methods
.method constructor <init>(Lcom/reandroid/arsc/chunk/PackageBlock;Ljava/util/Iterator;)V
    .locals 0

    .line 201
    iput-object p1, p0, Lcom/reandroid/arsc/chunk/PackageBlock$1;->this$0:Lcom/reandroid/arsc/chunk/PackageBlock;

    invoke-direct {p0, p2}, Lcom/reandroid/utils/collection/IterableIterator;-><init>(Ljava/util/Iterator;)V

    return-void
.end method


# virtual methods
.method public iterator(Lcom/reandroid/arsc/container/SpecTypePair;)Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/arsc/container/SpecTypePair;",
            ")",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/model/ResourceEntry;",
            ">;"
        }
    .end annotation

    .line 204
    invoke-virtual {p1}, Lcom/reandroid/arsc/container/SpecTypePair;->getResources()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic iterator(Ljava/lang/Object;)Ljava/util/Iterator;
    .locals 0

    .line 201
    check-cast p1, Lcom/reandroid/arsc/container/SpecTypePair;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/PackageBlock$1;->iterator(Lcom/reandroid/arsc/container/SpecTypePair;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method
