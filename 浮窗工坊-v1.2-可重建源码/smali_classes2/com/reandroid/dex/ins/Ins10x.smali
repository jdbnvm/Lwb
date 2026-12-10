.class public Lcom/reandroid/dex/ins/Ins10x;
.super Lcom/reandroid/dex/ins/Size2Ins;
.source "Ins10x.java"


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

    .line 25
    invoke-direct {p0, p1}, Lcom/reandroid/dex/ins/Size2Ins;-><init>(Lcom/reandroid/dex/ins/Opcode;)V

    return-void
.end method


# virtual methods
.method public appendCode(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 36
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins10x;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Opcode;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    return-void
.end method

.method public fromSmali(Lcom/reandroid/dex/smali/model/SmaliInstruction;)V
    .locals 0

    .line 40
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/Ins10x;->validateOpcode(Lcom/reandroid/dex/smali/model/SmaliInstruction;)V

    return-void
.end method

.method public getData()I
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public setData(I)V
    .locals 0

    return-void
.end method
