.class Lorg/jf/baksmali/Adaptors/Format/SparseSwitchMethodItem$SparseSwitchLabelTarget;
.super Lorg/jf/baksmali/Adaptors/Format/SparseSwitchMethodItem$SparseSwitchTarget;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jf/baksmali/Adaptors/Format/SparseSwitchMethodItem;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "SparseSwitchLabelTarget"
.end annotation


# instance fields
.field private final target:Lorg/jf/baksmali/Adaptors/LabelMethodItem;


# direct methods
.method public constructor <init>(ILorg/jf/baksmali/Adaptors/LabelMethodItem;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/jf/baksmali/Adaptors/Format/SparseSwitchMethodItem$SparseSwitchTarget;-><init>(I)V

    iput-object p2, p0, Lorg/jf/baksmali/Adaptors/Format/SparseSwitchMethodItem$SparseSwitchLabelTarget;->target:Lorg/jf/baksmali/Adaptors/LabelMethodItem;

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

    iget-object p0, p0, Lorg/jf/baksmali/Adaptors/Format/SparseSwitchMethodItem$SparseSwitchLabelTarget;->target:Lorg/jf/baksmali/Adaptors/LabelMethodItem;

    invoke-virtual {p0, p1}, Lorg/jf/baksmali/Adaptors/LabelMethodItem;->writeTo(Lorg/jf/baksmali/formatter/BaksmaliWriter;)Z

    return-void
.end method
