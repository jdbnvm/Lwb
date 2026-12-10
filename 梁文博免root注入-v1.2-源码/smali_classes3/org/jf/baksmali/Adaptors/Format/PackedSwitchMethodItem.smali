.class public Lorg/jf/baksmali/Adaptors/Format/PackedSwitchMethodItem;
.super Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/jf/baksmali/Adaptors/Format/PackedSwitchMethodItem$PackedSwitchOffsetTarget;,
        Lorg/jf/baksmali/Adaptors/Format/PackedSwitchMethodItem$PackedSwitchLabelTarget;,
        Lorg/jf/baksmali/Adaptors/Format/PackedSwitchMethodItem$PackedSwitchTarget;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem<",
        "Lorg/jf/dexlib2/iface/instruction/formats/PackedSwitchPayload;",
        ">;"
    }
.end annotation


# instance fields
.field private commentedOut:Z

.field private final firstKey:I

.field private final targets:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/jf/baksmali/Adaptors/Format/PackedSwitchMethodItem$PackedSwitchTarget;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lorg/jf/baksmali/Adaptors/MethodDefinition;ILorg/jf/dexlib2/iface/instruction/formats/PackedSwitchPayload;)V
    .locals 8

    invoke-direct {p0, p1, p2, p3}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;-><init>(Lorg/jf/baksmali/Adaptors/MethodDefinition;ILorg/jf/dexlib2/iface/instruction/Instruction;)V

    invoke-virtual {p1, p2}, Lorg/jf/baksmali/Adaptors/MethodDefinition;->getPackedSwitchBaseAddress(I)I

    move-result p2

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/jf/baksmali/Adaptors/Format/PackedSwitchMethodItem;->targets:Ljava/util/List;

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-ltz p2, :cond_1

    invoke-interface {p3}, Lorg/jf/dexlib2/iface/instruction/formats/PackedSwitchPayload;->getSwitchElements()Ljava/util/List;

    move-result-object p3

    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p3

    move v2, v1

    :goto_0
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/jf/dexlib2/iface/instruction/SwitchElement;

    if-eqz v0, :cond_0

    invoke-interface {v3}, Lorg/jf/dexlib2/iface/instruction/SwitchElement;->getKey()I

    move-result v2

    move v0, v1

    :cond_0
    invoke-virtual {p1}, Lorg/jf/baksmali/Adaptors/MethodDefinition;->getLabelCache()Lorg/jf/baksmali/Adaptors/MethodDefinition$LabelCache;

    move-result-object v4

    new-instance v5, Lorg/jf/baksmali/Adaptors/LabelMethodItem;

    iget-object v6, p1, Lorg/jf/baksmali/Adaptors/MethodDefinition;->classDef:Lorg/jf/baksmali/Adaptors/ClassDefinition;

    iget-object v6, v6, Lorg/jf/baksmali/Adaptors/ClassDefinition;->options:Lorg/jf/baksmali/BaksmaliOptions;

    invoke-interface {v3}, Lorg/jf/dexlib2/iface/instruction/SwitchElement;->getOffset()I

    move-result v3

    add-int/2addr v3, p2

    const-string v7, "pswitch_"

    invoke-direct {v5, v6, v3, v7}, Lorg/jf/baksmali/Adaptors/LabelMethodItem;-><init>(Lorg/jf/baksmali/BaksmaliOptions;ILjava/lang/String;)V

    invoke-virtual {v4, v5}, Lorg/jf/baksmali/Adaptors/MethodDefinition$LabelCache;->internLabel(Lorg/jf/baksmali/Adaptors/LabelMethodItem;)Lorg/jf/baksmali/Adaptors/LabelMethodItem;

    move-result-object v3

    iget-object v4, p0, Lorg/jf/baksmali/Adaptors/Format/PackedSwitchMethodItem;->targets:Ljava/util/List;

    new-instance v5, Lorg/jf/baksmali/Adaptors/Format/PackedSwitchMethodItem$PackedSwitchLabelTarget;

    invoke-direct {v5, v3}, Lorg/jf/baksmali/Adaptors/Format/PackedSwitchMethodItem$PackedSwitchLabelTarget;-><init>(Lorg/jf/baksmali/Adaptors/LabelMethodItem;)V

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    iput-boolean v0, p0, Lorg/jf/baksmali/Adaptors/Format/PackedSwitchMethodItem;->commentedOut:Z

    invoke-interface {p3}, Lorg/jf/dexlib2/iface/instruction/formats/PackedSwitchPayload;->getSwitchElements()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    move v2, v1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lorg/jf/dexlib2/iface/instruction/SwitchElement;

    if-eqz v0, :cond_2

    invoke-interface {p2}, Lorg/jf/dexlib2/iface/instruction/SwitchElement;->getKey()I

    move-result v2

    move v0, v1

    :cond_2
    iget-object p3, p0, Lorg/jf/baksmali/Adaptors/Format/PackedSwitchMethodItem;->targets:Ljava/util/List;

    new-instance v3, Lorg/jf/baksmali/Adaptors/Format/PackedSwitchMethodItem$PackedSwitchOffsetTarget;

    invoke-interface {p2}, Lorg/jf/dexlib2/iface/instruction/SwitchElement;->getOffset()I

    move-result p2

    invoke-direct {v3, p2}, Lorg/jf/baksmali/Adaptors/Format/PackedSwitchMethodItem$PackedSwitchOffsetTarget;-><init>(I)V

    invoke-interface {p3, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_3
    iput v2, p0, Lorg/jf/baksmali/Adaptors/Format/PackedSwitchMethodItem;->firstKey:I

    return-void
.end method


# virtual methods
.method public writeTo(Lorg/jf/baksmali/formatter/BaksmaliWriter;)Z
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-boolean v0, p0, Lorg/jf/baksmali/Adaptors/Format/PackedSwitchMethodItem;->commentedOut:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/jf/baksmali/Adaptors/Format/PackedSwitchMethodItem;->methodDef:Lorg/jf/baksmali/Adaptors/MethodDefinition;

    iget-object v0, v0, Lorg/jf/baksmali/Adaptors/MethodDefinition;->classDef:Lorg/jf/baksmali/Adaptors/ClassDefinition;

    invoke-virtual {v0, p1}, Lorg/jf/baksmali/Adaptors/ClassDefinition;->getCommentingWriter(Lorg/jf/baksmali/formatter/BaksmaliWriter;)Lorg/jf/baksmali/formatter/BaksmaliWriter;

    move-result-object p1

    :cond_0
    const-string v0, ".packed-switch "

    invoke-virtual {p1, v0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    new-instance v0, Lorg/jf/dexlib2/immutable/value/ImmutableIntEncodedValue;

    iget v1, p0, Lorg/jf/baksmali/Adaptors/Format/PackedSwitchMethodItem;->firstKey:I

    invoke-direct {v0, v1}, Lorg/jf/dexlib2/immutable/value/ImmutableIntEncodedValue;-><init>(I)V

    invoke-virtual {p1, v0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writeEncodedValue(Lorg/jf/dexlib2/iface/value/EncodedValue;)V

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->indent(I)V

    const/16 v1, 0xa

    invoke-virtual {p1, v1}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(I)V

    iget v2, p0, Lorg/jf/baksmali/Adaptors/Format/PackedSwitchMethodItem;->firstKey:I

    iget-object v3, p0, Lorg/jf/baksmali/Adaptors/Format/PackedSwitchMethodItem;->targets:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/4 v5, 0x1

    if-eqz v4, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/jf/baksmali/Adaptors/Format/PackedSwitchMethodItem$PackedSwitchTarget;

    invoke-virtual {v4, p1}, Lorg/jf/baksmali/Adaptors/Format/PackedSwitchMethodItem$PackedSwitchTarget;->writeTargetTo(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V

    invoke-virtual {p0, p1, v2}, Lorg/jf/baksmali/Adaptors/Format/PackedSwitchMethodItem;->writeCommentIfResourceId(Lorg/jf/baksmali/formatter/BaksmaliWriter;I)Z

    invoke-virtual {p1, v1}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(I)V

    add-int/2addr v2, v5

    goto :goto_0

    :cond_1
    invoke-virtual {p1, v0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->deindent(I)V

    const-string p0, ".end packed-switch"

    invoke-virtual {p1, p0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    return v5
.end method
