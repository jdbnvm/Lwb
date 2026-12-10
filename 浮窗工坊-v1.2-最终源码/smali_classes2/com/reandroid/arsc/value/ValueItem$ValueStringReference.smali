.class Lcom/reandroid/arsc/value/ValueItem$ValueStringReference;
.super Ljava/lang/Object;
.source "ValueItem.java"

# interfaces
.implements Lcom/reandroid/arsc/item/ReferenceItem;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/arsc/value/ValueItem;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "ValueStringReference"
.end annotation


# instance fields
.field private final valueItem:Lcom/reandroid/arsc/value/ValueItem;


# direct methods
.method constructor <init>(Lcom/reandroid/arsc/value/ValueItem;)V
    .locals 0

    .line 562
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 563
    iput-object p1, p0, Lcom/reandroid/arsc/value/ValueItem$ValueStringReference;->valueItem:Lcom/reandroid/arsc/value/ValueItem;

    return-void
.end method


# virtual methods
.method public get()I
    .locals 0

    .line 567
    iget-object p0, p0, Lcom/reandroid/arsc/value/ValueItem$ValueStringReference;->valueItem:Lcom/reandroid/arsc/value/ValueItem;

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueItem;->getData()I

    move-result p0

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

    .line 576
    iget-object p0, p0, Lcom/reandroid/arsc/value/ValueItem$ValueStringReference;->valueItem:Lcom/reandroid/arsc/value/ValueItem;

    .line 577
    invoke-virtual {p1, p0}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p0

    .line 580
    :cond_0
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ValueItem;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/base/Block;

    return-object p0
.end method

.method public set(I)V
    .locals 0

    .line 571
    iget-object p0, p0, Lcom/reandroid/arsc/value/ValueItem$ValueStringReference;->valueItem:Lcom/reandroid/arsc/value/ValueItem;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ValueItem;->writeData(I)V

    return-void
.end method
