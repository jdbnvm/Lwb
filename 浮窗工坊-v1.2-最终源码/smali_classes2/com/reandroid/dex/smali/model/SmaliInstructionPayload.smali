.class public abstract Lcom/reandroid/dex/smali/model/SmaliInstructionPayload;
.super Lcom/reandroid/dex/smali/model/SmaliInstruction;
.source "SmaliInstructionPayload.java"

# interfaces
.implements Lcom/reandroid/dex/smali/SmaliRegion;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lcom/reandroid/dex/smali/model/Smali;",
        ">",
        "Lcom/reandroid/dex/smali/model/SmaliInstruction;",
        "Lcom/reandroid/dex/smali/SmaliRegion;"
    }
.end annotation


# instance fields
.field private final entries:Lcom/reandroid/dex/smali/model/SmaliSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/smali/model/SmaliSet<",
            "TT;>;"
        }
    .end annotation
.end field

.field private final operand:Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;


# direct methods
.method public constructor <init>(Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;)V
    .locals 1

    .line 31
    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliInstruction;-><init>()V

    .line 32
    iput-object p1, p0, Lcom/reandroid/dex/smali/model/SmaliInstructionPayload;->operand:Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;

    .line 33
    new-instance v0, Lcom/reandroid/dex/smali/model/SmaliSet;

    invoke-direct {v0}, Lcom/reandroid/dex/smali/model/SmaliSet;-><init>()V

    iput-object v0, p0, Lcom/reandroid/dex/smali/model/SmaliInstructionPayload;->entries:Lcom/reandroid/dex/smali/model/SmaliSet;

    .line 35
    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;->setParent(Lcom/reandroid/dex/smali/model/Smali;)V

    .line 36
    invoke-virtual {v0, p0}, Lcom/reandroid/dex/smali/model/SmaliSet;->setParent(Lcom/reandroid/dex/smali/model/Smali;)V

    return-void
.end method


# virtual methods
.method public addEntry(Lcom/reandroid/dex/smali/model/Smali;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 45
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInstructionPayload;->getEntries()Lcom/reandroid/dex/smali/model/SmaliSet;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliSet;->add(Lcom/reandroid/dex/smali/model/Smali;)Z

    return-void
.end method

.method public append(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 71
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInstructionPayload;->getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/smali/SmaliDirective;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    .line 72
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInstructionPayload;->getOperand()Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    .line 73
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->indentPlus()V

    .line 74
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInstructionPayload;->getEntries()Lcom/reandroid/dex/smali/model/SmaliSet;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/smali/model/SmaliSet;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    .line 75
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->indentMinus()V

    .line 76
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInstructionPayload;->getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/SmaliDirective;->appendEnd(Lcom/reandroid/dex/smali/SmaliWriter;)V

    return-void
.end method

.method abstract createEntry()Lcom/reandroid/dex/smali/model/Smali;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation
.end method

.method public entries()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "TT;>;"
        }
    .end annotation

    .line 54
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInstructionPayload;->getEntries()Lcom/reandroid/dex/smali/model/SmaliSet;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliSet;->iterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public abstract getCodeUnits()I
.end method

.method public getCount()I
    .locals 0

    .line 51
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInstructionPayload;->getEntries()Lcom/reandroid/dex/smali/model/SmaliSet;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliSet;->size()I

    move-result p0

    return p0
.end method

.method public getEntries()Lcom/reandroid/dex/smali/model/SmaliSet;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/smali/model/SmaliSet<",
            "TT;>;"
        }
    .end annotation

    .line 61
    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliInstructionPayload;->entries:Lcom/reandroid/dex/smali/model/SmaliSet;

    return-object p0
.end method

.method public getEntry(I)Lcom/reandroid/dex/smali/model/Smali;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TT;"
        }
    .end annotation

    .line 48
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInstructionPayload;->getEntries()Lcom/reandroid/dex/smali/model/SmaliSet;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliSet;->get(I)Lcom/reandroid/dex/smali/model/Smali;

    move-result-object p0

    return-object p0
.end method

.method public abstract getOpcode()Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/ins/Opcode<",
            "*>;"
        }
    .end annotation
.end method

.method public getOperand()Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;
    .locals 0

    .line 58
    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliInstructionPayload;->operand:Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;

    return-object p0
.end method

.method public newEntry()Lcom/reandroid/dex/smali/model/Smali;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 64
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInstructionPayload;->createEntry()Lcom/reandroid/dex/smali/model/Smali;

    move-result-object v0

    .line 65
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/model/SmaliInstructionPayload;->addEntry(Lcom/reandroid/dex/smali/model/Smali;)V

    return-object v0
.end method

.method public parse(Lcom/reandroid/dex/smali/SmaliReader;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 81
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    .line 82
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->getCurrentOrigin()Lcom/reandroid/common/Origin;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/model/SmaliInstructionPayload;->setOrigin(Lcom/reandroid/common/Origin;)V

    .line 83
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInstructionPayload;->getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;

    move-result-object v0

    .line 84
    invoke-static {p1, v0}, Lcom/reandroid/dex/smali/SmaliParseException;->expect(Lcom/reandroid/dex/smali/SmaliReader;Lcom/reandroid/dex/smali/SmaliDirective;)V

    .line 85
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipSpaces()Z

    .line 86
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInstructionPayload;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object v1

    invoke-virtual {p0, v1, p1}, Lcom/reandroid/dex/smali/model/SmaliInstructionPayload;->parseOperand(Lcom/reandroid/dex/ins/Opcode;Lcom/reandroid/dex/smali/SmaliReader;)V

    .line 87
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    .line 88
    :goto_0
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/smali/SmaliDirective;->isEnd(Lcom/reandroid/dex/smali/SmaliReader;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 89
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInstructionPayload;->newEntry()Lcom/reandroid/dex/smali/model/Smali;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/reandroid/dex/smali/model/Smali;->parse(Lcom/reandroid/dex/smali/SmaliReader;)V

    .line 90
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    goto :goto_0

    .line 92
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    .line 93
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInstructionPayload;->getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;

    move-result-object p0

    const/4 v0, 0x1

    invoke-static {p1, p0, v0}, Lcom/reandroid/dex/smali/SmaliParseException;->expect(Lcom/reandroid/dex/smali/SmaliReader;Lcom/reandroid/dex/smali/SmaliDirective;Z)V

    return-void
.end method

.method parseOperand(Lcom/reandroid/dex/ins/Opcode;Lcom/reandroid/dex/smali/SmaliReader;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/ins/Opcode<",
            "*>;",
            "Lcom/reandroid/dex/smali/SmaliReader;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 96
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInstructionPayload;->getOperand()Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;->parse(Lcom/reandroid/dex/ins/Opcode;Lcom/reandroid/dex/smali/SmaliReader;)V

    return-void
.end method
