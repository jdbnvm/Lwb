.class public Lcom/reandroid/arsc/item/IndirectBoolean;
.super Ljava/lang/Object;
.source "IndirectBoolean.java"

# interfaces
.implements Lcom/reandroid/arsc/item/BooleanReference;


# instance fields
.field private final bitIndex:I

.field private final blockItem:Lcom/reandroid/arsc/item/BlockItem;

.field private final byteOffset:I


# direct methods
.method public constructor <init>(Lcom/reandroid/arsc/item/BlockItem;II)V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    iput-object p1, p0, Lcom/reandroid/arsc/item/IndirectBoolean;->blockItem:Lcom/reandroid/arsc/item/BlockItem;

    .line 26
    iput p2, p0, Lcom/reandroid/arsc/item/IndirectBoolean;->byteOffset:I

    .line 27
    iput p3, p0, Lcom/reandroid/arsc/item/IndirectBoolean;->bitIndex:I

    return-void
.end method


# virtual methods
.method public get()Z
    .locals 2

    .line 32
    iget-object v0, p0, Lcom/reandroid/arsc/item/IndirectBoolean;->blockItem:Lcom/reandroid/arsc/item/BlockItem;

    invoke-virtual {v0}, Lcom/reandroid/arsc/item/BlockItem;->getBytesInternal()[B

    move-result-object v0

    iget v1, p0, Lcom/reandroid/arsc/item/IndirectBoolean;->byteOffset:I

    iget p0, p0, Lcom/reandroid/arsc/item/IndirectBoolean;->bitIndex:I

    invoke-static {v0, v1, p0}, Lcom/reandroid/arsc/item/BlockItem;->getBit([BII)Z

    move-result p0

    return p0
.end method

.method public set(Z)V
    .locals 2

    .line 36
    iget-object v0, p0, Lcom/reandroid/arsc/item/IndirectBoolean;->blockItem:Lcom/reandroid/arsc/item/BlockItem;

    invoke-virtual {v0}, Lcom/reandroid/arsc/item/BlockItem;->getBytesInternal()[B

    move-result-object v0

    iget v1, p0, Lcom/reandroid/arsc/item/IndirectBoolean;->byteOffset:I

    iget p0, p0, Lcom/reandroid/arsc/item/IndirectBoolean;->bitIndex:I

    invoke-static {v0, v1, p0, p1}, Lcom/reandroid/arsc/item/BlockItem;->putBit([BIIZ)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 40
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/IndirectBoolean;->get()Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
