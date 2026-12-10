.class public Lcom/reandroid/dex/base/BlockIntegerPair;
.super Lcom/reandroid/arsc/item/BlockItem;
.source "BlockIntegerPair.java"

# interfaces
.implements Lcom/reandroid/dex/base/IntegerPair;
.implements Lcom/reandroid/arsc/base/DirectStreamReader;


# instance fields
.field private final first:Lcom/reandroid/arsc/item/IntegerReference;

.field private final second:Lcom/reandroid/arsc/item/IntegerReference;


# direct methods
.method public constructor <init>()V
    .locals 2

    const/16 v0, 0x8

    .line 29
    invoke-direct {p0, v0}, Lcom/reandroid/arsc/item/BlockItem;-><init>(I)V

    .line 30
    new-instance v0, Lcom/reandroid/arsc/item/IndirectInteger;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/reandroid/arsc/item/IndirectInteger;-><init>(Lcom/reandroid/arsc/item/BlockItem;I)V

    iput-object v0, p0, Lcom/reandroid/dex/base/BlockIntegerPair;->first:Lcom/reandroid/arsc/item/IntegerReference;

    .line 31
    new-instance v0, Lcom/reandroid/arsc/item/IndirectInteger;

    const/4 v1, 0x4

    invoke-direct {v0, p0, v1}, Lcom/reandroid/arsc/item/IndirectInteger;-><init>(Lcom/reandroid/arsc/item/BlockItem;I)V

    iput-object v0, p0, Lcom/reandroid/dex/base/BlockIntegerPair;->second:Lcom/reandroid/arsc/item/IntegerReference;

    return-void
.end method


# virtual methods
.method public getFirst()Lcom/reandroid/arsc/item/IntegerReference;
    .locals 0

    .line 35
    iget-object p0, p0, Lcom/reandroid/dex/base/BlockIntegerPair;->first:Lcom/reandroid/arsc/item/IntegerReference;

    return-object p0
.end method

.method public getSecond()Lcom/reandroid/arsc/item/IntegerReference;
    .locals 0

    .line 39
    iget-object p0, p0, Lcom/reandroid/dex/base/BlockIntegerPair;->second:Lcom/reandroid/arsc/item/IntegerReference;

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 43
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/base/BlockIntegerPair;->getFirst()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/base/BlockIntegerPair;->getSecond()Lcom/reandroid/arsc/item/IntegerReference;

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
