.class Lorg/jf/baksmali/Adaptors/Format/SparseSwitchMethodItem$SparseSwitchOffsetTarget;
.super Lorg/jf/baksmali/Adaptors/Format/SparseSwitchMethodItem$SparseSwitchTarget;
.source "SparseSwitchMethodItem.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jf/baksmali/Adaptors/Format/SparseSwitchMethodItem;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "SparseSwitchOffsetTarget"
.end annotation


# instance fields
.field private final target:I


# direct methods
.method public constructor <init>(II)V
    .locals 0

    .line 114
    invoke-direct {p0, p1}, Lorg/jf/baksmali/Adaptors/Format/SparseSwitchMethodItem$SparseSwitchTarget;-><init>(I)V

    .line 115
    iput p2, p0, Lorg/jf/baksmali/Adaptors/Format/SparseSwitchMethodItem$SparseSwitchOffsetTarget;->target:I

    return-void
.end method


# virtual methods
.method public writeTargetTo(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 119
    iget v0, p0, Lorg/jf/baksmali/Adaptors/Format/SparseSwitchMethodItem$SparseSwitchOffsetTarget;->target:I

    if-ltz v0, :cond_0

    const/16 v0, 0x2b

    .line 120
    invoke-virtual {p1, v0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(I)V

    .line 122
    :cond_0
    iget p0, p0, Lorg/jf/baksmali/Adaptors/Format/SparseSwitchMethodItem$SparseSwitchOffsetTarget;->target:I

    invoke-virtual {p1, p0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writeSignedIntAsDec(I)V

    return-void
.end method
