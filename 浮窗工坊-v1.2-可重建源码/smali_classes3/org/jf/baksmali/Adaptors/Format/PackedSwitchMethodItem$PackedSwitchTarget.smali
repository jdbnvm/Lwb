.class abstract Lorg/jf/baksmali/Adaptors/Format/PackedSwitchMethodItem$PackedSwitchTarget;
.super Ljava/lang/Object;
.source "PackedSwitchMethodItem.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jf/baksmali/Adaptors/Format/PackedSwitchMethodItem;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x40a
    name = "PackedSwitchTarget"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 103
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lorg/jf/baksmali/Adaptors/Format/PackedSwitchMethodItem$1;)V
    .locals 0

    .line 103
    invoke-direct {p0}, Lorg/jf/baksmali/Adaptors/Format/PackedSwitchMethodItem$PackedSwitchTarget;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract writeTargetTo(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method
