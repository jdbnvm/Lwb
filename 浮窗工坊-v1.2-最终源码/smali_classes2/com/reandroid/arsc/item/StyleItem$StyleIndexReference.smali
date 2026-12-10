.class final Lcom/reandroid/arsc/item/StyleItem$StyleIndexReference;
.super Ljava/lang/Object;
.source "StyleItem.java"

# interfaces
.implements Lcom/reandroid/arsc/item/WeakStringReference;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/arsc/item/StyleItem;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "StyleIndexReference"
.end annotation


# instance fields
.field private index:I

.field private final styleItem:Lcom/reandroid/arsc/item/StyleItem;


# direct methods
.method constructor <init>(Lcom/reandroid/arsc/item/StyleItem;)V
    .locals 0

    .line 263
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 264
    iput-object p1, p0, Lcom/reandroid/arsc/item/StyleItem$StyleIndexReference;->styleItem:Lcom/reandroid/arsc/item/StyleItem;

    .line 265
    invoke-virtual {p1}, Lcom/reandroid/arsc/item/StyleItem;->getIndex()I

    move-result p1

    iput p1, p0, Lcom/reandroid/arsc/item/StyleItem$StyleIndexReference;->index:I

    return-void
.end method


# virtual methods
.method public get()I
    .locals 0

    .line 273
    iget p0, p0, Lcom/reandroid/arsc/item/StyleItem$StyleIndexReference;->index:I

    return p0
.end method

.method public getReferredParent(Ljava/lang/Class;)Lcom/reandroid/arsc/base/Block;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Lcom/reandroid/arsc/base/Block;",
            ">(",
            "Ljava/lang/Class<",
            "TT1;>;)TT1;"
        }
    .end annotation

    .line 278
    iget-object v0, p0, Lcom/reandroid/arsc/item/StyleItem$StyleIndexReference;->styleItem:Lcom/reandroid/arsc/item/StyleItem;

    invoke-virtual {p1, v0}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 279
    iget-object p0, p0, Lcom/reandroid/arsc/item/StyleItem$StyleIndexReference;->styleItem:Lcom/reandroid/arsc/item/StyleItem;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public set(I)V
    .locals 0

    .line 269
    iput p1, p0, Lcom/reandroid/arsc/item/StyleItem$StyleIndexReference;->index:I

    return-void
.end method
