.class Lcom/reandroid/dex/key/KeyList$1;
.super Lcom/reandroid/utils/collection/IterableIterator;
.source "KeyList.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reandroid/dex/key/KeyList;->contents()Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/utils/collection/IterableIterator<",
        "TT;",
        "Lcom/reandroid/dex/key/Key;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/reandroid/dex/key/KeyList;


# direct methods
.method constructor <init>(Lcom/reandroid/dex/key/KeyList;Ljava/util/Iterator;)V
    .locals 0

    .line 337
    iput-object p1, p0, Lcom/reandroid/dex/key/KeyList$1;->this$0:Lcom/reandroid/dex/key/KeyList;

    invoke-direct {p0, p2}, Lcom/reandroid/utils/collection/IterableIterator;-><init>(Ljava/util/Iterator;)V

    return-void
.end method


# virtual methods
.method public iterator(Lcom/reandroid/dex/key/Key;)Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/key/Key;",
            ">;"
        }
    .end annotation

    .line 340
    invoke-interface {p1}, Lcom/reandroid/dex/key/Key;->contents()Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/ObjectsUtil;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Iterator;

    return-object p0
.end method

.method public bridge synthetic iterator(Ljava/lang/Object;)Ljava/util/Iterator;
    .locals 0

    .line 337
    check-cast p1, Lcom/reandroid/dex/key/Key;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/KeyList$1;->iterator(Lcom/reandroid/dex/key/Key;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method
