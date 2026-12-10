.class public Lorg/jf/smali/OdexedInstructionException;
.super Lorg/antlr/runtime/RecognitionException;
.source "OdexedInstructionException.java"


# instance fields
.field private odexedInstruction:Ljava/lang/String;


# direct methods
.method constructor <init>(Lorg/antlr/runtime/IntStream;Ljava/lang/String;)V
    .locals 0

    .line 38
    invoke-direct {p0, p1}, Lorg/antlr/runtime/RecognitionException;-><init>(Lorg/antlr/runtime/IntStream;)V

    .line 39
    iput-object p2, p0, Lorg/jf/smali/OdexedInstructionException;->odexedInstruction:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getMessage()Ljava/lang/String;
    .locals 1

    .line 43
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p0, p0, Lorg/jf/smali/OdexedInstructionException;->odexedInstruction:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " is an odexed instruction. You cannot reassemble a disassembled odex file unless it has been deodexed."

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
