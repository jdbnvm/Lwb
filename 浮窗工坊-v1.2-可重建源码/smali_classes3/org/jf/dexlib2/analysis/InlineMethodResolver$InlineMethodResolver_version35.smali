.class Lorg/jf/dexlib2/analysis/InlineMethodResolver$InlineMethodResolver_version35;
.super Lorg/jf/dexlib2/analysis/InlineMethodResolver;
.source "InlineMethodResolver.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jf/dexlib2/analysis/InlineMethodResolver;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "InlineMethodResolver_version35"
.end annotation


# instance fields
.field private final inlineMethods:[Lorg/jf/dexlib2/iface/Method;


# direct methods
.method public constructor <init>()V
    .locals 9

    .line 81
    invoke-direct {p0}, Lorg/jf/dexlib2/analysis/InlineMethodResolver;-><init>()V

    const/16 v0, 0xe

    .line 82
    new-array v0, v0, [Lorg/jf/dexlib2/iface/Method;

    const-string v1, "V"

    const/16 v2, 0x8

    .line 83
    const-string v3, "Lorg/apache/harmony/dalvik/NativeTestTarget;"

    const-string v4, "emptyInlineMethod"

    const-string v5, ""

    invoke-static {v2, v3, v4, v5, v1}, Lorg/jf/dexlib2/analysis/InlineMethodResolver;->access$000(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/jf/dexlib2/iface/Method;

    move-result-object v1

    const/4 v3, 0x0

    aput-object v1, v0, v3

    const-string v1, "C"

    const/4 v3, 0x1

    .line 84
    const-string v4, "Ljava/lang/String;"

    const-string v6, "charAt"

    const-string v7, "I"

    invoke-static {v3, v4, v6, v7, v1}, Lorg/jf/dexlib2/analysis/InlineMethodResolver;->access$000(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/jf/dexlib2/iface/Method;

    move-result-object v1

    aput-object v1, v0, v3

    const-string v1, "compareTo"

    .line 85
    invoke-static {v3, v4, v1, v4, v7}, Lorg/jf/dexlib2/analysis/InlineMethodResolver;->access$000(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/jf/dexlib2/iface/Method;

    move-result-object v1

    const/4 v6, 0x2

    aput-object v1, v0, v6

    const-string v1, "Ljava/lang/Object;"

    const-string v6, "Z"

    .line 86
    const-string v8, "equals"

    invoke-static {v3, v4, v8, v1, v6}, Lorg/jf/dexlib2/analysis/InlineMethodResolver;->access$000(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/jf/dexlib2/iface/Method;

    move-result-object v1

    const/4 v6, 0x3

    aput-object v1, v0, v6

    const-string v1, "length"

    .line 87
    invoke-static {v3, v4, v1, v5, v7}, Lorg/jf/dexlib2/analysis/InlineMethodResolver;->access$000(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/jf/dexlib2/iface/Method;

    move-result-object v1

    const/4 v3, 0x4

    aput-object v1, v0, v3

    .line 88
    const-string v1, "Ljava/lang/Math;"

    const-string v3, "abs"

    invoke-static {v2, v1, v3, v7, v7}, Lorg/jf/dexlib2/analysis/InlineMethodResolver;->access$000(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/jf/dexlib2/iface/Method;

    move-result-object v4

    const/4 v5, 0x5

    aput-object v4, v0, v5

    const-string v4, "J"

    .line 89
    invoke-static {v2, v1, v3, v4, v4}, Lorg/jf/dexlib2/analysis/InlineMethodResolver;->access$000(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/jf/dexlib2/iface/Method;

    move-result-object v4

    const/4 v5, 0x6

    aput-object v4, v0, v5

    const-string v4, "F"

    .line 90
    invoke-static {v2, v1, v3, v4, v4}, Lorg/jf/dexlib2/analysis/InlineMethodResolver;->access$000(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/jf/dexlib2/iface/Method;

    move-result-object v4

    const/4 v5, 0x7

    aput-object v4, v0, v5

    .line 91
    const-string v4, "D"

    invoke-static {v2, v1, v3, v4, v4}, Lorg/jf/dexlib2/analysis/InlineMethodResolver;->access$000(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/jf/dexlib2/iface/Method;

    move-result-object v3

    aput-object v3, v0, v2

    .line 92
    const-string v3, "min"

    const-string v5, "II"

    invoke-static {v2, v1, v3, v5, v7}, Lorg/jf/dexlib2/analysis/InlineMethodResolver;->access$000(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/jf/dexlib2/iface/Method;

    move-result-object v3

    const/16 v6, 0x9

    aput-object v3, v0, v6

    const-string v3, "max"

    .line 93
    invoke-static {v2, v1, v3, v5, v7}, Lorg/jf/dexlib2/analysis/InlineMethodResolver;->access$000(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/jf/dexlib2/iface/Method;

    move-result-object v3

    const/16 v5, 0xa

    aput-object v3, v0, v5

    const-string v3, "sqrt"

    .line 94
    invoke-static {v2, v1, v3, v4, v4}, Lorg/jf/dexlib2/analysis/InlineMethodResolver;->access$000(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/jf/dexlib2/iface/Method;

    move-result-object v3

    const/16 v5, 0xb

    aput-object v3, v0, v5

    const-string v3, "cos"

    .line 95
    invoke-static {v2, v1, v3, v4, v4}, Lorg/jf/dexlib2/analysis/InlineMethodResolver;->access$000(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/jf/dexlib2/iface/Method;

    move-result-object v3

    const/16 v5, 0xc

    aput-object v3, v0, v5

    const-string v3, "sin"

    .line 96
    invoke-static {v2, v1, v3, v4, v4}, Lorg/jf/dexlib2/analysis/InlineMethodResolver;->access$000(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/jf/dexlib2/iface/Method;

    move-result-object v1

    const/16 v2, 0xd

    aput-object v1, v0, v2

    iput-object v0, p0, Lorg/jf/dexlib2/analysis/InlineMethodResolver$InlineMethodResolver_version35;->inlineMethods:[Lorg/jf/dexlib2/iface/Method;

    return-void
.end method


# virtual methods
.method public resolveExecuteInline(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;)Lorg/jf/dexlib2/iface/Method;
    .locals 2

    .line 103
    iget-object p1, p1, Lorg/jf/dexlib2/analysis/AnalyzedInstruction;->instruction:Lorg/jf/dexlib2/iface/instruction/Instruction;

    check-cast p1, Lorg/jf/dexlib2/iface/instruction/InlineIndexInstruction;

    .line 104
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/InlineIndexInstruction;->getInlineIndex()I

    move-result p1

    if-ltz p1, :cond_0

    .line 106
    iget-object p0, p0, Lorg/jf/dexlib2/analysis/InlineMethodResolver$InlineMethodResolver_version35;->inlineMethods:[Lorg/jf/dexlib2/iface/Method;

    array-length v0, p0

    if-ge p1, v0, :cond_0

    .line 109
    aget-object p0, p0, p1

    return-object p0

    .line 107
    :cond_0
    new-instance p0, Ljava/lang/RuntimeException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid inline index: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
