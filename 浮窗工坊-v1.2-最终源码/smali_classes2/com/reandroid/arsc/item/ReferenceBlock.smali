.class public Lcom/reandroid/arsc/item/ReferenceBlock;
.super Ljava/lang/Object;
.source "ReferenceBlock.java"

# interfaces
.implements Lcom/reandroid/arsc/item/ReferenceItem;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lcom/reandroid/arsc/base/Block;",
        ">",
        "Ljava/lang/Object;",
        "Lcom/reandroid/arsc/item/ReferenceItem;"
    }
.end annotation


# instance fields
.field private final block:Lcom/reandroid/arsc/base/Block;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field

.field private final offset:I


# direct methods
.method public constructor <init>(Lcom/reandroid/arsc/base/Block;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;I)V"
        }
    .end annotation

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    iput-object p1, p0, Lcom/reandroid/arsc/item/ReferenceBlock;->block:Lcom/reandroid/arsc/base/Block;

    .line 25
    iput p2, p0, Lcom/reandroid/arsc/item/ReferenceBlock;->offset:I

    return-void
.end method


# virtual methods
.method public get()I
    .locals 1

    .line 36
    iget-object v0, p0, Lcom/reandroid/arsc/item/ReferenceBlock;->block:Lcom/reandroid/arsc/base/Block;

    invoke-virtual {v0}, Lcom/reandroid/arsc/base/Block;->getBytes()[B

    move-result-object v0

    iget p0, p0, Lcom/reandroid/arsc/item/ReferenceBlock;->offset:I

    invoke-static {v0, p0}, Lcom/reandroid/arsc/item/BlockItem;->getInteger([BI)I

    move-result p0

    return p0
.end method

.method public getBlock()Lcom/reandroid/arsc/base/Block;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 28
    iget-object p0, p0, Lcom/reandroid/arsc/item/ReferenceBlock;->block:Lcom/reandroid/arsc/base/Block;

    return-object p0
.end method

.method public getReferredParent(Ljava/lang/Class;)Lcom/reandroid/arsc/base/Block;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Lcom/reandroid/arsc/base/Block;",
            ">(",
            "Ljava/lang/Class<",
            "TT1;>;)TT1;"
        }
    .end annotation

    .line 41
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ReferenceBlock;->getBlock()Lcom/reandroid/arsc/base/Block;

    move-result-object v0

    .line 42
    invoke-virtual {p1, v0}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-object v0

    .line 45
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ReferenceBlock;->getBlock()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/base/Block;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/base/Block;

    return-object p0
.end method

.method public set(I)V
    .locals 1

    .line 32
    iget-object v0, p0, Lcom/reandroid/arsc/item/ReferenceBlock;->block:Lcom/reandroid/arsc/base/Block;

    invoke-virtual {v0}, Lcom/reandroid/arsc/base/Block;->getBytes()[B

    move-result-object v0

    iget p0, p0, Lcom/reandroid/arsc/item/ReferenceBlock;->offset:I

    invoke-static {v0, p0, p1}, Lcom/reandroid/arsc/item/BlockItem;->putInteger([BII)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 49
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ReferenceBlock;->get()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object p0, p0, Lcom/reandroid/arsc/item/ReferenceBlock;->block:Lcom/reandroid/arsc/base/Block;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
