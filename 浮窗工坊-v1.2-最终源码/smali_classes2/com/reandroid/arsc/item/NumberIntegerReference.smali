.class public Lcom/reandroid/arsc/item/NumberIntegerReference;
.super Ljava/lang/Object;
.source "NumberIntegerReference.java"

# interfaces
.implements Lcom/reandroid/arsc/item/IntegerReference;


# instance fields
.field private value:I


# direct methods
.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    .line 25
    invoke-direct {p0, v0}, Lcom/reandroid/arsc/item/NumberIntegerReference;-><init>(I)V

    return-void
.end method

.method public constructor <init>(I)V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    iput p1, p0, Lcom/reandroid/arsc/item/NumberIntegerReference;->value:I

    return-void
.end method


# virtual methods
.method public get()I
    .locals 0

    .line 30
    iget p0, p0, Lcom/reandroid/arsc/item/NumberIntegerReference;->value:I

    return p0
.end method

.method public set(I)V
    .locals 0

    .line 34
    iput p1, p0, Lcom/reandroid/arsc/item/NumberIntegerReference;->value:I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 38
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/NumberIntegerReference;->get()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
