.class Lcom/reandroid/arsc/value/ValueHeader$ValueHeaderReference;
.super Ljava/lang/Object;
.source "ValueHeader.java"

# interfaces
.implements Lcom/reandroid/arsc/item/ReferenceItem;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/arsc/value/ValueHeader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "ValueHeaderReference"
.end annotation


# instance fields
.field private final valueHeader:Lcom/reandroid/arsc/value/ValueHeader;


# direct methods
.method constructor <init>(Lcom/reandroid/arsc/value/ValueHeader;)V
    .locals 0

    .line 320
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 321
    iput-object p1, p0, Lcom/reandroid/arsc/value/ValueHeader$ValueHeaderReference;->valueHeader:Lcom/reandroid/arsc/value/ValueHeader;

    return-void
.end method


# virtual methods
.method public get()I
    .locals 0

    .line 325
    iget-object p0, p0, Lcom/reandroid/arsc/value/ValueHeader$ValueHeaderReference;->valueHeader:Lcom/reandroid/arsc/value/ValueHeader;

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueHeader;->getKey()I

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

    .line 334
    iget-object p0, p0, Lcom/reandroid/arsc/value/ValueHeader$ValueHeaderReference;->valueHeader:Lcom/reandroid/arsc/value/ValueHeader;

    .line 335
    invoke-virtual {p1, p0}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p0

    .line 338
    :cond_0
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ValueHeader;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/base/Block;

    return-object p0
.end method

.method public set(I)V
    .locals 0

    .line 329
    iget-object p0, p0, Lcom/reandroid/arsc/value/ValueHeader$ValueHeaderReference;->valueHeader:Lcom/reandroid/arsc/value/ValueHeader;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ValueHeader;->writeKey(I)V

    return-void
.end method
