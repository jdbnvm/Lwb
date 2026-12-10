.class Lorg/jf/dexlib2/analysis/AnalyzedInstruction$PredecessorOverrideKey;
.super Ljava/lang/Object;
.source "AnalyzedInstruction.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jf/dexlib2/analysis/AnalyzedInstruction;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "PredecessorOverrideKey"
.end annotation


# instance fields
.field public final analyzedInstruction:Lorg/jf/dexlib2/analysis/AnalyzedInstruction;

.field public final registerNumber:I


# direct methods
.method public constructor <init>(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;I)V
    .locals 0

    .line 649
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 650
    iput-object p1, p0, Lorg/jf/dexlib2/analysis/AnalyzedInstruction$PredecessorOverrideKey;->analyzedInstruction:Lorg/jf/dexlib2/analysis/AnalyzedInstruction;

    .line 651
    iput p2, p0, Lorg/jf/dexlib2/analysis/AnalyzedInstruction$PredecessorOverrideKey;->registerNumber:I

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_1

    .line 656
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-ne v2, v3, :cond_1

    .line 657
    check-cast p1, Lorg/jf/dexlib2/analysis/AnalyzedInstruction$PredecessorOverrideKey;

    .line 658
    iget v2, p0, Lorg/jf/dexlib2/analysis/AnalyzedInstruction$PredecessorOverrideKey;->registerNumber:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget v3, p1, Lorg/jf/dexlib2/analysis/AnalyzedInstruction$PredecessorOverrideKey;->registerNumber:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    iget-object p0, p0, Lorg/jf/dexlib2/analysis/AnalyzedInstruction$PredecessorOverrideKey;->analyzedInstruction:Lorg/jf/dexlib2/analysis/AnalyzedInstruction;

    iget-object p1, p1, Lorg/jf/dexlib2/analysis/AnalyzedInstruction$PredecessorOverrideKey;->analyzedInstruction:Lorg/jf/dexlib2/analysis/AnalyzedInstruction;

    .line 659
    invoke-static {p0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    return v0

    :cond_1
    return v1
.end method

.method public hashCode()I
    .locals 1

    .line 663
    iget-object v0, p0, Lorg/jf/dexlib2/analysis/AnalyzedInstruction$PredecessorOverrideKey;->analyzedInstruction:Lorg/jf/dexlib2/analysis/AnalyzedInstruction;

    iget p0, p0, Lorg/jf/dexlib2/analysis/AnalyzedInstruction$PredecessorOverrideKey;->registerNumber:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method
