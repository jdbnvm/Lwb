.class Lcom/reandroid/dex/debug/DebugSequence$1;
.super Lcom/reandroid/utils/collection/IterableIterator;
.source "DebugSequence.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reandroid/dex/debug/DebugSequence;->usedIds()Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/utils/collection/IterableIterator<",
        "Lcom/reandroid/dex/debug/DebugElementBlock;",
        "Lcom/reandroid/dex/id/IdItem;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/reandroid/dex/debug/DebugSequence;


# direct methods
.method constructor <init>(Lcom/reandroid/dex/debug/DebugSequence;Ljava/util/Iterator;)V
    .locals 0

    .line 250
    iput-object p1, p0, Lcom/reandroid/dex/debug/DebugSequence$1;->this$0:Lcom/reandroid/dex/debug/DebugSequence;

    invoke-direct {p0, p2}, Lcom/reandroid/utils/collection/IterableIterator;-><init>(Ljava/util/Iterator;)V

    return-void
.end method


# virtual methods
.method public iterator(Lcom/reandroid/dex/debug/DebugElementBlock;)Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/debug/DebugElementBlock;",
            ")",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/id/IdItem;",
            ">;"
        }
    .end annotation

    .line 253
    invoke-virtual {p1}, Lcom/reandroid/dex/debug/DebugElementBlock;->usedIds()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic iterator(Ljava/lang/Object;)Ljava/util/Iterator;
    .locals 0

    .line 250
    check-cast p1, Lcom/reandroid/dex/debug/DebugElementBlock;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/debug/DebugSequence$1;->iterator(Lcom/reandroid/dex/debug/DebugElementBlock;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method
