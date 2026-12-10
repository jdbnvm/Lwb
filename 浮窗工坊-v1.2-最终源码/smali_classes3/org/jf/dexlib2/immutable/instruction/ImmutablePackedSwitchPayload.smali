.class public Lorg/jf/dexlib2/immutable/instruction/ImmutablePackedSwitchPayload;
.super Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction;
.source "ImmutablePackedSwitchPayload.java"

# interfaces
.implements Lorg/jf/dexlib2/iface/instruction/formats/PackedSwitchPayload;


# static fields
.field public static final OPCODE:Lorg/jf/dexlib2/Opcode;


# instance fields
.field protected final switchElements:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "+",
            "Lorg/jf/dexlib2/immutable/instruction/ImmutableSwitchElement;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 45
    sget-object v0, Lorg/jf/dexlib2/Opcode;->PACKED_SWITCH_PAYLOAD:Lorg/jf/dexlib2/Opcode;

    sput-object v0, Lorg/jf/dexlib2/immutable/instruction/ImmutablePackedSwitchPayload;->OPCODE:Lorg/jf/dexlib2/Opcode;

    return-void
.end method

.method public constructor <init>(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Lorg/jf/dexlib2/iface/instruction/SwitchElement;",
            ">;)V"
        }
    .end annotation

    .line 51
    sget-object v0, Lorg/jf/dexlib2/immutable/instruction/ImmutablePackedSwitchPayload;->OPCODE:Lorg/jf/dexlib2/Opcode;

    invoke-direct {p0, v0}, Lorg/jf/dexlib2/immutable/instruction/ImmutableInstruction;-><init>(Lorg/jf/dexlib2/Opcode;)V

    .line 52
    invoke-static {p1}, Lorg/jf/dexlib2/immutable/instruction/ImmutableSwitchElement;->immutableListOf(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Lorg/jf/dexlib2/util/Preconditions;->checkSequentialOrderedKeys(Ljava/util/Collection;)Ljava/util/Collection;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    iput-object p1, p0, Lorg/jf/dexlib2/immutable/instruction/ImmutablePackedSwitchPayload;->switchElements:Ljava/util/List;

    return-void
.end method

.method public static of(Lorg/jf/dexlib2/iface/instruction/formats/PackedSwitchPayload;)Lorg/jf/dexlib2/immutable/instruction/ImmutablePackedSwitchPayload;
    .locals 1

    .line 58
    instance-of v0, p0, Lorg/jf/dexlib2/immutable/instruction/ImmutablePackedSwitchPayload;

    if-eqz v0, :cond_0

    .line 59
    check-cast p0, Lorg/jf/dexlib2/immutable/instruction/ImmutablePackedSwitchPayload;

    return-object p0

    .line 61
    :cond_0
    new-instance v0, Lorg/jf/dexlib2/immutable/instruction/ImmutablePackedSwitchPayload;

    .line 62
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/formats/PackedSwitchPayload;->getSwitchElements()Ljava/util/List;

    move-result-object p0

    invoke-direct {v0, p0}, Lorg/jf/dexlib2/immutable/instruction/ImmutablePackedSwitchPayload;-><init>(Ljava/util/List;)V

    return-object v0
.end method


# virtual methods
.method public getCodeUnits()I
    .locals 0

    .line 70
    iget-object p0, p0, Lorg/jf/dexlib2/immutable/instruction/ImmutablePackedSwitchPayload;->switchElements:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    shl-int/lit8 p0, p0, 0x1

    add-int/lit8 p0, p0, 0x4

    return p0
.end method

.method public getFormat()Lorg/jf/dexlib2/Format;
    .locals 0

    .line 72
    sget-object p0, Lorg/jf/dexlib2/immutable/instruction/ImmutablePackedSwitchPayload;->OPCODE:Lorg/jf/dexlib2/Opcode;

    iget-object p0, p0, Lorg/jf/dexlib2/Opcode;->format:Lorg/jf/dexlib2/Format;

    return-object p0
.end method

.method public getSwitchElements()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "+",
            "Lorg/jf/dexlib2/iface/instruction/SwitchElement;",
            ">;"
        }
    .end annotation

    .line 67
    iget-object p0, p0, Lorg/jf/dexlib2/immutable/instruction/ImmutablePackedSwitchPayload;->switchElements:Ljava/util/List;

    return-object p0
.end method
