.class Lcom/reandroid/arsc/chunk/PackageBlock$2;
.super Lcom/reandroid/utils/collection/IterableIterator;
.source "PackageBlock.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reandroid/arsc/chunk/PackageBlock;->getResources(Ljava/lang/String;)Ljava/util/Iterator;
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

.field final synthetic val$type:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/reandroid/arsc/chunk/PackageBlock;Ljava/util/Iterator;Ljava/lang/String;)V
    .locals 0

    .line 209
    iput-object p1, p0, Lcom/reandroid/arsc/chunk/PackageBlock$2;->this$0:Lcom/reandroid/arsc/chunk/PackageBlock;

    iput-object p3, p0, Lcom/reandroid/arsc/chunk/PackageBlock$2;->val$type:Ljava/lang/String;

    invoke-direct {p0, p2}, Lcom/reandroid/utils/collection/IterableIterator;-><init>(Ljava/util/Iterator;)V

    return-void
.end method


# virtual methods
.method public iterator(Lcom/reandroid/arsc/container/SpecTypePair;)Ljava/util/Iterator;
    .locals 1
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

    .line 212
    iget-object p0, p0, Lcom/reandroid/arsc/chunk/PackageBlock$2;->val$type:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/reandroid/arsc/container/SpecTypePair;->getTypeName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 213
    invoke-virtual {p1}, Lcom/reandroid/arsc/container/SpecTypePair;->getResources()Ljava/util/Iterator;

    move-result-object p0

    return-object p0

    .line 215
    :cond_0
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic iterator(Ljava/lang/Object;)Ljava/util/Iterator;
    .locals 0

    .line 209
    check-cast p1, Lcom/reandroid/arsc/container/SpecTypePair;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/PackageBlock$2;->iterator(Lcom/reandroid/arsc/container/SpecTypePair;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method
