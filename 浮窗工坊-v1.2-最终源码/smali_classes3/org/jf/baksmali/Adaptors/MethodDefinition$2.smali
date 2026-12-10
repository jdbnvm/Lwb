.class Lorg/jf/baksmali/Adaptors/MethodDefinition$2;
.super Lorg/jf/baksmali/Adaptors/MethodItem;
.source "MethodDefinition.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/jf/baksmali/Adaptors/MethodDefinition;->addAnalyzedInstructionMethodItems(Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/jf/baksmali/Adaptors/MethodDefinition;


# direct methods
.method constructor <init>(Lorg/jf/baksmali/Adaptors/MethodDefinition;I)V
    .locals 0

    .line 564
    iput-object p1, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition$2;->this$0:Lorg/jf/baksmali/Adaptors/MethodDefinition;

    invoke-direct {p0, p2}, Lorg/jf/baksmali/Adaptors/MethodItem;-><init>(I)V

    return-void
.end method


# virtual methods
.method public getSortOrder()D
    .locals 2

    const-wide v0, -0x3f70c00000000000L    # -1000.0

    return-wide v0
.end method

.method public writeTo(Lorg/jf/baksmali/formatter/BaksmaliWriter;)Z
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 573
    const-string v0, "#@"

    invoke-virtual {p1, v0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    .line 574
    iget p0, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition$2;->codeAddress:I

    int-to-long v0, p0

    const-wide v2, 0xffffffffL

    and-long/2addr v0, v2

    invoke-virtual {p1, v0, v1}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writeUnsignedLongAsHex(J)V

    const/4 p0, 0x1

    return p0
.end method
