.class public Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;
.super Lorg/jf/baksmali/Adaptors/MethodItem;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem$Writable;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T::",
        "Lorg/jf/dexlib2/iface/instruction/Instruction;",
        ">",
        "Lorg/jf/baksmali/Adaptors/MethodItem;"
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z


# instance fields
.field protected instruction:Lorg/jf/dexlib2/iface/instruction/Instruction;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field

.field protected final methodDef:Lorg/jf/baksmali/Adaptors/MethodDefinition;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Lorg/jf/baksmali/Adaptors/MethodDefinition;ILorg/jf/dexlib2/iface/instruction/Instruction;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jf/baksmali/Adaptors/MethodDefinition;",
            "ITT;)V"
        }
    .end annotation

    invoke-direct {p0, p2}, Lorg/jf/baksmali/Adaptors/MethodItem;-><init>(I)V

    iput-object p1, p0, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->methodDef:Lorg/jf/baksmali/Adaptors/MethodDefinition;

    iput-object p3, p0, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->instruction:Lorg/jf/dexlib2/iface/instruction/Instruction;

    return-void
.end method

.method private isAllowedOdex(Lorg/jf/dexlib2/Opcode;)Z
    .locals 3

    iget-object v0, p0, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->methodDef:Lorg/jf/baksmali/Adaptors/MethodDefinition;

    iget-object v0, v0, Lorg/jf/baksmali/Adaptors/MethodDefinition;->classDef:Lorg/jf/baksmali/Adaptors/ClassDefinition;

    iget-object v0, v0, Lorg/jf/baksmali/Adaptors/ClassDefinition;->options:Lorg/jf/baksmali/BaksmaliOptions;

    iget-boolean v0, v0, Lorg/jf/baksmali/BaksmaliOptions;->allowOdex:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    :cond_0
    iget-object p0, p0, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->methodDef:Lorg/jf/baksmali/Adaptors/MethodDefinition;

    iget-object p0, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition;->classDef:Lorg/jf/baksmali/Adaptors/ClassDefinition;

    iget-object p0, p0, Lorg/jf/baksmali/Adaptors/ClassDefinition;->options:Lorg/jf/baksmali/BaksmaliOptions;

    iget p0, p0, Lorg/jf/baksmali/BaksmaliOptions;->apiLevel:I

    const/16 v0, 0xe

    const/4 v2, 0x0

    if-lt p0, v0, :cond_1

    return v2

    :cond_1
    invoke-virtual {p1}, Lorg/jf/dexlib2/Opcode;->isVolatileFieldAccessor()Z

    move-result p0

    if-nez p0, :cond_2

    sget-object p0, Lorg/jf/dexlib2/Opcode;->THROW_VERIFICATION_ERROR:Lorg/jf/dexlib2/Opcode;

    if-eq p1, p0, :cond_2

    return v2

    :cond_2
    return v1
.end method

.method static synthetic lambda$writeTo$0(Lorg/jf/baksmali/formatter/BaksmaliWriter;Lorg/jf/dexlib2/iface/reference/Reference;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0, p1}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writeReference(Lorg/jf/dexlib2/iface/reference/Reference;)V

    return-void
.end method

.method static synthetic lambda$writeTo$1(Lorg/jf/baksmali/formatter/BaksmaliWriter;Lorg/jf/dexlib2/iface/reference/Reference$InvalidReferenceException;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p1}, Lorg/jf/dexlib2/iface/reference/Reference$InvalidReferenceException;->getInvalidReferenceRepresentation()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$writeTo$2(Lorg/jf/baksmali/formatter/BaksmaliWriter;Lorg/jf/dexlib2/iface/reference/Reference;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0, p1}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writeReference(Lorg/jf/dexlib2/iface/reference/Reference;)V

    return-void
.end method

.method static synthetic lambda$writeTo$3(Lorg/jf/baksmali/formatter/BaksmaliWriter;Lorg/jf/dexlib2/iface/reference/Reference$InvalidReferenceException;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p1}, Lorg/jf/dexlib2/iface/reference/Reference$InvalidReferenceException;->getInvalidReferenceRepresentation()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public getInstruction()Lorg/jf/dexlib2/iface/instruction/Instruction;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    iget-object p0, p0, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->instruction:Lorg/jf/dexlib2/iface/instruction/Instruction;

    return-object p0
.end method

.method public getSortOrder()D
    .locals 2

    const-wide/high16 v0, 0x4059000000000000L    # 100.0

    return-wide v0
.end method

.method public setInstruction(Lorg/jf/dexlib2/iface/instruction/Instruction;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    iput-object p1, p0, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->instruction:Lorg/jf/dexlib2/iface/instruction/Instruction;

    return-void
.end method

.method protected writeCommentIfLikelyDouble(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->instruction:Lorg/jf/dexlib2/iface/instruction/Instruction;

    check-cast v0, Lorg/jf/dexlib2/iface/instruction/WideLiteralInstruction;

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/WideLiteralInstruction;->getWideLiteral()J

    move-result-wide v0

    invoke-virtual {p0, p1, v0, v1}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->writeCommentIfLikelyDouble(Lorg/jf/baksmali/formatter/BaksmaliWriter;J)V

    return-void
.end method

.method protected writeCommentIfLikelyDouble(Lorg/jf/baksmali/formatter/BaksmaliWriter;J)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-static {p2, p3}, Lorg/jf/util/NumberUtils;->isLikelyDouble(J)Z

    move-result p0

    if-eqz p0, :cond_6

    const-string p0, "    # "

    invoke-virtual {p1, p0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    invoke-static {p2, p3}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide p2

    const-wide/high16 v0, 0x7ff0000000000000L    # Double.POSITIVE_INFINITY

    cmpl-double p0, p2, v0

    if-nez p0, :cond_0

    const-string p0, "Double.POSITIVE_INFINITY"

    invoke-virtual {p1, p0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    return-void

    :cond_0
    const-wide/high16 v0, -0x10000000000000L    # Double.NEGATIVE_INFINITY

    cmpl-double p0, p2, v0

    if-nez p0, :cond_1

    const-string p0, "Double.NEGATIVE_INFINITY"

    invoke-virtual {p1, p0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    return-void

    :cond_1
    invoke-static {p2, p3}, Ljava/lang/Double;->isNaN(D)Z

    move-result p0

    if-eqz p0, :cond_2

    const-string p0, "Double.NaN"

    invoke-virtual {p1, p0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    return-void

    :cond_2
    const-wide v0, 0x7fefffffffffffffL    # Double.MAX_VALUE

    cmpl-double p0, p2, v0

    if-nez p0, :cond_3

    const-string p0, "Double.MAX_VALUE"

    invoke-virtual {p1, p0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    return-void

    :cond_3
    const-wide v0, 0x400921fb54442d18L    # Math.PI

    cmpl-double p0, p2, v0

    if-nez p0, :cond_4

    const-string p0, "Math.PI"

    invoke-virtual {p1, p0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    return-void

    :cond_4
    const-wide v0, 0x4005bf0a8b145769L    # Math.E

    cmpl-double p0, p2, v0

    if-nez p0, :cond_5

    const-string p0, "Math.E"

    invoke-virtual {p1, p0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    return-void

    :cond_5
    invoke-static {p2, p3}, Ljava/lang/Double;->toString(D)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    :cond_6
    return-void
.end method

.method protected writeCommentIfLikelyFloat(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->instruction:Lorg/jf/dexlib2/iface/instruction/Instruction;

    check-cast v0, Lorg/jf/dexlib2/iface/instruction/NarrowLiteralInstruction;

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/NarrowLiteralInstruction;->getNarrowLiteral()I

    move-result v0

    invoke-virtual {p0, p1, v0}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->writeCommentIfLikelyFloat(Lorg/jf/baksmali/formatter/BaksmaliWriter;I)V

    return-void
.end method

.method protected writeCommentIfLikelyFloat(Lorg/jf/baksmali/formatter/BaksmaliWriter;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-static {p2}, Lorg/jf/util/NumberUtils;->isLikelyFloat(I)Z

    move-result p0

    if-eqz p0, :cond_6

    const-string p0, "    # "

    invoke-virtual {p1, p0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    invoke-static {p2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p0

    const/high16 p2, 0x7f800000    # Float.POSITIVE_INFINITY

    cmpl-float p2, p0, p2

    if-nez p2, :cond_0

    const-string p0, "Float.POSITIVE_INFINITY"

    invoke-virtual {p1, p0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    return-void

    :cond_0
    const/high16 p2, -0x800000    # Float.NEGATIVE_INFINITY

    cmpl-float p2, p0, p2

    if-nez p2, :cond_1

    const-string p0, "Float.NEGATIVE_INFINITY"

    invoke-virtual {p1, p0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    return-void

    :cond_1
    invoke-static {p0}, Ljava/lang/Float;->isNaN(F)Z

    move-result p2

    if-eqz p2, :cond_2

    const-string p0, "Float.NaN"

    invoke-virtual {p1, p0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    return-void

    :cond_2
    const p2, 0x7f7fffff    # Float.MAX_VALUE

    cmpl-float p2, p0, p2

    if-nez p2, :cond_3

    const-string p0, "Float.MAX_VALUE"

    invoke-virtual {p1, p0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    return-void

    :cond_3
    const p2, 0x40490fdb    # (float)Math.PI

    cmpl-float p2, p0, p2

    if-nez p2, :cond_4

    const-string p0, "(float)Math.PI"

    invoke-virtual {p1, p0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    return-void

    :cond_4
    const p2, 0x402df854    # (float)Math.E

    cmpl-float p2, p0, p2

    if-nez p2, :cond_5

    const-string p0, "(float)Math.E"

    invoke-virtual {p1, p0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    return-void

    :cond_5
    invoke-static {p0}, Ljava/lang/Float;->toString(F)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    const/16 p0, 0x66

    invoke-virtual {p1, p0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(I)V

    :cond_6
    return-void
.end method

.method protected writeCommentIfResourceId(Lorg/jf/baksmali/formatter/BaksmaliWriter;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->instruction:Lorg/jf/dexlib2/iface/instruction/Instruction;

    check-cast v0, Lorg/jf/dexlib2/iface/instruction/NarrowLiteralInstruction;

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/NarrowLiteralInstruction;->getNarrowLiteral()I

    move-result v0

    invoke-virtual {p0, p1, v0}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->writeCommentIfResourceId(Lorg/jf/baksmali/formatter/BaksmaliWriter;I)Z

    move-result p0

    return p0
.end method

.method protected writeCommentIfResourceId(Lorg/jf/baksmali/formatter/BaksmaliWriter;I)Z
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object p0, p0, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->methodDef:Lorg/jf/baksmali/Adaptors/MethodDefinition;

    iget-object p0, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition;->classDef:Lorg/jf/baksmali/Adaptors/ClassDefinition;

    iget-object p0, p0, Lorg/jf/baksmali/Adaptors/ClassDefinition;->options:Lorg/jf/baksmali/BaksmaliOptions;

    invoke-virtual {p0}, Lorg/jf/baksmali/BaksmaliOptions;->getCommentProvider()Lorg/jf/baksmali/CommentProvider;

    move-result-object p0

    invoke-virtual {p0, p2}, Lorg/jf/baksmali/CommentProvider;->getComment(I)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    const-string p2, "    # "

    invoke-virtual {p1, p2}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method protected writeFieldOffset(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "field@0x"

    invoke-virtual {p1, v0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    iget-object p0, p0, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->instruction:Lorg/jf/dexlib2/iface/instruction/Instruction;

    check-cast p0, Lorg/jf/dexlib2/iface/instruction/FieldOffsetInstruction;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/FieldOffsetInstruction;->getFieldOffset()I

    move-result p0

    int-to-long v0, p0

    invoke-virtual {p1, v0, v1}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writeUnsignedLongAsHex(J)V

    return-void
.end method

.method protected writeFirstRegister(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->instruction:Lorg/jf/dexlib2/iface/instruction/Instruction;

    check-cast v0, Lorg/jf/dexlib2/iface/instruction/OneRegisterInstruction;

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/OneRegisterInstruction;->getRegisterA()I

    move-result v0

    invoke-virtual {p0, p1, v0}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->writeRegister(Lorg/jf/baksmali/formatter/BaksmaliWriter;I)V

    return-void
.end method

.method protected writeInlineIndex(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "inline@"

    invoke-virtual {p1, v0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    iget-object p0, p0, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->instruction:Lorg/jf/dexlib2/iface/instruction/Instruction;

    check-cast p0, Lorg/jf/dexlib2/iface/instruction/InlineIndexInstruction;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/InlineIndexInstruction;->getInlineIndex()I

    move-result p0

    invoke-virtual {p1, p0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writeSignedIntAsDec(I)V

    return-void
.end method

.method protected writeInvokeRangeRegisters(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->instruction:Lorg/jf/dexlib2/iface/instruction/Instruction;

    check-cast v0, Lorg/jf/dexlib2/iface/instruction/RegisterRangeInstruction;

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/RegisterRangeInstruction;->getRegisterCount()I

    move-result v1

    if-nez v1, :cond_0

    const-string p0, "{}"

    invoke-virtual {p1, p0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    return-void

    :cond_0
    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/RegisterRangeInstruction;->getStartRegister()I

    move-result v0

    iget-object p0, p0, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->methodDef:Lorg/jf/baksmali/Adaptors/MethodDefinition;

    iget-object p0, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition;->registerFormatter:Lorg/jf/baksmali/Adaptors/RegisterFormatter;

    add-int/2addr v1, v0

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {p0, p1, v0, v1}, Lorg/jf/baksmali/Adaptors/RegisterFormatter;->writeRegisterRange(Lorg/jf/baksmali/formatter/BaksmaliWriter;II)V

    return-void
.end method

.method protected writeInvokeRegisters(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->instruction:Lorg/jf/dexlib2/iface/instruction/Instruction;

    check-cast v0, Lorg/jf/dexlib2/iface/instruction/FiveRegisterInstruction;

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterCount()I

    move-result v1

    const/16 v2, 0x7b

    invoke-virtual {p1, v2}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(I)V

    const/4 v2, 0x1

    if-eq v1, v2, :cond_3

    const/4 v2, 0x2

    const-string v3, ", "

    if-eq v1, v2, :cond_2

    const/4 v2, 0x3

    if-eq v1, v2, :cond_1

    const/4 v2, 0x4

    if-eq v1, v2, :cond_0

    const/4 v2, 0x5

    if-ne v1, v2, :cond_4

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterC()I

    move-result v1

    invoke-virtual {p0, p1, v1}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->writeRegister(Lorg/jf/baksmali/formatter/BaksmaliWriter;I)V

    invoke-virtual {p1, v3}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterD()I

    move-result v1

    invoke-virtual {p0, p1, v1}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->writeRegister(Lorg/jf/baksmali/formatter/BaksmaliWriter;I)V

    invoke-virtual {p1, v3}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterE()I

    move-result v1

    invoke-virtual {p0, p1, v1}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->writeRegister(Lorg/jf/baksmali/formatter/BaksmaliWriter;I)V

    invoke-virtual {p1, v3}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterF()I

    move-result v1

    invoke-virtual {p0, p1, v1}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->writeRegister(Lorg/jf/baksmali/formatter/BaksmaliWriter;I)V

    invoke-virtual {p1, v3}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterG()I

    move-result v0

    invoke-virtual {p0, p1, v0}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->writeRegister(Lorg/jf/baksmali/formatter/BaksmaliWriter;I)V

    goto :goto_0

    :cond_0
    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterC()I

    move-result v1

    invoke-virtual {p0, p1, v1}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->writeRegister(Lorg/jf/baksmali/formatter/BaksmaliWriter;I)V

    invoke-virtual {p1, v3}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterD()I

    move-result v1

    invoke-virtual {p0, p1, v1}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->writeRegister(Lorg/jf/baksmali/formatter/BaksmaliWriter;I)V

    invoke-virtual {p1, v3}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterE()I

    move-result v1

    invoke-virtual {p0, p1, v1}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->writeRegister(Lorg/jf/baksmali/formatter/BaksmaliWriter;I)V

    invoke-virtual {p1, v3}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterF()I

    move-result v0

    invoke-virtual {p0, p1, v0}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->writeRegister(Lorg/jf/baksmali/formatter/BaksmaliWriter;I)V

    goto :goto_0

    :cond_1
    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterC()I

    move-result v1

    invoke-virtual {p0, p1, v1}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->writeRegister(Lorg/jf/baksmali/formatter/BaksmaliWriter;I)V

    invoke-virtual {p1, v3}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterD()I

    move-result v1

    invoke-virtual {p0, p1, v1}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->writeRegister(Lorg/jf/baksmali/formatter/BaksmaliWriter;I)V

    invoke-virtual {p1, v3}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterE()I

    move-result v0

    invoke-virtual {p0, p1, v0}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->writeRegister(Lorg/jf/baksmali/formatter/BaksmaliWriter;I)V

    goto :goto_0

    :cond_2
    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterC()I

    move-result v1

    invoke-virtual {p0, p1, v1}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->writeRegister(Lorg/jf/baksmali/formatter/BaksmaliWriter;I)V

    invoke-virtual {p1, v3}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterD()I

    move-result v0

    invoke-virtual {p0, p1, v0}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->writeRegister(Lorg/jf/baksmali/formatter/BaksmaliWriter;I)V

    goto :goto_0

    :cond_3
    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterC()I

    move-result v0

    invoke-virtual {p0, p1, v0}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->writeRegister(Lorg/jf/baksmali/formatter/BaksmaliWriter;I)V

    :cond_4
    :goto_0
    const/16 p0, 0x7d

    invoke-virtual {p1, p0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(I)V

    return-void
.end method

.method protected writeLiteral(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object p0, p0, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->instruction:Lorg/jf/dexlib2/iface/instruction/Instruction;

    check-cast p0, Lorg/jf/dexlib2/iface/instruction/WideLiteralInstruction;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/WideLiteralInstruction;->getWideLiteral()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writeSignedIntOrLongTo(J)V

    return-void
.end method

.method protected writeOpcode(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object p0, p0, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->instruction:Lorg/jf/dexlib2/iface/instruction/Instruction;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/Instruction;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object p0

    iget-object p0, p0, Lorg/jf/dexlib2/Opcode;->name:Ljava/lang/String;

    invoke-virtual {p1, p0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    return-void
.end method

.method protected writeRegister(Lorg/jf/baksmali/formatter/BaksmaliWriter;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object p0, p0, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->methodDef:Lorg/jf/baksmali/Adaptors/MethodDefinition;

    iget-object p0, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition;->registerFormatter:Lorg/jf/baksmali/Adaptors/RegisterFormatter;

    invoke-virtual {p0, p1, p2}, Lorg/jf/baksmali/Adaptors/RegisterFormatter;->writeTo(Lorg/jf/baksmali/formatter/BaksmaliWriter;I)V

    return-void
.end method

.method protected writeSecondRegister(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->instruction:Lorg/jf/dexlib2/iface/instruction/Instruction;

    check-cast v0, Lorg/jf/dexlib2/iface/instruction/TwoRegisterInstruction;

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/TwoRegisterInstruction;->getRegisterB()I

    move-result v0

    invoke-virtual {p0, p1, v0}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->writeRegister(Lorg/jf/baksmali/formatter/BaksmaliWriter;I)V

    return-void
.end method

.method protected writeTargetLabel(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance p0, Ljava/lang/RuntimeException;

    invoke-direct {p0}, Ljava/lang/RuntimeException;-><init>()V

    throw p0
.end method

.method protected writeThirdRegister(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->instruction:Lorg/jf/dexlib2/iface/instruction/Instruction;

    check-cast v0, Lorg/jf/dexlib2/iface/instruction/ThreeRegisterInstruction;

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/ThreeRegisterInstruction;->getRegisterC()I

    move-result v0

    invoke-virtual {p0, p1, v0}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->writeRegister(Lorg/jf/baksmali/formatter/BaksmaliWriter;I)V

    return-void
.end method

.method public writeTo(Lorg/jf/baksmali/formatter/BaksmaliWriter;)Z
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->instruction:Lorg/jf/dexlib2/iface/instruction/Instruction;

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/Instruction;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v0

    iget-object v1, p0, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->instruction:Lorg/jf/dexlib2/iface/instruction/Instruction;

    instance-of v2, v1, Lorg/jf/dexlib2/iface/instruction/formats/Instruction20bc;

    const-string v3, "\n"

    const/4 v4, 0x0

    if-eqz v2, :cond_0

    check-cast v1, Lorg/jf/dexlib2/iface/instruction/formats/Instruction20bc;

    invoke-interface {v1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction20bc;->getVerificationError()I

    move-result v1

    invoke-static {v1}, Lorg/jf/dexlib2/VerificationError;->getVerificationErrorName(I)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_1

    const-string v2, "#was invalid verification error type: "

    invoke-virtual {p1, v2}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writeSignedIntAsDec(I)V

    invoke-virtual {p1, v3}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    const-string v2, "generic-error"

    goto :goto_0

    :cond_0
    move-object v2, v4

    :cond_1
    :goto_0
    iget-object v1, p0, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->instruction:Lorg/jf/dexlib2/iface/instruction/Instruction;

    instance-of v5, v1, Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;

    const-string v6, "#"

    const/4 v7, 0x1

    const/4 v8, 0x0

    if-eqz v5, :cond_3

    check-cast v1, Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;

    invoke-interface {v1}, Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;->getReference()Lorg/jf/dexlib2/iface/reference/Reference;

    move-result-object v1

    :try_start_0
    invoke-interface {v1}, Lorg/jf/dexlib2/iface/reference/Reference;->validateReference()V

    new-instance v5, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem$$ExternalSyntheticLambda0;

    invoke-direct {v5, p1, v1}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem$$ExternalSyntheticLambda0;-><init>(Lorg/jf/baksmali/formatter/BaksmaliWriter;Lorg/jf/dexlib2/iface/reference/Reference;)V
    :try_end_0
    .catch Lorg/jf/dexlib2/iface/reference/Reference$InvalidReferenceException; {:try_start_0 .. :try_end_0} :catch_0

    move v1, v8

    goto :goto_1

    :catch_0
    move-exception v1

    invoke-virtual {p1, v6}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    invoke-virtual {v1}, Lorg/jf/dexlib2/iface/reference/Reference$InvalidReferenceException;->getMessage()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1, v5}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    invoke-virtual {p1, v3}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    new-instance v5, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem$$ExternalSyntheticLambda1;

    invoke-direct {v5, p1, v1}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem$$ExternalSyntheticLambda1;-><init>(Lorg/jf/baksmali/formatter/BaksmaliWriter;Lorg/jf/dexlib2/iface/reference/Reference$InvalidReferenceException;)V

    move v1, v7

    :goto_1
    iget-object v9, p0, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->instruction:Lorg/jf/dexlib2/iface/instruction/Instruction;

    instance-of v10, v9, Lorg/jf/dexlib2/iface/instruction/DualReferenceInstruction;

    if-eqz v10, :cond_2

    check-cast v9, Lorg/jf/dexlib2/iface/instruction/DualReferenceInstruction;

    :try_start_1
    invoke-interface {v9}, Lorg/jf/dexlib2/iface/instruction/DualReferenceInstruction;->getReference2()Lorg/jf/dexlib2/iface/reference/Reference;

    move-result-object v9

    invoke-interface {v9}, Lorg/jf/dexlib2/iface/reference/Reference;->validateReference()V

    new-instance v10, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem$$ExternalSyntheticLambda2;

    invoke-direct {v10, p1, v9}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem$$ExternalSyntheticLambda2;-><init>(Lorg/jf/baksmali/formatter/BaksmaliWriter;Lorg/jf/dexlib2/iface/reference/Reference;)V
    :try_end_1
    .catch Lorg/jf/dexlib2/iface/reference/Reference$InvalidReferenceException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_2

    :catch_1
    move-exception v1

    invoke-virtual {p1, v6}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    invoke-virtual {v1}, Lorg/jf/dexlib2/iface/reference/Reference$InvalidReferenceException;->getMessage()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1, v5}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    invoke-virtual {p1, v3}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    new-instance v3, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem$$ExternalSyntheticLambda3;

    invoke-direct {v3, p1, v1}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem$$ExternalSyntheticLambda3;-><init>(Lorg/jf/baksmali/formatter/BaksmaliWriter;Lorg/jf/dexlib2/iface/reference/Reference$InvalidReferenceException;)V

    move-object v10, v4

    move v1, v7

    move-object v4, v3

    goto :goto_3

    :cond_2
    move-object v10, v4

    :goto_2
    move-object v4, v5

    goto :goto_3

    :cond_3
    move-object v10, v4

    move v1, v8

    :goto_3
    iget-object v3, p0, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->instruction:Lorg/jf/dexlib2/iface/instruction/Instruction;

    instance-of v3, v3, Lorg/jf/dexlib2/iface/instruction/formats/Instruction31t;

    if-eqz v3, :cond_7

    sget-object v3, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem$1;->$SwitchMap$org$jf$dexlib2$Opcode:[I

    iget-object v5, p0, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->instruction:Lorg/jf/dexlib2/iface/instruction/Instruction;

    invoke-interface {v5}, Lorg/jf/dexlib2/iface/instruction/Instruction;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v5

    invoke-virtual {v5}, Lorg/jf/dexlib2/Opcode;->ordinal()I

    move-result v5

    aget v3, v3, v5

    const/4 v5, -0x1

    if-eq v3, v7, :cond_6

    const/4 v9, 0x2

    if-eq v3, v9, :cond_5

    const/4 v5, 0x3

    if-ne v3, v5, :cond_4

    :try_start_2
    iget-object v3, p0, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->methodDef:Lorg/jf/baksmali/Adaptors/MethodDefinition;

    iget v5, p0, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->codeAddress:I

    iget-object v9, p0, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->instruction:Lorg/jf/dexlib2/iface/instruction/Instruction;

    check-cast v9, Lorg/jf/dexlib2/iface/instruction/formats/Instruction31t;

    invoke-interface {v9}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction31t;->getCodeOffset()I

    move-result v9

    add-int/2addr v5, v9

    sget-object v9, Lorg/jf/dexlib2/Opcode;->ARRAY_PAYLOAD:Lorg/jf/dexlib2/Opcode;

    invoke-virtual {v3, v5, v9}, Lorg/jf/baksmali/Adaptors/MethodDefinition;->findPayloadOffset(ILorg/jf/dexlib2/Opcode;)I
    :try_end_2
    .catch Lorg/jf/baksmali/Adaptors/MethodDefinition$InvalidSwitchPayload; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_5

    :cond_4
    new-instance p1, Lorg/jf/util/ExceptionWithContext;

    iget-object p0, p0, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->instruction:Lorg/jf/dexlib2/iface/instruction/Instruction;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/Instruction;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "Invalid 31t opcode: %s"

    invoke-direct {p1, v0, p0}, Lorg/jf/util/ExceptionWithContext;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p1

    :cond_5
    iget-object v3, p0, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->methodDef:Lorg/jf/baksmali/Adaptors/MethodDefinition;

    iget v9, p0, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->codeAddress:I

    iget-object v11, p0, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->instruction:Lorg/jf/dexlib2/iface/instruction/Instruction;

    check-cast v11, Lorg/jf/dexlib2/iface/instruction/formats/Instruction31t;

    invoke-interface {v11}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction31t;->getCodeOffset()I

    move-result v11

    add-int/2addr v9, v11

    invoke-virtual {v3, v9}, Lorg/jf/baksmali/Adaptors/MethodDefinition;->getSparseSwitchBaseAddress(I)I

    move-result v3

    if-ne v3, v5, :cond_7

    goto :goto_4

    :cond_6
    iget-object v3, p0, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->methodDef:Lorg/jf/baksmali/Adaptors/MethodDefinition;

    iget v9, p0, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->codeAddress:I

    iget-object v11, p0, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->instruction:Lorg/jf/dexlib2/iface/instruction/Instruction;

    check-cast v11, Lorg/jf/dexlib2/iface/instruction/formats/Instruction31t;

    invoke-interface {v11}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction31t;->getCodeOffset()I

    move-result v11

    add-int/2addr v9, v11

    invoke-virtual {v3, v9}, Lorg/jf/baksmali/Adaptors/MethodDefinition;->getPackedSwitchBaseAddress(I)I

    move-result v3

    if-ne v3, v5, :cond_7

    :catch_2
    :goto_4
    const-string v1, "#invalid payload reference\n"

    invoke-virtual {p1, v1}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    move v1, v7

    :cond_7
    :goto_5
    invoke-virtual {v0}, Lorg/jf/dexlib2/Opcode;->odexOnly()Z

    move-result v3

    if-eqz v3, :cond_8

    invoke-direct {p0, v0}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->isAllowedOdex(Lorg/jf/dexlib2/Opcode;)Z

    move-result v0

    if-nez v0, :cond_8

    const-string v0, "#disallowed odex opcode\n"

    invoke-virtual {p1, v0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    move v1, v7

    :cond_8
    if-eqz v1, :cond_9

    invoke-virtual {p1, v6}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    :cond_9
    sget-object v0, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem$1;->$SwitchMap$org$jf$dexlib2$Format:[I

    iget-object v3, p0, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->instruction:Lorg/jf/dexlib2/iface/instruction/Instruction;

    invoke-interface {v3}, Lorg/jf/dexlib2/iface/instruction/Instruction;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v3

    iget-object v3, v3, Lorg/jf/dexlib2/Opcode;->format:Lorg/jf/dexlib2/Format;

    invoke-virtual {v3}, Lorg/jf/dexlib2/Format;->ordinal()I

    move-result v3

    aget v0, v0, v3

    const/16 v3, 0x20

    const-string v5, ", "

    packed-switch v0, :pswitch_data_0

    return v8

    :pswitch_0
    invoke-virtual {p0, p1}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->writeOpcode(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V

    invoke-virtual {p1, v3}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(I)V

    invoke-virtual {p0, p1}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->writeInvokeRangeRegisters(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V

    invoke-virtual {p1, v5}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    invoke-interface {v4}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem$Writable;->write()V

    invoke-virtual {p1, v5}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    invoke-interface {v10}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem$Writable;->write()V

    goto/16 :goto_6

    :pswitch_1
    invoke-virtual {p0, p1}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->writeOpcode(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V

    invoke-virtual {p1, v3}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(I)V

    invoke-virtual {p0, p1}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->writeInvokeRegisters(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V

    invoke-virtual {p1, v5}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    invoke-interface {v4}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem$Writable;->write()V

    invoke-virtual {p1, v5}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    invoke-interface {v10}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem$Writable;->write()V

    goto/16 :goto_6

    :pswitch_2
    invoke-virtual {p0, p1}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->writeOpcode(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V

    invoke-virtual {p1, v3}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(I)V

    invoke-virtual {p0, p1}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->writeInvokeRangeRegisters(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V

    invoke-virtual {p1, v5}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->writeVtableIndex(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V

    goto/16 :goto_6

    :pswitch_3
    invoke-virtual {p0, p1}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->writeOpcode(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V

    invoke-virtual {p1, v3}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(I)V

    invoke-virtual {p0, p1}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->writeInvokeRangeRegisters(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V

    invoke-virtual {p1, v5}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->writeInlineIndex(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V

    goto/16 :goto_6

    :pswitch_4
    invoke-virtual {p0, p1}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->writeOpcode(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V

    invoke-virtual {p1, v3}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(I)V

    invoke-virtual {p0, p1}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->writeInvokeRangeRegisters(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V

    invoke-virtual {p1, v5}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    invoke-interface {v4}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem$Writable;->write()V

    goto/16 :goto_6

    :pswitch_5
    invoke-virtual {p0, p1}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->writeOpcode(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V

    invoke-virtual {p1, v3}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(I)V

    invoke-virtual {p0, p1}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->writeInvokeRegisters(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V

    invoke-virtual {p1, v5}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->writeVtableIndex(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V

    goto/16 :goto_6

    :pswitch_6
    invoke-virtual {p0, p1}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->writeOpcode(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V

    invoke-virtual {p1, v3}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(I)V

    invoke-virtual {p0, p1}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->writeInvokeRegisters(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V

    invoke-virtual {p1, v5}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->writeInlineIndex(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V

    goto/16 :goto_6

    :pswitch_7
    invoke-virtual {p0, p1}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->writeOpcode(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V

    invoke-virtual {p1, v3}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(I)V

    invoke-virtual {p0, p1}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->writeInvokeRegisters(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V

    invoke-virtual {p1, v5}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    invoke-interface {v4}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem$Writable;->write()V

    goto/16 :goto_6

    :pswitch_8
    invoke-virtual {p0, p1}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->writeOpcode(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V

    invoke-virtual {p1, v3}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(I)V

    invoke-virtual {p0, p1}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->writeFirstRegister(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V

    invoke-virtual {p1, v5}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->writeSecondRegister(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V

    invoke-virtual {p1, v5}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->writeThirdRegister(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V

    goto/16 :goto_6

    :pswitch_9
    invoke-virtual {p0, p1}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->writeOpcode(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V

    invoke-virtual {p1, v3}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(I)V

    invoke-virtual {p0, p1}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->writeFirstRegister(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V

    invoke-virtual {p1, v5}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->writeSecondRegister(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V

    goto/16 :goto_6

    :pswitch_a
    invoke-virtual {p0, p1}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->writeOpcode(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V

    invoke-virtual {p1, v3}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(I)V

    invoke-virtual {p0, p1}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->writeFirstRegister(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V

    invoke-virtual {p1, v5}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->writeSecondRegister(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V

    invoke-virtual {p1, v5}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->writeTargetLabel(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V

    goto/16 :goto_6

    :pswitch_b
    invoke-virtual {p0, p1}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->writeOpcode(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V

    invoke-virtual {p1, v3}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(I)V

    invoke-virtual {p0, p1}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->writeFirstRegister(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V

    invoke-virtual {p1, v5}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->writeSecondRegister(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V

    invoke-virtual {p1, v5}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->writeFieldOffset(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V

    goto/16 :goto_6

    :pswitch_c
    invoke-virtual {p0, p1}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->writeOpcode(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V

    invoke-virtual {p1, v3}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(I)V

    invoke-virtual {p0, p1}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->writeFirstRegister(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V

    invoke-virtual {p1, v5}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->writeSecondRegister(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V

    invoke-virtual {p1, v5}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    invoke-interface {v4}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem$Writable;->write()V

    goto/16 :goto_6

    :pswitch_d
    invoke-virtual {p0, p1}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->writeOpcode(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V

    invoke-virtual {p1, v3}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(I)V

    invoke-virtual {p0, p1}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->writeFirstRegister(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V

    invoke-virtual {p1, v5}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->writeSecondRegister(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V

    invoke-virtual {p1, v5}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->writeLiteral(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V

    goto/16 :goto_6

    :pswitch_e
    invoke-virtual {p0, p1}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->writeOpcode(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V

    invoke-virtual {p1, v3}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(I)V

    invoke-virtual {p0, p1}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->writeFirstRegister(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V

    invoke-virtual {p1, v5}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->writeTargetLabel(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V

    goto/16 :goto_6

    :pswitch_f
    invoke-virtual {p0, p1}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->writeOpcode(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V

    invoke-virtual {p1, v3}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(I)V

    invoke-virtual {p0, p1}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->writeFirstRegister(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V

    invoke-virtual {p1, v5}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->writeLiteral(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V

    iget-object v0, p0, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->instruction:Lorg/jf/dexlib2/iface/instruction/Instruction;

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/Instruction;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v0

    invoke-virtual {v0}, Lorg/jf/dexlib2/Opcode;->setsWideRegister()Z

    move-result v0

    if-eqz v0, :cond_a

    invoke-virtual {p0, p1}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->writeCommentIfLikelyDouble(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V

    goto/16 :goto_6

    :cond_a
    invoke-virtual {p0, p1}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->writeCommentIfResourceId(Lorg/jf/baksmali/formatter/BaksmaliWriter;)Z

    move-result v0

    if-nez v0, :cond_c

    invoke-virtual {p0, p1}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->writeCommentIfLikelyFloat(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V

    goto/16 :goto_6

    :pswitch_10
    invoke-virtual {p0, p1}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->writeOpcode(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V

    invoke-virtual {p1, v3}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(I)V

    invoke-virtual {p0, p1}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->writeFirstRegister(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V

    invoke-virtual {p1, v5}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    invoke-interface {v4}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem$Writable;->write()V

    goto :goto_6

    :pswitch_11
    invoke-virtual {p0, p1}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->writeOpcode(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V

    invoke-virtual {p1, v3}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(I)V

    invoke-virtual {p1, v2}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    invoke-virtual {p1, v5}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    invoke-interface {v4}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem$Writable;->write()V

    goto :goto_6

    :pswitch_12
    invoke-virtual {p0, p1}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->writeOpcode(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V

    invoke-virtual {p1, v3}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(I)V

    invoke-virtual {p0, p1}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->writeFirstRegister(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V

    invoke-virtual {p1, v5}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->writeSecondRegister(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V

    goto :goto_6

    :pswitch_13
    invoke-virtual {p0, p1}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->writeOpcode(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V

    invoke-virtual {p1, v3}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(I)V

    invoke-virtual {p0, p1}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->writeFirstRegister(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V

    goto :goto_6

    :pswitch_14
    invoke-virtual {p0, p1}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->writeOpcode(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V

    invoke-virtual {p1, v3}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(I)V

    invoke-virtual {p0, p1}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->writeFirstRegister(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V

    invoke-virtual {p1, v5}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->writeLiteral(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V

    goto :goto_6

    :pswitch_15
    iget-object v0, p0, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->instruction:Lorg/jf/dexlib2/iface/instruction/Instruction;

    instance-of v0, v0, Lorg/jf/dexlib2/iface/instruction/formats/UnknownInstruction;

    if-eqz v0, :cond_b

    const-string v0, "#unknown opcode: 0x"

    invoke-virtual {p1, v0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    iget-object v0, p0, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->instruction:Lorg/jf/dexlib2/iface/instruction/Instruction;

    check-cast v0, Lorg/jf/dexlib2/iface/instruction/formats/UnknownInstruction;

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/formats/UnknownInstruction;->getOriginalOpcode()I

    move-result v0

    int-to-long v2, v0

    invoke-virtual {p1, v2, v3}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writeUnsignedLongAsHex(J)V

    const/16 v0, 0xa

    invoke-virtual {p1, v0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(I)V

    :cond_b
    invoke-virtual {p0, p1}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->writeOpcode(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V

    goto :goto_6

    :pswitch_16
    invoke-virtual {p0, p1}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->writeOpcode(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V

    invoke-virtual {p1, v3}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(I)V

    invoke-virtual {p0, p1}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->writeTargetLabel(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V

    :cond_c
    :goto_6
    if-eqz v1, :cond_d

    const-string p0, "\nnop"

    invoke-virtual {p1, p0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    :cond_d
    return v7

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_16
        :pswitch_16
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_10
        :pswitch_f
        :pswitch_f
        :pswitch_f
        :pswitch_f
        :pswitch_f
        :pswitch_e
        :pswitch_e
        :pswitch_d
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method protected writeVtableIndex(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "vtable@"

    invoke-virtual {p1, v0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    iget-object p0, p0, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->instruction:Lorg/jf/dexlib2/iface/instruction/Instruction;

    check-cast p0, Lorg/jf/dexlib2/iface/instruction/VtableIndexInstruction;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/VtableIndexInstruction;->getVtableIndex()I

    move-result p0

    invoke-virtual {p1, p0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writeSignedIntAsDec(I)V

    return-void
.end method
