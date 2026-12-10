.class final Lcom/reandroid/dex/ins/Opcode$1;
.super Ljava/lang/Object;
.source "Opcode.java"

# interfaces
.implements Lcom/reandroid/dex/program/Opcodes;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/dex/ins/Opcode;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/reandroid/dex/program/Opcodes<",
        "Lcom/reandroid/dex/ins/Opcode<",
        "*>;>;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 958
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public count()I
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public get(I)Lcom/reandroid/dex/ins/Opcode;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Lcom/reandroid/dex/ins/Opcode<",
            "*>;"
        }
    .end annotation

    .line 961
    invoke-static {p1}, Lcom/reandroid/dex/ins/Opcode;->valueOf(I)Lcom/reandroid/dex/ins/Opcode;

    move-result-object p0

    return-object p0
.end method

.method public get(Ljava/lang/String;)Lcom/reandroid/dex/ins/Opcode;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lcom/reandroid/dex/ins/Opcode<",
            "*>;"
        }
    .end annotation

    .line 965
    invoke-static {p1}, Lcom/reandroid/dex/ins/Opcode;->valueOf(Ljava/lang/String;)Lcom/reandroid/dex/ins/Opcode;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic get(I)Lcom/reandroid/dex/program/InstructionOpcode;
    .locals 0

    .line 958
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/Opcode$1;->get(I)Lcom/reandroid/dex/ins/Opcode;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic get(Ljava/lang/String;)Lcom/reandroid/dex/program/InstructionOpcode;
    .locals 0

    .line 958
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/Opcode$1;->get(Ljava/lang/String;)Lcom/reandroid/dex/ins/Opcode;

    move-result-object p0

    return-object p0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/ins/Opcode<",
            "*>;>;"
        }
    .end annotation

    .line 969
    invoke-static {}, Lcom/reandroid/dex/ins/Opcode;->values()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public programType()Lcom/reandroid/dex/program/ProgramType;
    .locals 0

    .line 977
    sget-object p0, Lcom/reandroid/dex/program/ProgramType;->DEX:Lcom/reandroid/dex/program/ProgramType;

    return-object p0
.end method
