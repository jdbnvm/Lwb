.class public Lorg/antlr/runtime/MismatchedNotSetException;
.super Lorg/antlr/runtime/MismatchedSetException;
.source "MismatchedNotSetException.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 32
    invoke-direct {p0}, Lorg/antlr/runtime/MismatchedSetException;-><init>()V

    return-void
.end method

.method public constructor <init>(Lorg/antlr/runtime/BitSet;Lorg/antlr/runtime/IntStream;)V
    .locals 0

    .line 35
    invoke-direct {p0, p1, p2}, Lorg/antlr/runtime/MismatchedSetException;-><init>(Lorg/antlr/runtime/BitSet;Lorg/antlr/runtime/IntStream;)V

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 2

    .line 40
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "MismatchedNotSetException("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lorg/antlr/runtime/MismatchedNotSetException;->getUnexpectedType()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "!="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object p0, p0, Lorg/antlr/runtime/MismatchedNotSetException;->expecting:Lorg/antlr/runtime/BitSet;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ")"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
