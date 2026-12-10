.class Lcom/reandroid/arsc/value/bag/MapBag$EntrySet$1;
.super Ljava/lang/Object;
.source "MapBag.java"

# interfaces
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reandroid/arsc/value/bag/MapBag$EntrySet;->iterator()Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Iterator<",
        "Ljava/util/Map$Entry<",
        "TK;TV;>;>;"
    }
.end annotation


# instance fields
.field private final expectedModCount:I

.field private final iterator:Ljava/util/Iterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/value/ResValueMap;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$1:Lcom/reandroid/arsc/value/bag/MapBag$EntrySet;


# direct methods
.method constructor <init>(Lcom/reandroid/arsc/value/bag/MapBag$EntrySet;)V
    .locals 1

    .line 87
    iput-object p1, p0, Lcom/reandroid/arsc/value/bag/MapBag$EntrySet$1;->this$1:Lcom/reandroid/arsc/value/bag/MapBag$EntrySet;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 88
    iget-object v0, p1, Lcom/reandroid/arsc/value/bag/MapBag$EntrySet;->this$0:Lcom/reandroid/arsc/value/bag/MapBag;

    invoke-virtual {v0}, Lcom/reandroid/arsc/value/bag/MapBag;->getMapArray()Lcom/reandroid/arsc/array/ResValueMapArray;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/array/ResValueMapArray;->iterator()Ljava/util/Iterator;

    move-result-object v0

    iput-object v0, p0, Lcom/reandroid/arsc/value/bag/MapBag$EntrySet$1;->iterator:Ljava/util/Iterator;

    .line 89
    iget-object p1, p1, Lcom/reandroid/arsc/value/bag/MapBag$EntrySet;->this$0:Lcom/reandroid/arsc/value/bag/MapBag;

    invoke-static {p1}, Lcom/reandroid/arsc/value/bag/MapBag;->access$000(Lcom/reandroid/arsc/value/bag/MapBag;)I

    move-result p1

    iput p1, p0, Lcom/reandroid/arsc/value/bag/MapBag$EntrySet$1;->expectedModCount:I

    return-void
.end method

.method private checkValidity()V
    .locals 1

    .line 92
    iget v0, p0, Lcom/reandroid/arsc/value/bag/MapBag$EntrySet$1;->expectedModCount:I

    iget-object p0, p0, Lcom/reandroid/arsc/value/bag/MapBag$EntrySet$1;->this$1:Lcom/reandroid/arsc/value/bag/MapBag$EntrySet;

    iget-object p0, p0, Lcom/reandroid/arsc/value/bag/MapBag$EntrySet;->this$0:Lcom/reandroid/arsc/value/bag/MapBag;

    invoke-static {p0}, Lcom/reandroid/arsc/value/bag/MapBag;->access$000(Lcom/reandroid/arsc/value/bag/MapBag;)I

    move-result p0

    if-ne v0, p0, :cond_0

    return-void

    .line 93
    :cond_0
    new-instance p0, Ljava/util/ConcurrentModificationException;

    const-string v0, "Iterator is no longer valid because the size has changed."

    invoke-direct {p0, v0}, Ljava/util/ConcurrentModificationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public hasNext()Z
    .locals 0

    .line 99
    invoke-direct {p0}, Lcom/reandroid/arsc/value/bag/MapBag$EntrySet$1;->checkValidity()V

    .line 100
    iget-object p0, p0, Lcom/reandroid/arsc/value/bag/MapBag$EntrySet$1;->iterator:Ljava/util/Iterator;

    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p0

    return p0
.end method

.method public bridge synthetic next()Ljava/lang/Object;
    .locals 0

    .line 87
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/bag/MapBag$EntrySet$1;->next()Ljava/util/Map$Entry;

    move-result-object p0

    return-object p0
.end method

.method public next()Ljava/util/Map$Entry;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map$Entry<",
            "TK;TV;>;"
        }
    .end annotation

    .line 105
    invoke-direct {p0}, Lcom/reandroid/arsc/value/bag/MapBag$EntrySet$1;->checkValidity()V

    .line 106
    new-instance v0, Lcom/reandroid/arsc/value/bag/MapBag$MapEntry;

    iget-object v1, p0, Lcom/reandroid/arsc/value/bag/MapBag$EntrySet$1;->this$1:Lcom/reandroid/arsc/value/bag/MapBag$EntrySet;

    iget-object v1, v1, Lcom/reandroid/arsc/value/bag/MapBag$EntrySet;->this$0:Lcom/reandroid/arsc/value/bag/MapBag;

    iget-object p0, p0, Lcom/reandroid/arsc/value/bag/MapBag$EntrySet$1;->iterator:Ljava/util/Iterator;

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/value/ResValueMap;

    const/4 v2, 0x0

    invoke-direct {v0, v1, p0, v2}, Lcom/reandroid/arsc/value/bag/MapBag$MapEntry;-><init>(Lcom/reandroid/arsc/value/bag/MapBag;Lcom/reandroid/arsc/value/ResValueMap;Lcom/reandroid/arsc/value/bag/MapBag$1;)V

    return-object v0
.end method
