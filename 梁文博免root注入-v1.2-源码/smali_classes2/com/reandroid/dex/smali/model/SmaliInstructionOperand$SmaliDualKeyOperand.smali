.class public Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliDualKeyOperand;
.super Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliKeyOperand;

# interfaces
.implements Lcom/reandroid/dex/key/DualKeyReference;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SmaliDualKeyOperand"
.end annotation


# instance fields
.field private key2:Lcom/reandroid/dex/key/Key;


# direct methods
.method public constructor <init>(Lcom/reandroid/dex/common/OperandType;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliKeyOperand;-><init>(Lcom/reandroid/dex/common/OperandType;)V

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

    invoke-super {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliKeyOperand;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    const-string v0, ", "

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliDualKeyOperand;->getKey2()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-interface {p0, p1}, Lcom/reandroid/dex/key/Key;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    :cond_0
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

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-ne v2, v3, :cond_1

    check-cast p1, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliDualKeyOperand;

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliDualKeyOperand;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object v2

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliDualKeyOperand;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliDualKeyOperand;->getKey2()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliDualKeyOperand;->getKey2()Lcom/reandroid/dex/key/Key;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    return v0

    :cond_1
    return v1
.end method

.method public getKey2()Lcom/reandroid/dex/key/Key;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliDualKeyOperand;->key2:Lcom/reandroid/dex/key/Key;

    return-object p0
.end method

.method public hashCode()I
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliDualKeyOperand;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliDualKeyOperand;->getKey2()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/reandroid/utils/ObjectsUtil;->hash(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public parse(Lcom/reandroid/dex/ins/Opcode;Lcom/reandroid/dex/smali/SmaliReader;)V
    .locals 1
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

    invoke-super {p0, p1, p2}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliKeyOperand;->parse(Lcom/reandroid/dex/ins/Opcode;Lcom/reandroid/dex/smali/SmaliReader;)V

    invoke-virtual {p2}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespaces()Z

    const/16 v0, 0x2c

    invoke-static {p2, v0}, Lcom/reandroid/dex/smali/SmaliParseException;->expect(Lcom/reandroid/dex/smali/SmaliReader;C)V

    invoke-virtual {p2}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespaces()Z

    invoke-virtual {p1}, Lcom/reandroid/dex/ins/Opcode;->getSectionType2()Lcom/reandroid/dex/sections/SectionType;

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliDualKeyOperand;->parseKey(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/Key;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliDualKeyOperand;->setKey2(Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method public parse(Lcom/reandroid/dex/smali/SmaliReader;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-super {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliKeyOperand;->parse(Lcom/reandroid/dex/smali/SmaliReader;)V

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespaces()Z

    const/16 v0, 0x2c

    invoke-static {p1, v0}, Lcom/reandroid/dex/smali/SmaliParseException;->expect(Lcom/reandroid/dex/smali/SmaliReader;C)V

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespaces()Z

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliDualKeyOperand;->getOperandType()Lcom/reandroid/dex/common/OperandType;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/common/OperandType;->getSectionType2()Lcom/reandroid/dex/sections/SectionType;

    move-result-object v0

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliDualKeyOperand;->parseKey(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/Key;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliDualKeyOperand;->setKey2(Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method public setKey2(Lcom/reandroid/dex/key/Key;)V
    .locals 0

    iput-object p1, p0, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliDualKeyOperand;->key2:Lcom/reandroid/dex/key/Key;

    return-void
.end method
