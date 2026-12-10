.class public Lorg/jf/dexlib2/util/InstructionOffsetMap$InvalidInstructionIndex;
.super Lorg/jf/util/ExceptionWithContext;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jf/dexlib2/util/InstructionOffsetMap;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "InvalidInstructionIndex"
.end annotation


# instance fields
.field private final instructionIndex:I


# direct methods
.method public constructor <init>(I)V
    .locals 2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "Instruction index out of bounds: %d"

    invoke-direct {p0, v1, v0}, Lorg/jf/util/ExceptionWithContext;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    iput p1, p0, Lorg/jf/dexlib2/util/InstructionOffsetMap$InvalidInstructionIndex;->instructionIndex:I

    return-void
.end method


# virtual methods
.method public getInstructionIndex()I
    .locals 0

    iget p0, p0, Lorg/jf/dexlib2/util/InstructionOffsetMap$InvalidInstructionIndex;->instructionIndex:I

    return p0
.end method
