.class public Lorg/jf/baksmali/Adaptors/BlankMethodItem;
.super Lorg/jf/baksmali/Adaptors/MethodItem;
.source "BlankMethodItem.java"


# direct methods
.method public constructor <init>(I)V
    .locals 0

    .line 36
    invoke-direct {p0, p1}, Lorg/jf/baksmali/Adaptors/MethodItem;-><init>(I)V

    return-void
.end method


# virtual methods
.method public getSortOrder()D
    .locals 2

    const-wide v0, 0x41dfffffffc00000L    # 2.147483647E9

    return-wide v0
.end method

.method public writeTo(Lorg/jf/baksmali/formatter/BaksmaliWriter;)Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method
