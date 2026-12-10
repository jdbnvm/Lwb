.class final Lcom/reandroid/arsc/container/BlockList$2;
.super Lcom/reandroid/arsc/container/BlockList;
.source "BlockList.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/arsc/container/BlockList;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/arsc/container/BlockList<",
        "Lcom/reandroid/arsc/base/Block;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 743
    invoke-direct {p0}, Lcom/reandroid/arsc/container/BlockList;-><init>()V

    return-void
.end method


# virtual methods
.method public add(ILcom/reandroid/arsc/base/Block;)V
    .locals 0

    .line 750
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Empty BlockList"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public add(Lcom/reandroid/arsc/base/Block;)Z
    .locals 0

    .line 746
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Empty BlockList"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public ensureCapacity(I)V
    .locals 0

    if-nez p1, :cond_0

    return-void

    .line 755
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Empty BlockList"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public setSize(IZ)V
    .locals 0

    if-nez p1, :cond_0

    return-void

    .line 761
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Empty BlockList"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public size()I
    .locals 0

    const/4 p0, 0x0

    return p0
.end method
