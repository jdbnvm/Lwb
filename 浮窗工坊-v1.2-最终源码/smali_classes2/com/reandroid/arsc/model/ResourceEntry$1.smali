.class Lcom/reandroid/arsc/model/ResourceEntry$1;
.super Lcom/reandroid/utils/collection/IterableIterator;
.source "ResourceEntry.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reandroid/arsc/model/ResourceEntry;->getStringValues(Ljava/util/Iterator;)Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/utils/collection/IterableIterator<",
        "Lcom/reandroid/arsc/value/Entry;",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/reandroid/arsc/model/ResourceEntry;


# direct methods
.method constructor <init>(Lcom/reandroid/arsc/model/ResourceEntry;Ljava/util/Iterator;)V
    .locals 0

    .line 53
    iput-object p1, p0, Lcom/reandroid/arsc/model/ResourceEntry$1;->this$0:Lcom/reandroid/arsc/model/ResourceEntry;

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
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 55
    iget-object p0, p0, Lcom/reandroid/arsc/model/ResourceEntry$1;->this$0:Lcom/reandroid/arsc/model/ResourceEntry;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/model/ResourceEntry;->getStringValues(Lcom/reandroid/arsc/value/Entry;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic iterator(Ljava/lang/Object;)Ljava/util/Iterator;
    .locals 0

    .line 53
    check-cast p1, Lcom/reandroid/arsc/value/Entry;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/model/ResourceEntry$1;->iterator(Lcom/reandroid/arsc/value/Entry;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method
