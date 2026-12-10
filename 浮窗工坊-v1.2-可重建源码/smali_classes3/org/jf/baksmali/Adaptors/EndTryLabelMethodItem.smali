.class public Lorg/jf/baksmali/Adaptors/EndTryLabelMethodItem;
.super Lorg/jf/baksmali/Adaptors/LabelMethodItem;
.source "EndTryLabelMethodItem.java"


# instance fields
.field private endTryAddress:I


# direct methods
.method public constructor <init>(Lorg/jf/baksmali/BaksmaliOptions;II)V
    .locals 1

    .line 39
    const-string v0, "try_end_"

    invoke-direct {p0, p1, p2, v0}, Lorg/jf/baksmali/Adaptors/LabelMethodItem;-><init>(Lorg/jf/baksmali/BaksmaliOptions;ILjava/lang/String;)V

    .line 40
    iput p3, p0, Lorg/jf/baksmali/Adaptors/EndTryLabelMethodItem;->endTryAddress:I

    return-void
.end method


# virtual methods
.method public getLabelAddress()I
    .locals 0

    .line 49
    iget p0, p0, Lorg/jf/baksmali/Adaptors/EndTryLabelMethodItem;->endTryAddress:I

    return p0
.end method

.method public getSortOrder()D
    .locals 2

    const-wide v0, 0x4059400000000000L    # 101.0

    return-wide v0
.end method
