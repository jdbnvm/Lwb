.class public interface abstract Lcom/reandroid/dex/program/DebugLineNumber;
.super Ljava/lang/Object;
.source "DebugLineNumber.java"

# interfaces
.implements Lcom/reandroid/dex/debug/DebugElement;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/reandroid/dex/program/DebugLineNumber$ImmutableLineNumber;
    }
.end annotation


# direct methods
.method public static equalsDebugLineNumber(Lcom/reandroid/dex/program/DebugLineNumber;Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    .line 43
    :cond_0
    instance-of v1, p1, Lcom/reandroid/dex/program/DebugLineNumber;

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    if-eqz p0, :cond_1

    .line 46
    check-cast p1, Lcom/reandroid/dex/program/DebugLineNumber;

    .line 47
    invoke-interface {p0}, Lcom/reandroid/dex/program/DebugLineNumber;->getLineNumber()I

    move-result v1

    invoke-interface {p1}, Lcom/reandroid/dex/program/DebugLineNumber;->getLineNumber()I

    move-result v3

    if-ne v1, v3, :cond_1

    .line 48
    invoke-interface {p0}, Lcom/reandroid/dex/program/DebugLineNumber;->getTargetAddress()I

    move-result p0

    invoke-interface {p1}, Lcom/reandroid/dex/program/DebugLineNumber;->getTargetAddress()I

    move-result p1

    if-ne p0, p1, :cond_1

    return v0

    :cond_1
    return v2
.end method

.method public static formatToString(Lcom/reandroid/dex/program/DebugLineNumber;)Ljava/lang/String;
    .locals 2

    if-nez p0, :cond_0

    .line 35
    const-string p0, "# null line number"

    return-object p0

    .line 37
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, ".line "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {p0}, Lcom/reandroid/dex/program/DebugLineNumber;->getLineNumber()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static hashCodeOfDebugLineNumber(Lcom/reandroid/dex/program/DebugLineNumber;)I
    .locals 1

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 54
    :cond_0
    invoke-interface {p0}, Lcom/reandroid/dex/program/DebugLineNumber;->getLineNumber()I

    move-result v0

    add-int/lit8 v0, v0, 0x1f

    mul-int/lit8 v0, v0, 0x1f

    invoke-interface {p0}, Lcom/reandroid/dex/program/DebugLineNumber;->getTargetAddress()I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public static immutableOf(II)Lcom/reandroid/dex/program/DebugLineNumber;
    .locals 1

    .line 25
    new-instance v0, Lcom/reandroid/dex/program/DebugLineNumber$ImmutableLineNumber;

    invoke-direct {v0, p0, p1}, Lcom/reandroid/dex/program/DebugLineNumber$ImmutableLineNumber;-><init>(II)V

    return-object v0
.end method

.method public static immutableOf(Lcom/reandroid/dex/program/DebugLineNumber;)Lcom/reandroid/dex/program/DebugLineNumber;
    .locals 2

    .line 28
    instance-of v0, p0, Lcom/reandroid/dex/program/DebugLineNumber$ImmutableLineNumber;

    if-eqz v0, :cond_0

    return-object p0

    .line 31
    :cond_0
    new-instance v0, Lcom/reandroid/dex/program/DebugLineNumber$ImmutableLineNumber;

    invoke-interface {p0}, Lcom/reandroid/dex/program/DebugLineNumber;->getLineNumber()I

    move-result v1

    invoke-interface {p0}, Lcom/reandroid/dex/program/DebugLineNumber;->getTargetAddress()I

    move-result p0

    invoke-direct {v0, v1, p0}, Lcom/reandroid/dex/program/DebugLineNumber$ImmutableLineNumber;-><init>(II)V

    return-object v0
.end method


# virtual methods
.method public abstract getLineNumber()I
.end method
