.class public Lorg/jf/baksmali/Adaptors/Debug/LocalFormatter;
.super Ljava/lang/Object;
.source "LocalFormatter.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static writeLocal(Lorg/jf/baksmali/formatter/BaksmaliWriter;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 60
    invoke-virtual {p0, p1}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writeQuotedString(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 62
    :cond_0
    sget-object p1, Lorg/jf/dexlib2/immutable/value/ImmutableNullEncodedValue;->INSTANCE:Lorg/jf/dexlib2/immutable/value/ImmutableNullEncodedValue;

    invoke-virtual {p0, p1}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writeEncodedValue(Lorg/jf/dexlib2/iface/value/EncodedValue;)V

    :goto_0
    const/16 p1, 0x3a

    .line 64
    invoke-virtual {p0, p1}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(I)V

    if-eqz p2, :cond_1

    .line 66
    invoke-virtual {p0, p2}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writeType(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 68
    :cond_1
    const-string p1, "V"

    invoke-virtual {p0, p1}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writeType(Ljava/lang/CharSequence;)V

    :goto_1
    if-eqz p3, :cond_2

    .line 71
    const-string p1, ", "

    invoke-virtual {p0, p1}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    .line 72
    invoke-virtual {p0, p3}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writeQuotedString(Ljava/lang/CharSequence;)V

    :cond_2
    return-void
.end method
