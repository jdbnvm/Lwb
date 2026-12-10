.class public Lantlr/ASdebug/TokenOffsetInfo;
.super Ljava/lang/Object;
.source "TokenOffsetInfo.java"


# instance fields
.field public final beginOffset:I

.field public final length:I


# direct methods
.method public constructor <init>(II)V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    iput p1, p0, Lantlr/ASdebug/TokenOffsetInfo;->beginOffset:I

    .line 15
    iput p2, p0, Lantlr/ASdebug/TokenOffsetInfo;->length:I

    return-void
.end method


# virtual methods
.method public getEndOffset()I
    .locals 1

    .line 20
    iget v0, p0, Lantlr/ASdebug/TokenOffsetInfo;->beginOffset:I

    iget p0, p0, Lantlr/ASdebug/TokenOffsetInfo;->length:I

    add-int/2addr v0, p0

    add-int/lit8 v0, v0, -0x1

    return v0
.end method
