.class Lcom/reandroid/dex/data/ClassData$1;
.super Lcom/reandroid/utils/collection/IterableIterator;
.source "ClassData.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reandroid/dex/data/ClassData;->usedIds()Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/utils/collection/IterableIterator<",
        "Lcom/reandroid/dex/data/DefArray<",
        "*>;",
        "Lcom/reandroid/dex/id/IdItem;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/reandroid/dex/data/ClassData;


# direct methods
.method constructor <init>(Lcom/reandroid/dex/data/ClassData;Ljava/util/Iterator;)V
    .locals 0

    .line 350
    iput-object p1, p0, Lcom/reandroid/dex/data/ClassData$1;->this$0:Lcom/reandroid/dex/data/ClassData;

    invoke-direct {p0, p2}, Lcom/reandroid/utils/collection/IterableIterator;-><init>(Ljava/util/Iterator;)V

    return-void
.end method


# virtual methods
.method public iterator(Lcom/reandroid/dex/data/DefArray;)Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/data/DefArray<",
            "*>;)",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/id/IdItem;",
            ">;"
        }
    .end annotation

    .line 353
    invoke-virtual {p1}, Lcom/reandroid/dex/data/DefArray;->usedIds()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic iterator(Ljava/lang/Object;)Ljava/util/Iterator;
    .locals 0

    .line 350
    check-cast p1, Lcom/reandroid/dex/data/DefArray;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/ClassData$1;->iterator(Lcom/reandroid/dex/data/DefArray;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method
