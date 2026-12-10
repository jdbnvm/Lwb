.class public abstract Lcom/reandroid/dex/smali/model/SmaliSwitchEntry;
.super Lcom/reandroid/dex/smali/model/Smali;


# instance fields
.field private final label:Lcom/reandroid/dex/smali/model/SmaliLabel;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/Smali;-><init>()V

    new-instance v0, Lcom/reandroid/dex/smali/model/SmaliLabel;

    invoke-direct {v0}, Lcom/reandroid/dex/smali/model/SmaliLabel;-><init>()V

    iput-object v0, p0, Lcom/reandroid/dex/smali/model/SmaliSwitchEntry;->label:Lcom/reandroid/dex/smali/model/SmaliLabel;

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/smali/model/SmaliLabel;->setParent(Lcom/reandroid/dex/smali/model/Smali;)V

    return-void
.end method


# virtual methods
.method public getLabel()Lcom/reandroid/dex/smali/model/SmaliLabel;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliSwitchEntry;->label:Lcom/reandroid/dex/smali/model/SmaliLabel;

    return-object p0
.end method

.method public getPayload()Lcom/reandroid/dex/smali/model/SmaliSwitchPayload;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/smali/model/SmaliSwitchPayload<",
            "*>;"
        }
    .end annotation

    const-class v0, Lcom/reandroid/dex/smali/model/SmaliSwitchPayload;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/model/SmaliSwitchEntry;->getParentInstance(Ljava/lang/Class;)Lcom/reandroid/dex/smali/model/Smali;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/ObjectsUtil;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/smali/model/SmaliSwitchPayload;

    return-object p0
.end method

.method public getRelativeOffset()Ljava/lang/Integer;
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliSwitchEntry;->getSwitch()Lcom/reandroid/dex/smali/model/SmaliInstruction;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliSwitchEntry;->getTargetInstruction()Lcom/reandroid/dex/smali/model/SmaliInstruction;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->getAddress()I

    move-result p0

    invoke-virtual {v0}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->getAddress()I

    move-result v0

    sub-int/2addr p0, v0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getSwitch()Lcom/reandroid/dex/smali/model/SmaliInstruction;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliSwitchEntry;->getPayload()Lcom/reandroid/dex/smali/model/SmaliSwitchPayload;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliSwitchPayload;->getSwitch()Lcom/reandroid/dex/smali/model/SmaliInstruction;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getTargetInstruction()Lcom/reandroid/dex/smali/model/SmaliInstruction;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliSwitchEntry;->getLabel()Lcom/reandroid/dex/smali/model/SmaliLabel;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliLabel;->getTargetInstruction()Lcom/reandroid/dex/smali/model/SmaliInstruction;

    move-result-object p0

    return-object p0
.end method
