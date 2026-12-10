.class public abstract Lcom/reandroid/dex/base/Le128;
.super Lcom/reandroid/dex/base/DexBlockItem;
.source "Le128.java"

# interfaces
.implements Lcom/reandroid/arsc/item/IntegerReference;


# instance fields
.field private value:I


# direct methods
.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x1

    .line 28
    invoke-direct {p0, v0}, Lcom/reandroid/dex/base/DexBlockItem;-><init>(I)V

    return-void
.end method


# virtual methods
.method public get()I
    .locals 0

    .line 33
    iget p0, p0, Lcom/reandroid/dex/base/Le128;->value:I

    return p0
.end method

.method public onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 46
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/base/Le128;->readLe128(Lcom/reandroid/arsc/io/BlockReader;)I

    move-result p1

    iput p1, p0, Lcom/reandroid/dex/base/Le128;->value:I

    return-void
.end method

.method protected abstract readLe128(Lcom/reandroid/arsc/io/BlockReader;)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public set(I)V
    .locals 1

    .line 37
    iget v0, p0, Lcom/reandroid/dex/base/Le128;->value:I

    if-ne p1, v0, :cond_0

    return-void

    .line 40
    :cond_0
    iput p1, p0, Lcom/reandroid/dex/base/Le128;->value:I

    .line 41
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/base/Le128;->writeValue(I)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 51
    invoke-virtual {p0}, Lcom/reandroid/dex/base/Le128;->get()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method protected abstract writeValue(I)V
.end method
