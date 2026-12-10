.class public Lcom/reandroid/dex/ins/InsConstWideHigh16;
.super Lcom/reandroid/dex/ins/Ins21lh;

# interfaces
.implements Lcom/reandroid/dex/ins/ConstNumberLong;


# direct methods
.method public constructor <init>()V
    .locals 1

    sget-object v0, Lcom/reandroid/dex/ins/Opcode;->CONST_WIDE_HIGH16:Lcom/reandroid/dex/ins/Opcode;

    invoke-direct {p0, v0}, Lcom/reandroid/dex/ins/Ins21lh;-><init>(Lcom/reandroid/dex/ins/Opcode;)V

    return-void
.end method


# virtual methods
.method public getLong()J
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsConstWideHigh16;->getDataAsLong()J

    move-result-wide v0

    return-wide v0
.end method

.method public getRegister()I
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/InsConstWideHigh16;->getRegister(I)I

    move-result p0

    return p0
.end method

.method public set(J)V
    .locals 0

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/ins/InsConstWideHigh16;->setLong(J)V

    return-void
.end method

.method public setRegister(I)V
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/dex/ins/InsConstWideHigh16;->setRegister(II)V

    return-void
.end method
