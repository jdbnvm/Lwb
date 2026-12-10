.class public Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliKeyOperand;
.super Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;
.source "SmaliInstructionOperand.java"

# interfaces
.implements Lcom/reandroid/dex/key/KeyReference;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SmaliKeyOperand"
.end annotation


# instance fields
.field private key:Lcom/reandroid/dex/key/Key;

.field private final operandType:Lcom/reandroid/dex/common/OperandType;


# direct methods
.method public constructor <init>(Lcom/reandroid/dex/common/OperandType;)V
    .locals 0

    .line 252
    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;-><init>()V

    .line 253
    iput-object p1, p0, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliKeyOperand;->operandType:Lcom/reandroid/dex/common/OperandType;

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

    .line 276
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliKeyOperand;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 278
    invoke-interface {p0, p1}, Lcom/reandroid/dex/key/Key;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    :cond_0
    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 2

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    if-eqz p1, :cond_1

    .line 318
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    if-ne v0, v1, :cond_1

    .line 321
    check-cast p1, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliKeyOperand;

    .line 322
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliKeyOperand;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliKeyOperand;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public getKey()Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 257
    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliKeyOperand;->key:Lcom/reandroid/dex/key/Key;

    return-object p0
.end method

.method public getOperandType()Lcom/reandroid/dex/common/OperandType;
    .locals 0

    .line 271
    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliKeyOperand;->operandType:Lcom/reandroid/dex/common/OperandType;

    return-object p0
.end method

.method public getValueAsLong()J
    .locals 2

    const-wide/16 v0, -0x1

    return-wide v0
.end method

.method public hashCode()I
    .locals 0

    .line 326
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliKeyOperand;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/ObjectsUtil;->hash(Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public parse(Lcom/reandroid/dex/ins/Opcode;Lcom/reandroid/dex/smali/SmaliReader;)V
    .locals 0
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

    .line 288
    invoke-virtual {p1}, Lcom/reandroid/dex/ins/Opcode;->getSectionType()Lcom/reandroid/dex/sections/SectionType;

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliKeyOperand;->parseKey(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/Key;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliKeyOperand;->setKey(Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method public parse(Lcom/reandroid/dex/smali/SmaliReader;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 284
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliKeyOperand;->getOperandType()Lcom/reandroid/dex/common/OperandType;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/common/OperandType;->getSectionType()Lcom/reandroid/dex/sections/SectionType;

    move-result-object v0

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliKeyOperand;->parseKey(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/Key;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliKeyOperand;->setKey(Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method parseKey(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/Key;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/sections/SectionType<",
            "*>;",
            "Lcom/reandroid/dex/smali/SmaliReader;",
            ")",
            "Lcom/reandroid/dex/key/Key;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 293
    sget-object p0, Lcom/reandroid/dex/sections/SectionType;->STRING_ID:Lcom/reandroid/dex/sections/SectionType;

    if-ne p1, p0, :cond_0

    .line 294
    invoke-static {p2}, Lcom/reandroid/dex/key/StringKey;->read(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/StringKey;

    move-result-object p0

    return-object p0

    .line 295
    :cond_0
    sget-object p0, Lcom/reandroid/dex/sections/SectionType;->TYPE_ID:Lcom/reandroid/dex/sections/SectionType;

    if-ne p1, p0, :cond_1

    .line 296
    invoke-static {p2}, Lcom/reandroid/dex/key/TypeKey;->read(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0

    .line 297
    :cond_1
    sget-object p0, Lcom/reandroid/dex/sections/SectionType;->FIELD_ID:Lcom/reandroid/dex/sections/SectionType;

    if-ne p1, p0, :cond_2

    .line 298
    invoke-static {p2}, Lcom/reandroid/dex/key/FieldKey;->read(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/FieldKey;

    move-result-object p0

    return-object p0

    .line 299
    :cond_2
    sget-object p0, Lcom/reandroid/dex/sections/SectionType;->PROTO_ID:Lcom/reandroid/dex/sections/SectionType;

    if-ne p1, p0, :cond_3

    .line 300
    invoke-static {p2}, Lcom/reandroid/dex/key/ProtoKey;->read(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/ProtoKey;

    move-result-object p0

    return-object p0

    .line 301
    :cond_3
    sget-object p0, Lcom/reandroid/dex/sections/SectionType;->METHOD_ID:Lcom/reandroid/dex/sections/SectionType;

    if-ne p1, p0, :cond_4

    .line 302
    invoke-static {p2}, Lcom/reandroid/dex/key/MethodKey;->read(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/MethodKey;

    move-result-object p0

    return-object p0

    .line 303
    :cond_4
    sget-object p0, Lcom/reandroid/dex/sections/SectionType;->CALL_SITE_ID:Lcom/reandroid/dex/sections/SectionType;

    if-ne p1, p0, :cond_5

    .line 304
    invoke-static {p2}, Lcom/reandroid/dex/key/CallSiteKey;->read(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/CallSiteKey;

    move-result-object p0

    return-object p0

    .line 305
    :cond_5
    sget-object p0, Lcom/reandroid/dex/sections/SectionType;->METHOD_HANDLE:Lcom/reandroid/dex/sections/SectionType;

    if-ne p1, p0, :cond_6

    .line 306
    invoke-static {p2}, Lcom/reandroid/dex/key/MethodHandleKey;->read(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/MethodHandleKey;

    move-result-object p0

    return-object p0

    .line 308
    :cond_6
    new-instance p0, Lcom/reandroid/dex/smali/SmaliParseException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Undefined section type: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1, p2}, Lcom/reandroid/dex/smali/SmaliParseException;-><init>(Ljava/lang/String;Lcom/reandroid/dex/smali/SmaliReader;)V

    throw p0
.end method

.method public setKey(Lcom/reandroid/dex/key/Key;)V
    .locals 0

    .line 261
    iput-object p1, p0, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliKeyOperand;->key:Lcom/reandroid/dex/key/Key;

    return-void
.end method
