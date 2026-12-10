.class public Lcom/reandroid/dex/base/AddingIntegerReference;
.super Ljava/lang/Object;
.source "AddingIntegerReference.java"

# interfaces
.implements Lcom/reandroid/arsc/item/IntegerReference;


# instance fields
.field private final baseReference:Lcom/reandroid/arsc/item/IntegerReference;

.field private final byteSizeBlock:Lcom/reandroid/arsc/base/Block;


# direct methods
.method public constructor <init>(Lcom/reandroid/arsc/item/IntegerReference;Lcom/reandroid/arsc/base/Block;)V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    iput-object p1, p0, Lcom/reandroid/dex/base/AddingIntegerReference;->baseReference:Lcom/reandroid/arsc/item/IntegerReference;

    .line 26
    iput-object p2, p0, Lcom/reandroid/dex/base/AddingIntegerReference;->byteSizeBlock:Lcom/reandroid/arsc/base/Block;

    return-void
.end method


# virtual methods
.method public get()I
    .locals 1

    .line 34
    iget-object v0, p0, Lcom/reandroid/dex/base/AddingIntegerReference;->baseReference:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-interface {v0}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result v0

    iget-object p0, p0, Lcom/reandroid/dex/base/AddingIntegerReference;->byteSizeBlock:Lcom/reandroid/arsc/base/Block;

    invoke-virtual {p0}, Lcom/reandroid/arsc/base/Block;->countBytes()I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public set(I)V
    .locals 1

    .line 30
    iget-object v0, p0, Lcom/reandroid/dex/base/AddingIntegerReference;->baseReference:Lcom/reandroid/arsc/item/IntegerReference;

    iget-object p0, p0, Lcom/reandroid/dex/base/AddingIntegerReference;->byteSizeBlock:Lcom/reandroid/arsc/base/Block;

    invoke-virtual {p0}, Lcom/reandroid/arsc/base/Block;->countBytes()I

    move-result p0

    sub-int/2addr p1, p0

    invoke-interface {v0, p1}, Lcom/reandroid/arsc/item/IntegerReference;->set(I)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 38
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/reandroid/dex/base/AddingIntegerReference;->baseReference:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " + "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/reandroid/dex/base/AddingIntegerReference;->byteSizeBlock:Lcom/reandroid/arsc/base/Block;

    invoke-virtual {v1}, Lcom/reandroid/arsc/base/Block;->countBytes()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/base/AddingIntegerReference;->get()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
