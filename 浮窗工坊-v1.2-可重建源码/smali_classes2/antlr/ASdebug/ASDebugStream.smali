.class public final Lantlr/ASdebug/ASDebugStream;
.super Ljava/lang/Object;
.source "ASDebugStream.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getEntireText(Lantlr/TokenStream;)Ljava/lang/String;
    .locals 1

    .line 15
    instance-of v0, p0, Lantlr/ASdebug/IASDebugStream;

    if-eqz v0, :cond_0

    .line 17
    check-cast p0, Lantlr/ASdebug/IASDebugStream;

    .line 18
    invoke-interface {p0}, Lantlr/ASdebug/IASDebugStream;->getEntireText()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static getOffsetInfo(Lantlr/TokenStream;Lantlr/Token;)Lantlr/ASdebug/TokenOffsetInfo;
    .locals 1

    .line 25
    instance-of v0, p0, Lantlr/ASdebug/IASDebugStream;

    if-eqz v0, :cond_0

    .line 27
    check-cast p0, Lantlr/ASdebug/IASDebugStream;

    .line 28
    invoke-interface {p0, p1}, Lantlr/ASdebug/IASDebugStream;->getOffsetInfo(Lantlr/Token;)Lantlr/ASdebug/TokenOffsetInfo;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method
