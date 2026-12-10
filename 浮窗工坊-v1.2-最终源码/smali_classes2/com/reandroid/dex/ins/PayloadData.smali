.class public abstract Lcom/reandroid/dex/ins/PayloadData;
.super Lcom/reandroid/dex/ins/Ins;
.source "PayloadData.java"

# interfaces
.implements Lcom/reandroid/dex/smali/SmaliRegion;
.implements Ljava/lang/Iterable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T::",
        "Lcom/reandroid/dex/ins/PayloadEntry;",
        ">",
        "Lcom/reandroid/dex/ins/Ins;",
        "Lcom/reandroid/dex/smali/SmaliRegion;",
        "Ljava/lang/Iterable<",
        "TT;>;"
    }
.end annotation


# direct methods
.method public constructor <init>(ILcom/reandroid/dex/ins/Opcode;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Lcom/reandroid/dex/ins/Opcode<",
            "*>;)V"
        }
    .end annotation

    add-int/lit8 p1, p1, 0x1

    .line 31
    invoke-direct {p0, p1, p2}, Lcom/reandroid/dex/ins/Ins;-><init>(ILcom/reandroid/dex/ins/Opcode;)V

    .line 32
    new-instance p1, Lcom/reandroid/arsc/item/ShortItem;

    invoke-direct {p1}, Lcom/reandroid/arsc/item/ShortItem;-><init>()V

    .line 33
    invoke-virtual {p2}, Lcom/reandroid/dex/ins/Opcode;->getValue()I

    move-result p2

    invoke-virtual {p1, p2}, Lcom/reandroid/arsc/item/ShortItem;->set(I)V

    const/4 p2, 0x0

    .line 34
    invoke-virtual {p0, p2, p1}, Lcom/reandroid/dex/ins/PayloadData;->addChild(ILcom/reandroid/arsc/base/Block;)V

    return-void
.end method

.method private getNopAlignment()Lcom/reandroid/dex/ins/InsNop;
    .locals 1

    .line 75
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/PayloadData;->getInstructionList()Lcom/reandroid/dex/data/InstructionList;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 77
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/PayloadData;->getIndex()I

    move-result p0

    add-int/lit8 p0, p0, -0x1

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/data/InstructionList;->get(I)Lcom/reandroid/dex/ins/Ins;

    move-result-object p0

    .line 78
    instance-of v0, p0, Lcom/reandroid/dex/ins/InsNop;

    if-eqz v0, :cond_0

    .line 79
    check-cast p0, Lcom/reandroid/dex/ins/InsNop;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 3

    if-ne p1, p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 v0, 0x0

    if-eqz p1, :cond_2

    .line 113
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    if-ne v1, v2, :cond_2

    .line 116
    check-cast p1, Lcom/reandroid/dex/ins/PayloadData;

    .line 117
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/PayloadData;->getIndex()I

    move-result v1

    invoke-virtual {p1}, Lcom/reandroid/dex/ins/PayloadData;->getIndex()I

    move-result v2

    if-eq v1, v2, :cond_1

    return v0

    .line 120
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/PayloadData;->getChildes()[Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/ins/PayloadData;->getChildes()[Lcom/reandroid/arsc/base/Block;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/reandroid/arsc/base/Block;->areEqual([Lcom/reandroid/arsc/base/Block;[Lcom/reandroid/arsc/base/Block;)Z

    move-result p0

    return p0

    :cond_2
    return v0
.end method

.method public abstract fromSmali(Lcom/reandroid/dex/smali/model/SmaliInstruction;)V
.end method

.method public abstract get(I)Lcom/reandroid/dex/ins/PayloadEntry;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TT;"
        }
    .end annotation
.end method

.method public abstract getReferences()Ljava/util/Iterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/item/IntegerReference;",
            ">;"
        }
    .end annotation
.end method

.method public hashCode()I
    .locals 1

    .line 125
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/PayloadData;->getChildes()[Lcom/reandroid/arsc/base/Block;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/arsc/base/Block;->hashCodeOf([Lcom/reandroid/arsc/base/Block;)I

    move-result v0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/PayloadData;->getIndex()I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public isEmpty()Z
    .locals 0

    .line 43
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/PayloadData;->size()I

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public abstract iterator()Ljava/util/Iterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "TT;>;"
        }
    .end annotation
.end method

.method protected onPreRefresh()V
    .locals 0

    .line 87
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/PayloadData;->updateNopAlignment()V

    .line 88
    invoke-super {p0}, Lcom/reandroid/dex/ins/Ins;->onPreRefresh()V

    return-void
.end method

.method releaseLock(Ljava/lang/Object;)V
    .locals 0

    if-eqz p1, :cond_0

    .line 55
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/PayloadData;->getInsBlockList()Lcom/reandroid/dex/ins/InsBlockList;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/InsBlockList;->unlinkLocked(Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method requestLock()Ljava/lang/Object;
    .locals 0

    .line 47
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/PayloadData;->getInsBlockList()Lcom/reandroid/dex/ins/InsBlockList;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 49
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsBlockList;->linkLocked()Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public abstract setSize(I)V
.end method

.method public abstract size()I
.end method

.method toSmaliEntries(Lcom/reandroid/dex/smali/model/SmaliInstruction;)V
    .locals 0

    return-void
.end method

.method toSmaliOperand(Lcom/reandroid/dex/smali/model/SmaliInstruction;)V
    .locals 0

    .line 98
    invoke-super {p0, p1}, Lcom/reandroid/dex/ins/Ins;->toSmaliOperand(Lcom/reandroid/dex/smali/model/SmaliInstruction;)V

    return-void
.end method

.method toSmaliOthers(Lcom/reandroid/dex/smali/model/SmaliInstruction;)V
    .locals 0

    .line 102
    invoke-super {p0, p1}, Lcom/reandroid/dex/ins/Ins;->toSmaliOthers(Lcom/reandroid/dex/smali/model/SmaliInstruction;)V

    .line 103
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/PayloadData;->toSmaliEntries(Lcom/reandroid/dex/smali/model/SmaliInstruction;)V

    return-void
.end method

.method updateNopAlignment()V
    .locals 3

    .line 59
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/PayloadData;->getInstructionList()Lcom/reandroid/dex/data/InstructionList;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 63
    invoke-virtual {v0, p0}, Lcom/reandroid/dex/data/InstructionList;->countUpTo(Lcom/reandroid/arsc/base/Block;)I

    move-result v1

    .line 64
    rem-int/lit8 v1, v1, 0x4

    if-nez v1, :cond_1

    :cond_0
    return-void

    .line 67
    :cond_1
    invoke-direct {p0}, Lcom/reandroid/dex/ins/PayloadData;->getNopAlignment()Lcom/reandroid/dex/ins/InsNop;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 69
    invoke-virtual {v0, v1}, Lcom/reandroid/dex/data/InstructionList;->remove(Lcom/reandroid/dex/ins/Ins;)Z

    return-void

    .line 71
    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/PayloadData;->getIndex()I

    move-result p0

    sget-object v1, Lcom/reandroid/dex/ins/Opcode;->NOP:Lcom/reandroid/dex/ins/Opcode;

    invoke-virtual {v1}, Lcom/reandroid/dex/ins/Opcode;->newInstance()Lcom/reandroid/dex/ins/Ins;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, p0, v1}, Lcom/reandroid/dex/data/InstructionList;->add(ZILcom/reandroid/dex/ins/Ins;)V

    return-void
.end method
