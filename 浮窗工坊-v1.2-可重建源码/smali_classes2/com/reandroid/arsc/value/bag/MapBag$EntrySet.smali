.class Lcom/reandroid/arsc/value/bag/MapBag$EntrySet;
.super Ljava/util/AbstractSet;
.source "MapBag.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/arsc/value/bag/MapBag;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "EntrySet"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/AbstractSet<",
        "Ljava/util/Map$Entry<",
        "TK;TV;>;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/reandroid/arsc/value/bag/MapBag;


# direct methods
.method private constructor <init>(Lcom/reandroid/arsc/value/bag/MapBag;)V
    .locals 0

    .line 84
    iput-object p1, p0, Lcom/reandroid/arsc/value/bag/MapBag$EntrySet;->this$0:Lcom/reandroid/arsc/value/bag/MapBag;

    invoke-direct {p0}, Ljava/util/AbstractSet;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/reandroid/arsc/value/bag/MapBag;Lcom/reandroid/arsc/value/bag/MapBag$1;)V
    .locals 0

    .line 84
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/value/bag/MapBag$EntrySet;-><init>(Lcom/reandroid/arsc/value/bag/MapBag;)V

    return-void
.end method


# virtual methods
.method public iterator()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Ljava/util/Map$Entry<",
            "TK;TV;>;>;"
        }
    .end annotation

    .line 87
    new-instance v0, Lcom/reandroid/arsc/value/bag/MapBag$EntrySet$1;

    invoke-direct {v0, p0}, Lcom/reandroid/arsc/value/bag/MapBag$EntrySet$1;-><init>(Lcom/reandroid/arsc/value/bag/MapBag$EntrySet;)V

    return-object v0
.end method

.method public size()I
    .locals 0

    .line 113
    iget-object p0, p0, Lcom/reandroid/arsc/value/bag/MapBag$EntrySet;->this$0:Lcom/reandroid/arsc/value/bag/MapBag;

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/bag/MapBag;->getMapArray()Lcom/reandroid/arsc/array/ResValueMapArray;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/array/ResValueMapArray;->size()I

    move-result p0

    return p0
.end method
