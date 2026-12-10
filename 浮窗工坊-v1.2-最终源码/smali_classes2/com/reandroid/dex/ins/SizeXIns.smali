.class public Lcom/reandroid/dex/ins/SizeXIns;
.super Lcom/reandroid/dex/ins/Ins;
.source "SizeXIns.java"


# instance fields
.field private final sectionReference:Lcom/reandroid/dex/reference/InsIdSectionReference;

.field private final valueBytes:Lcom/reandroid/arsc/item/ByteArray;


# direct methods
.method public constructor <init>(Lcom/reandroid/dex/ins/Opcode;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/ins/Opcode<",
            "*>;)V"
        }
    .end annotation

    .line 62
    invoke-virtual {p1}, Lcom/reandroid/dex/ins/Opcode;->getSectionType()Lcom/reandroid/dex/sections/SectionType;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-direct {p0, p1, v0}, Lcom/reandroid/dex/ins/SizeXIns;-><init>(Lcom/reandroid/dex/ins/Opcode;Z)V

    return-void
.end method

.method public constructor <init>(Lcom/reandroid/dex/ins/Opcode;Z)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/ins/Opcode<",
            "*>;Z)V"
        }
    .end annotation

    .line 45
    invoke-direct {p0, p1}, Lcom/reandroid/dex/ins/Ins;-><init>(Lcom/reandroid/dex/ins/Opcode;)V

    .line 46
    new-instance v0, Lcom/reandroid/arsc/item/ByteArray;

    invoke-direct {v0}, Lcom/reandroid/arsc/item/ByteArray;-><init>()V

    iput-object v0, p0, Lcom/reandroid/dex/ins/SizeXIns;->valueBytes:Lcom/reandroid/arsc/item/ByteArray;

    const/4 v1, 0x0

    .line 48
    invoke-virtual {p0, v1, v0}, Lcom/reandroid/dex/ins/SizeXIns;->addChild(ILcom/reandroid/arsc/base/Block;)V

    .line 49
    invoke-virtual {p1}, Lcom/reandroid/dex/ins/Opcode;->size()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/reandroid/arsc/item/ByteArray;->setSize(I)V

    .line 50
    invoke-virtual {p1}, Lcom/reandroid/dex/ins/Opcode;->getValue()I

    move-result p1

    invoke-virtual {v0, v1, p1}, Lcom/reandroid/arsc/item/ByteArray;->putShort(II)V

    if-eqz p2, :cond_0

    .line 54
    new-instance p1, Lcom/reandroid/dex/reference/InsIdSectionReference;

    invoke-direct {p1, p0}, Lcom/reandroid/dex/reference/InsIdSectionReference;-><init>(Lcom/reandroid/dex/ins/SizeXIns;)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 58
    :goto_0
    iput-object p1, p0, Lcom/reandroid/dex/ins/SizeXIns;->sectionReference:Lcom/reandroid/dex/reference/InsIdSectionReference;

    return-void
.end method

.method private appendHexDataComment(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 0

    .line 272
    invoke-static {p0}, Lcom/reandroid/dex/ins/InsConstCommentHelper;->getCommentForConstNumber(Lcom/reandroid/dex/ins/SizeXIns;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 274
    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendComment(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private static areEqual(Lcom/reandroid/dex/ins/RegistersSet;Lcom/reandroid/dex/ins/RegistersSet;)Z
    .locals 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-nez p0, :cond_1

    return v1

    .line 463
    :cond_1
    invoke-interface {p0}, Lcom/reandroid/dex/ins/RegistersSet;->getRegistersCount()I

    move-result v2

    .line 464
    invoke-interface {p1}, Lcom/reandroid/dex/ins/RegistersSet;->getRegistersCount()I

    move-result v3

    if-eq v2, v3, :cond_2

    return v1

    :cond_2
    move v3, v1

    :goto_0
    if-ge v3, v2, :cond_4

    .line 468
    invoke-interface {p0, v3}, Lcom/reandroid/dex/ins/RegistersSet;->getRegister(I)I

    move-result v4

    invoke-interface {p1, v3}, Lcom/reandroid/dex/ins/RegistersSet;->getRegister(I)I

    move-result v5

    if-eq v4, v5, :cond_3

    return v1

    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_4
    return v0
.end method

.method public static buildTrace(Lcom/reandroid/dex/ins/SizeXIns;Lcom/reandroid/dex/id/IdItem;I)Ljava/lang/String;
    .locals 3

    .line 476
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/SizeXIns;->getInstructionList()Lcom/reandroid/dex/data/InstructionList;

    move-result-object v0

    if-nez v0, :cond_0

    .line 478
    const-string p0, "removed instruction"

    return-object p0

    .line 480
    :cond_0
    invoke-virtual {v0}, Lcom/reandroid/dex/data/InstructionList;->getCodeItem()Lcom/reandroid/dex/data/CodeItem;

    move-result-object v0

    if-nez v0, :cond_1

    .line 482
    const-string p0, "removed instruction list"

    return-object p0

    .line 484
    :cond_1
    invoke-virtual {v0}, Lcom/reandroid/dex/data/CodeItem;->getParent()Lcom/reandroid/arsc/base/Block;

    move-result-object v1

    if-nez v1, :cond_2

    .line 485
    const-string p0, "removed code item"

    return-object p0

    .line 487
    :cond_2
    invoke-virtual {v0}, Lcom/reandroid/dex/data/CodeItem;->getMethodDef()Lcom/reandroid/dex/data/MethodDef;

    move-result-object v0

    .line 488
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz v0, :cond_3

    .line 490
    const-string v2, "method = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 491
    invoke-virtual {v0}, Lcom/reandroid/dex/data/MethodDef;->getKey()Lcom/reandroid/dex/key/MethodKey;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 492
    const-string v0, ", "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 494
    :cond_3
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/SizeXIns;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 495
    invoke-static {p1}, Lcom/reandroid/dex/ins/SizeXIns;->toDebugString(Lcom/reandroid/dex/id/IdItem;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_4

    const/4 p0, 0x1

    .line 497
    invoke-static {p2, p0}, Lcom/reandroid/utils/HexUtil;->toHex(II)Ljava/lang/String;

    move-result-object p0

    .line 499
    :cond_4
    const-string p1, ", key = \'"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 500
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p0, 0x27

    .line 501
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 502
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private fromSmaliData(Lcom/reandroid/dex/smali/model/SmaliInstruction;)V
    .locals 2

    .line 406
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/SizeXIns;->getSectionType()Lcom/reandroid/dex/sections/SectionType;

    move-result-object v0

    if-nez v0, :cond_0

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->hasNumberData()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 407
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->getDataAsLong()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/dex/ins/SizeXIns;->setData(J)V

    :cond_0
    return-void
.end method

.method private fromSmaliKey(Lcom/reandroid/dex/smali/model/SmaliInstruction;)V
    .locals 1

    .line 400
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/SizeXIns;->getSectionType()Lcom/reandroid/dex/sections/SectionType;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 403
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/SizeXIns;->setKey(Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method private fromSmaliRegisters(Lcom/reandroid/dex/smali/model/SmaliInstruction;)V
    .locals 3

    .line 385
    instance-of v0, p0, Lcom/reandroid/dex/ins/RegistersSet;

    if-eqz v0, :cond_1

    .line 388
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->getRegistersTable()Lcom/reandroid/dex/common/RegistersTable;

    move-result-object v0

    if-nez v0, :cond_0

    .line 389
    invoke-direct {p0}, Lcom/reandroid/dex/ins/SizeXIns;->getRegistersTable()Lcom/reandroid/dex/common/RegistersTable;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->setRegistersTable(Lcom/reandroid/dex/common/RegistersTable;)V

    .line 391
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->getRegistersCount()I

    move-result v0

    .line 392
    check-cast p0, Lcom/reandroid/dex/ins/RegistersSet;

    .line 393
    invoke-interface {p0, v0}, Lcom/reandroid/dex/ins/RegistersSet;->setRegistersCount(I)V

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 395
    invoke-virtual {p1, v1}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->getRegister(I)Lcom/reandroid/dex/common/Register;

    move-result-object v2

    .line 396
    invoke-virtual {v2}, Lcom/reandroid/dex/common/Register;->getValue()I

    move-result v2

    invoke-interface {p0, v1, v2}, Lcom/reandroid/dex/ins/RegistersSet;->setRegister(II)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private getRegistersTable()Lcom/reandroid/dex/common/RegistersTable;
    .locals 1

    .line 230
    const-class v0, Lcom/reandroid/dex/data/InstructionList;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/SizeXIns;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/data/InstructionList;

    if-eqz p0, :cond_0

    .line 232
    invoke-virtual {p0}, Lcom/reandroid/dex/data/InstructionList;->getCodeItem()Lcom/reandroid/dex/data/CodeItem;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method static toDebugString(Lcom/reandroid/dex/id/IdItem;)Ljava/lang/String;
    .locals 4

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 508
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/id/IdItem;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    if-nez p0, :cond_1

    return-object v0

    .line 512
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_2

    return-object v0

    .line 516
    :cond_2
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    const/16 v2, 0x64

    if-le v0, v2, :cond_3

    .line 517
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "..."

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 519
    :cond_3
    const-string v0, "\""

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_4

    .line 520
    invoke-virtual {p0, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 522
    :cond_4
    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 523
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr v0, v3

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_5
    return-object p0
.end method


# virtual methods
.method public appendCode(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 238
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/SizeXIns;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object v0

    .line 239
    invoke-virtual {v0}, Lcom/reandroid/dex/ins/Opcode;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    const/16 v0, 0x20

    .line 240
    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(C)Lcom/reandroid/dex/smali/SmaliWriter;

    .line 241
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/SizeXIns;->appendRegisters(Lcom/reandroid/dex/smali/SmaliWriter;)V

    .line 242
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/SizeXIns;->appendOperand(Lcom/reandroid/dex/smali/SmaliWriter;)V

    return-void
.end method

.method appendHexData(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 269
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/SizeXIns;->getSignedData()I

    move-result p0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendHex(I)V

    return-void
.end method

.method appendOperand(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 259
    const-string v0, ", "

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    .line 260
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/SizeXIns;->getSectionId()Lcom/reandroid/dex/id/IdItem;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 262
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/id/IdItem;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    return-void

    .line 264
    :cond_0
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/SizeXIns;->appendHexData(Lcom/reandroid/dex/smali/SmaliWriter;)V

    .line 265
    invoke-direct {p0, p1}, Lcom/reandroid/dex/ins/SizeXIns;->appendHexDataComment(Lcom/reandroid/dex/smali/SmaliWriter;)V

    return-void
.end method

.method appendRegisters(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 245
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/SizeXIns;->getRegistersIterator()Lcom/reandroid/dex/ins/RegistersIterator;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 249
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/SizeXIns;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Opcode;->hasOutRegisters()Z

    move-result p0

    if-eqz p0, :cond_0

    const/16 v1, 0x7b

    .line 251
    invoke-virtual {p1, v1}, Lcom/reandroid/dex/smali/SmaliWriter;->append(C)Lcom/reandroid/dex/smali/SmaliWriter;

    .line 253
    :cond_0
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/ins/RegistersIterator;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    if-eqz p0, :cond_1

    const/16 p0, 0x7d

    .line 255
    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(C)Lcom/reandroid/dex/smali/SmaliWriter;

    :cond_1
    return-void
.end method

.method public countBytes()I
    .locals 0

    .line 140
    iget-object p0, p0, Lcom/reandroid/dex/ins/SizeXIns;->valueBytes:Lcom/reandroid/arsc/item/ByteArray;

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ByteArray;->countBytes()I

    move-result p0

    return p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_5

    .line 332
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-ne v2, v3, :cond_5

    .line 335
    check-cast p1, Lcom/reandroid/dex/ins/SizeXIns;

    .line 336
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/SizeXIns;->getIndex()I

    move-result v2

    invoke-virtual {p1}, Lcom/reandroid/dex/ins/SizeXIns;->getIndex()I

    move-result v3

    if-eq v2, v3, :cond_1

    return v1

    .line 339
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/SizeXIns;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object v2

    invoke-virtual {p1}, Lcom/reandroid/dex/ins/SizeXIns;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object v3

    if-eq v2, v3, :cond_2

    return v1

    .line 342
    :cond_2
    instance-of v2, p0, Lcom/reandroid/dex/ins/RegistersSet;

    if-eqz v2, :cond_3

    .line 343
    move-object v2, p0

    check-cast v2, Lcom/reandroid/dex/ins/RegistersSet;

    move-object v3, p1

    check-cast v3, Lcom/reandroid/dex/ins/RegistersSet;

    invoke-static {v2, v3}, Lcom/reandroid/dex/ins/SizeXIns;->areEqual(Lcom/reandroid/dex/ins/RegistersSet;Lcom/reandroid/dex/ins/RegistersSet;)Z

    move-result v2

    if-nez v2, :cond_3

    return v1

    .line 347
    :cond_3
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/SizeXIns;->getSectionType()Lcom/reandroid/dex/sections/SectionType;

    move-result-object v2

    if-eqz v2, :cond_4

    .line 348
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/SizeXIns;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/ins/SizeXIns;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object p1

    invoke-static {p0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0

    .line 350
    :cond_4
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/SizeXIns;->getDataAsLong()J

    move-result-wide v2

    invoke-virtual {p1}, Lcom/reandroid/dex/ins/SizeXIns;->getDataAsLong()J

    move-result-wide p0

    cmp-long p0, v2, p0

    if-nez p0, :cond_5

    return v0

    :cond_5
    return v1
.end method

.method public fromSmali(Lcom/reandroid/dex/smali/model/SmaliInstruction;)V
    .locals 0

    .line 379
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/SizeXIns;->validateOpcode(Lcom/reandroid/dex/smali/model/SmaliInstruction;)V

    .line 380
    invoke-direct {p0, p1}, Lcom/reandroid/dex/ins/SizeXIns;->fromSmaliRegisters(Lcom/reandroid/dex/smali/model/SmaliInstruction;)V

    .line 381
    invoke-direct {p0, p1}, Lcom/reandroid/dex/ins/SizeXIns;->fromSmaliKey(Lcom/reandroid/dex/smali/model/SmaliInstruction;)V

    .line 382
    invoke-direct {p0, p1}, Lcom/reandroid/dex/ins/SizeXIns;->fromSmaliData(Lcom/reandroid/dex/smali/model/SmaliInstruction;)V

    return-void
.end method

.method getByteSigned()I
    .locals 1

    .line 105
    iget-object p0, p0, Lcom/reandroid/dex/ins/SizeXIns;->valueBytes:Lcom/reandroid/arsc/item/ByteArray;

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/item/ByteArray;->get(I)B

    move-result p0

    return p0
.end method

.method getByteUnsigned(I)I
    .locals 0

    .line 115
    iget-object p0, p0, Lcom/reandroid/dex/ins/SizeXIns;->valueBytes:Lcom/reandroid/arsc/item/ByteArray;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/ByteArray;->getByteUnsigned(I)I

    move-result p0

    return p0
.end method

.method public getData()I
    .locals 1

    const/4 v0, 0x2

    .line 189
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/SizeXIns;->getShortUnsigned(I)I

    move-result p0

    return p0
.end method

.method public getDataAsLong()J
    .locals 2

    .line 195
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/SizeXIns;->getSignedData()I

    move-result p0

    int-to-long v0, p0

    return-wide v0
.end method

.method getInteger()I
    .locals 1

    .line 84
    iget-object p0, p0, Lcom/reandroid/dex/ins/SizeXIns;->valueBytes:Lcom/reandroid/arsc/item/ByteArray;

    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/item/ByteArray;->getInteger(I)I

    move-result p0

    return p0
.end method

.method public getKey()Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 164
    iget-object p0, p0, Lcom/reandroid/dex/ins/SizeXIns;->sectionReference:Lcom/reandroid/dex/reference/InsIdSectionReference;

    if-eqz p0, :cond_0

    .line 166
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/InsIdSectionReference;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method getLong()J
    .locals 2

    .line 77
    iget-object p0, p0, Lcom/reandroid/dex/ins/SizeXIns;->valueBytes:Lcom/reandroid/arsc/item/ByteArray;

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ByteArray;->getBytes()[B

    move-result-object p0

    const/4 v0, 0x2

    invoke-static {p0, v0}, Lcom/reandroid/dex/ins/SizeXIns;->getLong([BI)J

    move-result-wide v0

    return-wide v0
.end method

.method getNibble(I)I
    .locals 1

    .line 118
    iget-object p0, p0, Lcom/reandroid/dex/ins/SizeXIns;->valueBytes:Lcom/reandroid/arsc/item/ByteArray;

    div-int/lit8 v0, p1, 0x2

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/item/ByteArray;->getByteUnsigned(I)I

    move-result p0

    .line 119
    rem-int/lit8 p1, p1, 0x2

    shl-int/lit8 p1, p1, 0x2

    shr-int/2addr p0, p1

    and-int/lit8 p0, p0, 0xf

    return p0
.end method

.method public getOutSize()I
    .locals 1

    .line 205
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/SizeXIns;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/ins/Opcode;->hasOutRegisters()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 206
    check-cast p0, Lcom/reandroid/dex/ins/RegistersSet;

    invoke-interface {p0}, Lcom/reandroid/dex/ins/RegistersSet;->getRegistersCount()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public getRegistersIterator()Lcom/reandroid/dex/ins/RegistersIterator;
    .locals 2

    .line 221
    instance-of v0, p0, Lcom/reandroid/dex/ins/RegistersSet;

    if-eqz v0, :cond_0

    .line 222
    invoke-direct {p0}, Lcom/reandroid/dex/ins/SizeXIns;->getRegistersTable()Lcom/reandroid/dex/common/RegistersTable;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 224
    new-instance v1, Lcom/reandroid/dex/ins/RegistersIterator;

    check-cast p0, Lcom/reandroid/dex/ins/RegistersSet;

    invoke-direct {v1, v0, p0}, Lcom/reandroid/dex/ins/RegistersIterator;-><init>(Lcom/reandroid/dex/common/RegistersTable;Lcom/reandroid/dex/ins/RegistersSet;)V

    return-object v1

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getSectionId()Lcom/reandroid/dex/id/IdItem;
    .locals 0

    .line 154
    iget-object p0, p0, Lcom/reandroid/dex/ins/SizeXIns;->sectionReference:Lcom/reandroid/dex/reference/InsIdSectionReference;

    if-eqz p0, :cond_0

    .line 156
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/InsIdSectionReference;->getItem()Lcom/reandroid/dex/id/IdItem;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getSectionIdKey()Lcom/reandroid/dex/key/Key;
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 185
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/SizeXIns;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    return-object p0
.end method

.method public getSectionType()Lcom/reandroid/dex/sections/SectionType;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/sections/SectionType<",
            "+",
            "Lcom/reandroid/dex/id/IdItem;",
            ">;"
        }
    .end annotation

    .line 66
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/SizeXIns;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Opcode;->getSectionType()Lcom/reandroid/dex/sections/SectionType;

    move-result-object p0

    return-object p0
.end method

.method public getSectionType2()Lcom/reandroid/dex/sections/SectionType;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/sections/SectionType<",
            "+",
            "Lcom/reandroid/dex/id/IdItem;",
            ">;"
        }
    .end annotation

    .line 69
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/SizeXIns;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Opcode;->getSectionType2()Lcom/reandroid/dex/sections/SectionType;

    move-result-object p0

    return-object p0
.end method

.method getShortSigned()I
    .locals 1

    .line 94
    iget-object p0, p0, Lcom/reandroid/dex/ins/SizeXIns;->valueBytes:Lcom/reandroid/arsc/item/ByteArray;

    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/item/ByteArray;->getShort(I)S

    move-result p0

    return p0
.end method

.method getShortUnsigned(I)I
    .locals 0

    .line 91
    iget-object p0, p0, Lcom/reandroid/dex/ins/SizeXIns;->valueBytes:Lcom/reandroid/arsc/item/ByteArray;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/ByteArray;->getShortUnsigned(I)I

    move-result p0

    return p0
.end method

.method public getSignedData()I
    .locals 0

    .line 192
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/SizeXIns;->getData()I

    move-result p0

    return p0
.end method

.method final getValueBytes()Lcom/reandroid/arsc/item/ByteArray;
    .locals 0

    .line 74
    iget-object p0, p0, Lcom/reandroid/dex/ins/SizeXIns;->valueBytes:Lcom/reandroid/arsc/item/ByteArray;

    return-object p0
.end method

.method public hashCode()I
    .locals 5

    .line 357
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/SizeXIns;->getIndex()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    mul-int/lit8 v0, v0, 0x1f

    .line 358
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/SizeXIns;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/dex/ins/Opcode;->getValue()I

    move-result v1

    add-int/2addr v0, v1

    .line 359
    instance-of v1, p0, Lcom/reandroid/dex/ins/RegistersSet;

    if-eqz v1, :cond_0

    .line 360
    move-object v1, p0

    check-cast v1, Lcom/reandroid/dex/ins/RegistersSet;

    .line 361
    invoke-interface {v1}, Lcom/reandroid/dex/ins/RegistersSet;->getRegistersCount()I

    move-result v2

    mul-int/lit8 v0, v0, 0x1f

    add-int/2addr v0, v2

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_0

    mul-int/lit8 v0, v0, 0x1f

    .line 364
    invoke-interface {v1, v3}, Lcom/reandroid/dex/ins/RegistersSet;->getRegister(I)I

    move-result v4

    add-int/2addr v0, v4

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    mul-int/lit8 v1, v0, 0x1f

    .line 368
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/SizeXIns;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 370
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result p0

    add-int/2addr v1, p0

    return v1

    :cond_1
    mul-int/lit16 v0, v0, 0x3c1

    .line 372
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/SizeXIns;->getDataAsLong()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->hashCode(J)I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public merge(Lcom/reandroid/dex/ins/Ins;)V
    .locals 3

    .line 310
    check-cast p1, Lcom/reandroid/dex/ins/SizeXIns;

    .line 311
    invoke-virtual {p1}, Lcom/reandroid/dex/ins/SizeXIns;->getSectionType()Lcom/reandroid/dex/sections/SectionType;

    move-result-object v0

    if-nez v0, :cond_0

    .line 313
    iget-object p0, p0, Lcom/reandroid/dex/ins/SizeXIns;->valueBytes:Lcom/reandroid/arsc/item/ByteArray;

    iget-object p1, p1, Lcom/reandroid/dex/ins/SizeXIns;->valueBytes:Lcom/reandroid/arsc/item/ByteArray;

    invoke-virtual {p1}, Lcom/reandroid/arsc/item/ByteArray;->getBytes()[B

    move-result-object p1

    invoke-virtual {p1}, [B->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/ByteArray;->set([B)V

    return-void

    .line 316
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/dex/ins/SizeXIns;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/SizeXIns;->setKey(Lcom/reandroid/dex/key/Key;)V

    .line 317
    iget-object v0, p0, Lcom/reandroid/dex/ins/SizeXIns;->sectionReference:Lcom/reandroid/dex/reference/InsIdSectionReference;

    invoke-virtual {v0}, Lcom/reandroid/dex/reference/InsIdSectionReference;->validate()V

    .line 318
    check-cast p1, Lcom/reandroid/dex/ins/RegistersSet;

    .line 319
    check-cast p0, Lcom/reandroid/dex/ins/RegistersSet;

    .line 320
    invoke-interface {p1}, Lcom/reandroid/dex/ins/RegistersSet;->getRegistersCount()I

    move-result v0

    .line 321
    invoke-interface {p0, v0}, Lcom/reandroid/dex/ins/RegistersSet;->setRegistersCount(I)V

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 323
    invoke-interface {p1, v1}, Lcom/reandroid/dex/ins/RegistersSet;->getRegister(I)I

    move-result v2

    invoke-interface {p0, v1, v2}, Lcom/reandroid/dex/ins/RegistersSet;->setRegister(II)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 144
    iget-object v0, p0, Lcom/reandroid/dex/ins/SizeXIns;->valueBytes:Lcom/reandroid/arsc/item/ByteArray;

    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/item/ByteArray;->onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    .line 145
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/SizeXIns;->pullSectionItem()V

    return-void
.end method

.method protected onRefreshed()V
    .locals 0

    .line 213
    invoke-super {p0}, Lcom/reandroid/dex/ins/Ins;->onRefreshed()V

    .line 214
    iget-object p0, p0, Lcom/reandroid/dex/ins/SizeXIns;->sectionReference:Lcom/reandroid/dex/reference/InsIdSectionReference;

    if-eqz p0, :cond_0

    .line 216
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/InsIdSectionReference;->refresh()V

    :cond_0
    return-void
.end method

.method pullSectionItem()V
    .locals 0

    .line 148
    iget-object p0, p0, Lcom/reandroid/dex/ins/SizeXIns;->sectionReference:Lcom/reandroid/dex/reference/InsIdSectionReference;

    if-eqz p0, :cond_0

    .line 150
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/InsIdSectionReference;->pullItem()V

    :cond_0
    return-void
.end method

.method public replaceKeys(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)V
    .locals 1

    .line 280
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/SizeXIns;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 284
    invoke-interface {v0, p1, p2}, Lcom/reandroid/dex/key/Key;->replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/Key;

    move-result-object p1

    if-eq v0, p1, :cond_0

    .line 286
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/SizeXIns;->setKey(Lcom/reandroid/dex/key/Key;)V

    :cond_0
    return-void
.end method

.method setByte(II)V
    .locals 2

    and-int/lit16 v0, p2, -0x100

    if-eqz v0, :cond_0

    int-to-byte v0, p2

    if-eq p2, v0, :cond_0

    .line 109
    new-instance p1, Lcom/reandroid/dex/ins/InstructionException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Byte value out of range "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const v1, 0xffff

    and-int/2addr p2, v1

    const/4 v1, 0x2

    .line 110
    invoke-static {p2, v1}, Lcom/reandroid/utils/HexUtil;->toHex(II)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, "> 0xff"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2, p0}, Lcom/reandroid/dex/ins/InstructionException;-><init>(Ljava/lang/String;Lcom/reandroid/dex/ins/Ins;)V

    throw p1

    .line 112
    :cond_0
    iget-object p0, p0, Lcom/reandroid/dex/ins/SizeXIns;->valueBytes:Lcom/reandroid/arsc/item/ByteArray;

    int-to-byte p2, p2

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/item/ByteArray;->put(IB)V

    return-void
.end method

.method public setData(I)V
    .locals 1

    const/4 v0, 0x2

    .line 201
    invoke-virtual {p0, v0, p1}, Lcom/reandroid/dex/ins/SizeXIns;->setShort(II)V

    return-void
.end method

.method public setData(J)V
    .locals 0

    long-to-int p1, p1

    .line 198
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/SizeXIns;->setData(I)V

    return-void
.end method

.method setInteger(I)V
    .locals 1

    .line 87
    iget-object p0, p0, Lcom/reandroid/dex/ins/SizeXIns;->valueBytes:Lcom/reandroid/arsc/item/ByteArray;

    const/4 v0, 0x2

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/arsc/item/ByteArray;->putInteger(II)V

    return-void
.end method

.method public setKey(Lcom/reandroid/dex/key/Key;)V
    .locals 0

    .line 171
    iget-object p0, p0, Lcom/reandroid/dex/ins/SizeXIns;->sectionReference:Lcom/reandroid/dex/reference/InsIdSectionReference;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/reference/InsIdSectionReference;->setKey(Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method setLong(J)V
    .locals 1

    .line 80
    iget-object p0, p0, Lcom/reandroid/dex/ins/SizeXIns;->valueBytes:Lcom/reandroid/arsc/item/ByteArray;

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ByteArray;->getBytes()[B

    move-result-object p0

    const/4 v0, 0x2

    invoke-static {p0, v0, p1, p2}, Lcom/reandroid/dex/ins/SizeXIns;->putLong([BIJ)V

    return-void
.end method

.method setNibble(II)V
    .locals 3

    and-int/lit8 v0, p2, 0xf

    if-ne v0, p2, :cond_1

    .line 127
    div-int/lit8 v0, p1, 0x2

    .line 128
    iget-object v1, p0, Lcom/reandroid/dex/ins/SizeXIns;->valueBytes:Lcom/reandroid/arsc/item/ByteArray;

    invoke-virtual {v1, v0}, Lcom/reandroid/arsc/item/ByteArray;->getByteUnsigned(I)I

    move-result v1

    .line 129
    rem-int/lit8 p1, p1, 0x2

    shl-int/lit8 p1, p1, 0x2

    if-nez p1, :cond_0

    const/16 v2, 0xf0

    goto :goto_0

    :cond_0
    const/16 v2, 0xf

    :goto_0
    shl-int/2addr p2, p1

    and-int/2addr v1, v2

    or-int/2addr p2, v1

    .line 135
    iget-object p0, p0, Lcom/reandroid/dex/ins/SizeXIns;->valueBytes:Lcom/reandroid/arsc/item/ByteArray;

    int-to-byte p1, p2

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/arsc/item/ByteArray;->put(IB)V

    return-void

    .line 124
    :cond_1
    new-instance p1, Lcom/reandroid/dex/ins/InstructionException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Nibble value out of range "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x1

    .line 125
    invoke-static {p2, v1}, Lcom/reandroid/utils/HexUtil;->toHex(II)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, " > 0xf"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2, p0}, Lcom/reandroid/dex/ins/InstructionException;-><init>(Ljava/lang/String;Lcom/reandroid/dex/ins/Ins;)V

    throw p1
.end method

.method public setSectionId(Lcom/reandroid/dex/id/IdItem;)V
    .locals 0

    .line 161
    iget-object p0, p0, Lcom/reandroid/dex/ins/SizeXIns;->sectionReference:Lcom/reandroid/dex/reference/InsIdSectionReference;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/reference/InsIdSectionReference;->setItem(Lcom/reandroid/dex/id/IdItem;)V

    return-void
.end method

.method public setSectionIdKey(Lcom/reandroid/dex/key/Key;)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 178
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/SizeXIns;->setKey(Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method setShort(II)V
    .locals 2

    const/high16 v0, -0x10000

    and-int/2addr v0, p2

    if-eqz v0, :cond_0

    int-to-short v0, p2

    if-eq p2, v0, :cond_0

    .line 98
    new-instance p1, Lcom/reandroid/dex/ins/InstructionException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Short value out of range "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x4

    .line 99
    invoke-static {p2, v1}, Lcom/reandroid/utils/HexUtil;->toHex(II)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, " > 0xffff"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2, p0}, Lcom/reandroid/dex/ins/InstructionException;-><init>(Ljava/lang/String;Lcom/reandroid/dex/ins/Ins;)V

    throw p1

    .line 101
    :cond_0
    iget-object p0, p0, Lcom/reandroid/dex/ins/SizeXIns;->valueBytes:Lcom/reandroid/arsc/item/ByteArray;

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/item/ByteArray;->putShort(II)V

    return-void
.end method

.method toSmaliOperand(Lcom/reandroid/dex/smali/model/SmaliInstruction;)V
    .locals 2

    .line 413
    invoke-super {p0, p1}, Lcom/reandroid/dex/ins/Ins;->toSmaliOperand(Lcom/reandroid/dex/smali/model/SmaliInstruction;)V

    .line 414
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->getOperand()Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;

    move-result-object v0

    .line 415
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->getOperandType()Lcom/reandroid/dex/common/OperandType;

    move-result-object p1

    .line 416
    sget-object v1, Lcom/reandroid/dex/common/OperandType;->HEX:Lcom/reandroid/dex/common/OperandType;

    if-ne p1, v1, :cond_0

    .line 417
    check-cast v0, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliHexOperand;

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/SizeXIns;->getData()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliHexOperand;->setNumber(Ljava/lang/Number;)V

    return-void

    .line 418
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/dex/common/OperandType;->hasSectionId2()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 419
    check-cast v0, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliDualKeyOperand;

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/SizeXIns;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliDualKeyOperand;->setKey(Lcom/reandroid/dex/key/Key;)V

    .line 420
    check-cast p0, Lcom/reandroid/dex/key/DualKeyReference;

    .line 421
    invoke-interface {p0}, Lcom/reandroid/dex/key/DualKeyReference;->getKey2()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    .line 420
    invoke-virtual {v0, p0}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliDualKeyOperand;->setKey2(Lcom/reandroid/dex/key/Key;)V

    return-void

    .line 422
    :cond_1
    invoke-virtual {p1}, Lcom/reandroid/dex/common/OperandType;->hasSectionId()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 423
    check-cast v0, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliKeyOperand;

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/SizeXIns;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliKeyOperand;->setKey(Lcom/reandroid/dex/key/Key;)V

    return-void

    .line 424
    :cond_2
    sget-object v1, Lcom/reandroid/dex/common/OperandType;->LABEL:Lcom/reandroid/dex/common/OperandType;

    if-ne p1, v1, :cond_3

    .line 425
    check-cast v0, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliLabelOperand;

    .line 426
    invoke-virtual {v0}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliLabelOperand;->getLabel()Lcom/reandroid/dex/smali/model/SmaliLabel;

    move-result-object p1

    .line 427
    check-cast p0, Lcom/reandroid/dex/program/InstructionLabel;

    .line 428
    invoke-interface {p0}, Lcom/reandroid/dex/program/InstructionLabel;->getLabelName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/model/SmaliLabel;->setLabelName(Ljava/lang/String;)V

    :cond_3
    return-void
.end method

.method toSmaliRegisters(Lcom/reandroid/dex/smali/model/SmaliInstruction;)V
    .locals 4

    .line 433
    invoke-super {p0, p1}, Lcom/reandroid/dex/ins/Ins;->toSmaliRegisters(Lcom/reandroid/dex/smali/model/SmaliInstruction;)V

    .line 434
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->getRegisterSet()Lcom/reandroid/dex/smali/model/SmaliRegisterSet;

    move-result-object p1

    .line 435
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliRegisterSet;->getFormat()Lcom/reandroid/dex/common/RegisterFormat;

    move-result-object v0

    .line 436
    sget-object v1, Lcom/reandroid/dex/common/RegisterFormat;->NONE:Lcom/reandroid/dex/common/RegisterFormat;

    if-eq v0, v1, :cond_1

    .line 439
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/SizeXIns;->getRegistersIterator()Lcom/reandroid/dex/ins/RegistersIterator;

    move-result-object p0

    .line 440
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/RegistersIterator;->size()I

    move-result v1

    if-eqz v1, :cond_1

    const/4 v2, 0x0

    .line 444
    invoke-virtual {p0, v2}, Lcom/reandroid/dex/ins/RegistersIterator;->get(I)Lcom/reandroid/dex/ins/RegisterReference;

    move-result-object v2

    .line 445
    invoke-virtual {v2}, Lcom/reandroid/dex/ins/RegisterReference;->isParameter()Z

    move-result v3

    invoke-virtual {v2}, Lcom/reandroid/dex/ins/RegisterReference;->getNumber()I

    move-result v2

    invoke-virtual {p1, v3, v2}, Lcom/reandroid/dex/smali/model/SmaliRegisterSet;->addRegister(ZI)V

    .line 447
    invoke-virtual {v0}, Lcom/reandroid/dex/common/RegisterFormat;->isRange()Z

    move-result v0

    if-eqz v0, :cond_0

    add-int/lit8 v0, v1, -0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    :goto_0
    if-ge v0, v1, :cond_1

    .line 451
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/RegistersIterator;->get(I)Lcom/reandroid/dex/ins/RegisterReference;

    move-result-object v2

    .line 452
    invoke-virtual {v2}, Lcom/reandroid/dex/ins/RegisterReference;->isParameter()Z

    move-result v3

    invoke-virtual {v2}, Lcom/reandroid/dex/ins/RegisterReference;->getNumber()I

    move-result v2

    invoke-virtual {p1, v3, v2}, Lcom/reandroid/dex/smali/model/SmaliRegisterSet;->addRegister(ZI)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public usedIds()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/id/IdItem;",
            ">;"
        }
    .end annotation

    .line 307
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/SizeXIns;->getSectionId()Lcom/reandroid/dex/id/IdItem;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/collection/SingleIterator;->of(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public uses(Lcom/reandroid/dex/key/Key;)Z
    .locals 1

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 295
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/SizeXIns;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    if-nez p0, :cond_1

    return v0

    .line 299
    :cond_1
    invoke-virtual {p1, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 p0, 0x1

    return p0

    .line 302
    :cond_2
    invoke-interface {p0, p1}, Lcom/reandroid/dex/key/Key;->uses(Lcom/reandroid/dex/key/Key;)Z

    move-result p0

    return p0
.end method
