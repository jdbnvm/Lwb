.class Lcom/reandroid/arsc/pool/StringPool$1;
.super Lcom/reandroid/utils/collection/IterableIterator;
.source "StringPool.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reandroid/arsc/pool/StringPool;->getUsers(Ljava/lang/Class;Ljava/lang/String;)Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/utils/collection/IterableIterator<",
        "TT;TE;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/reandroid/arsc/pool/StringPool;

.field final synthetic val$parentClass:Ljava/lang/Class;


# direct methods
.method constructor <init>(Lcom/reandroid/arsc/pool/StringPool;Ljava/util/Iterator;Ljava/lang/Class;)V
    .locals 0

    .line 233
    iput-object p1, p0, Lcom/reandroid/arsc/pool/StringPool$1;->this$0:Lcom/reandroid/arsc/pool/StringPool;

    iput-object p3, p0, Lcom/reandroid/arsc/pool/StringPool$1;->val$parentClass:Ljava/lang/Class;

    invoke-direct {p0, p2}, Lcom/reandroid/utils/collection/IterableIterator;-><init>(Ljava/util/Iterator;)V

    return-void
.end method


# virtual methods
.method public iterator(Lcom/reandroid/arsc/item/StringItem;)Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)",
            "Ljava/util/Iterator<",
            "TE;>;"
        }
    .end annotation

    .line 236
    iget-object p0, p0, Lcom/reandroid/arsc/pool/StringPool$1;->val$parentClass:Ljava/lang/Class;

    invoke-virtual {p1, p0}, Lcom/reandroid/arsc/item/StringItem;->getUsers(Ljava/lang/Class;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic iterator(Ljava/lang/Object;)Ljava/util/Iterator;
    .locals 0

    .line 233
    check-cast p1, Lcom/reandroid/arsc/item/StringItem;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/pool/StringPool$1;->iterator(Lcom/reandroid/arsc/item/StringItem;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method
