.class public Lorg/jf/baksmali/Adaptors/Debug/EndLocalMethodItem;
.super Lorg/jf/baksmali/Adaptors/Debug/DebugMethodItem;
.source "EndLocalMethodItem.java"


# instance fields
.field private final endLocal:Lorg/jf/dexlib2/iface/debug/EndLocal;

.field private final registerFormatter:Lorg/jf/baksmali/Adaptors/RegisterFormatter;


# direct methods
.method public constructor <init>(IILorg/jf/baksmali/Adaptors/RegisterFormatter;Lorg/jf/dexlib2/iface/debug/EndLocal;)V
    .locals 0

    .line 49
    invoke-direct {p0, p1, p2}, Lorg/jf/baksmali/Adaptors/Debug/DebugMethodItem;-><init>(II)V

    .line 50
    iput-object p4, p0, Lorg/jf/baksmali/Adaptors/Debug/EndLocalMethodItem;->endLocal:Lorg/jf/dexlib2/iface/debug/EndLocal;

    .line 51
    iput-object p3, p0, Lorg/jf/baksmali/Adaptors/Debug/EndLocalMethodItem;->registerFormatter:Lorg/jf/baksmali/Adaptors/RegisterFormatter;

    return-void
.end method


# virtual methods
.method public writeTo(Lorg/jf/baksmali/formatter/BaksmaliWriter;)Z
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 56
    const-string v0, ".end local "

    invoke-virtual {p1, v0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    .line 57
    iget-object v0, p0, Lorg/jf/baksmali/Adaptors/Debug/EndLocalMethodItem;->registerFormatter:Lorg/jf/baksmali/Adaptors/RegisterFormatter;

    iget-object v1, p0, Lorg/jf/baksmali/Adaptors/Debug/EndLocalMethodItem;->endLocal:Lorg/jf/dexlib2/iface/debug/EndLocal;

    invoke-interface {v1}, Lorg/jf/dexlib2/iface/debug/EndLocal;->getRegister()I

    move-result v1

    invoke-virtual {v0, p1, v1}, Lorg/jf/baksmali/Adaptors/RegisterFormatter;->writeTo(Lorg/jf/baksmali/formatter/BaksmaliWriter;I)V

    .line 59
    iget-object v0, p0, Lorg/jf/baksmali/Adaptors/Debug/EndLocalMethodItem;->endLocal:Lorg/jf/dexlib2/iface/debug/EndLocal;

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/debug/EndLocal;->getName()Ljava/lang/String;

    move-result-object v0

    .line 60
    iget-object v1, p0, Lorg/jf/baksmali/Adaptors/Debug/EndLocalMethodItem;->endLocal:Lorg/jf/dexlib2/iface/debug/EndLocal;

    invoke-interface {v1}, Lorg/jf/dexlib2/iface/debug/EndLocal;->getType()Ljava/lang/String;

    move-result-object v1

    .line 61
    iget-object p0, p0, Lorg/jf/baksmali/Adaptors/Debug/EndLocalMethodItem;->endLocal:Lorg/jf/dexlib2/iface/debug/EndLocal;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/debug/EndLocal;->getSignature()Ljava/lang/String;

    move-result-object p0

    if-nez v0, :cond_0

    if-nez v1, :cond_0

    if-eqz p0, :cond_1

    .line 63
    :cond_0
    const-string v2, "    # "

    invoke-virtual {p1, v2}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    .line 64
    invoke-static {p1, v0, v1, p0}, Lorg/jf/baksmali/Adaptors/Debug/LocalFormatter;->writeLocal(Lorg/jf/baksmali/formatter/BaksmaliWriter;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    const/4 p0, 0x1

    return p0
.end method
