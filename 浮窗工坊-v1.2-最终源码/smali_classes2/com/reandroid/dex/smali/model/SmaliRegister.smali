.class public Lcom/reandroid/dex/smali/model/SmaliRegister;
.super Lcom/reandroid/dex/smali/model/Smali;
.source "SmaliRegister.java"


# instance fields
.field private number:I

.field private parameter:Z


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 33
    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/Smali;-><init>()V

    return-void
.end method

.method private validate(Lcom/reandroid/dex/smali/SmaliReader;I)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 77
    const-class v0, Lcom/reandroid/dex/smali/model/SmaliRegisterSet;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/model/SmaliRegister;->getParentInstance(Ljava/lang/Class;)Lcom/reandroid/dex/smali/model/Smali;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/smali/model/SmaliRegisterSet;

    if-eqz v0, :cond_4

    .line 81
    invoke-virtual {v0}, Lcom/reandroid/dex/smali/model/SmaliRegisterSet;->getRegistersTable()Lcom/reandroid/dex/common/RegistersTable;

    move-result-object v1

    if-eqz v1, :cond_4

    .line 85
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliRegister;->getNumber()I

    move-result v2

    if-ltz v2, :cond_9

    const v3, 0xffff

    .line 90
    const-string v4, " Register "

    if-gt v2, v3, :cond_8

    .line 94
    invoke-interface {v1}, Lcom/reandroid/dex/common/RegistersTable;->getRegistersCount()I

    move-result v3

    .line 95
    invoke-interface {v1}, Lcom/reandroid/dex/common/RegistersTable;->getLocalRegistersCount()I

    move-result v1

    .line 96
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliRegister;->isParameter()Z

    move-result v5

    if-eqz v5, :cond_0

    add-int/2addr v2, v1

    .line 101
    :cond_0
    const-string v6, ") is out of bounds (check .local/.registers definition)"

    const-string v7, "(r"

    if-ge v2, v3, :cond_7

    if-ge v2, v1, :cond_1

    if-eqz v5, :cond_2

    .line 107
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p2}, Lcom/reandroid/dex/smali/SmaliReader;->getOrigin(I)Lcom/reandroid/common/Origin;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 108
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliRegister;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ") is NOT parameter (p) (check .locals definition)"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    if-eqz v5, :cond_6

    .line 116
    :cond_2
    invoke-virtual {v0}, Lcom/reandroid/dex/smali/model/SmaliRegisterSet;->getFormat()Lcom/reandroid/dex/common/RegisterFormat;

    move-result-object v1

    .line 117
    invoke-virtual {v0, p0}, Lcom/reandroid/dex/smali/model/SmaliRegisterSet;->indexOfIdentity(Lcom/reandroid/dex/smali/model/Smali;)I

    move-result v0

    .line 118
    invoke-virtual {v1}, Lcom/reandroid/dex/common/RegisterFormat;->isOut()Z

    move-result v4

    if-eqz v4, :cond_3

    const/4 v4, 0x4

    if-le v0, v4, :cond_3

    .line 119
    new-instance p0, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p2}, Lcom/reandroid/dex/smali/SmaliReader;->getOrigin(I)Lcom/reandroid/common/Origin;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " A list of registers can only have a maximum of 5 registers. Use the <op>/range alternate opcode instead."

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 123
    :cond_3
    invoke-virtual {v1, v0}, Lcom/reandroid/dex/common/RegisterFormat;->limit(I)I

    move-result v4

    if-gt v2, v4, :cond_5

    .line 129
    invoke-virtual {v1, v0}, Lcom/reandroid/dex/common/RegisterFormat;->isWide(I)Z

    move-result v0

    if-eqz v0, :cond_4

    add-int/lit8 v0, v2, 0x1

    if-lt v0, v3, :cond_4

    .line 132
    new-instance v1, Ljava/io/IOException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p2}, Lcom/reandroid/dex/smali/SmaliReader;->getOrigin(I)Lcom/reandroid/common/Origin;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " Wide high register "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 133
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliRegister;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ", r"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_4
    return-void

    .line 125
    :cond_5
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p2}, Lcom/reandroid/dex/smali/SmaliReader;->getOrigin(I)Lcom/reandroid/common/Origin;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " Invalid register: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 126
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliRegister;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ". Must be between v0 and v"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ", inclusive."

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 112
    :cond_6
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p2}, Lcom/reandroid/dex/smali/SmaliReader;->getOrigin(I)Lcom/reandroid/common/Origin;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 113
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliRegister;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ") is NOT local register (v) (check .locals definition)"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 102
    :cond_7
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p2}, Lcom/reandroid/dex/smali/SmaliReader;->getOrigin(I)Lcom/reandroid/common/Origin;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 103
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliRegister;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 91
    :cond_8
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p2}, Lcom/reandroid/dex/smali/SmaliReader;->getOrigin(I)Lcom/reandroid/common/Origin;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 92
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliRegister;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " out of range"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 87
    :cond_9
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p2}, Lcom/reandroid/dex/smali/SmaliReader;->getOrigin(I)Lcom/reandroid/common/Origin;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " Negative register "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 88
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliRegister;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public append(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 57
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliRegister;->isParameter()Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x70

    .line 58
    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(C)Lcom/reandroid/dex/smali/SmaliWriter;

    goto :goto_0

    :cond_0
    const/16 v0, 0x76

    .line 60
    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(C)Lcom/reandroid/dex/smali/SmaliWriter;

    .line 62
    :goto_0
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliRegister;->getNumber()I

    move-result p0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendInteger(I)V

    return-void
.end method

.method public getNumber()I
    .locals 0

    .line 49
    iget p0, p0, Lcom/reandroid/dex/smali/model/SmaliRegister;->number:I

    return p0
.end method

.method public isParameter()Z
    .locals 0

    .line 43
    iget-boolean p0, p0, Lcom/reandroid/dex/smali/model/SmaliRegister;->parameter:Z

    return p0
.end method

.method public parse(Lcom/reandroid/dex/smali/SmaliReader;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 67
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipSpaces()Z

    .line 68
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->position()I

    move-result v0

    const/16 v1, 0x76

    const/16 v2, 0x70

    .line 69
    invoke-static {p1, v1, v2}, Lcom/reandroid/dex/smali/SmaliParseException;->expect(Lcom/reandroid/dex/smali/SmaliReader;CC)C

    move-result v1

    if-ne v1, v2, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 70
    :goto_0
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/smali/model/SmaliRegister;->setParameter(Z)V

    .line 71
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->readInteger()I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/smali/model/SmaliRegister;->setNumber(I)V

    .line 72
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->isValidateRegisters()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 73
    invoke-direct {p0, p1, v0}, Lcom/reandroid/dex/smali/model/SmaliRegister;->validate(Lcom/reandroid/dex/smali/SmaliReader;I)V

    :cond_1
    return-void
.end method

.method public setNumber(I)V
    .locals 0

    .line 52
    iput p1, p0, Lcom/reandroid/dex/smali/model/SmaliRegister;->number:I

    return-void
.end method

.method public setParameter(Z)V
    .locals 0

    .line 46
    iput-boolean p1, p0, Lcom/reandroid/dex/smali/model/SmaliRegister;->parameter:Z

    return-void
.end method

.method public toRegister()Lcom/reandroid/dex/common/Register;
    .locals 1

    const/4 v0, 0x0

    .line 37
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/model/SmaliRegister;->toRegister(Lcom/reandroid/dex/common/RegistersTable;)Lcom/reandroid/dex/common/Register;

    move-result-object p0

    return-object p0
.end method

.method public toRegister(Lcom/reandroid/dex/common/RegistersTable;)Lcom/reandroid/dex/common/Register;
    .locals 2

    .line 40
    new-instance v0, Lcom/reandroid/dex/common/Register;

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliRegister;->getNumber()I

    move-result v1

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliRegister;->isParameter()Z

    move-result p0

    invoke-direct {v0, v1, p0, p1}, Lcom/reandroid/dex/common/Register;-><init>(IZLcom/reandroid/dex/common/RegistersTable;)V

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 141
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliRegister;->isParameter()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "p"

    goto :goto_0

    :cond_0
    const-string v0, "v"

    .line 142
    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliRegister;->getNumber()I

    move-result p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
