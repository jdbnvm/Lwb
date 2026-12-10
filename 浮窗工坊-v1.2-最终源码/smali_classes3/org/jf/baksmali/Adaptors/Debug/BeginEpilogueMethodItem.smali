.class public Lorg/jf/baksmali/Adaptors/Debug/BeginEpilogueMethodItem;
.super Lorg/jf/baksmali/Adaptors/Debug/DebugMethodItem;
.source "BeginEpilogueMethodItem.java"


# direct methods
.method public constructor <init>(II)V
    .locals 0

    .line 40
    invoke-direct {p0, p1, p2}, Lorg/jf/baksmali/Adaptors/Debug/DebugMethodItem;-><init>(II)V

    return-void
.end method


# virtual methods
.method public writeTo(Lorg/jf/baksmali/formatter/BaksmaliWriter;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 45
    const-string p0, ".prologue"

    invoke-virtual {p1, p0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0
.end method
