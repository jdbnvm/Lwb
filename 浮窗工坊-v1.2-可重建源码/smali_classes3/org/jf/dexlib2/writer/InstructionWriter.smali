.class public Lorg/jf/dexlib2/writer/InstructionWriter;
.super Ljava/lang/Object;
.source "InstructionWriter.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<StringRef::",
        "Lorg/jf/dexlib2/iface/reference/StringReference;",
        "TypeRef::",
        "Lorg/jf/dexlib2/iface/reference/TypeReference;",
        "FieldRefKey::",
        "Lorg/jf/dexlib2/iface/reference/FieldReference;",
        "MethodRefKey::",
        "Lorg/jf/dexlib2/iface/reference/MethodReference;",
        "ProtoRefKey::",
        "Lorg/jf/dexlib2/iface/reference/MethodProtoReference;",
        "MethodHandleKey::",
        "Lorg/jf/dexlib2/iface/reference/MethodHandleReference;",
        "CallSiteKey::",
        "Lorg/jf/dexlib2/iface/reference/CallSiteReference;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field private final callSiteSection:Lorg/jf/dexlib2/writer/CallSiteSection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/jf/dexlib2/writer/CallSiteSection<",
            "TCallSiteKey;*>;"
        }
    .end annotation
.end field

.field private final fieldSection:Lorg/jf/dexlib2/writer/FieldSection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/jf/dexlib2/writer/FieldSection<",
            "**TFieldRefKey;*>;"
        }
    .end annotation
.end field

.field private final methodHandleSection:Lorg/jf/dexlib2/writer/MethodHandleSection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/jf/dexlib2/writer/MethodHandleSection<",
            "TMethodHandleKey;**>;"
        }
    .end annotation
.end field

.field private final methodSection:Lorg/jf/dexlib2/writer/MethodSection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/jf/dexlib2/writer/MethodSection<",
            "***TMethodRefKey;*>;"
        }
    .end annotation
.end field

.field private final opcodes:Lorg/jf/dexlib2/Opcodes;

.field private final protoSection:Lorg/jf/dexlib2/writer/ProtoSection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/jf/dexlib2/writer/ProtoSection<",
            "**TProtoRefKey;*>;"
        }
    .end annotation
.end field

.field private final stringSection:Lorg/jf/dexlib2/writer/StringSection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/jf/dexlib2/writer/StringSection<",
            "*TStringRef;>;"
        }
    .end annotation
.end field

.field private final switchElementComparator:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "Lorg/jf/dexlib2/iface/instruction/SwitchElement;",
            ">;"
        }
    .end annotation
.end field

.field private final typeSection:Lorg/jf/dexlib2/writer/TypeSection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/jf/dexlib2/writer/TypeSection<",
            "**TTypeRef;>;"
        }
    .end annotation
.end field

.field private final writer:Lorg/jf/dexlib2/writer/DexDataWriter;


# direct methods
.method constructor <init>(Lorg/jf/dexlib2/Opcodes;Lorg/jf/dexlib2/writer/DexDataWriter;Lorg/jf/dexlib2/writer/StringSection;Lorg/jf/dexlib2/writer/TypeSection;Lorg/jf/dexlib2/writer/FieldSection;Lorg/jf/dexlib2/writer/MethodSection;Lorg/jf/dexlib2/writer/ProtoSection;Lorg/jf/dexlib2/writer/MethodHandleSection;Lorg/jf/dexlib2/writer/CallSiteSection;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jf/dexlib2/Opcodes;",
            "Lorg/jf/dexlib2/writer/DexDataWriter;",
            "Lorg/jf/dexlib2/writer/StringSection<",
            "*TStringRef;>;",
            "Lorg/jf/dexlib2/writer/TypeSection<",
            "**TTypeRef;>;",
            "Lorg/jf/dexlib2/writer/FieldSection<",
            "**TFieldRefKey;*>;",
            "Lorg/jf/dexlib2/writer/MethodSection<",
            "***TMethodRefKey;*>;",
            "Lorg/jf/dexlib2/writer/ProtoSection<",
            "**TProtoRefKey;*>;",
            "Lorg/jf/dexlib2/writer/MethodHandleSection<",
            "TMethodHandleKey;**>;",
            "Lorg/jf/dexlib2/writer/CallSiteSection<",
            "TCallSiteKey;*>;)V"
        }
    .end annotation

    .line 102
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 519
    new-instance v0, Lorg/jf/dexlib2/writer/InstructionWriter$1;

    invoke-direct {v0, p0}, Lorg/jf/dexlib2/writer/InstructionWriter$1;-><init>(Lorg/jf/dexlib2/writer/InstructionWriter;)V

    iput-object v0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->switchElementComparator:Ljava/util/Comparator;

    .line 103
    iput-object p1, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->opcodes:Lorg/jf/dexlib2/Opcodes;

    .line 104
    iput-object p2, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    .line 105
    iput-object p3, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->stringSection:Lorg/jf/dexlib2/writer/StringSection;

    .line 106
    iput-object p4, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->typeSection:Lorg/jf/dexlib2/writer/TypeSection;

    .line 107
    iput-object p5, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->fieldSection:Lorg/jf/dexlib2/writer/FieldSection;

    .line 108
    iput-object p6, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->methodSection:Lorg/jf/dexlib2/writer/MethodSection;

    .line 109
    iput-object p7, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->protoSection:Lorg/jf/dexlib2/writer/ProtoSection;

    .line 110
    iput-object p8, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->methodHandleSection:Lorg/jf/dexlib2/writer/MethodHandleSection;

    .line 111
    iput-object p9, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->callSiteSection:Lorg/jf/dexlib2/writer/CallSiteSection;

    return-void
.end method

.method private getOpcodeValue(Lorg/jf/dexlib2/Opcode;)S
    .locals 1

    .line 115
    iget-object v0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->opcodes:Lorg/jf/dexlib2/Opcodes;

    invoke-virtual {v0, p1}, Lorg/jf/dexlib2/Opcodes;->getOpcodeValue(Lorg/jf/dexlib2/Opcode;)Ljava/lang/Short;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 119
    invoke-virtual {v0}, Ljava/lang/Short;->shortValue()S

    move-result p0

    return p0

    .line 117
    :cond_0
    new-instance v0, Lorg/jf/util/ExceptionWithContext;

    iget-object p1, p1, Lorg/jf/dexlib2/Opcode;->name:Ljava/lang/String;

    iget-object p0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->opcodes:Lorg/jf/dexlib2/Opcodes;

    iget p0, p0, Lorg/jf/dexlib2/Opcodes;->api:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p1, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "Instruction %s is invalid for api %d"

    invoke-direct {v0, p1, p0}, Lorg/jf/util/ExceptionWithContext;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0
.end method

.method private getReference2Index(Lorg/jf/dexlib2/iface/instruction/DualReferenceInstruction;)I
    .locals 1

    .line 555
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/DualReferenceInstruction;->getReferenceType2()I

    move-result v0

    .line 556
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/DualReferenceInstruction;->getReference2()Lorg/jf/dexlib2/iface/reference/Reference;

    move-result-object p1

    .line 555
    invoke-direct {p0, v0, p1}, Lorg/jf/dexlib2/writer/InstructionWriter;->getReferenceIndex(ILorg/jf/dexlib2/iface/reference/Reference;)I

    move-result p0

    return p0
.end method

.method private getReferenceIndex(ILorg/jf/dexlib2/iface/reference/Reference;)I
    .locals 0

    packed-switch p1, :pswitch_data_0

    .line 576
    new-instance p0, Lorg/jf/util/ExceptionWithContext;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string p2, "Unknown reference type: %d"

    invoke-direct {p0, p2, p1}, Lorg/jf/util/ExceptionWithContext;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p0

    .line 572
    :pswitch_0
    iget-object p0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->methodHandleSection:Lorg/jf/dexlib2/writer/MethodHandleSection;

    check-cast p2, Lorg/jf/dexlib2/iface/reference/MethodHandleReference;

    invoke-interface {p0, p2}, Lorg/jf/dexlib2/writer/MethodHandleSection;->getItemIndex(Ljava/lang/Object;)I

    move-result p0

    return p0

    .line 574
    :pswitch_1
    iget-object p0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->callSiteSection:Lorg/jf/dexlib2/writer/CallSiteSection;

    check-cast p2, Lorg/jf/dexlib2/iface/reference/CallSiteReference;

    invoke-interface {p0, p2}, Lorg/jf/dexlib2/writer/CallSiteSection;->getItemIndex(Ljava/lang/Object;)I

    move-result p0

    return p0

    .line 570
    :pswitch_2
    iget-object p0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->protoSection:Lorg/jf/dexlib2/writer/ProtoSection;

    check-cast p2, Lorg/jf/dexlib2/iface/reference/MethodProtoReference;

    invoke-interface {p0, p2}, Lorg/jf/dexlib2/writer/ProtoSection;->getItemIndex(Ljava/lang/Object;)I

    move-result p0

    return p0

    .line 564
    :pswitch_3
    iget-object p0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->methodSection:Lorg/jf/dexlib2/writer/MethodSection;

    check-cast p2, Lorg/jf/dexlib2/iface/reference/MethodReference;

    invoke-interface {p0, p2}, Lorg/jf/dexlib2/writer/MethodSection;->getItemIndex(Ljava/lang/Object;)I

    move-result p0

    return p0

    .line 562
    :pswitch_4
    iget-object p0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->fieldSection:Lorg/jf/dexlib2/writer/FieldSection;

    check-cast p2, Lorg/jf/dexlib2/iface/reference/FieldReference;

    invoke-interface {p0, p2}, Lorg/jf/dexlib2/writer/FieldSection;->getItemIndex(Ljava/lang/Object;)I

    move-result p0

    return p0

    .line 568
    :pswitch_5
    iget-object p0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->typeSection:Lorg/jf/dexlib2/writer/TypeSection;

    check-cast p2, Lorg/jf/dexlib2/iface/reference/TypeReference;

    invoke-interface {p0, p2}, Lorg/jf/dexlib2/writer/TypeSection;->getItemIndex(Lorg/jf/dexlib2/iface/reference/TypeReference;)I

    move-result p0

    return p0

    .line 566
    :pswitch_6
    iget-object p0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->stringSection:Lorg/jf/dexlib2/writer/StringSection;

    check-cast p2, Lorg/jf/dexlib2/iface/reference/StringReference;

    invoke-interface {p0, p2}, Lorg/jf/dexlib2/writer/StringSection;->getItemIndex(Lorg/jf/dexlib2/iface/reference/StringReference;)I

    move-result p0

    return p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private getReferenceIndex(Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;)I
    .locals 1

    .line 550
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;->getReferenceType()I

    move-result v0

    .line 551
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;->getReference()Lorg/jf/dexlib2/iface/reference/Reference;

    move-result-object p1

    .line 550
    invoke-direct {p0, v0, p1}, Lorg/jf/dexlib2/writer/InstructionWriter;->getReferenceIndex(ILorg/jf/dexlib2/iface/reference/Reference;)I

    move-result p0

    return p0
.end method

.method static makeInstructionWriter(Lorg/jf/dexlib2/Opcodes;Lorg/jf/dexlib2/writer/DexDataWriter;Lorg/jf/dexlib2/writer/StringSection;Lorg/jf/dexlib2/writer/TypeSection;Lorg/jf/dexlib2/writer/FieldSection;Lorg/jf/dexlib2/writer/MethodSection;Lorg/jf/dexlib2/writer/ProtoSection;Lorg/jf/dexlib2/writer/MethodHandleSection;Lorg/jf/dexlib2/writer/CallSiteSection;)Lorg/jf/dexlib2/writer/InstructionWriter;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<StringRef::",
            "Lorg/jf/dexlib2/iface/reference/StringReference;",
            "TypeRef::",
            "Lorg/jf/dexlib2/iface/reference/TypeReference;",
            "FieldRefKey::",
            "Lorg/jf/dexlib2/iface/reference/FieldReference;",
            "MethodRefKey::",
            "Lorg/jf/dexlib2/iface/reference/MethodReference;",
            "ProtoRefKey::",
            "Lorg/jf/dexlib2/iface/reference/MethodProtoReference;",
            "MethodHandleKey::",
            "Lorg/jf/dexlib2/iface/reference/MethodHandleReference;",
            "CallSiteKey::",
            "Lorg/jf/dexlib2/iface/reference/CallSiteReference;",
            ">(",
            "Lorg/jf/dexlib2/Opcodes;",
            "Lorg/jf/dexlib2/writer/DexDataWriter;",
            "Lorg/jf/dexlib2/writer/StringSection<",
            "*TStringRef;>;",
            "Lorg/jf/dexlib2/writer/TypeSection<",
            "**TTypeRef;>;",
            "Lorg/jf/dexlib2/writer/FieldSection<",
            "**TFieldRefKey;*>;",
            "Lorg/jf/dexlib2/writer/MethodSection<",
            "***TMethodRefKey;*>;",
            "Lorg/jf/dexlib2/writer/ProtoSection<",
            "**TProtoRefKey;*>;",
            "Lorg/jf/dexlib2/writer/MethodHandleSection<",
            "TMethodHandleKey;**>;",
            "Lorg/jf/dexlib2/writer/CallSiteSection<",
            "TCallSiteKey;*>;)",
            "Lorg/jf/dexlib2/writer/InstructionWriter<",
            "TStringRef;TTypeRef;TFieldRefKey;TMethodRefKey;TProtoRefKey;TMethodHandleKey;TCallSiteKey;>;"
        }
    .end annotation

    .line 88
    new-instance v0, Lorg/jf/dexlib2/writer/InstructionWriter;

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    move-object/from16 v7, p6

    move-object/from16 v8, p7

    move-object/from16 v9, p8

    invoke-direct/range {v0 .. v9}, Lorg/jf/dexlib2/writer/InstructionWriter;-><init>(Lorg/jf/dexlib2/Opcodes;Lorg/jf/dexlib2/writer/DexDataWriter;Lorg/jf/dexlib2/writer/StringSection;Lorg/jf/dexlib2/writer/TypeSection;Lorg/jf/dexlib2/writer/FieldSection;Lorg/jf/dexlib2/writer/MethodSection;Lorg/jf/dexlib2/writer/ProtoSection;Lorg/jf/dexlib2/writer/MethodHandleSection;Lorg/jf/dexlib2/writer/CallSiteSection;)V

    return-object v0
.end method

.method private static packNibbles(II)I
    .locals 0

    shl-int/lit8 p1, p1, 0x4

    or-int/2addr p1, p0

    return p1
.end method


# virtual methods
.method public write(Lorg/jf/dexlib2/iface/instruction/formats/ArrayPayload;)V
    .locals 5

    .line 467
    :try_start_0
    iget-object v0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/ArrayPayload;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v1

    invoke-direct {p0, v1}, Lorg/jf/dexlib2/writer/InstructionWriter;->getOpcodeValue(Lorg/jf/dexlib2/Opcode;)S

    move-result v1

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeUshort(I)V

    .line 468
    iget-object v0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/ArrayPayload;->getElementWidth()I

    move-result v1

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeUshort(I)V

    .line 469
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/ArrayPayload;->getArrayElements()Ljava/util/List;

    move-result-object v0

    .line 470
    iget-object v1, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeInt(I)V

    .line 471
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/ArrayPayload;->getElementWidth()I

    move-result p1

    const/4 v1, 0x1

    if-eq p1, v1, :cond_2

    const/4 v2, 0x2

    if-eq p1, v2, :cond_1

    const/4 v2, 0x4

    if-eq p1, v2, :cond_0

    const/16 v2, 0x8

    if-ne p1, v2, :cond_3

    .line 488
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    .line 489
    iget-object v2, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeLong(J)V

    goto :goto_0

    .line 483
    :cond_0
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    .line 484
    iget-object v2, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    invoke-virtual {v2, v0}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeInt(I)V

    goto :goto_1

    .line 478
    :cond_1
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    .line 479
    iget-object v2, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-virtual {v0}, Ljava/lang/Number;->shortValue()S

    move-result v0

    invoke-virtual {v2, v0}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeShort(I)V

    goto :goto_2

    .line 473
    :cond_2
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_3
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    .line 474
    iget-object v2, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-virtual {v0}, Ljava/lang/Number;->byteValue()B

    move-result v0

    invoke-virtual {v2, v0}, Lorg/jf/dexlib2/writer/DexDataWriter;->write(I)V

    goto :goto_3

    .line 493
    :cond_3
    iget-object p1, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-virtual {p1}, Lorg/jf/dexlib2/writer/DexDataWriter;->getPosition()I

    move-result p1

    and-int/2addr p1, v1

    if-eqz p1, :cond_4

    .line 494
    iget-object p0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/DexDataWriter;->write(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_4
    return-void

    :catch_0
    move-exception p0

    .line 497
    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method public write(Lorg/jf/dexlib2/iface/instruction/formats/Instruction10t;)V
    .locals 2

    .line 124
    :try_start_0
    iget-object v0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction10t;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v1

    invoke-direct {p0, v1}, Lorg/jf/dexlib2/writer/InstructionWriter;->getOpcodeValue(Lorg/jf/dexlib2/Opcode;)S

    move-result v1

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->write(I)V

    .line 125
    iget-object p0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction10t;->getCodeOffset()I

    move-result p1

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/DexDataWriter;->write(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 127
    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method public write(Lorg/jf/dexlib2/iface/instruction/formats/Instruction10x;)V
    .locals 1

    .line 133
    :try_start_0
    iget-object v0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction10x;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/jf/dexlib2/writer/InstructionWriter;->getOpcodeValue(Lorg/jf/dexlib2/Opcode;)S

    move-result p1

    invoke-virtual {v0, p1}, Lorg/jf/dexlib2/writer/DexDataWriter;->write(I)V

    .line 134
    iget-object p0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/DexDataWriter;->write(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 136
    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method public write(Lorg/jf/dexlib2/iface/instruction/formats/Instruction11n;)V
    .locals 2

    .line 142
    :try_start_0
    iget-object v0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction11n;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v1

    invoke-direct {p0, v1}, Lorg/jf/dexlib2/writer/InstructionWriter;->getOpcodeValue(Lorg/jf/dexlib2/Opcode;)S

    move-result v1

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->write(I)V

    .line 143
    iget-object p0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction11n;->getRegisterA()I

    move-result v0

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction11n;->getNarrowLiteral()I

    move-result p1

    invoke-static {v0, p1}, Lorg/jf/dexlib2/writer/InstructionWriter;->packNibbles(II)I

    move-result p1

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/DexDataWriter;->write(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 145
    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method public write(Lorg/jf/dexlib2/iface/instruction/formats/Instruction11x;)V
    .locals 2

    .line 151
    :try_start_0
    iget-object v0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction11x;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v1

    invoke-direct {p0, v1}, Lorg/jf/dexlib2/writer/InstructionWriter;->getOpcodeValue(Lorg/jf/dexlib2/Opcode;)S

    move-result v1

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->write(I)V

    .line 152
    iget-object p0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction11x;->getRegisterA()I

    move-result p1

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/DexDataWriter;->write(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 154
    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method public write(Lorg/jf/dexlib2/iface/instruction/formats/Instruction12x;)V
    .locals 2

    .line 160
    :try_start_0
    iget-object v0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction12x;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v1

    invoke-direct {p0, v1}, Lorg/jf/dexlib2/writer/InstructionWriter;->getOpcodeValue(Lorg/jf/dexlib2/Opcode;)S

    move-result v1

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->write(I)V

    .line 161
    iget-object p0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction12x;->getRegisterA()I

    move-result v0

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction12x;->getRegisterB()I

    move-result p1

    invoke-static {v0, p1}, Lorg/jf/dexlib2/writer/InstructionWriter;->packNibbles(II)I

    move-result p1

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/DexDataWriter;->write(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 163
    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method public write(Lorg/jf/dexlib2/iface/instruction/formats/Instruction20bc;)V
    .locals 2

    .line 169
    :try_start_0
    iget-object v0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction20bc;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v1

    invoke-direct {p0, v1}, Lorg/jf/dexlib2/writer/InstructionWriter;->getOpcodeValue(Lorg/jf/dexlib2/Opcode;)S

    move-result v1

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->write(I)V

    .line 170
    iget-object v0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction20bc;->getVerificationError()I

    move-result v1

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->write(I)V

    .line 171
    iget-object v0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-direct {p0, p1}, Lorg/jf/dexlib2/writer/InstructionWriter;->getReferenceIndex(Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;)I

    move-result p0

    invoke-virtual {v0, p0}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeUshort(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 173
    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method public write(Lorg/jf/dexlib2/iface/instruction/formats/Instruction20t;)V
    .locals 2

    .line 179
    :try_start_0
    iget-object v0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction20t;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v1

    invoke-direct {p0, v1}, Lorg/jf/dexlib2/writer/InstructionWriter;->getOpcodeValue(Lorg/jf/dexlib2/Opcode;)S

    move-result v1

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->write(I)V

    .line 180
    iget-object v0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->write(I)V

    .line 181
    iget-object p0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction20t;->getCodeOffset()I

    move-result p1

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeShort(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 183
    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method public write(Lorg/jf/dexlib2/iface/instruction/formats/Instruction21c;)V
    .locals 2

    .line 189
    :try_start_0
    iget-object v0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction21c;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v1

    invoke-direct {p0, v1}, Lorg/jf/dexlib2/writer/InstructionWriter;->getOpcodeValue(Lorg/jf/dexlib2/Opcode;)S

    move-result v1

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->write(I)V

    .line 190
    iget-object v0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction21c;->getRegisterA()I

    move-result v1

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->write(I)V

    .line 191
    iget-object v0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-direct {p0, p1}, Lorg/jf/dexlib2/writer/InstructionWriter;->getReferenceIndex(Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;)I

    move-result p0

    invoke-virtual {v0, p0}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeUshort(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 193
    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method public write(Lorg/jf/dexlib2/iface/instruction/formats/Instruction21ih;)V
    .locals 2

    .line 199
    :try_start_0
    iget-object v0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction21ih;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v1

    invoke-direct {p0, v1}, Lorg/jf/dexlib2/writer/InstructionWriter;->getOpcodeValue(Lorg/jf/dexlib2/Opcode;)S

    move-result v1

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->write(I)V

    .line 200
    iget-object v0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction21ih;->getRegisterA()I

    move-result v1

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->write(I)V

    .line 201
    iget-object p0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction21ih;->getHatLiteral()S

    move-result p1

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeShort(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 203
    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method public write(Lorg/jf/dexlib2/iface/instruction/formats/Instruction21lh;)V
    .locals 2

    .line 209
    :try_start_0
    iget-object v0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction21lh;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v1

    invoke-direct {p0, v1}, Lorg/jf/dexlib2/writer/InstructionWriter;->getOpcodeValue(Lorg/jf/dexlib2/Opcode;)S

    move-result v1

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->write(I)V

    .line 210
    iget-object v0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction21lh;->getRegisterA()I

    move-result v1

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->write(I)V

    .line 211
    iget-object p0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction21lh;->getHatLiteral()S

    move-result p1

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeShort(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 213
    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method public write(Lorg/jf/dexlib2/iface/instruction/formats/Instruction21s;)V
    .locals 2

    .line 219
    :try_start_0
    iget-object v0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction21s;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v1

    invoke-direct {p0, v1}, Lorg/jf/dexlib2/writer/InstructionWriter;->getOpcodeValue(Lorg/jf/dexlib2/Opcode;)S

    move-result v1

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->write(I)V

    .line 220
    iget-object v0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction21s;->getRegisterA()I

    move-result v1

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->write(I)V

    .line 221
    iget-object p0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction21s;->getNarrowLiteral()I

    move-result p1

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeShort(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 223
    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method public write(Lorg/jf/dexlib2/iface/instruction/formats/Instruction21t;)V
    .locals 2

    .line 229
    :try_start_0
    iget-object v0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction21t;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v1

    invoke-direct {p0, v1}, Lorg/jf/dexlib2/writer/InstructionWriter;->getOpcodeValue(Lorg/jf/dexlib2/Opcode;)S

    move-result v1

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->write(I)V

    .line 230
    iget-object v0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction21t;->getRegisterA()I

    move-result v1

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->write(I)V

    .line 231
    iget-object p0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction21t;->getCodeOffset()I

    move-result p1

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeShort(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 233
    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method public write(Lorg/jf/dexlib2/iface/instruction/formats/Instruction22b;)V
    .locals 2

    .line 239
    :try_start_0
    iget-object v0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction22b;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v1

    invoke-direct {p0, v1}, Lorg/jf/dexlib2/writer/InstructionWriter;->getOpcodeValue(Lorg/jf/dexlib2/Opcode;)S

    move-result v1

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->write(I)V

    .line 240
    iget-object v0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction22b;->getRegisterA()I

    move-result v1

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->write(I)V

    .line 241
    iget-object v0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction22b;->getRegisterB()I

    move-result v1

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->write(I)V

    .line 242
    iget-object p0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction22b;->getNarrowLiteral()I

    move-result p1

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/DexDataWriter;->write(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 244
    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method public write(Lorg/jf/dexlib2/iface/instruction/formats/Instruction22c;)V
    .locals 3

    .line 250
    :try_start_0
    iget-object v0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction22c;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v1

    invoke-direct {p0, v1}, Lorg/jf/dexlib2/writer/InstructionWriter;->getOpcodeValue(Lorg/jf/dexlib2/Opcode;)S

    move-result v1

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->write(I)V

    .line 251
    iget-object v0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction22c;->getRegisterA()I

    move-result v1

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction22c;->getRegisterB()I

    move-result v2

    invoke-static {v1, v2}, Lorg/jf/dexlib2/writer/InstructionWriter;->packNibbles(II)I

    move-result v1

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->write(I)V

    .line 252
    iget-object v0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-direct {p0, p1}, Lorg/jf/dexlib2/writer/InstructionWriter;->getReferenceIndex(Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;)I

    move-result p0

    invoke-virtual {v0, p0}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeUshort(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 254
    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method public write(Lorg/jf/dexlib2/iface/instruction/formats/Instruction22cs;)V
    .locals 3

    .line 260
    :try_start_0
    iget-object v0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction22cs;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v1

    invoke-direct {p0, v1}, Lorg/jf/dexlib2/writer/InstructionWriter;->getOpcodeValue(Lorg/jf/dexlib2/Opcode;)S

    move-result v1

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->write(I)V

    .line 261
    iget-object v0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction22cs;->getRegisterA()I

    move-result v1

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction22cs;->getRegisterB()I

    move-result v2

    invoke-static {v1, v2}, Lorg/jf/dexlib2/writer/InstructionWriter;->packNibbles(II)I

    move-result v1

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->write(I)V

    .line 262
    iget-object p0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction22cs;->getFieldOffset()I

    move-result p1

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeUshort(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 264
    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method public write(Lorg/jf/dexlib2/iface/instruction/formats/Instruction22s;)V
    .locals 3

    .line 270
    :try_start_0
    iget-object v0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction22s;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v1

    invoke-direct {p0, v1}, Lorg/jf/dexlib2/writer/InstructionWriter;->getOpcodeValue(Lorg/jf/dexlib2/Opcode;)S

    move-result v1

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->write(I)V

    .line 271
    iget-object v0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction22s;->getRegisterA()I

    move-result v1

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction22s;->getRegisterB()I

    move-result v2

    invoke-static {v1, v2}, Lorg/jf/dexlib2/writer/InstructionWriter;->packNibbles(II)I

    move-result v1

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->write(I)V

    .line 272
    iget-object p0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction22s;->getNarrowLiteral()I

    move-result p1

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeShort(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 274
    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method public write(Lorg/jf/dexlib2/iface/instruction/formats/Instruction22t;)V
    .locals 3

    .line 280
    :try_start_0
    iget-object v0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction22t;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v1

    invoke-direct {p0, v1}, Lorg/jf/dexlib2/writer/InstructionWriter;->getOpcodeValue(Lorg/jf/dexlib2/Opcode;)S

    move-result v1

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->write(I)V

    .line 281
    iget-object v0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction22t;->getRegisterA()I

    move-result v1

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction22t;->getRegisterB()I

    move-result v2

    invoke-static {v1, v2}, Lorg/jf/dexlib2/writer/InstructionWriter;->packNibbles(II)I

    move-result v1

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->write(I)V

    .line 282
    iget-object p0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction22t;->getCodeOffset()I

    move-result p1

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeShort(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 284
    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method public write(Lorg/jf/dexlib2/iface/instruction/formats/Instruction22x;)V
    .locals 2

    .line 290
    :try_start_0
    iget-object v0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction22x;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v1

    invoke-direct {p0, v1}, Lorg/jf/dexlib2/writer/InstructionWriter;->getOpcodeValue(Lorg/jf/dexlib2/Opcode;)S

    move-result v1

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->write(I)V

    .line 291
    iget-object v0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction22x;->getRegisterA()I

    move-result v1

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->write(I)V

    .line 292
    iget-object p0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction22x;->getRegisterB()I

    move-result p1

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeUshort(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 294
    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method public write(Lorg/jf/dexlib2/iface/instruction/formats/Instruction23x;)V
    .locals 2

    .line 300
    :try_start_0
    iget-object v0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction23x;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v1

    invoke-direct {p0, v1}, Lorg/jf/dexlib2/writer/InstructionWriter;->getOpcodeValue(Lorg/jf/dexlib2/Opcode;)S

    move-result v1

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->write(I)V

    .line 301
    iget-object v0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction23x;->getRegisterA()I

    move-result v1

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->write(I)V

    .line 302
    iget-object v0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction23x;->getRegisterB()I

    move-result v1

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->write(I)V

    .line 303
    iget-object p0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction23x;->getRegisterC()I

    move-result p1

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/DexDataWriter;->write(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 305
    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method public write(Lorg/jf/dexlib2/iface/instruction/formats/Instruction30t;)V
    .locals 2

    .line 311
    :try_start_0
    iget-object v0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction30t;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v1

    invoke-direct {p0, v1}, Lorg/jf/dexlib2/writer/InstructionWriter;->getOpcodeValue(Lorg/jf/dexlib2/Opcode;)S

    move-result v1

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->write(I)V

    .line 312
    iget-object v0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->write(I)V

    .line 313
    iget-object p0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction30t;->getCodeOffset()I

    move-result p1

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeInt(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 315
    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method public write(Lorg/jf/dexlib2/iface/instruction/formats/Instruction31c;)V
    .locals 2

    .line 321
    :try_start_0
    iget-object v0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction31c;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v1

    invoke-direct {p0, v1}, Lorg/jf/dexlib2/writer/InstructionWriter;->getOpcodeValue(Lorg/jf/dexlib2/Opcode;)S

    move-result v1

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->write(I)V

    .line 322
    iget-object v0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction31c;->getRegisterA()I

    move-result v1

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->write(I)V

    .line 323
    iget-object v0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-direct {p0, p1}, Lorg/jf/dexlib2/writer/InstructionWriter;->getReferenceIndex(Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;)I

    move-result p0

    invoke-virtual {v0, p0}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeInt(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 325
    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method public write(Lorg/jf/dexlib2/iface/instruction/formats/Instruction31i;)V
    .locals 2

    .line 331
    :try_start_0
    iget-object v0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction31i;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v1

    invoke-direct {p0, v1}, Lorg/jf/dexlib2/writer/InstructionWriter;->getOpcodeValue(Lorg/jf/dexlib2/Opcode;)S

    move-result v1

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->write(I)V

    .line 332
    iget-object v0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction31i;->getRegisterA()I

    move-result v1

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->write(I)V

    .line 333
    iget-object p0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction31i;->getNarrowLiteral()I

    move-result p1

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeInt(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 335
    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method public write(Lorg/jf/dexlib2/iface/instruction/formats/Instruction31t;)V
    .locals 2

    .line 341
    :try_start_0
    iget-object v0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction31t;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v1

    invoke-direct {p0, v1}, Lorg/jf/dexlib2/writer/InstructionWriter;->getOpcodeValue(Lorg/jf/dexlib2/Opcode;)S

    move-result v1

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->write(I)V

    .line 342
    iget-object v0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction31t;->getRegisterA()I

    move-result v1

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->write(I)V

    .line 343
    iget-object p0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction31t;->getCodeOffset()I

    move-result p1

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeInt(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 345
    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method public write(Lorg/jf/dexlib2/iface/instruction/formats/Instruction32x;)V
    .locals 2

    .line 351
    :try_start_0
    iget-object v0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction32x;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v1

    invoke-direct {p0, v1}, Lorg/jf/dexlib2/writer/InstructionWriter;->getOpcodeValue(Lorg/jf/dexlib2/Opcode;)S

    move-result v1

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->write(I)V

    .line 352
    iget-object v0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->write(I)V

    .line 353
    iget-object v0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction32x;->getRegisterA()I

    move-result v1

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeUshort(I)V

    .line 354
    iget-object p0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction32x;->getRegisterB()I

    move-result p1

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeUshort(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 356
    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method public write(Lorg/jf/dexlib2/iface/instruction/formats/Instruction35c;)V
    .locals 3

    .line 362
    :try_start_0
    iget-object v0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction35c;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v1

    invoke-direct {p0, v1}, Lorg/jf/dexlib2/writer/InstructionWriter;->getOpcodeValue(Lorg/jf/dexlib2/Opcode;)S

    move-result v1

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->write(I)V

    .line 363
    iget-object v0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction35c;->getRegisterG()I

    move-result v1

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction35c;->getRegisterCount()I

    move-result v2

    invoke-static {v1, v2}, Lorg/jf/dexlib2/writer/InstructionWriter;->packNibbles(II)I

    move-result v1

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->write(I)V

    .line 364
    iget-object v0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-direct {p0, p1}, Lorg/jf/dexlib2/writer/InstructionWriter;->getReferenceIndex(Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;)I

    move-result v1

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeUshort(I)V

    .line 365
    iget-object v0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction35c;->getRegisterC()I

    move-result v1

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction35c;->getRegisterD()I

    move-result v2

    invoke-static {v1, v2}, Lorg/jf/dexlib2/writer/InstructionWriter;->packNibbles(II)I

    move-result v1

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->write(I)V

    .line 366
    iget-object p0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction35c;->getRegisterE()I

    move-result v0

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction35c;->getRegisterF()I

    move-result p1

    invoke-static {v0, p1}, Lorg/jf/dexlib2/writer/InstructionWriter;->packNibbles(II)I

    move-result p1

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/DexDataWriter;->write(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 368
    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method public write(Lorg/jf/dexlib2/iface/instruction/formats/Instruction35mi;)V
    .locals 3

    .line 374
    :try_start_0
    iget-object v0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction35mi;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v1

    invoke-direct {p0, v1}, Lorg/jf/dexlib2/writer/InstructionWriter;->getOpcodeValue(Lorg/jf/dexlib2/Opcode;)S

    move-result v1

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->write(I)V

    .line 375
    iget-object v0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction35mi;->getRegisterG()I

    move-result v1

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction35mi;->getRegisterCount()I

    move-result v2

    invoke-static {v1, v2}, Lorg/jf/dexlib2/writer/InstructionWriter;->packNibbles(II)I

    move-result v1

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->write(I)V

    .line 376
    iget-object v0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction35mi;->getInlineIndex()I

    move-result v1

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeUshort(I)V

    .line 377
    iget-object v0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction35mi;->getRegisterC()I

    move-result v1

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction35mi;->getRegisterD()I

    move-result v2

    invoke-static {v1, v2}, Lorg/jf/dexlib2/writer/InstructionWriter;->packNibbles(II)I

    move-result v1

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->write(I)V

    .line 378
    iget-object p0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction35mi;->getRegisterE()I

    move-result v0

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction35mi;->getRegisterF()I

    move-result p1

    invoke-static {v0, p1}, Lorg/jf/dexlib2/writer/InstructionWriter;->packNibbles(II)I

    move-result p1

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/DexDataWriter;->write(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 380
    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method public write(Lorg/jf/dexlib2/iface/instruction/formats/Instruction35ms;)V
    .locals 3

    .line 386
    :try_start_0
    iget-object v0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction35ms;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v1

    invoke-direct {p0, v1}, Lorg/jf/dexlib2/writer/InstructionWriter;->getOpcodeValue(Lorg/jf/dexlib2/Opcode;)S

    move-result v1

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->write(I)V

    .line 387
    iget-object v0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction35ms;->getRegisterG()I

    move-result v1

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction35ms;->getRegisterCount()I

    move-result v2

    invoke-static {v1, v2}, Lorg/jf/dexlib2/writer/InstructionWriter;->packNibbles(II)I

    move-result v1

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->write(I)V

    .line 388
    iget-object v0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction35ms;->getVtableIndex()I

    move-result v1

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeUshort(I)V

    .line 389
    iget-object v0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction35ms;->getRegisterC()I

    move-result v1

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction35ms;->getRegisterD()I

    move-result v2

    invoke-static {v1, v2}, Lorg/jf/dexlib2/writer/InstructionWriter;->packNibbles(II)I

    move-result v1

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->write(I)V

    .line 390
    iget-object p0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction35ms;->getRegisterE()I

    move-result v0

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction35ms;->getRegisterF()I

    move-result p1

    invoke-static {v0, p1}, Lorg/jf/dexlib2/writer/InstructionWriter;->packNibbles(II)I

    move-result p1

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/DexDataWriter;->write(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 392
    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method public write(Lorg/jf/dexlib2/iface/instruction/formats/Instruction3rc;)V
    .locals 2

    .line 398
    :try_start_0
    iget-object v0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction3rc;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v1

    invoke-direct {p0, v1}, Lorg/jf/dexlib2/writer/InstructionWriter;->getOpcodeValue(Lorg/jf/dexlib2/Opcode;)S

    move-result v1

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->write(I)V

    .line 399
    iget-object v0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction3rc;->getRegisterCount()I

    move-result v1

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->write(I)V

    .line 400
    iget-object v0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-direct {p0, p1}, Lorg/jf/dexlib2/writer/InstructionWriter;->getReferenceIndex(Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;)I

    move-result v1

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeUshort(I)V

    .line 401
    iget-object p0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction3rc;->getStartRegister()I

    move-result p1

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeUshort(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 403
    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method public write(Lorg/jf/dexlib2/iface/instruction/formats/Instruction3rmi;)V
    .locals 2

    .line 409
    :try_start_0
    iget-object v0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction3rmi;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v1

    invoke-direct {p0, v1}, Lorg/jf/dexlib2/writer/InstructionWriter;->getOpcodeValue(Lorg/jf/dexlib2/Opcode;)S

    move-result v1

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->write(I)V

    .line 410
    iget-object v0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction3rmi;->getRegisterCount()I

    move-result v1

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->write(I)V

    .line 411
    iget-object v0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction3rmi;->getInlineIndex()I

    move-result v1

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeUshort(I)V

    .line 412
    iget-object p0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction3rmi;->getStartRegister()I

    move-result p1

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeUshort(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 414
    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method public write(Lorg/jf/dexlib2/iface/instruction/formats/Instruction3rms;)V
    .locals 2

    .line 421
    :try_start_0
    iget-object v0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction3rms;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v1

    invoke-direct {p0, v1}, Lorg/jf/dexlib2/writer/InstructionWriter;->getOpcodeValue(Lorg/jf/dexlib2/Opcode;)S

    move-result v1

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->write(I)V

    .line 422
    iget-object v0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction3rms;->getRegisterCount()I

    move-result v1

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->write(I)V

    .line 423
    iget-object v0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction3rms;->getVtableIndex()I

    move-result v1

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeUshort(I)V

    .line 424
    iget-object p0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction3rms;->getStartRegister()I

    move-result p1

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeUshort(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 426
    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method public write(Lorg/jf/dexlib2/iface/instruction/formats/Instruction45cc;)V
    .locals 3

    .line 432
    :try_start_0
    iget-object v0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction45cc;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v1

    invoke-direct {p0, v1}, Lorg/jf/dexlib2/writer/InstructionWriter;->getOpcodeValue(Lorg/jf/dexlib2/Opcode;)S

    move-result v1

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->write(I)V

    .line 433
    iget-object v0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction45cc;->getRegisterG()I

    move-result v1

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction45cc;->getRegisterCount()I

    move-result v2

    invoke-static {v1, v2}, Lorg/jf/dexlib2/writer/InstructionWriter;->packNibbles(II)I

    move-result v1

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->write(I)V

    .line 434
    iget-object v0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-direct {p0, p1}, Lorg/jf/dexlib2/writer/InstructionWriter;->getReferenceIndex(Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;)I

    move-result v1

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeUshort(I)V

    .line 435
    iget-object v0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction45cc;->getRegisterC()I

    move-result v1

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction45cc;->getRegisterD()I

    move-result v2

    invoke-static {v1, v2}, Lorg/jf/dexlib2/writer/InstructionWriter;->packNibbles(II)I

    move-result v1

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->write(I)V

    .line 436
    iget-object v0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction45cc;->getRegisterE()I

    move-result v1

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction45cc;->getRegisterF()I

    move-result v2

    invoke-static {v1, v2}, Lorg/jf/dexlib2/writer/InstructionWriter;->packNibbles(II)I

    move-result v1

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->write(I)V

    .line 437
    iget-object v0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-direct {p0, p1}, Lorg/jf/dexlib2/writer/InstructionWriter;->getReference2Index(Lorg/jf/dexlib2/iface/instruction/DualReferenceInstruction;)I

    move-result p0

    invoke-virtual {v0, p0}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeUshort(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 439
    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method public write(Lorg/jf/dexlib2/iface/instruction/formats/Instruction4rcc;)V
    .locals 2

    .line 445
    :try_start_0
    iget-object v0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction4rcc;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v1

    invoke-direct {p0, v1}, Lorg/jf/dexlib2/writer/InstructionWriter;->getOpcodeValue(Lorg/jf/dexlib2/Opcode;)S

    move-result v1

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->write(I)V

    .line 446
    iget-object v0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction4rcc;->getRegisterCount()I

    move-result v1

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->write(I)V

    .line 447
    iget-object v0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-direct {p0, p1}, Lorg/jf/dexlib2/writer/InstructionWriter;->getReferenceIndex(Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;)I

    move-result v1

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeUshort(I)V

    .line 448
    iget-object v0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction4rcc;->getStartRegister()I

    move-result v1

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeUshort(I)V

    .line 449
    iget-object v0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-direct {p0, p1}, Lorg/jf/dexlib2/writer/InstructionWriter;->getReference2Index(Lorg/jf/dexlib2/iface/instruction/DualReferenceInstruction;)I

    move-result p0

    invoke-virtual {v0, p0}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeUshort(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 451
    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method public write(Lorg/jf/dexlib2/iface/instruction/formats/Instruction51l;)V
    .locals 2

    .line 457
    :try_start_0
    iget-object v0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction51l;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v1

    invoke-direct {p0, v1}, Lorg/jf/dexlib2/writer/InstructionWriter;->getOpcodeValue(Lorg/jf/dexlib2/Opcode;)S

    move-result v1

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->write(I)V

    .line 458
    iget-object v0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction51l;->getRegisterA()I

    move-result v1

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->write(I)V

    .line 459
    iget-object p0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction51l;->getWideLiteral()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeLong(J)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 461
    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method public write(Lorg/jf/dexlib2/iface/instruction/formats/PackedSwitchPayload;)V
    .locals 3

    .line 528
    :try_start_0
    iget-object v0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeUbyte(I)V

    .line 529
    iget-object v0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/PackedSwitchPayload;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v2

    invoke-direct {p0, v2}, Lorg/jf/dexlib2/writer/InstructionWriter;->getOpcodeValue(Lorg/jf/dexlib2/Opcode;)S

    move-result v2

    shr-int/lit8 v2, v2, 0x8

    invoke-virtual {v0, v2}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeUbyte(I)V

    .line 530
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/PackedSwitchPayload;->getSwitchElements()Ljava/util/List;

    move-result-object p1

    .line 531
    iget-object v0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v0, v2}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeUshort(I)V

    .line 532
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    .line 535
    iget-object v2, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    if-nez v0, :cond_0

    .line 533
    invoke-virtual {v2, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeInt(I)V

    return-void

    .line 535
    :cond_0
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jf/dexlib2/iface/instruction/SwitchElement;

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/SwitchElement;->getKey()I

    move-result v0

    invoke-virtual {v2, v0}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeInt(I)V

    .line 536
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jf/dexlib2/iface/instruction/SwitchElement;

    .line 537
    iget-object v1, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/SwitchElement;->getOffset()I

    move-result v0

    invoke-virtual {v1, v0}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeInt(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :cond_1
    return-void

    :catch_0
    move-exception p0

    .line 541
    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method public write(Lorg/jf/dexlib2/iface/instruction/formats/SparseSwitchPayload;)V
    .locals 3

    .line 503
    :try_start_0
    iget-object v0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeUbyte(I)V

    .line 504
    iget-object v0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/SparseSwitchPayload;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v1

    invoke-direct {p0, v1}, Lorg/jf/dexlib2/writer/InstructionWriter;->getOpcodeValue(Lorg/jf/dexlib2/Opcode;)S

    move-result v1

    shr-int/lit8 v1, v1, 0x8

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeUbyte(I)V

    .line 505
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/SparseSwitchPayload;->getSwitchElements()Ljava/util/List;

    move-result-object p1

    iget-object v0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->switchElementComparator:Ljava/util/Comparator;

    invoke-static {p1, v0}, Lorg/jf/util/collection/ListUtil;->sortedCopy(Ljava/util/Collection;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object p1

    .line 507
    iget-object v0, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeUshort(I)V

    .line 508
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jf/dexlib2/iface/instruction/SwitchElement;

    .line 509
    iget-object v2, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {v1}, Lorg/jf/dexlib2/iface/instruction/SwitchElement;->getKey()I

    move-result v1

    invoke-virtual {v2, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeInt(I)V

    goto :goto_0

    .line 511
    :cond_0
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jf/dexlib2/iface/instruction/SwitchElement;

    .line 512
    iget-object v1, p0, Lorg/jf/dexlib2/writer/InstructionWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/SwitchElement;->getOffset()I

    move-result v0

    invoke-virtual {v1, v0}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeInt(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :cond_1
    return-void

    :catch_0
    move-exception p0

    .line 515
    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method
