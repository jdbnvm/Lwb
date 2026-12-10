.class public Lcom/reandroid/dex/common/Register;
.super Ljava/lang/Object;
.source "Register.java"

# interfaces
.implements Lcom/reandroid/dex/smali/SmaliFormat;
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/reandroid/dex/smali/SmaliFormat;",
        "Ljava/lang/Comparable<",
        "Lcom/reandroid/dex/common/Register;",
        ">;"
    }
.end annotation


# instance fields
.field private final number:I

.field private final parameter:Z

.field private final registersTable:Lcom/reandroid/dex/common/RegistersTable;


# direct methods
.method public constructor <init>(IZ)V
    .locals 1

    const/4 v0, 0x0

    .line 36
    invoke-direct {p0, p1, p2, v0}, Lcom/reandroid/dex/common/Register;-><init>(IZLcom/reandroid/dex/common/RegistersTable;)V

    return-void
.end method

.method public constructor <init>(IZLcom/reandroid/dex/common/RegistersTable;)V
    .locals 0

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    iput p1, p0, Lcom/reandroid/dex/common/Register;->number:I

    .line 32
    iput-boolean p2, p0, Lcom/reandroid/dex/common/Register;->parameter:Z

    .line 33
    iput-object p3, p0, Lcom/reandroid/dex/common/Register;->registersTable:Lcom/reandroid/dex/common/RegistersTable;

    return-void
.end method


# virtual methods
.method public append(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 70
    invoke-virtual {p0}, Lcom/reandroid/dex/common/Register;->getSymbol()C

    move-result v0

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(C)Lcom/reandroid/dex/smali/SmaliWriter;

    .line 71
    invoke-virtual {p0}, Lcom/reandroid/dex/common/Register;->getNumber()I

    move-result p0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendInteger(I)V

    return-void
.end method

.method public compareTo(Lcom/reandroid/dex/common/Register;)I
    .locals 0

    .line 76
    invoke-virtual {p0}, Lcom/reandroid/dex/common/Register;->getValue()I

    move-result p0

    invoke-virtual {p1}, Lcom/reandroid/dex/common/Register;->getValue()I

    move-result p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/CompareUtil;->compare(II)I

    move-result p0

    return p0
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 24
    check-cast p1, Lcom/reandroid/dex/common/Register;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/common/Register;->compareTo(Lcom/reandroid/dex/common/Register;)I

    move-result p0

    return p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    .line 83
    :cond_0
    instance-of v1, p1, Lcom/reandroid/dex/common/Register;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    .line 86
    :cond_1
    check-cast p1, Lcom/reandroid/dex/common/Register;

    .line 87
    invoke-virtual {p0}, Lcom/reandroid/dex/common/Register;->getNumber()I

    move-result v1

    invoke-virtual {p1}, Lcom/reandroid/dex/common/Register;->getNumber()I

    move-result v3

    if-ne v1, v3, :cond_2

    invoke-virtual {p0}, Lcom/reandroid/dex/common/Register;->isParameter()Z

    move-result p0

    invoke-virtual {p1}, Lcom/reandroid/dex/common/Register;->isParameter()Z

    move-result p1

    if-ne p0, p1, :cond_2

    return v0

    :cond_2
    return v2
.end method

.method public getNumber()I
    .locals 0

    .line 40
    iget p0, p0, Lcom/reandroid/dex/common/Register;->number:I

    return p0
.end method

.method public getRegistersTable()Lcom/reandroid/dex/common/RegistersTable;
    .locals 0

    .line 47
    iget-object p0, p0, Lcom/reandroid/dex/common/Register;->registersTable:Lcom/reandroid/dex/common/RegistersTable;

    return-object p0
.end method

.method public getSymbol()C
    .locals 0

    .line 62
    invoke-virtual {p0}, Lcom/reandroid/dex/common/Register;->isParameter()Z

    move-result p0

    if-eqz p0, :cond_0

    const/16 p0, 0x70

    return p0

    :cond_0
    const/16 p0, 0x76

    return p0
.end method

.method public getValue()I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/NullPointerException;
        }
    .end annotation

    .line 50
    invoke-virtual {p0}, Lcom/reandroid/dex/common/Register;->getRegistersTable()Lcom/reandroid/dex/common/RegistersTable;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 54
    invoke-interface {v0, p0}, Lcom/reandroid/dex/common/RegistersTable;->getRegisterValue(Lcom/reandroid/dex/common/Register;)I

    move-result v1

    .line 55
    invoke-virtual {p0}, Lcom/reandroid/dex/common/Register;->isParameter()Z

    move-result p0

    if-nez p0, :cond_0

    add-int/lit8 p0, v1, 0x1

    .line 56
    invoke-interface {v0, p0}, Lcom/reandroid/dex/common/RegistersTable;->ensureLocalRegistersCount(I)Z

    :cond_0
    return v1

    .line 52
    :cond_1
    new-instance v0, Ljava/lang/NullPointerException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Missing register table for: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/common/Register;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public hashCode()I
    .locals 2

    .line 93
    invoke-virtual {p0}, Lcom/reandroid/dex/common/Register;->isParameter()Z

    move-result v0

    const/16 v1, 0x1f

    if-eqz v0, :cond_0

    const/16 v0, 0x20

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    mul-int/2addr v0, v1

    .line 96
    invoke-virtual {p0}, Lcom/reandroid/dex/common/Register;->getNumber()I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public isParameter()Z
    .locals 0

    .line 43
    iget-boolean p0, p0, Lcom/reandroid/dex/common/Register;->parameter:Z

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 102
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/dex/common/Register;->getSymbol()C

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/common/Register;->getNumber()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
