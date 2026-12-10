.class Lcom/reandroid/dex/model/DexClass$2;
.super Lcom/reandroid/utils/collection/IterableIterator;
.source "DexClass.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reandroid/dex/model/DexClass;->getSuperTypes()Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/utils/collection/IterableIterator<",
        "Lcom/reandroid/dex/model/DexClass;",
        "Lcom/reandroid/dex/model/DexClass;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/reandroid/dex/model/DexClass;


# direct methods
.method constructor <init>(Lcom/reandroid/dex/model/DexClass;Ljava/util/Iterator;)V
    .locals 0

    .line 287
    iput-object p1, p0, Lcom/reandroid/dex/model/DexClass$2;->this$0:Lcom/reandroid/dex/model/DexClass;

    invoke-direct {p0, p2}, Lcom/reandroid/utils/collection/IterableIterator;-><init>(Ljava/util/Iterator;)V

    return-void
.end method


# virtual methods
.method public iterator(Lcom/reandroid/dex/model/DexClass;)Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/model/DexClass;",
            ")",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexClass;",
            ">;"
        }
    .end annotation

    .line 290
    invoke-static {p1}, Lcom/reandroid/utils/collection/SingleIterator;->of(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexClass;->getSuperTypes()Ljava/util/Iterator;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/collection/CombiningIterator;->two(Ljava/util/Iterator;Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic iterator(Ljava/lang/Object;)Ljava/util/Iterator;
    .locals 0

    .line 287
    check-cast p1, Lcom/reandroid/dex/model/DexClass;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/DexClass$2;->iterator(Lcom/reandroid/dex/model/DexClass;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method
