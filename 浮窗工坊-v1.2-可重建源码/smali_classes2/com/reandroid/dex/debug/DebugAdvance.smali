.class public abstract Lcom/reandroid/dex/debug/DebugAdvance;
.super Lcom/reandroid/dex/debug/DebugElementBlock;
.source "DebugAdvance.java"


# instance fields
.field private final advance:Lcom/reandroid/dex/base/Le128;


# direct methods
.method constructor <init>(Lcom/reandroid/dex/debug/DebugElementType;Lcom/reandroid/dex/base/Le128;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/debug/DebugElementType<",
            "*>;",
            "Lcom/reandroid/dex/base/Le128;",
            ")V"
        }
    .end annotation

    const/4 v0, 0x1

    .line 28
    invoke-direct {p0, v0, p1}, Lcom/reandroid/dex/debug/DebugElementBlock;-><init>(ILcom/reandroid/dex/debug/DebugElementType;)V

    .line 29
    iput-object p2, p0, Lcom/reandroid/dex/debug/DebugAdvance;->advance:Lcom/reandroid/dex/base/Le128;

    .line 30
    invoke-virtual {p0, v0, p2}, Lcom/reandroid/dex/debug/DebugAdvance;->addChild(ILcom/reandroid/arsc/base/Block;)V

    return-void
.end method


# virtual methods
.method public appendLabelName(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_1

    .line 63
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-ne v2, v3, :cond_1

    .line 66
    check-cast p1, Lcom/reandroid/dex/debug/DebugAdvance;

    .line 67
    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugAdvance;->getFlag()I

    move-result v2

    invoke-virtual {p1}, Lcom/reandroid/dex/debug/DebugAdvance;->getFlag()I

    move-result v3

    if-ne v2, v3, :cond_1

    iget-object p0, p0, Lcom/reandroid/dex/debug/DebugAdvance;->advance:Lcom/reandroid/dex/base/Le128;

    .line 68
    invoke-virtual {p0}, Lcom/reandroid/dex/base/Le128;->get()I

    move-result p0

    iget-object p1, p1, Lcom/reandroid/dex/debug/DebugAdvance;->advance:Lcom/reandroid/dex/base/Le128;

    invoke-virtual {p1}, Lcom/reandroid/dex/base/Le128;->get()I

    move-result p1

    if-ne p0, p1, :cond_1

    return v0

    :cond_1
    return v1
.end method

.method public getAdvance()I
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/reandroid/dex/debug/DebugAdvance;->advance:Lcom/reandroid/dex/base/Le128;

    invoke-virtual {p0}, Lcom/reandroid/dex/base/Le128;->get()I

    move-result p0

    return p0
.end method

.method public hashCode()I
    .locals 1

    .line 72
    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugAdvance;->getFlag()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    .line 73
    iget-object p0, p0, Lcom/reandroid/dex/debug/DebugAdvance;->advance:Lcom/reandroid/dex/base/Le128;

    invoke-virtual {p0}, Lcom/reandroid/dex/base/Le128;->get()I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public isValid()Z
    .locals 1

    .line 40
    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugAdvance;->isRemoved()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugAdvance;->getAdvance()I

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isVisible()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public merge(Lcom/reandroid/dex/debug/DebugElementBlock;)V
    .locals 0

    .line 53
    invoke-super {p0, p1}, Lcom/reandroid/dex/debug/DebugElementBlock;->merge(Lcom/reandroid/dex/debug/DebugElementBlock;)V

    .line 54
    check-cast p1, Lcom/reandroid/dex/debug/DebugAdvance;

    .line 55
    iget-object p0, p0, Lcom/reandroid/dex/debug/DebugAdvance;->advance:Lcom/reandroid/dex/base/Le128;

    iget-object p1, p1, Lcom/reandroid/dex/debug/DebugAdvance;->advance:Lcom/reandroid/dex/base/Le128;

    invoke-virtual {p1}, Lcom/reandroid/dex/base/Le128;->get()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/base/Le128;->set(I)V

    return-void
.end method

.method public setAdvance(I)V
    .locals 0

    .line 36
    iget-object p0, p0, Lcom/reandroid/dex/debug/DebugAdvance;->advance:Lcom/reandroid/dex/base/Le128;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/base/Le128;->set(I)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 78
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "advance="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/reandroid/dex/debug/DebugAdvance;->advance:Lcom/reandroid/dex/base/Le128;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
