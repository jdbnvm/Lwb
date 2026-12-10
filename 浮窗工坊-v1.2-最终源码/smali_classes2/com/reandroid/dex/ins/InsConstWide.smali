.class public Lcom/reandroid/dex/ins/InsConstWide;
.super Lcom/reandroid/dex/ins/Ins51l;
.source "InsConstWide.java"

# interfaces
.implements Lcom/reandroid/dex/ins/ConstNumberLong;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 25
    sget-object v0, Lcom/reandroid/dex/ins/Opcode;->CONST_WIDE:Lcom/reandroid/dex/ins/Opcode;

    invoke-direct {p0, v0}, Lcom/reandroid/dex/ins/Ins51l;-><init>(Lcom/reandroid/dex/ins/Opcode;)V

    return-void
.end method


# virtual methods
.method appendHexData(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 56
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsConstWide;->getLong()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/reandroid/dex/smali/SmaliWriter;->appendHex(J)V

    return-void
.end method

.method public getDataAsLong()J
    .locals 2

    .line 39
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsConstWide;->getLong()J

    move-result-wide v0

    return-wide v0
.end method

.method public getLong()J
    .locals 2

    .line 34
    invoke-super {p0}, Lcom/reandroid/dex/ins/Ins51l;->getLong()J

    move-result-wide v0

    return-wide v0
.end method

.method public getRegister()I
    .locals 1

    const/4 v0, 0x0

    .line 47
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/InsConstWide;->getRegister(I)I

    move-result p0

    return p0
.end method

.method public set(J)V
    .locals 0

    .line 30
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/ins/InsConstWide;->setLong(J)V

    return-void
.end method

.method public setData(J)V
    .locals 0

    .line 43
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/ins/InsConstWide;->set(J)V

    return-void
.end method

.method public setRegister(I)V
    .locals 1

    const/4 v0, 0x0

    .line 51
    invoke-virtual {p0, v0, p1}, Lcom/reandroid/dex/ins/InsConstWide;->setRegister(II)V

    return-void
.end method
