.class public Lorg/jf/dexlib2/dexbacked/model/DexTypeStringSection;
.super Ljava/util/AbstractList;
.source "DexTypeStringSection.java"

# interfaces
.implements Ljava/util/function/Function;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/AbstractList<",
        "Lorg/jf/dexlib2/dexbacked/model/DexTypeString;",
        ">;",
        "Ljava/util/function/Function<",
        "Lorg/jf/dexlib2/dexbacked/model/DexTypeString;",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field private final array:[Lorg/jf/dexlib2/dexbacked/model/DexTypeString;

.field private final stringList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(I)V
    .locals 0

    .line 32
    invoke-direct {p0}, Ljava/util/AbstractList;-><init>()V

    .line 33
    new-array p1, p1, [Lorg/jf/dexlib2/dexbacked/model/DexTypeString;

    iput-object p1, p0, Lorg/jf/dexlib2/dexbacked/model/DexTypeStringSection;->array:[Lorg/jf/dexlib2/dexbacked/model/DexTypeString;

    .line 34
    new-instance p1, Lorg/jf/util/collection/ComputingList;

    invoke-direct {p1, p0, p0}, Lorg/jf/util/collection/ComputingList;-><init>(Ljava/util/List;Ljava/util/function/Function;)V

    iput-object p1, p0, Lorg/jf/dexlib2/dexbacked/model/DexTypeStringSection;->stringList:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public bridge synthetic apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 29
    check-cast p1, Lorg/jf/dexlib2/dexbacked/model/DexTypeString;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/dexbacked/model/DexTypeStringSection;->apply(Lorg/jf/dexlib2/dexbacked/model/DexTypeString;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public apply(Lorg/jf/dexlib2/dexbacked/model/DexTypeString;)Ljava/lang/String;
    .locals 0

    if-eqz p1, :cond_0

    .line 71
    invoke-virtual {p1}, Lorg/jf/dexlib2/dexbacked/model/DexTypeString;->getValue()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public bridge synthetic get(I)Ljava/lang/Object;
    .locals 0

    .line 29
    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/dexbacked/model/DexTypeStringSection;->get(I)Lorg/jf/dexlib2/dexbacked/model/DexTypeString;

    move-result-object p0

    return-object p0
.end method

.method public get(I)Lorg/jf/dexlib2/dexbacked/model/DexTypeString;
    .locals 0

    if-gez p1, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 44
    :cond_0
    iget-object p0, p0, Lorg/jf/dexlib2/dexbacked/model/DexTypeStringSection;->array:[Lorg/jf/dexlib2/dexbacked/model/DexTypeString;

    aget-object p0, p0, p1

    return-object p0
.end method

.method public getStringList()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 37
    iget-object p0, p0, Lorg/jf/dexlib2/dexbacked/model/DexTypeStringSection;->stringList:Ljava/util/List;

    return-object p0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lorg/jf/dexlib2/dexbacked/model/DexTypeString;",
            ">;"
        }
    .end annotation

    .line 53
    new-instance v0, Lorg/jf/util/collection/ArrayIterator;

    iget-object p0, p0, Lorg/jf/dexlib2/dexbacked/model/DexTypeStringSection;->array:[Lorg/jf/dexlib2/dexbacked/model/DexTypeString;

    invoke-direct {v0, p0}, Lorg/jf/util/collection/ArrayIterator;-><init>([Ljava/lang/Object;)V

    return-object v0
.end method

.method public load(Lorg/jf/dexlib2/dexbacked/DexBuffer;ILorg/jf/dexlib2/dexbacked/model/DexStringSection;)V
    .locals 4

    .line 57
    iget-object p0, p0, Lorg/jf/dexlib2/dexbacked/model/DexTypeStringSection;->array:[Lorg/jf/dexlib2/dexbacked/model/DexTypeString;

    .line 58
    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    shl-int/lit8 v2, v1, 0x2

    add-int/2addr v2, p2

    .line 62
    invoke-virtual {p1, v2}, Lorg/jf/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result v2

    .line 63
    invoke-virtual {p3, v2}, Lorg/jf/dexlib2/dexbacked/model/DexStringSection;->get(I)Lorg/jf/dexlib2/dexbacked/model/DexString;

    move-result-object v2

    .line 64
    new-instance v3, Lorg/jf/dexlib2/dexbacked/model/DexTypeString;

    invoke-direct {v3, v2, v1}, Lorg/jf/dexlib2/dexbacked/model/DexTypeString;-><init>(Lorg/jf/dexlib2/dexbacked/model/DexString;I)V

    aput-object v3, p0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public size()I
    .locals 0

    .line 48
    iget-object p0, p0, Lorg/jf/dexlib2/dexbacked/model/DexTypeStringSection;->array:[Lorg/jf/dexlib2/dexbacked/model/DexTypeString;

    array-length p0, p0

    return p0
.end method
