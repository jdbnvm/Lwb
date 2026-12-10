.class public Lorg/jf/baksmali/Adaptors/Format/ArrayDataMethodItem;
.super Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;
.source "ArrayDataMethodItem.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem<",
        "Lorg/jf/dexlib2/iface/instruction/formats/ArrayPayload;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Lorg/jf/baksmali/Adaptors/MethodDefinition;ILorg/jf/dexlib2/iface/instruction/formats/ArrayPayload;)V
    .locals 0

    .line 40
    invoke-direct {p0, p1, p2, p3}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;-><init>(Lorg/jf/baksmali/Adaptors/MethodDefinition;ILorg/jf/dexlib2/iface/instruction/Instruction;)V

    return-void
.end method


# virtual methods
.method public writeTo(Lorg/jf/baksmali/formatter/BaksmaliWriter;)Z
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 44
    iget-object v0, p0, Lorg/jf/baksmali/Adaptors/Format/ArrayDataMethodItem;->instruction:Lorg/jf/dexlib2/iface/instruction/Instruction;

    check-cast v0, Lorg/jf/dexlib2/iface/instruction/formats/ArrayPayload;

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/formats/ArrayPayload;->getElementWidth()I

    move-result v0

    .line 46
    const-string v1, ".array-data "

    invoke-virtual {p1, v1}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    .line 47
    iget-object v1, p0, Lorg/jf/baksmali/Adaptors/Format/ArrayDataMethodItem;->instruction:Lorg/jf/dexlib2/iface/instruction/Instruction;

    check-cast v1, Lorg/jf/dexlib2/iface/instruction/formats/ArrayPayload;

    invoke-interface {v1}, Lorg/jf/dexlib2/iface/instruction/formats/ArrayPayload;->getElementWidth()I

    move-result v1

    invoke-virtual {p1, v1}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writeSignedIntAsDec(I)V

    const/16 v1, 0xa

    .line 48
    invoke-virtual {p1, v1}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(I)V

    const/4 v1, 0x4

    .line 50
    invoke-virtual {p1, v1}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->indent(I)V

    .line 52
    iget-object v2, p0, Lorg/jf/baksmali/Adaptors/Format/ArrayDataMethodItem;->instruction:Lorg/jf/dexlib2/iface/instruction/Instruction;

    check-cast v2, Lorg/jf/dexlib2/iface/instruction/formats/ArrayPayload;

    invoke-interface {v2}, Lorg/jf/dexlib2/iface/instruction/formats/ArrayPayload;->getArrayElements()Ljava/util/List;

    move-result-object v2

    const/4 v3, 0x1

    if-eq v0, v3, :cond_1

    const/4 v4, 0x2

    if-eq v0, v4, :cond_0

    .line 55
    const-string v4, ""

    goto :goto_0

    .line 60
    :cond_0
    const-string v4, "s"

    goto :goto_0

    .line 58
    :cond_1
    const-string v4, "t"

    .line 64
    :goto_0
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Number;

    .line 65
    invoke-virtual {v5}, Ljava/lang/Number;->longValue()J

    move-result-wide v6

    invoke-virtual {p1, v6, v7}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writeSignedIntOrLongTo(J)V

    .line 66
    invoke-virtual {p1, v4}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    const/16 v6, 0x8

    if-ne v0, v6, :cond_2

    .line 68
    invoke-virtual {v5}, Ljava/lang/Number;->longValue()J

    move-result-wide v5

    invoke-virtual {p0, p1, v5, v6}, Lorg/jf/baksmali/Adaptors/Format/ArrayDataMethodItem;->writeCommentIfLikelyDouble(Lorg/jf/baksmali/formatter/BaksmaliWriter;J)V

    goto :goto_2

    :cond_2
    if-ne v0, v1, :cond_3

    .line 70
    invoke-virtual {v5}, Ljava/lang/Number;->intValue()I

    move-result v5

    .line 71
    invoke-virtual {p0, p1, v5}, Lorg/jf/baksmali/Adaptors/Format/ArrayDataMethodItem;->writeCommentIfResourceId(Lorg/jf/baksmali/formatter/BaksmaliWriter;I)Z

    move-result v6

    if-nez v6, :cond_3

    .line 72
    invoke-virtual {p0, p1, v5}, Lorg/jf/baksmali/Adaptors/Format/ArrayDataMethodItem;->writeCommentIfLikelyFloat(Lorg/jf/baksmali/formatter/BaksmaliWriter;I)V

    .line 74
    :cond_3
    :goto_2
    const-string v5, "\n"

    invoke-virtual {p1, v5}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    goto :goto_1

    .line 76
    :cond_4
    invoke-virtual {p1, v1}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->deindent(I)V

    .line 77
    const-string p0, ".end array-data"

    invoke-virtual {p1, p0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    return v3
.end method
