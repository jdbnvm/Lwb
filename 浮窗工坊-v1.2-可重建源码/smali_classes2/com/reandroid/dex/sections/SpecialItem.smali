.class public Lcom/reandroid/dex/sections/SpecialItem;
.super Lcom/reandroid/dex/common/SectionItemContainer;
.source "SpecialItem.java"

# interfaces
.implements Lcom/reandroid/dex/base/PositionedItem;
.implements Lcom/reandroid/arsc/base/OffsetSupplier;
.implements Lcom/reandroid/dex/base/OffsetReceiver;


# direct methods
.method public constructor <init>(I)V
    .locals 0

    .line 28
    invoke-direct {p0, p1}, Lcom/reandroid/dex/common/SectionItemContainer;-><init>(I)V

    return-void
.end method


# virtual methods
.method public containsUsage(I)Z
    .locals 0

    .line 33
    sget p0, Lcom/reandroid/dex/base/UsageMarker;->USAGE_NONE:I

    if-eq p1, p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method
