.class public Lorg/jf/dexlib2/dexbacked/instruction/DexBackedInstruction22s;
.super Lorg/jf/dexlib2/dexbacked/instruction/DexBackedInstruction;
.source "DexBackedInstruction22s.java"

# interfaces
.implements Lorg/jf/dexlib2/iface/instruction/formats/Instruction22s;


# direct methods
.method public constructor <init>(Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;Lorg/jf/dexlib2/Opcode;I)V
    .locals 0

    .line 45
    invoke-direct {p0, p1, p2, p3}, Lorg/jf/dexlib2/dexbacked/instruction/DexBackedInstruction;-><init>(Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;Lorg/jf/dexlib2/Opcode;I)V

    return-void
.end method


# virtual methods
.method public getNarrowLiteral()I
    .locals 1

    .line 59
    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/instruction/DexBackedInstruction22s;->dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {v0}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->getDataBuffer()Lorg/jf/dexlib2/dexbacked/DexBuffer;

    move-result-object v0

    iget p0, p0, Lorg/jf/dexlib2/dexbacked/instruction/DexBackedInstruction22s;->instructionStart:I

    add-int/lit8 p0, p0, 0x2

    invoke-virtual {v0, p0}, Lorg/jf/dexlib2/dexbacked/DexBuffer;->readShort(I)I

    move-result p0

    return p0
.end method

.method public getRegisterA()I
    .locals 1

    .line 50
    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/instruction/DexBackedInstruction22s;->dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {v0}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->getDataBuffer()Lorg/jf/dexlib2/dexbacked/DexBuffer;

    move-result-object v0

    iget p0, p0, Lorg/jf/dexlib2/dexbacked/instruction/DexBackedInstruction22s;->instructionStart:I

    add-int/lit8 p0, p0, 0x1

    invoke-virtual {v0, p0}, Lorg/jf/dexlib2/dexbacked/DexBuffer;->readByte(I)I

    move-result p0

    invoke-static {p0}, Lorg/jf/util/NibbleUtils;->extractLowUnsignedNibble(I)I

    move-result p0

    return p0
.end method

.method public getRegisterB()I
    .locals 1

    .line 55
    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/instruction/DexBackedInstruction22s;->dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {v0}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->getDataBuffer()Lorg/jf/dexlib2/dexbacked/DexBuffer;

    move-result-object v0

    iget p0, p0, Lorg/jf/dexlib2/dexbacked/instruction/DexBackedInstruction22s;->instructionStart:I

    add-int/lit8 p0, p0, 0x1

    invoke-virtual {v0, p0}, Lorg/jf/dexlib2/dexbacked/DexBuffer;->readByte(I)I

    move-result p0

    invoke-static {p0}, Lorg/jf/util/NibbleUtils;->extractHighUnsignedNibble(I)I

    move-result p0

    return p0
.end method

.method public getWideLiteral()J
    .locals 2

    .line 61
    invoke-virtual {p0}, Lorg/jf/dexlib2/dexbacked/instruction/DexBackedInstruction22s;->getNarrowLiteral()I

    move-result p0

    int-to-long v0, p0

    return-wide v0
.end method
