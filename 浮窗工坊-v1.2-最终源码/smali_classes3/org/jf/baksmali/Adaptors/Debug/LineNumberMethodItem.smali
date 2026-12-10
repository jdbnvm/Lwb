.class public Lorg/jf/baksmali/Adaptors/Debug/LineNumberMethodItem;
.super Lorg/jf/baksmali/Adaptors/Debug/DebugMethodItem;
.source "LineNumberMethodItem.java"


# instance fields
.field private lineNumber:I


# direct methods
.method public constructor <init>(I)V
    .locals 1

    const/4 v0, 0x0

    .line 48
    invoke-direct {p0, v0, v0}, Lorg/jf/baksmali/Adaptors/Debug/DebugMethodItem;-><init>(II)V

    .line 49
    iput p1, p0, Lorg/jf/baksmali/Adaptors/Debug/LineNumberMethodItem;->lineNumber:I

    return-void
.end method

.method public constructor <init>(IILorg/jf/dexlib2/iface/debug/LineNumber;)V
    .locals 0

    .line 44
    invoke-direct {p0, p1, p2}, Lorg/jf/baksmali/Adaptors/Debug/DebugMethodItem;-><init>(II)V

    .line 45
    invoke-interface {p3}, Lorg/jf/dexlib2/iface/debug/LineNumber;->getLineNumber()I

    move-result p1

    iput p1, p0, Lorg/jf/baksmali/Adaptors/Debug/LineNumberMethodItem;->lineNumber:I

    return-void
.end method


# virtual methods
.method public getLineNumber()I
    .locals 0

    .line 53
    iget p0, p0, Lorg/jf/baksmali/Adaptors/Debug/LineNumberMethodItem;->lineNumber:I

    return p0
.end method

.method public setLineNumber(I)V
    .locals 0

    .line 57
    iput p1, p0, Lorg/jf/baksmali/Adaptors/Debug/LineNumberMethodItem;->lineNumber:I

    return-void
.end method

.method public writeTo(Lorg/jf/baksmali/formatter/BaksmaliWriter;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 62
    const-string v0, ".line "

    invoke-virtual {p1, v0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    .line 63
    iget p0, p0, Lorg/jf/baksmali/Adaptors/Debug/LineNumberMethodItem;->lineNumber:I

    invoke-virtual {p1, p0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writeUnsignedIntAsDec(I)V

    const/4 p0, 0x1

    return p0
.end method
