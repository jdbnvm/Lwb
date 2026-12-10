.class public interface abstract Lcom/reandroid/dex/program/ReferenceLabelSet;
.super Ljava/lang/Object;
.source "ReferenceLabelSet.java"


# direct methods
.method public static append(Lcom/reandroid/dex/program/ReferenceLabelSet;Ljava/lang/String;Ljava/lang/StringBuilder;)V
    .locals 5

    .line 44
    invoke-interface {p0}, Lcom/reandroid/dex/program/ReferenceLabelSet;->hasReferenceLabels()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 45
    invoke-interface {p0}, Lcom/reandroid/dex/program/ReferenceLabelSet;->getReferenceLabels()Ljava/util/Iterator;

    move-result-object p0

    .line 46
    sget-object v0, Lcom/reandroid/dex/program/InstructionLabel;->LABEL_COMPARATOR:Ljava/util/Comparator;

    const/4 v1, 0x0

    .line 48
    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/16 v3, 0xa

    if-eqz v2, :cond_2

    .line 49
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/program/InstructionLabel;

    if-eqz v1, :cond_1

    .line 50
    invoke-interface {v0, v1, v2}, Ljava/util/Comparator;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v4

    if-eqz v4, :cond_0

    .line 53
    :cond_1
    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 54
    invoke-interface {v2}, Lcom/reandroid/dex/program/InstructionLabel;->getLabelName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 55
    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-object v1, v2

    goto :goto_0

    :cond_2
    if-eqz v1, :cond_3

    .line 58
    invoke-interface {v1}, Lcom/reandroid/dex/program/InstructionLabel;->getLabelType()Lcom/reandroid/dex/program/InstructionLabelType;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/program/InstructionLabelType;->isHandler()Z

    move-result p0

    if-eqz p0, :cond_3

    .line 59
    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_3
    return-void
.end method

.method public static append(Lcom/reandroid/dex/program/ReferenceLabelSet;Ljava/lang/StringBuilder;)V
    .locals 1

    .line 41
    const-string v0, "    "

    invoke-static {p0, v0, p1}, Lcom/reandroid/dex/program/ReferenceLabelSet;->append(Lcom/reandroid/dex/program/ReferenceLabelSet;Ljava/lang/String;Ljava/lang/StringBuilder;)V

    return-void
.end method

.method public static toStringLabels(Lcom/reandroid/dex/program/ReferenceLabelSet;)Ljava/lang/String;
    .locals 1

    .line 30
    const-string v0, "    "

    invoke-static {p0, v0}, Lcom/reandroid/dex/program/ReferenceLabelSet;->toStringLabels(Lcom/reandroid/dex/program/ReferenceLabelSet;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static toStringLabels(Lcom/reandroid/dex/program/ReferenceLabelSet;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 33
    invoke-interface {p0}, Lcom/reandroid/dex/program/ReferenceLabelSet;->hasReferenceLabels()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 34
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 35
    invoke-static {p0, p1, v0}, Lcom/reandroid/dex/program/ReferenceLabelSet;->append(Lcom/reandroid/dex/program/ReferenceLabelSet;Ljava/lang/String;Ljava/lang/StringBuilder;)V

    .line 36
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 38
    :cond_0
    const-string p0, ""

    return-object p0
.end method


# virtual methods
.method public abstract addReferenceLabel(Lcom/reandroid/dex/program/InstructionLabel;)V
.end method

.method public abstract clearReferenceLabels()V
.end method

.method public abstract getReferenceLabels()Ljava/util/Iterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "+",
            "Lcom/reandroid/dex/program/InstructionLabel;",
            ">;"
        }
    .end annotation
.end method

.method public abstract hasReferenceLabels()Z
.end method

.method public abstract removeReferenceLabel(Lcom/reandroid/dex/program/InstructionLabel;)V
.end method
