.class Lcom/reandroid/dex/ins/CatchAllHandler$Compact;
.super Lcom/reandroid/dex/ins/CatchAllHandler;
.source "CatchAllHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/dex/ins/CatchAllHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Compact"
.end annotation


# instance fields
.field private final catchAllHandler:Lcom/reandroid/dex/ins/CatchAllHandler;


# direct methods
.method constructor <init>(Lcom/reandroid/dex/ins/CatchAllHandler;)V
    .locals 1

    const/4 v0, 0x1

    .line 62
    invoke-direct {p0, v0}, Lcom/reandroid/dex/ins/CatchAllHandler;-><init>(Z)V

    .line 63
    iput-object p1, p0, Lcom/reandroid/dex/ins/CatchAllHandler$Compact;->catchAllHandler:Lcom/reandroid/dex/ins/CatchAllHandler;

    return-void
.end method


# virtual methods
.method getCatchAddressUle128()Lcom/reandroid/dex/base/Ule128Item;
    .locals 0

    .line 73
    iget-object p0, p0, Lcom/reandroid/dex/ins/CatchAllHandler$Compact;->catchAllHandler:Lcom/reandroid/dex/ins/CatchAllHandler;

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/CatchAllHandler;->getCatchAddressUle128()Lcom/reandroid/dex/base/Ule128Item;

    move-result-object p0

    return-object p0
.end method

.method public isRemoved()Z
    .locals 1

    .line 68
    invoke-super {p0}, Lcom/reandroid/dex/ins/CatchAllHandler;->isRemoved()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object p0, p0, Lcom/reandroid/dex/ins/CatchAllHandler$Compact;->catchAllHandler:Lcom/reandroid/dex/ins/CatchAllHandler;

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/CatchAllHandler;->isRemoved()Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method
