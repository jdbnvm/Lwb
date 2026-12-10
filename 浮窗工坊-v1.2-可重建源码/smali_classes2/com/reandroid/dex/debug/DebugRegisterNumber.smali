.class abstract Lcom/reandroid/dex/debug/DebugRegisterNumber;
.super Lcom/reandroid/dex/debug/DebugElementBlock;
.source "DebugRegisterNumber.java"


# instance fields
.field private final registerNumber:Lcom/reandroid/dex/base/Ule128Item;


# direct methods
.method constructor <init>(II)V
    .locals 1

    const/4 v0, 0x1

    add-int/2addr p1, v0

    .line 32
    invoke-direct {p0, p1, p2}, Lcom/reandroid/dex/debug/DebugElementBlock;-><init>(II)V

    .line 33
    new-instance p1, Lcom/reandroid/dex/base/Ule128Item;

    invoke-direct {p1}, Lcom/reandroid/dex/base/Ule128Item;-><init>()V

    iput-object p1, p0, Lcom/reandroid/dex/debug/DebugRegisterNumber;->registerNumber:Lcom/reandroid/dex/base/Ule128Item;

    .line 34
    invoke-virtual {p0, v0, p1}, Lcom/reandroid/dex/debug/DebugRegisterNumber;->addChild(ILcom/reandroid/arsc/base/Block;)V

    return-void
.end method

.method constructor <init>(ILcom/reandroid/dex/debug/DebugElementType;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Lcom/reandroid/dex/debug/DebugElementType<",
            "*>;)V"
        }
    .end annotation

    .line 37
    invoke-virtual {p2}, Lcom/reandroid/dex/debug/DebugElementType;->getFlag()I

    move-result p2

    invoke-direct {p0, p1, p2}, Lcom/reandroid/dex/debug/DebugRegisterNumber;-><init>(II)V

    return-void
.end method


# virtual methods
.method public appendLabelName(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 49
    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugRegisterNumber;->isValid()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 50
    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugRegisterNumber;->getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/smali/SmaliDirective;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    .line 51
    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugRegisterNumber;->getRegisterNumber()I

    move-result p0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendRegister(I)V

    :cond_0
    return-void
.end method

.method compareDetailElement(Lcom/reandroid/dex/debug/DebugElementBlock;)I
    .locals 0

    .line 72
    check-cast p1, Lcom/reandroid/dex/debug/DebugRegisterNumber;

    .line 73
    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugRegisterNumber;->getRegisterNumber()I

    move-result p0

    invoke-virtual {p1}, Lcom/reandroid/dex/debug/DebugRegisterNumber;->getRegisterNumber()I

    move-result p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/CompareUtil;->compare(II)I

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

    if-eqz p1, :cond_1

    .line 81
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-ne v2, v3, :cond_1

    .line 84
    check-cast p1, Lcom/reandroid/dex/debug/DebugRegisterNumber;

    .line 85
    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugRegisterNumber;->getFlag()I

    move-result v2

    invoke-virtual {p1}, Lcom/reandroid/dex/debug/DebugRegisterNumber;->getFlag()I

    move-result v3

    if-ne v2, v3, :cond_1

    iget-object p0, p0, Lcom/reandroid/dex/debug/DebugRegisterNumber;->registerNumber:Lcom/reandroid/dex/base/Ule128Item;

    .line 86
    invoke-virtual {p0}, Lcom/reandroid/dex/base/Ule128Item;->get()I

    move-result p0

    iget-object p1, p1, Lcom/reandroid/dex/debug/DebugRegisterNumber;->registerNumber:Lcom/reandroid/dex/base/Ule128Item;

    invoke-virtual {p1}, Lcom/reandroid/dex/base/Ule128Item;->get()I

    move-result p1

    if-ne p0, p1, :cond_1

    return v0

    :cond_1
    return v1
.end method

.method public fromSmali(Lcom/reandroid/dex/smali/model/Smali;)V
    .locals 0

    .line 64
    invoke-super {p0, p1}, Lcom/reandroid/dex/debug/DebugElementBlock;->fromSmali(Lcom/reandroid/dex/smali/model/Smali;)V

    .line 65
    check-cast p1, Lcom/reandroid/dex/smali/model/SmaliDebugElement;

    .line 66
    check-cast p1, Lcom/reandroid/dex/smali/model/SmaliDebugRegister;

    .line 67
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliDebugRegister;->getRegister()Lcom/reandroid/dex/common/Register;

    move-result-object p1

    invoke-virtual {p1}, Lcom/reandroid/dex/common/Register;->getValue()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/debug/DebugRegisterNumber;->setRegister(I)V

    return-void
.end method

.method public getRegisterNumber()I
    .locals 0

    .line 41
    iget-object p0, p0, Lcom/reandroid/dex/debug/DebugRegisterNumber;->registerNumber:Lcom/reandroid/dex/base/Ule128Item;

    invoke-virtual {p0}, Lcom/reandroid/dex/base/Ule128Item;->get()I

    move-result p0

    return p0
.end method

.method public hashCode()I
    .locals 1

    .line 90
    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugRegisterNumber;->getFlag()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    .line 91
    iget-object p0, p0, Lcom/reandroid/dex/debug/DebugRegisterNumber;->registerNumber:Lcom/reandroid/dex/base/Ule128Item;

    invoke-virtual {p0}, Lcom/reandroid/dex/base/Ule128Item;->get()I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public merge(Lcom/reandroid/dex/debug/DebugElementBlock;)V
    .locals 0

    .line 57
    invoke-super {p0, p1}, Lcom/reandroid/dex/debug/DebugElementBlock;->merge(Lcom/reandroid/dex/debug/DebugElementBlock;)V

    .line 58
    check-cast p1, Lcom/reandroid/dex/debug/DebugRegisterNumber;

    .line 59
    iget-object p0, p0, Lcom/reandroid/dex/debug/DebugRegisterNumber;->registerNumber:Lcom/reandroid/dex/base/Ule128Item;

    iget-object p1, p1, Lcom/reandroid/dex/debug/DebugRegisterNumber;->registerNumber:Lcom/reandroid/dex/base/Ule128Item;

    invoke-virtual {p1}, Lcom/reandroid/dex/base/Ule128Item;->get()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/base/Ule128Item;->set(I)V

    return-void
.end method

.method public setRegister(I)V
    .locals 0

    .line 44
    iget-object p0, p0, Lcom/reandroid/dex/debug/DebugRegisterNumber;->registerNumber:Lcom/reandroid/dex/base/Ule128Item;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/base/Ule128Item;->set(I)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 97
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugRegisterNumber;->getElementType()Lcom/reandroid/dex/debug/DebugElementType;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " v"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugRegisterNumber;->getRegisterNumber()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
