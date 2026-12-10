.class public Lcom/reandroid/arsc/item/IndirectItem;
.super Ljava/lang/Object;
.source "IndirectItem.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lcom/reandroid/arsc/item/BlockItem;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field private final blockItem:Lcom/reandroid/arsc/item/BlockItem;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field

.field private final offset:I


# direct methods
.method public constructor <init>(Lcom/reandroid/arsc/item/BlockItem;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;I)V"
        }
    .end annotation

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    iput-object p1, p0, Lcom/reandroid/arsc/item/IndirectItem;->blockItem:Lcom/reandroid/arsc/item/BlockItem;

    .line 25
    iput p2, p0, Lcom/reandroid/arsc/item/IndirectItem;->offset:I

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_1

    .line 41
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-ne v2, v3, :cond_1

    .line 44
    check-cast p1, Lcom/reandroid/arsc/item/IndirectItem;

    .line 45
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/IndirectItem;->getOffset()I

    move-result v2

    invoke-virtual {p1}, Lcom/reandroid/arsc/item/IndirectItem;->getOffset()I

    move-result v3

    if-ne v2, v3, :cond_1

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/IndirectItem;->getBlockItem()Lcom/reandroid/arsc/item/BlockItem;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/arsc/item/IndirectItem;->getBlockItem()Lcom/reandroid/arsc/item/BlockItem;

    move-result-object p1

    if-ne p0, p1, :cond_1

    return v0

    :cond_1
    return v1
.end method

.method public getBlockItem()Lcom/reandroid/arsc/item/BlockItem;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 31
    iget-object p0, p0, Lcom/reandroid/arsc/item/IndirectItem;->blockItem:Lcom/reandroid/arsc/item/BlockItem;

    return-object p0
.end method

.method public getBytesInternal()[B
    .locals 0

    .line 28
    iget-object p0, p0, Lcom/reandroid/arsc/item/IndirectItem;->blockItem:Lcom/reandroid/arsc/item/BlockItem;

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/BlockItem;->getBytesInternal()[B

    move-result-object p0

    return-object p0
.end method

.method public getOffset()I
    .locals 0

    .line 34
    iget p0, p0, Lcom/reandroid/arsc/item/IndirectItem;->offset:I

    return p0
.end method

.method public hashCode()I
    .locals 1

    .line 49
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/IndirectItem;->getOffset()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/IndirectItem;->getBlockItem()Lcom/reandroid/arsc/item/BlockItem;

    move-result-object p0

    filled-new-array {v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method
