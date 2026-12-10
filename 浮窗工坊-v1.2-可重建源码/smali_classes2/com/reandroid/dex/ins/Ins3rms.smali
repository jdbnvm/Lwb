.class public Lcom/reandroid/dex/ins/Ins3rms;
.super Lcom/reandroid/dex/ins/Size6Ins;
.source "Ins3rms.java"

# interfaces
.implements Lcom/reandroid/dex/ins/RegistersSet;


# direct methods
.method public constructor <init>(Lcom/reandroid/dex/ins/Opcode;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/ins/Opcode<",
            "*>;)V"
        }
    .end annotation

    .line 21
    invoke-direct {p0, p1}, Lcom/reandroid/dex/ins/Size6Ins;-><init>(Lcom/reandroid/dex/ins/Opcode;)V

    return-void
.end method


# virtual methods
.method public getRegister(I)I
    .locals 1

    const/4 v0, 0x4

    .line 33
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/Ins3rms;->getShortUnsigned(I)I

    move-result p0

    add-int/2addr p0, p1

    return p0
.end method

.method public getRegistersCount()I
    .locals 1

    const/4 v0, 0x1

    .line 26
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/Ins3rms;->getByteUnsigned(I)I

    move-result p0

    return p0
.end method

.method public setRegister(II)V
    .locals 0

    if-eqz p1, :cond_0

    add-int/lit8 p2, p2, 0x1

    .line 38
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins3rms;->getRegister()I

    move-result p1

    sub-int/2addr p2, p1

    const/4 p1, 0x2

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/ins/Ins3rms;->setShort(II)V

    return-void

    :cond_0
    const/4 p1, 0x4

    .line 40
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/ins/Ins3rms;->setShort(II)V

    return-void
.end method

.method public setRegistersCount(I)V
    .locals 0

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 46
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins3rms;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " {"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins3rms;->getRegistersIterator()Lcom/reandroid/dex/ins/RegistersIterator;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "}, "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins3rms;->getSectionId()Lcom/reandroid/dex/id/IdItem;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
