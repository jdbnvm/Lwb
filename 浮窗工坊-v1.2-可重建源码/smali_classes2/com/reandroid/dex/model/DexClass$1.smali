.class Lcom/reandroid/dex/model/DexClass$1;
.super Lcom/reandroid/utils/collection/IterableIterator;
.source "DexClass.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reandroid/dex/model/DexClass;->usedTypes()Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/utils/collection/IterableIterator<",
        "Lcom/reandroid/dex/key/Key;",
        "Lcom/reandroid/dex/key/Key;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/reandroid/dex/model/DexClass;


# direct methods
.method constructor <init>(Lcom/reandroid/dex/model/DexClass;Ljava/util/Iterator;)V
    .locals 0

    .line 116
    iput-object p1, p0, Lcom/reandroid/dex/model/DexClass$1;->this$0:Lcom/reandroid/dex/model/DexClass;

    invoke-direct {p0, p2}, Lcom/reandroid/utils/collection/IterableIterator;-><init>(Ljava/util/Iterator;)V

    return-void
.end method


# virtual methods
.method public iterator(Lcom/reandroid/dex/key/Key;)Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/Key;",
            ")",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/key/Key;",
            ">;"
        }
    .end annotation

    .line 120
    invoke-interface {p1}, Lcom/reandroid/dex/key/Key;->contents()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic iterator(Ljava/lang/Object;)Ljava/util/Iterator;
    .locals 0

    .line 116
    check-cast p1, Lcom/reandroid/dex/key/Key;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/DexClass$1;->iterator(Lcom/reandroid/dex/key/Key;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method
