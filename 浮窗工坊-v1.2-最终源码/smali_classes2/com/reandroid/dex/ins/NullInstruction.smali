.class public Lcom/reandroid/dex/ins/NullInstruction;
.super Lcom/reandroid/dex/ins/InsNop;
.source "NullInstruction.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Lcom/reandroid/dex/ins/InsNop;-><init>()V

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

    return-void
.end method

.method public countBytes()I
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public getCodeUnits()I
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public isNull()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public onWriteBytes(Ljava/io/OutputStream;)I
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 44
    invoke-super {p0, p1}, Lcom/reandroid/dex/ins/InsNop;->onWriteBytes(Ljava/io/OutputStream;)I

    move-result p0

    return p0
.end method
