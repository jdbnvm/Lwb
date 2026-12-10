.class public Lorg/jf/baksmali/Adaptors/Debug/SetSourceFileMethodItem;
.super Lorg/jf/baksmali/Adaptors/Debug/DebugMethodItem;
.source "SetSourceFileMethodItem.java"


# instance fields
.field private final sourceFile:Ljava/lang/String;


# direct methods
.method public constructor <init>(IILorg/jf/dexlib2/iface/debug/SetSourceFile;)V
    .locals 0

    .line 45
    invoke-direct {p0, p1, p2}, Lorg/jf/baksmali/Adaptors/Debug/DebugMethodItem;-><init>(II)V

    .line 46
    invoke-interface {p3}, Lorg/jf/dexlib2/iface/debug/SetSourceFile;->getSourceFile()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/jf/baksmali/Adaptors/Debug/SetSourceFileMethodItem;->sourceFile:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public writeTo(Lorg/jf/baksmali/formatter/BaksmaliWriter;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 51
    const-string v0, ".source"

    invoke-virtual {p1, v0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    .line 53
    iget-object v0, p0, Lorg/jf/baksmali/Adaptors/Debug/SetSourceFileMethodItem;->sourceFile:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 54
    const-string v0, " "

    invoke-virtual {p1, v0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    .line 55
    iget-object p0, p0, Lorg/jf/baksmali/Adaptors/Debug/SetSourceFileMethodItem;->sourceFile:Ljava/lang/String;

    invoke-virtual {p1, p0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writeQuotedString(Ljava/lang/CharSequence;)V

    :cond_0
    const/4 p0, 0x1

    return p0
.end method
