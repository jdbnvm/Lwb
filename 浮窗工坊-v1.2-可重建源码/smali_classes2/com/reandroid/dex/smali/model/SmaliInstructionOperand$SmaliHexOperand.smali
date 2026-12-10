.class public Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliHexOperand;
.super Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;
.source "SmaliInstructionOperand.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SmaliHexOperand"
.end annotation


# instance fields
.field private valueNumber:Lcom/reandroid/dex/smali/model/SmaliValueNumber;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/smali/model/SmaliValueNumber<",
            "*>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 96
    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;-><init>()V

    .line 97
    new-instance v0, Lcom/reandroid/dex/smali/model/SmaliValueInteger;

    invoke-direct {v0}, Lcom/reandroid/dex/smali/model/SmaliValueInteger;-><init>()V

    iput-object v0, p0, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliHexOperand;->valueNumber:Lcom/reandroid/dex/smali/model/SmaliValueNumber;

    return-void
.end method

.method private validate(Lcom/reandroid/dex/ins/Opcode;Lcom/reandroid/dex/smali/SmaliReader;I)V
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/ins/Opcode<",
            "*>;",
            "Lcom/reandroid/dex/smali/SmaliReader;",
            "I)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p1, :cond_a

    .line 143
    sget-object v0, Lcom/reandroid/dex/ins/Opcode;->CONST_WIDE:Lcom/reandroid/dex/ins/Opcode;

    if-eq p1, v0, :cond_a

    .line 146
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliHexOperand;->getValueAsLong()J

    move-result-wide v0

    const-wide/16 v2, -0x8

    cmp-long p0, v0, v2

    if-ltz p0, :cond_0

    const-wide/16 v2, 0x7

    cmp-long p0, v0, v2

    if-lez p0, :cond_a

    .line 150
    :cond_0
    sget-object p0, Lcom/reandroid/dex/ins/Opcode;->CONST_4:Lcom/reandroid/dex/ins/Opcode;

    const-string v2, " Invalid literal value: "

    if-eq p1, p0, :cond_9

    .line 152
    sget-object p0, Lcom/reandroid/dex/ins/Opcode;->CONST_16:Lcom/reandroid/dex/ins/Opcode;

    const-string v3, " "

    const-wide/16 v4, 0x0

    if-eq p1, p0, :cond_7

    sget-object p0, Lcom/reandroid/dex/ins/Opcode;->CONST_WIDE_16:Lcom/reandroid/dex/ins/Opcode;

    if-eq p1, p0, :cond_7

    .line 158
    sget-object p0, Lcom/reandroid/dex/ins/Opcode;->CONST_HIGH16:Lcom/reandroid/dex/ins/Opcode;

    const-wide/32 v6, 0x7fffffff

    const-string v8, " cannot fit into an int"

    const-wide/32 v9, -0x80000000

    if-ne p1, p0, :cond_3

    const-wide/32 p0, 0xffff

    and-long/2addr p0, v0

    cmp-long p0, p0, v4

    if-nez p0, :cond_2

    cmp-long p0, v0, v9

    if-ltz p0, :cond_1

    cmp-long p0, v0, v6

    if-lez p0, :cond_a

    .line 164
    :cond_1
    new-instance p0, Ljava/io/IOException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p3}, Lcom/reandroid/dex/smali/SmaliReader;->getOrigin(I)Lcom/reandroid/common/Origin;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 160
    :cond_2
    new-instance p0, Ljava/io/IOException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p3}, Lcom/reandroid/dex/smali/SmaliReader;->getOrigin(I)Lcom/reandroid/common/Origin;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "Invalid literal value: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ". Low 16 bits must be zeroed out"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 166
    :cond_3
    sget-object p0, Lcom/reandroid/dex/ins/Opcode;->CONST_WIDE_HIGH16:Lcom/reandroid/dex/ins/Opcode;

    if-ne p1, p0, :cond_4

    const-wide p0, 0xffffffffffffL

    and-long/2addr p0, v0

    cmp-long p0, p0, v4

    if-eqz p0, :cond_a

    .line 168
    new-instance p0, Ljava/io/IOException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p3}, Lcom/reandroid/dex/smali/SmaliReader;->getOrigin(I)Lcom/reandroid/common/Origin;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ". Low 48 bits must be zeroed out"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 171
    :cond_4
    sget-object p0, Lcom/reandroid/dex/ins/Opcode;->CONST:Lcom/reandroid/dex/ins/Opcode;

    if-eq p1, p0, :cond_5

    sget-object p0, Lcom/reandroid/dex/ins/Opcode;->CONST_WIDE_32:Lcom/reandroid/dex/ins/Opcode;

    if-ne p1, p0, :cond_a

    :cond_5
    cmp-long p0, v0, v9

    if-ltz p0, :cond_6

    cmp-long p0, v0, v6

    if-lez p0, :cond_a

    .line 173
    :cond_6
    new-instance p0, Ljava/io/IOException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p3}, Lcom/reandroid/dex/smali/SmaliReader;->getOrigin(I)Lcom/reandroid/common/Origin;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_7
    const-wide/32 p0, -0x10000

    and-long/2addr p0, v0

    cmp-long p0, p0, v4

    if-eqz p0, :cond_a

    const-wide/16 p0, -0x8000

    cmp-long p0, v0, p0

    if-ltz p0, :cond_8

    const-wide/16 p0, 0x7fff

    cmp-long p0, v0, p0

    if-lez p0, :cond_a

    .line 155
    :cond_8
    new-instance p0, Ljava/io/IOException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p3}, Lcom/reandroid/dex/smali/SmaliReader;->getOrigin(I)Lcom/reandroid/common/Origin;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " cannot fit into a short"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 151
    :cond_9
    new-instance p0, Ljava/io/IOException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p3}, Lcom/reandroid/dex/smali/SmaliReader;->getOrigin(I)Lcom/reandroid/common/Origin;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ". Must be between -8 and 7, inclusive."

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_a
    return-void
.end method


# virtual methods
.method public append(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 126
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliHexOperand;->getValueNumber()Lcom/reandroid/dex/smali/model/SmaliValueNumber;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendOptional(Lcom/reandroid/dex/smali/SmaliFormat;)Z

    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 2

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    if-eqz p1, :cond_1

    .line 182
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    if-ne v0, v1, :cond_1

    .line 185
    check-cast p1, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliHexOperand;

    .line 186
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliHexOperand;->getValueNumber()Lcom/reandroid/dex/smali/model/SmaliValueNumber;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliHexOperand;->getValueNumber()Lcom/reandroid/dex/smali/model/SmaliValueNumber;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public getOperandType()Lcom/reandroid/dex/common/OperandType;
    .locals 0

    .line 121
    sget-object p0, Lcom/reandroid/dex/common/OperandType;->HEX:Lcom/reandroid/dex/common/OperandType;

    return-object p0
.end method

.method public getValueAsLong()J
    .locals 2

    .line 116
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliHexOperand;->getValueNumber()Lcom/reandroid/dex/smali/model/SmaliValueNumber;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliValueNumber;->getValueAsLong()J

    move-result-wide v0

    return-wide v0
.end method

.method public getValueNumber()Lcom/reandroid/dex/smali/model/SmaliValueNumber;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/smali/model/SmaliValueNumber<",
            "*>;"
        }
    .end annotation

    .line 105
    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliHexOperand;->valueNumber:Lcom/reandroid/dex/smali/model/SmaliValueNumber;

    return-object p0
.end method

.method public hashCode()I
    .locals 0

    .line 190
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliHexOperand;->getValueNumber()Lcom/reandroid/dex/smali/model/SmaliValueNumber;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/ObjectsUtil;->hash(Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public parse(Lcom/reandroid/dex/ins/Opcode;Lcom/reandroid/dex/smali/SmaliReader;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/ins/Opcode<",
            "*>;",
            "Lcom/reandroid/dex/smali/SmaliReader;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 135
    invoke-virtual {p2}, Lcom/reandroid/dex/smali/SmaliReader;->skipSpaces()Z

    .line 136
    invoke-virtual {p2}, Lcom/reandroid/dex/smali/SmaliReader;->position()I

    move-result v0

    .line 137
    invoke-static {p2}, Lcom/reandroid/dex/smali/model/SmaliValueNumber;->createNumber(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/smali/model/SmaliValueNumber;

    move-result-object v1

    .line 138
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliHexOperand;->setNumberValue(Lcom/reandroid/dex/smali/model/SmaliValueNumber;)V

    .line 139
    invoke-virtual {v1, p2}, Lcom/reandroid/dex/smali/model/SmaliValueNumber;->parse(Lcom/reandroid/dex/smali/SmaliReader;)V

    .line 140
    invoke-direct {p0, p1, p2, v0}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliHexOperand;->validate(Lcom/reandroid/dex/ins/Opcode;Lcom/reandroid/dex/smali/SmaliReader;I)V

    return-void
.end method

.method public parse(Lcom/reandroid/dex/smali/SmaliReader;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 131
    invoke-virtual {p0, v0, p1}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliHexOperand;->parse(Lcom/reandroid/dex/ins/Opcode;Lcom/reandroid/dex/smali/SmaliReader;)V

    return-void
.end method

.method public setNumber(Ljava/lang/Number;)V
    .locals 0

    .line 101
    invoke-static {p1}, Lcom/reandroid/dex/smali/model/SmaliValueNumber;->createFor(Ljava/lang/Number;)Lcom/reandroid/dex/smali/model/SmaliValueNumber;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliHexOperand;->setNumberValue(Lcom/reandroid/dex/smali/model/SmaliValueNumber;)V

    return-void
.end method

.method public setNumberValue(Lcom/reandroid/dex/smali/model/SmaliValueNumber;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/smali/model/SmaliValueNumber<",
            "*>;)V"
        }
    .end annotation

    .line 108
    iput-object p1, p0, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliHexOperand;->valueNumber:Lcom/reandroid/dex/smali/model/SmaliValueNumber;

    if-eqz p1, :cond_0

    .line 110
    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/model/SmaliValueNumber;->setParent(Lcom/reandroid/dex/smali/model/Smali;)V

    :cond_0
    return-void
.end method
