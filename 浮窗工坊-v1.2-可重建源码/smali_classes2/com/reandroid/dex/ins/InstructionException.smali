.class public Lcom/reandroid/dex/ins/InstructionException;
.super Lcom/reandroid/dex/base/DexException;
.source "InstructionException.java"


# instance fields
.field private final ins:Lcom/reandroid/dex/ins/Ins;


# direct methods
.method public constructor <init>(Ljava/lang/String;Lcom/reandroid/dex/ins/Ins;)V
    .locals 0

    .line 30
    invoke-direct {p0, p1}, Lcom/reandroid/dex/base/DexException;-><init>(Ljava/lang/String;)V

    .line 31
    iput-object p2, p0, Lcom/reandroid/dex/ins/InstructionException;->ins:Lcom/reandroid/dex/ins/Ins;

    return-void
.end method

.method private appendDex(Ljava/lang/StringBuilder;)V
    .locals 1

    .line 74
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InstructionException;->getIns()Lcom/reandroid/dex/ins/Ins;

    move-result-object p0

    const-class v0, Lcom/reandroid/dex/sections/DexLayoutBlock;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/Ins;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/sections/DexLayoutBlock;

    if-eqz p0, :cond_0

    .line 78
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexLayoutBlock;->getDexContainerBlock()Lcom/reandroid/dex/sections/DexContainerBlock;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexContainerBlock;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_1

    :cond_0
    return-void

    .line 82
    :cond_1
    const-string v0, "dex = "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 83
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 84
    const-string p0, ", "

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void
.end method

.method private appendMethod(Ljava/lang/StringBuilder;)Z
    .locals 2

    .line 50
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InstructionException;->getIns()Lcom/reandroid/dex/ins/Ins;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/ins/Ins;->getInstructionList()Lcom/reandroid/dex/data/InstructionList;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 54
    :cond_0
    invoke-virtual {v0}, Lcom/reandroid/dex/data/InstructionList;->getCodeItem()Lcom/reandroid/dex/data/CodeItem;

    move-result-object v0

    .line 55
    invoke-virtual {v0}, Lcom/reandroid/dex/data/CodeItem;->getMethodDef()Lcom/reandroid/dex/data/MethodDef;

    move-result-object v0

    if-nez v0, :cond_1

    return v1

    .line 59
    :cond_1
    invoke-virtual {v0}, Lcom/reandroid/dex/data/MethodDef;->getId()Lcom/reandroid/dex/id/IdItem;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/id/MethodId;

    if-nez v0, :cond_2

    return v1

    .line 63
    :cond_2
    const-string v1, "class = "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 64
    invoke-virtual {v0}, Lcom/reandroid/dex/id/MethodId;->getDefining()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 65
    const-string v1, ", method = "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 66
    invoke-virtual {v0}, Lcom/reandroid/dex/id/MethodId;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 67
    invoke-virtual {v0}, Lcom/reandroid/dex/id/MethodId;->getProtoId()Lcom/reandroid/dex/id/ProtoId;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 68
    const-string v0, " { ... "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 69
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InstructionException;->getIns()Lcom/reandroid/dex/ins/Ins;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 70
    const-string p0, " ... }"

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 p0, 0x1

    return p0
.end method


# virtual methods
.method public getIns()Lcom/reandroid/dex/ins/Ins;
    .locals 0

    .line 35
    iget-object p0, p0, Lcom/reandroid/dex/ins/InstructionException;->ins:Lcom/reandroid/dex/ins/Ins;

    return-object p0
.end method

.method public getMessage()Ljava/lang/String;
    .locals 2

    .line 39
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 40
    invoke-super {p0}, Lcom/reandroid/dex/base/DexException;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 41
    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 42
    invoke-direct {p0, v0}, Lcom/reandroid/dex/ins/InstructionException;->appendDex(Ljava/lang/StringBuilder;)V

    .line 43
    invoke-direct {p0, v0}, Lcom/reandroid/dex/ins/InstructionException;->appendMethod(Ljava/lang/StringBuilder;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 44
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InstructionException;->getIns()Lcom/reandroid/dex/ins/Ins;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 46
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
