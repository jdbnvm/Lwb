.class Lcom/reandroid/arsc/pool/SpecStringPool$2;
.super Lcom/reandroid/utils/collection/IterableIterator;
.source "SpecStringPool.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reandroid/arsc/pool/SpecStringPool;->getEntries(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/utils/collection/IterableIterator<",
        "Lcom/reandroid/arsc/item/SpecString;",
        "Lcom/reandroid/arsc/value/Entry;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/reandroid/arsc/pool/SpecStringPool;

.field final synthetic val$type:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/reandroid/arsc/pool/SpecStringPool;Ljava/util/Iterator;Ljava/lang/String;)V
    .locals 0

    .line 61
    iput-object p1, p0, Lcom/reandroid/arsc/pool/SpecStringPool$2;->this$0:Lcom/reandroid/arsc/pool/SpecStringPool;

    iput-object p3, p0, Lcom/reandroid/arsc/pool/SpecStringPool$2;->val$type:Ljava/lang/String;

    invoke-direct {p0, p2}, Lcom/reandroid/utils/collection/IterableIterator;-><init>(Ljava/util/Iterator;)V

    return-void
.end method


# virtual methods
.method public iterator(Lcom/reandroid/arsc/item/SpecString;)Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/arsc/item/SpecString;",
            ")",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/value/Entry;",
            ">;"
        }
    .end annotation

    .line 64
    iget-object p0, p0, Lcom/reandroid/arsc/pool/SpecStringPool$2;->val$type:Ljava/lang/String;

    invoke-virtual {p1, p0}, Lcom/reandroid/arsc/item/SpecString;->getEntries(Ljava/lang/String;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic iterator(Ljava/lang/Object;)Ljava/util/Iterator;
    .locals 0

    .line 61
    check-cast p1, Lcom/reandroid/arsc/item/SpecString;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/pool/SpecStringPool$2;->iterator(Lcom/reandroid/arsc/item/SpecString;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method
