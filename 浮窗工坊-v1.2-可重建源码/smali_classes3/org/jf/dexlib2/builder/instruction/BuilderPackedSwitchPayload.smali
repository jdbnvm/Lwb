.class public Lorg/jf/dexlib2/builder/instruction/BuilderPackedSwitchPayload;
.super Lorg/jf/dexlib2/builder/BuilderSwitchPayload;
.source "BuilderPackedSwitchPayload.java"

# interfaces
.implements Lorg/jf/dexlib2/iface/instruction/formats/PackedSwitchPayload;


# static fields
.field public static final OPCODE:Lorg/jf/dexlib2/Opcode;


# instance fields
.field protected final switchElements:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/jf/dexlib2/builder/instruction/BuilderSwitchElement;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 47
    sget-object v0, Lorg/jf/dexlib2/Opcode;->PACKED_SWITCH_PAYLOAD:Lorg/jf/dexlib2/Opcode;

    sput-object v0, Lorg/jf/dexlib2/builder/instruction/BuilderPackedSwitchPayload;->OPCODE:Lorg/jf/dexlib2/Opcode;

    return-void
.end method

.method public constructor <init>(ILjava/util/List;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "+",
            "Lorg/jf/dexlib2/builder/Label;",
            ">;)V"
        }
    .end annotation

    .line 54
    sget-object v0, Lorg/jf/dexlib2/builder/instruction/BuilderPackedSwitchPayload;->OPCODE:Lorg/jf/dexlib2/Opcode;

    invoke-direct {p0, v0}, Lorg/jf/dexlib2/builder/BuilderSwitchPayload;-><init>(Lorg/jf/dexlib2/Opcode;)V

    if-nez p2, :cond_0

    .line 56
    invoke-static {}, Lorg/jf/util/collection/EmptyList;->of()Lorg/jf/util/collection/EmptyList;

    move-result-object p1

    iput-object p1, p0, Lorg/jf/dexlib2/builder/instruction/BuilderPackedSwitchPayload;->switchElements:Ljava/util/List;

    return-void

    .line 58
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lorg/jf/dexlib2/builder/instruction/BuilderPackedSwitchPayload;->switchElements:Ljava/util/List;

    .line 60
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jf/dexlib2/builder/Label;

    .line 61
    iget-object v1, p0, Lorg/jf/dexlib2/builder/instruction/BuilderPackedSwitchPayload;->switchElements:Ljava/util/List;

    new-instance v2, Lorg/jf/dexlib2/builder/instruction/BuilderSwitchElement;

    add-int/lit8 v3, p1, 0x1

    invoke-direct {v2, p0, p1, v0}, Lorg/jf/dexlib2/builder/instruction/BuilderSwitchElement;-><init>(Lorg/jf/dexlib2/builder/BuilderSwitchPayload;ILorg/jf/dexlib2/builder/Label;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move p1, v3

    goto :goto_0

    :cond_1
    return-void
.end method


# virtual methods
.method public getCodeUnits()I
    .locals 0

    .line 71
    iget-object p0, p0, Lorg/jf/dexlib2/builder/instruction/BuilderPackedSwitchPayload;->switchElements:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    shl-int/lit8 p0, p0, 0x1

    add-int/lit8 p0, p0, 0x4

    return p0
.end method

.method public getFormat()Lorg/jf/dexlib2/Format;
    .locals 0

    .line 73
    sget-object p0, Lorg/jf/dexlib2/builder/instruction/BuilderPackedSwitchPayload;->OPCODE:Lorg/jf/dexlib2/Opcode;

    iget-object p0, p0, Lorg/jf/dexlib2/Opcode;->format:Lorg/jf/dexlib2/Format;

    return-object p0
.end method

.method public getSwitchElements()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/jf/dexlib2/builder/instruction/BuilderSwitchElement;",
            ">;"
        }
    .end annotation

    .line 68
    iget-object p0, p0, Lorg/jf/dexlib2/builder/instruction/BuilderPackedSwitchPayload;->switchElements:Ljava/util/List;

    return-object p0
.end method
