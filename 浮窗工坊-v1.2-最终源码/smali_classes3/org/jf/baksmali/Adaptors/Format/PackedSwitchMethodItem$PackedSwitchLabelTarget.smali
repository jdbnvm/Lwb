.class Lorg/jf/baksmali/Adaptors/Format/PackedSwitchMethodItem$PackedSwitchLabelTarget;
.super Lorg/jf/baksmali/Adaptors/Format/PackedSwitchMethodItem$PackedSwitchTarget;
.source "PackedSwitchMethodItem.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jf/baksmali/Adaptors/Format/PackedSwitchMethodItem;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "PackedSwitchLabelTarget"
.end annotation


# instance fields
.field private final target:Lorg/jf/baksmali/Adaptors/LabelMethodItem;


# direct methods
.method public constructor <init>(Lorg/jf/baksmali/Adaptors/LabelMethodItem;)V
    .locals 1

    const/4 v0, 0x0

    .line 109
    invoke-direct {p0, v0}, Lorg/jf/baksmali/Adaptors/Format/PackedSwitchMethodItem$PackedSwitchTarget;-><init>(Lorg/jf/baksmali/Adaptors/Format/PackedSwitchMethodItem$1;)V

    .line 110
    iput-object p1, p0, Lorg/jf/baksmali/Adaptors/Format/PackedSwitchMethodItem$PackedSwitchLabelTarget;->target:Lorg/jf/baksmali/Adaptors/LabelMethodItem;

    return-void
.end method


# virtual methods
.method public writeTargetTo(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 113
    iget-object p0, p0, Lorg/jf/baksmali/Adaptors/Format/PackedSwitchMethodItem$PackedSwitchLabelTarget;->target:Lorg/jf/baksmali/Adaptors/LabelMethodItem;

    invoke-virtual {p0, p1}, Lorg/jf/baksmali/Adaptors/LabelMethodItem;->writeTo(Lorg/jf/baksmali/formatter/BaksmaliWriter;)Z

    return-void
.end method
