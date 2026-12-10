.class public Lcom/reandroid/dex/base/IndirectIntegerPair;
.super Ljava/lang/Object;
.source "IndirectIntegerPair.java"

# interfaces
.implements Lcom/reandroid/dex/base/IntegerPair;


# instance fields
.field private final first:Lcom/reandroid/arsc/item/IntegerReference;

.field private final second:Lcom/reandroid/arsc/item/IntegerReference;


# direct methods
.method public constructor <init>(Lcom/reandroid/arsc/item/BlockItem;I)V
    .locals 1

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    new-instance v0, Lcom/reandroid/arsc/item/IndirectInteger;

    invoke-direct {v0, p1, p2}, Lcom/reandroid/arsc/item/IndirectInteger;-><init>(Lcom/reandroid/arsc/item/BlockItem;I)V

    iput-object v0, p0, Lcom/reandroid/dex/base/IndirectIntegerPair;->first:Lcom/reandroid/arsc/item/IntegerReference;

    .line 28
    new-instance v0, Lcom/reandroid/arsc/item/IndirectInteger;

    add-int/lit8 p2, p2, 0x4

    invoke-direct {v0, p1, p2}, Lcom/reandroid/arsc/item/IndirectInteger;-><init>(Lcom/reandroid/arsc/item/BlockItem;I)V

    iput-object v0, p0, Lcom/reandroid/dex/base/IndirectIntegerPair;->second:Lcom/reandroid/arsc/item/IntegerReference;

    return-void
.end method


# virtual methods
.method public getFirst()Lcom/reandroid/arsc/item/IntegerReference;
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/reandroid/dex/base/IndirectIntegerPair;->first:Lcom/reandroid/arsc/item/IntegerReference;

    return-object p0
.end method

.method public getSecond()Lcom/reandroid/arsc/item/IntegerReference;
    .locals 0

    .line 37
    iget-object p0, p0, Lcom/reandroid/dex/base/IndirectIntegerPair;->second:Lcom/reandroid/arsc/item/IntegerReference;

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 41
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/base/IndirectIntegerPair;->getFirst()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/base/IndirectIntegerPair;->getSecond()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ")"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
