.class public Lorg/jf/dexlib2/builder/instruction/BuilderSwitchElement;
.super Ljava/lang/Object;

# interfaces
.implements Lorg/jf/dexlib2/iface/instruction/SwitchElement;


# instance fields
.field private final key:I

.field parent:Lorg/jf/dexlib2/builder/BuilderSwitchPayload;

.field private final target:Lorg/jf/dexlib2/builder/Label;


# direct methods
.method public constructor <init>(Lorg/jf/dexlib2/builder/BuilderSwitchPayload;ILorg/jf/dexlib2/builder/Label;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/jf/dexlib2/builder/instruction/BuilderSwitchElement;->parent:Lorg/jf/dexlib2/builder/BuilderSwitchPayload;

    iput p2, p0, Lorg/jf/dexlib2/builder/instruction/BuilderSwitchElement;->key:I

    iput-object p3, p0, Lorg/jf/dexlib2/builder/instruction/BuilderSwitchElement;->target:Lorg/jf/dexlib2/builder/Label;

    return-void
.end method


# virtual methods
.method public getKey()I
    .locals 0

    iget p0, p0, Lorg/jf/dexlib2/builder/instruction/BuilderSwitchElement;->key:I

    return p0
.end method

.method public getOffset()I
    .locals 1

    iget-object v0, p0, Lorg/jf/dexlib2/builder/instruction/BuilderSwitchElement;->target:Lorg/jf/dexlib2/builder/Label;

    invoke-virtual {v0}, Lorg/jf/dexlib2/builder/Label;->getCodeAddress()I

    move-result v0

    iget-object p0, p0, Lorg/jf/dexlib2/builder/instruction/BuilderSwitchElement;->parent:Lorg/jf/dexlib2/builder/BuilderSwitchPayload;

    invoke-virtual {p0}, Lorg/jf/dexlib2/builder/BuilderSwitchPayload;->getReferrer()Lorg/jf/dexlib2/builder/MethodLocation;

    move-result-object p0

    invoke-virtual {p0}, Lorg/jf/dexlib2/builder/MethodLocation;->getCodeAddress()I

    move-result p0

    sub-int/2addr v0, p0

    return v0
.end method

.method public getTarget()Lorg/jf/dexlib2/builder/Label;
    .locals 0

    iget-object p0, p0, Lorg/jf/dexlib2/builder/instruction/BuilderSwitchElement;->target:Lorg/jf/dexlib2/builder/Label;

    return-object p0
.end method
