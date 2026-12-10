.class final Lcom/reandroid/dex/base/IntegerPair$1;
.super Ljava/lang/Object;
.source "IntegerPair.java"

# interfaces
.implements Lcom/reandroid/dex/base/IntegerPair;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reandroid/dex/base/IntegerPair;->of(Lcom/reandroid/arsc/item/IntegerReference;Lcom/reandroid/arsc/item/IntegerReference;)Lcom/reandroid/dex/base/IntegerPair;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$first:Lcom/reandroid/arsc/item/IntegerReference;

.field final synthetic val$second:Lcom/reandroid/arsc/item/IntegerReference;


# direct methods
.method constructor <init>(Lcom/reandroid/arsc/item/IntegerReference;Lcom/reandroid/arsc/item/IntegerReference;)V
    .locals 0

    .line 25
    iput-object p1, p0, Lcom/reandroid/dex/base/IntegerPair$1;->val$first:Lcom/reandroid/arsc/item/IntegerReference;

    iput-object p2, p0, Lcom/reandroid/dex/base/IntegerPair$1;->val$second:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getFirst()Lcom/reandroid/arsc/item/IntegerReference;
    .locals 0

    .line 28
    iget-object p0, p0, Lcom/reandroid/dex/base/IntegerPair$1;->val$first:Lcom/reandroid/arsc/item/IntegerReference;

    return-object p0
.end method

.method public getSecond()Lcom/reandroid/arsc/item/IntegerReference;
    .locals 0

    .line 32
    iget-object p0, p0, Lcom/reandroid/dex/base/IntegerPair$1;->val$second:Lcom/reandroid/arsc/item/IntegerReference;

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 36
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/base/IntegerPair$1;->getFirst()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/base/IntegerPair$1;->getSecond()Lcom/reandroid/arsc/item/IntegerReference;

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
