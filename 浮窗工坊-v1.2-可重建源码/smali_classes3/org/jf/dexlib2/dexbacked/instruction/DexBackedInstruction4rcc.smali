.class public Lorg/jf/dexlib2/dexbacked/instruction/DexBackedInstruction4rcc;
.super Lorg/jf/dexlib2/dexbacked/instruction/DexBackedInstruction;
.source "DexBackedInstruction4rcc.java"

# interfaces
.implements Lorg/jf/dexlib2/iface/instruction/formats/Instruction4rcc;


# direct methods
.method public constructor <init>(Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;Lorg/jf/dexlib2/Opcode;I)V
    .locals 0

    .line 46
    invoke-direct {p0, p1, p2, p3}, Lorg/jf/dexlib2/dexbacked/instruction/DexBackedInstruction;-><init>(Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;Lorg/jf/dexlib2/Opcode;I)V

    return-void
.end method


# virtual methods
.method public getReference()Lorg/jf/dexlib2/iface/reference/Reference;
    .locals 3

    .line 62
    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/instruction/DexBackedInstruction4rcc;->dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    iget-object v1, p0, Lorg/jf/dexlib2/dexbacked/instruction/DexBackedInstruction4rcc;->opcode:Lorg/jf/dexlib2/Opcode;

    iget v1, v1, Lorg/jf/dexlib2/Opcode;->referenceType:I

    iget-object v2, p0, Lorg/jf/dexlib2/dexbacked/instruction/DexBackedInstruction4rcc;->dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    .line 63
    invoke-virtual {v2}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->getDataBuffer()Lorg/jf/dexlib2/dexbacked/DexBuffer;

    move-result-object v2

    iget p0, p0, Lorg/jf/dexlib2/dexbacked/instruction/DexBackedInstruction4rcc;->instructionStart:I

    add-int/lit8 p0, p0, 0x2

    invoke-virtual {v2, p0}, Lorg/jf/dexlib2/dexbacked/DexBuffer;->readUshort(I)I

    move-result p0

    .line 62
    invoke-static {v0, v1, p0}, Lorg/jf/dexlib2/dexbacked/reference/DexBackedReference;->makeReference(Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;II)Lorg/jf/dexlib2/iface/reference/Reference;

    move-result-object p0

    return-object p0
.end method

.method public getReference2()Lorg/jf/dexlib2/iface/reference/Reference;
    .locals 3

    .line 73
    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/instruction/DexBackedInstruction4rcc;->dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    iget-object v1, p0, Lorg/jf/dexlib2/dexbacked/instruction/DexBackedInstruction4rcc;->opcode:Lorg/jf/dexlib2/Opcode;

    iget v1, v1, Lorg/jf/dexlib2/Opcode;->referenceType2:I

    iget-object v2, p0, Lorg/jf/dexlib2/dexbacked/instruction/DexBackedInstruction4rcc;->dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    .line 74
    invoke-virtual {v2}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->getDataBuffer()Lorg/jf/dexlib2/dexbacked/DexBuffer;

    move-result-object v2

    iget p0, p0, Lorg/jf/dexlib2/dexbacked/instruction/DexBackedInstruction4rcc;->instructionStart:I

    add-int/lit8 p0, p0, 0x6

    invoke-virtual {v2, p0}, Lorg/jf/dexlib2/dexbacked/DexBuffer;->readUshort(I)I

    move-result p0

    .line 73
    invoke-static {v0, v1, p0}, Lorg/jf/dexlib2/dexbacked/reference/DexBackedReference;->makeReference(Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;II)Lorg/jf/dexlib2/iface/reference/Reference;

    move-result-object p0

    return-object p0
.end method

.method public getReferenceType()I
    .locals 0

    .line 68
    iget-object p0, p0, Lorg/jf/dexlib2/dexbacked/instruction/DexBackedInstruction4rcc;->opcode:Lorg/jf/dexlib2/Opcode;

    iget p0, p0, Lorg/jf/dexlib2/Opcode;->referenceType:I

    return p0
.end method

.method public getReferenceType2()I
    .locals 0

    .line 79
    iget-object p0, p0, Lorg/jf/dexlib2/dexbacked/instruction/DexBackedInstruction4rcc;->opcode:Lorg/jf/dexlib2/Opcode;

    iget p0, p0, Lorg/jf/dexlib2/Opcode;->referenceType2:I

    return p0
.end method

.method public getRegisterCount()I
    .locals 1

    .line 51
    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/instruction/DexBackedInstruction4rcc;->dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {v0}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->getDataBuffer()Lorg/jf/dexlib2/dexbacked/DexBuffer;

    move-result-object v0

    iget p0, p0, Lorg/jf/dexlib2/dexbacked/instruction/DexBackedInstruction4rcc;->instructionStart:I

    add-int/lit8 p0, p0, 0x1

    invoke-virtual {v0, p0}, Lorg/jf/dexlib2/dexbacked/DexBuffer;->readUbyte(I)I

    move-result p0

    return p0
.end method

.method public getStartRegister()I
    .locals 1

    .line 56
    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/instruction/DexBackedInstruction4rcc;->dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {v0}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->getDataBuffer()Lorg/jf/dexlib2/dexbacked/DexBuffer;

    move-result-object v0

    iget p0, p0, Lorg/jf/dexlib2/dexbacked/instruction/DexBackedInstruction4rcc;->instructionStart:I

    add-int/lit8 p0, p0, 0x4

    invoke-virtual {v0, p0}, Lorg/jf/dexlib2/dexbacked/DexBuffer;->readUshort(I)I

    move-result p0

    return p0
.end method
