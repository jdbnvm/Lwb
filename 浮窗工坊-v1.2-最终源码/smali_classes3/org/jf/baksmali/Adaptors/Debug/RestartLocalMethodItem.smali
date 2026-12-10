.class public Lorg/jf/baksmali/Adaptors/Debug/RestartLocalMethodItem;
.super Lorg/jf/baksmali/Adaptors/Debug/DebugMethodItem;
.source "RestartLocalMethodItem.java"


# instance fields
.field private final classDef:Lorg/jf/baksmali/Adaptors/ClassDefinition;

.field private final registerFormatter:Lorg/jf/baksmali/Adaptors/RegisterFormatter;

.field private final restartLocal:Lorg/jf/dexlib2/iface/debug/RestartLocal;


# direct methods
.method public constructor <init>(Lorg/jf/baksmali/Adaptors/ClassDefinition;IILorg/jf/baksmali/Adaptors/RegisterFormatter;Lorg/jf/dexlib2/iface/debug/RestartLocal;)V
    .locals 0

    .line 52
    invoke-direct {p0, p2, p3}, Lorg/jf/baksmali/Adaptors/Debug/DebugMethodItem;-><init>(II)V

    .line 53
    iput-object p1, p0, Lorg/jf/baksmali/Adaptors/Debug/RestartLocalMethodItem;->classDef:Lorg/jf/baksmali/Adaptors/ClassDefinition;

    .line 54
    iput-object p5, p0, Lorg/jf/baksmali/Adaptors/Debug/RestartLocalMethodItem;->restartLocal:Lorg/jf/dexlib2/iface/debug/RestartLocal;

    .line 55
    iput-object p4, p0, Lorg/jf/baksmali/Adaptors/Debug/RestartLocalMethodItem;->registerFormatter:Lorg/jf/baksmali/Adaptors/RegisterFormatter;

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

    .line 60
    const-string v0, ".restart local "

    invoke-virtual {p1, v0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    .line 61
    iget-object v0, p0, Lorg/jf/baksmali/Adaptors/Debug/RestartLocalMethodItem;->registerFormatter:Lorg/jf/baksmali/Adaptors/RegisterFormatter;

    iget-object v1, p0, Lorg/jf/baksmali/Adaptors/Debug/RestartLocalMethodItem;->restartLocal:Lorg/jf/dexlib2/iface/debug/RestartLocal;

    invoke-interface {v1}, Lorg/jf/dexlib2/iface/debug/RestartLocal;->getRegister()I

    move-result v1

    invoke-virtual {v0, p1, v1}, Lorg/jf/baksmali/Adaptors/RegisterFormatter;->writeTo(Lorg/jf/baksmali/formatter/BaksmaliWriter;I)V

    .line 63
    iget-object v0, p0, Lorg/jf/baksmali/Adaptors/Debug/RestartLocalMethodItem;->restartLocal:Lorg/jf/dexlib2/iface/debug/RestartLocal;

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/debug/RestartLocal;->getName()Ljava/lang/String;

    move-result-object v0

    .line 64
    iget-object v1, p0, Lorg/jf/baksmali/Adaptors/Debug/RestartLocalMethodItem;->restartLocal:Lorg/jf/dexlib2/iface/debug/RestartLocal;

    invoke-interface {v1}, Lorg/jf/dexlib2/iface/debug/RestartLocal;->getType()Ljava/lang/String;

    move-result-object v1

    .line 65
    iget-object p0, p0, Lorg/jf/baksmali/Adaptors/Debug/RestartLocalMethodItem;->restartLocal:Lorg/jf/dexlib2/iface/debug/RestartLocal;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/debug/RestartLocal;->getSignature()Ljava/lang/String;

    move-result-object p0

    if-nez v0, :cond_0

    if-nez v1, :cond_0

    if-eqz p0, :cond_1

    .line 67
    :cond_0
    const-string v2, "    # "

    invoke-virtual {p1, v2}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    .line 68
    invoke-static {p1, v0, v1, p0}, Lorg/jf/baksmali/Adaptors/Debug/LocalFormatter;->writeLocal(Lorg/jf/baksmali/formatter/BaksmaliWriter;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    const/4 p0, 0x1

    return p0
.end method
