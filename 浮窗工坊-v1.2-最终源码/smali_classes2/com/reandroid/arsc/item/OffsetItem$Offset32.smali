.class Lcom/reandroid/arsc/item/OffsetItem$Offset32;
.super Lcom/reandroid/arsc/item/OffsetItem;
.source "OffsetItem.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/arsc/item/OffsetItem;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Offset32"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 195
    invoke-direct {p0}, Lcom/reandroid/arsc/item/OffsetItem;-><init>()V

    return-void
.end method


# virtual methods
.method public compareTo(Lcom/reandroid/arsc/item/OffsetItem;)I
    .locals 0

    .line 209
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/OffsetItem$Offset32;->compareIdx(Lcom/reandroid/arsc/item/OffsetItem;)I

    move-result p0

    return p0
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 192
    check-cast p1, Lcom/reandroid/arsc/item/OffsetItem;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/OffsetItem$Offset32;->compareTo(Lcom/reandroid/arsc/item/OffsetItem;)I

    move-result p0

    return p0
.end method

.method protected readOffset()I
    .locals 1

    .line 200
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/OffsetItem$Offset32;->getBytesInternal()[B

    move-result-object p0

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/reandroid/arsc/item/OffsetItem$Offset32;->getInteger([BI)I

    move-result p0

    return p0
.end method

.method protected writeOffset(I)V
    .locals 1

    .line 205
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/OffsetItem$Offset32;->getBytesInternal()[B

    move-result-object p0

    const/4 v0, 0x0

    invoke-static {p0, v0, p1}, Lcom/reandroid/arsc/item/OffsetItem$Offset32;->putInteger([BII)V

    return-void
.end method
