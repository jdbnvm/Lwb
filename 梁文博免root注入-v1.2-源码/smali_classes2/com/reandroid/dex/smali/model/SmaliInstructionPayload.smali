.class public abstract Lcom/reandroid/dex/smali/model/SmaliInstructionPayload;
.super Lcom/reandroid/dex/smali/model/SmaliInstruction;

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

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliInstruction;-><init>()V

    iput-object p1, p0, Lcom/reandroid/dex/smali/model/SmaliInstructionPayload;->operand:Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;

    new-instance v0, Lcom/reandroid/dex/smali/model/SmaliSet;

    invoke-direct {v0}, Lcom/reandroid/dex/smali/model/SmaliSet;-><init>()V

    iput-object v0, p0, Lcom/reandroid/dex/smali/model/SmaliInstructionPayload;->entries:Lcom/reandroid/dex/smali/model/SmaliSet;

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;->setParent(Lcom/reandroid/dex/smali/model/Smali;)V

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

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInstructionPayload;->getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/smali/SmaliDirective;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInstructionPayload;->getOperand()Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->indentPlus()V

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInstructionPayload;->getEntries()Lcom/reandroid/dex/smali/model/SmaliSet;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/smali/model/SmaliSet;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->indentMinus()V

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

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInstructionPayload;->createEntry()Lcom/reandroid/dex/smali/model/Smali;

    move-result-object v0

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

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->getCurrentOrigin()Lcom/reandroid/common/Origin;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/model/SmaliInstructionPayload;->setOrigin(Lcom/reandroid/common/Origin;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInstructionPayload;->getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/reandroid/dex/smali/SmaliParseException;->expect(Lcom/reandroid/dex/smali/SmaliReader;Lcom/reandroid/dex/smali/SmaliDirective;)V

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipSpaces()Z

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInstructionPayload;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object v1

    invoke-virtual {p0, v1, p1}, Lcom/reandroid/dex/smali/model/SmaliInstructionPayload;->parseOperand(Lcom/reandroid/dex/ins/Opcode;Lcom/reandroid/dex/smali/SmaliReader;)V

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    :goto_0
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/smali/SmaliDirective;->isEnd(Lcom/reandroid/dex/smali/SmaliReader;)Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInstructionPayload;->newEntry()Lcom/reandroid/dex/smali/model/Smali;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/reandroid/dex/smali/model/Smali;->parse(Lcom/reandroid/dex/smali/SmaliReader;)V

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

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

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInstructionPayload;->getOperand()Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;->parse(Lcom/reandroid/dex/ins/Opcode;Lcom/reandroid/dex/smali/SmaliReader;)V

    return-void
.end method
