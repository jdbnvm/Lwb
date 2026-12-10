.class Lcom/reandroid/arsc/chunk/TypeBlock$1;
.super Lcom/reandroid/utils/collection/IterableIterator;
.source "TypeBlock.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reandroid/arsc/chunk/TypeBlock;->allValues()Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/utils/collection/IterableIterator<",
        "Lcom/reandroid/arsc/value/Entry;",
        "Lcom/reandroid/arsc/value/ValueItem;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/reandroid/arsc/chunk/TypeBlock;


# direct methods
.method constructor <init>(Lcom/reandroid/arsc/chunk/TypeBlock;Ljava/util/Iterator;)V
    .locals 0

    .line 62
    iput-object p1, p0, Lcom/reandroid/arsc/chunk/TypeBlock$1;->this$0:Lcom/reandroid/arsc/chunk/TypeBlock;

    invoke-direct {p0, p2}, Lcom/reandroid/utils/collection/IterableIterator;-><init>(Ljava/util/Iterator;)V

    return-void
.end method


# virtual methods
.method public iterator(Lcom/reandroid/arsc/value/Entry;)Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/arsc/value/Entry;",
            ")",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/value/ValueItem;",
            ">;"
        }
    .end annotation

    .line 65
    invoke-virtual {p1}, Lcom/reandroid/arsc/value/Entry;->allValues()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic iterator(Ljava/lang/Object;)Ljava/util/Iterator;
    .locals 0

    .line 62
    check-cast p1, Lcom/reandroid/arsc/value/Entry;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/TypeBlock$1;->iterator(Lcom/reandroid/arsc/value/Entry;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method
