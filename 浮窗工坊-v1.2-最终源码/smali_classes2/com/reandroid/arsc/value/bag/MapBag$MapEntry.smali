.class Lcom/reandroid/arsc/value/bag/MapBag$MapEntry;
.super Ljava/lang/Object;
.source "MapBag.java"

# interfaces
.implements Ljava/util/Map$Entry;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/arsc/value/bag/MapBag;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MapEntry"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Map$Entry<",
        "TK;TV;>;"
    }
.end annotation


# instance fields
.field private final item:Lcom/reandroid/arsc/value/ResValueMap;

.field final synthetic this$0:Lcom/reandroid/arsc/value/bag/MapBag;


# direct methods
.method private constructor <init>(Lcom/reandroid/arsc/value/bag/MapBag;Lcom/reandroid/arsc/value/ResValueMap;)V
    .locals 0

    .line 63
    iput-object p1, p0, Lcom/reandroid/arsc/value/bag/MapBag$MapEntry;->this$0:Lcom/reandroid/arsc/value/bag/MapBag;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 64
    iput-object p2, p0, Lcom/reandroid/arsc/value/bag/MapBag$MapEntry;->item:Lcom/reandroid/arsc/value/ResValueMap;

    return-void
.end method

.method synthetic constructor <init>(Lcom/reandroid/arsc/value/bag/MapBag;Lcom/reandroid/arsc/value/ResValueMap;Lcom/reandroid/arsc/value/bag/MapBag$1;)V
    .locals 0

    .line 60
    invoke-direct {p0, p1, p2}, Lcom/reandroid/arsc/value/bag/MapBag$MapEntry;-><init>(Lcom/reandroid/arsc/value/bag/MapBag;Lcom/reandroid/arsc/value/ResValueMap;)V

    return-void
.end method


# virtual methods
.method public getKey()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TK;"
        }
    .end annotation

    .line 69
    iget-object v0, p0, Lcom/reandroid/arsc/value/bag/MapBag$MapEntry;->this$0:Lcom/reandroid/arsc/value/bag/MapBag;

    iget-object p0, p0, Lcom/reandroid/arsc/value/bag/MapBag$MapEntry;->item:Lcom/reandroid/arsc/value/ResValueMap;

    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/value/bag/MapBag;->getKeyFor(Lcom/reandroid/arsc/value/ResValueMap;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public getValue()Lcom/reandroid/arsc/value/bag/BagItem;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TV;"
        }
    .end annotation

    .line 74
    iget-object v0, p0, Lcom/reandroid/arsc/value/bag/MapBag$MapEntry;->this$0:Lcom/reandroid/arsc/value/bag/MapBag;

    iget-object p0, p0, Lcom/reandroid/arsc/value/bag/MapBag$MapEntry;->item:Lcom/reandroid/arsc/value/ResValueMap;

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1}, Lcom/reandroid/arsc/value/bag/MapBag;->createBagItem(Lcom/reandroid/arsc/value/ResValueMap;Z)Lcom/reandroid/arsc/value/bag/BagItem;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getValue()Ljava/lang/Object;
    .locals 0

    .line 60
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/bag/MapBag$MapEntry;->getValue()Lcom/reandroid/arsc/value/bag/BagItem;

    move-result-object p0

    return-object p0
.end method

.method public setValue(Lcom/reandroid/arsc/value/bag/BagItem;)Lcom/reandroid/arsc/value/bag/BagItem;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TV;)TV;"
        }
    .end annotation

    .line 79
    iget-object v0, p0, Lcom/reandroid/arsc/value/bag/MapBag$MapEntry;->item:Lcom/reandroid/arsc/value/ResValueMap;

    invoke-virtual {p1, v0}, Lcom/reandroid/arsc/value/bag/BagItem;->copyTo(Lcom/reandroid/arsc/value/ResValueMap;)V

    .line 80
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/bag/MapBag$MapEntry;->getValue()Lcom/reandroid/arsc/value/bag/BagItem;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic setValue(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 60
    check-cast p1, Lcom/reandroid/arsc/value/bag/BagItem;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/bag/MapBag$MapEntry;->setValue(Lcom/reandroid/arsc/value/bag/BagItem;)Lcom/reandroid/arsc/value/bag/BagItem;

    move-result-object p0

    return-object p0
.end method
