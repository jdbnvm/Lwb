.class Lorg/jf/dexlib2/analysis/InlineMethodResolver$InlineMethodResolver_version36;
.super Lorg/jf/dexlib2/analysis/InlineMethodResolver;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jf/dexlib2/analysis/InlineMethodResolver;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "InlineMethodResolver_version36"
.end annotation


# instance fields
.field private final fastIndexOfMethod:Lorg/jf/dexlib2/iface/Method;

.field private final indexOfIIMethod:Lorg/jf/dexlib2/iface/Method;

.field private final indexOfIMethod:Lorg/jf/dexlib2/iface/Method;

.field private final inlineMethods:[Lorg/jf/dexlib2/iface/Method;

.field private final isEmptyMethod:Lorg/jf/dexlib2/iface/Method;


# direct methods
.method public constructor <init>()V
    .locals 14

    invoke-direct {p0}, Lorg/jf/dexlib2/analysis/InlineMethodResolver;-><init>()V

    const/4 v0, 0x1

    const-string v1, "Ljava/lang/String;"

    const-string v2, "indexOf"

    const-string v3, "I"

    invoke-static {v0, v1, v2, v3, v3}, Lorg/jf/dexlib2/analysis/InlineMethodResolver;->access$000(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/jf/dexlib2/iface/Method;

    move-result-object v4

    iput-object v4, p0, Lorg/jf/dexlib2/analysis/InlineMethodResolver$InlineMethodResolver_version36;->indexOfIMethod:Lorg/jf/dexlib2/iface/Method;

    const-string v4, "II"

    invoke-static {v0, v1, v2, v4, v3}, Lorg/jf/dexlib2/analysis/InlineMethodResolver;->access$000(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/jf/dexlib2/iface/Method;

    move-result-object v2

    iput-object v2, p0, Lorg/jf/dexlib2/analysis/InlineMethodResolver$InlineMethodResolver_version36;->indexOfIIMethod:Lorg/jf/dexlib2/iface/Method;

    const-string v2, "fastIndexOf"

    const/4 v5, 0x2

    invoke-static {v5, v1, v2, v4, v3}, Lorg/jf/dexlib2/analysis/InlineMethodResolver;->access$000(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/jf/dexlib2/iface/Method;

    move-result-object v2

    iput-object v2, p0, Lorg/jf/dexlib2/analysis/InlineMethodResolver$InlineMethodResolver_version36;->fastIndexOfMethod:Lorg/jf/dexlib2/iface/Method;

    const-string v2, "isEmpty"

    const-string v6, ""

    const-string v7, "Z"

    invoke-static {v0, v1, v2, v6, v7}, Lorg/jf/dexlib2/analysis/InlineMethodResolver;->access$000(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/jf/dexlib2/iface/Method;

    move-result-object v2

    iput-object v2, p0, Lorg/jf/dexlib2/analysis/InlineMethodResolver$InlineMethodResolver_version36;->isEmptyMethod:Lorg/jf/dexlib2/iface/Method;

    const/16 v2, 0x1d

    new-array v2, v2, [Lorg/jf/dexlib2/iface/Method;

    const-string v8, "emptyInlineMethod"

    const-string v9, "V"

    const/16 v10, 0x8

    const-string v11, "Lorg/apache/harmony/dalvik/NativeTestTarget;"

    invoke-static {v10, v11, v8, v6, v9}, Lorg/jf/dexlib2/analysis/InlineMethodResolver;->access$000(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/jf/dexlib2/iface/Method;

    move-result-object v8

    const/4 v9, 0x0

    aput-object v8, v2, v9

    const-string v8, "charAt"

    const-string v9, "C"

    invoke-static {v0, v1, v8, v3, v9}, Lorg/jf/dexlib2/analysis/InlineMethodResolver;->access$000(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/jf/dexlib2/iface/Method;

    move-result-object v8

    aput-object v8, v2, v0

    const-string v8, "compareTo"

    invoke-static {v0, v1, v8, v1, v3}, Lorg/jf/dexlib2/analysis/InlineMethodResolver;->access$000(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/jf/dexlib2/iface/Method;

    move-result-object v8

    aput-object v8, v2, v5

    const-string v5, "equals"

    const-string v8, "Ljava/lang/Object;"

    invoke-static {v0, v1, v5, v8, v7}, Lorg/jf/dexlib2/analysis/InlineMethodResolver;->access$000(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/jf/dexlib2/iface/Method;

    move-result-object v5

    const/4 v7, 0x3

    aput-object v5, v2, v7

    const/4 v5, 0x4

    const/4 v7, 0x0

    aput-object v7, v2, v5

    const/4 v5, 0x5

    aput-object v7, v2, v5

    const-string v5, "length"

    invoke-static {v0, v1, v5, v6, v3}, Lorg/jf/dexlib2/analysis/InlineMethodResolver;->access$000(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/jf/dexlib2/iface/Method;

    move-result-object v0

    const/4 v1, 0x6

    aput-object v0, v2, v1

    const-string v0, "Ljava/lang/Math;"

    const-string v1, "abs"

    invoke-static {v10, v0, v1, v3, v3}, Lorg/jf/dexlib2/analysis/InlineMethodResolver;->access$000(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/jf/dexlib2/iface/Method;

    move-result-object v5

    const/4 v6, 0x7

    aput-object v5, v2, v6

    const-string v5, "J"

    invoke-static {v10, v0, v1, v5, v5}, Lorg/jf/dexlib2/analysis/InlineMethodResolver;->access$000(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/jf/dexlib2/iface/Method;

    move-result-object v6

    aput-object v6, v2, v10

    const-string v6, "F"

    invoke-static {v10, v0, v1, v6, v6}, Lorg/jf/dexlib2/analysis/InlineMethodResolver;->access$000(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/jf/dexlib2/iface/Method;

    move-result-object v7

    const/16 v8, 0x9

    aput-object v7, v2, v8

    const-string v7, "D"

    invoke-static {v10, v0, v1, v7, v7}, Lorg/jf/dexlib2/analysis/InlineMethodResolver;->access$000(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/jf/dexlib2/iface/Method;

    move-result-object v8

    const/16 v9, 0xa

    aput-object v8, v2, v9

    const-string v8, "min"

    invoke-static {v10, v0, v8, v4, v3}, Lorg/jf/dexlib2/analysis/InlineMethodResolver;->access$000(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/jf/dexlib2/iface/Method;

    move-result-object v9

    const/16 v11, 0xb

    aput-object v9, v2, v11

    const-string v9, "max"

    invoke-static {v10, v0, v9, v4, v3}, Lorg/jf/dexlib2/analysis/InlineMethodResolver;->access$000(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/jf/dexlib2/iface/Method;

    move-result-object v11

    const/16 v12, 0xc

    aput-object v11, v2, v12

    const-string v11, "sqrt"

    invoke-static {v10, v0, v11, v7, v7}, Lorg/jf/dexlib2/analysis/InlineMethodResolver;->access$000(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/jf/dexlib2/iface/Method;

    move-result-object v12

    const/16 v13, 0xd

    aput-object v12, v2, v13

    const-string v12, "cos"

    invoke-static {v10, v0, v12, v7, v7}, Lorg/jf/dexlib2/analysis/InlineMethodResolver;->access$000(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/jf/dexlib2/iface/Method;

    move-result-object v12

    const/16 v13, 0xe

    aput-object v12, v2, v13

    const-string v12, "sin"

    invoke-static {v10, v0, v12, v7, v7}, Lorg/jf/dexlib2/analysis/InlineMethodResolver;->access$000(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/jf/dexlib2/iface/Method;

    move-result-object v0

    const/16 v12, 0xf

    aput-object v0, v2, v12

    const-string v0, "floatToIntBits"

    const-string v12, "Ljava/lang/Float;"

    invoke-static {v10, v12, v0, v6, v3}, Lorg/jf/dexlib2/analysis/InlineMethodResolver;->access$000(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/jf/dexlib2/iface/Method;

    move-result-object v0

    const/16 v13, 0x10

    aput-object v0, v2, v13

    const-string v0, "floatToRawIntBits"

    invoke-static {v10, v12, v0, v6, v3}, Lorg/jf/dexlib2/analysis/InlineMethodResolver;->access$000(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/jf/dexlib2/iface/Method;

    move-result-object v0

    const/16 v13, 0x11

    aput-object v0, v2, v13

    const-string v0, "intBitsToFloat"

    invoke-static {v10, v12, v0, v3, v6}, Lorg/jf/dexlib2/analysis/InlineMethodResolver;->access$000(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/jf/dexlib2/iface/Method;

    move-result-object v0

    const/16 v12, 0x12

    aput-object v0, v2, v12

    const-string v0, "doubleToLongBits"

    const-string v12, "Ljava/lang/Double;"

    invoke-static {v10, v12, v0, v7, v5}, Lorg/jf/dexlib2/analysis/InlineMethodResolver;->access$000(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/jf/dexlib2/iface/Method;

    move-result-object v0

    const/16 v13, 0x13

    aput-object v0, v2, v13

    const-string v0, "doubleToRawLongBits"

    invoke-static {v10, v12, v0, v7, v5}, Lorg/jf/dexlib2/analysis/InlineMethodResolver;->access$000(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/jf/dexlib2/iface/Method;

    move-result-object v0

    const/16 v13, 0x14

    aput-object v0, v2, v13

    const-string v0, "longBitsToDouble"

    invoke-static {v10, v12, v0, v5, v7}, Lorg/jf/dexlib2/analysis/InlineMethodResolver;->access$000(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/jf/dexlib2/iface/Method;

    move-result-object v0

    const/16 v12, 0x15

    aput-object v0, v2, v12

    const-string v0, "Ljava/lang/StrictMath;"

    invoke-static {v10, v0, v1, v3, v3}, Lorg/jf/dexlib2/analysis/InlineMethodResolver;->access$000(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/jf/dexlib2/iface/Method;

    move-result-object v12

    const/16 v13, 0x16

    aput-object v12, v2, v13

    const/16 v12, 0x17

    invoke-static {v10, v0, v1, v5, v5}, Lorg/jf/dexlib2/analysis/InlineMethodResolver;->access$000(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/jf/dexlib2/iface/Method;

    move-result-object v5

    aput-object v5, v2, v12

    const/16 v5, 0x18

    invoke-static {v10, v0, v1, v6, v6}, Lorg/jf/dexlib2/analysis/InlineMethodResolver;->access$000(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/jf/dexlib2/iface/Method;

    move-result-object v6

    aput-object v6, v2, v5

    const/16 v5, 0x19

    invoke-static {v10, v0, v1, v7, v7}, Lorg/jf/dexlib2/analysis/InlineMethodResolver;->access$000(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/jf/dexlib2/iface/Method;

    move-result-object v1

    aput-object v1, v2, v5

    const/16 v1, 0x1a

    invoke-static {v10, v0, v8, v4, v3}, Lorg/jf/dexlib2/analysis/InlineMethodResolver;->access$000(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/jf/dexlib2/iface/Method;

    move-result-object v5

    aput-object v5, v2, v1

    const/16 v1, 0x1b

    invoke-static {v10, v0, v9, v4, v3}, Lorg/jf/dexlib2/analysis/InlineMethodResolver;->access$000(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/jf/dexlib2/iface/Method;

    move-result-object v3

    aput-object v3, v2, v1

    const/16 v1, 0x1c

    invoke-static {v10, v0, v11, v7, v7}, Lorg/jf/dexlib2/analysis/InlineMethodResolver;->access$000(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/jf/dexlib2/iface/Method;

    move-result-object v0

    aput-object v0, v2, v1

    iput-object v2, p0, Lorg/jf/dexlib2/analysis/InlineMethodResolver$InlineMethodResolver_version36;->inlineMethods:[Lorg/jf/dexlib2/iface/Method;

    return-void
.end method


# virtual methods
.method public resolveExecuteInline(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;)Lorg/jf/dexlib2/iface/Method;
    .locals 5

    iget-object p1, p1, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->instruction:Lorg/jf/dexlib2/iface/instruction/Instruction;

    check-cast p1, Lorg/jf/dexlib2/iface/instruction/InlineIndexInstruction;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/InlineIndexInstruction;->getInlineIndex()I

    move-result v0

    if-ltz v0, :cond_6

    iget-object v1, p0, Lorg/jf/dexlib2/analysis/InlineMethodResolver$InlineMethodResolver_version36;->inlineMethods:[Lorg/jf/dexlib2/iface/Method;

    array-length v2, v1

    if-ge v0, v2, :cond_6

    const/4 v2, 0x4

    const-string v3, "Could not determine the correct inline method to use"

    const/4 v4, 0x3

    if-ne v0, v2, :cond_2

    check-cast p1, Lorg/jf/dexlib2/iface/instruction/VariableRegisterInstruction;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/VariableRegisterInstruction;->getRegisterCount()I

    move-result p1

    const/4 v0, 0x2

    if-ne p1, v0, :cond_0

    iget-object p0, p0, Lorg/jf/dexlib2/analysis/InlineMethodResolver$InlineMethodResolver_version36;->indexOfIMethod:Lorg/jf/dexlib2/iface/Method;

    return-object p0

    :cond_0
    if-ne p1, v4, :cond_1

    iget-object p0, p0, Lorg/jf/dexlib2/analysis/InlineMethodResolver$InlineMethodResolver_version36;->fastIndexOfMethod:Lorg/jf/dexlib2/iface/Method;

    return-object p0

    :cond_1
    new-instance p0, Ljava/lang/RuntimeException;

    invoke-direct {p0, v3}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    const/4 v2, 0x5

    if-ne v0, v2, :cond_5

    check-cast p1, Lorg/jf/dexlib2/iface/instruction/VariableRegisterInstruction;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/VariableRegisterInstruction;->getRegisterCount()I

    move-result p1

    if-ne p1, v4, :cond_3

    iget-object p0, p0, Lorg/jf/dexlib2/analysis/InlineMethodResolver$InlineMethodResolver_version36;->indexOfIIMethod:Lorg/jf/dexlib2/iface/Method;

    return-object p0

    :cond_3
    const/4 v0, 0x1

    if-ne p1, v0, :cond_4

    iget-object p0, p0, Lorg/jf/dexlib2/analysis/InlineMethodResolver$InlineMethodResolver_version36;->isEmptyMethod:Lorg/jf/dexlib2/iface/Method;

    return-object p0

    :cond_4
    new-instance p0, Ljava/lang/RuntimeException;

    invoke-direct {p0, v3}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_5
    aget-object p0, v1, v0

    return-object p0

    :cond_6
    new-instance p0, Ljava/lang/RuntimeException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "Invalid method index: "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
