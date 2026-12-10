.class public Lcom/reandroid/dex/smali/model/SmaliRegisterSet;
.super Lcom/reandroid/dex/smali/model/SmaliSet;

# interfaces
.implements Ljava/lang/Iterable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/smali/model/SmaliSet<",
        "Lcom/reandroid/dex/smali/model/SmaliRegister;",
        ">;",
        "Ljava/lang/Iterable<",
        "Lcom/reandroid/dex/smali/model/SmaliRegister;",
        ">;"
    }
.end annotation


# static fields
.field public static final NO_REGISTER_SET:Lcom/reandroid/dex/smali/model/SmaliRegisterSet;


# instance fields
.field private final format:Lcom/reandroid/dex/common/RegisterFormat;

.field private registersTable:Lcom/reandroid/dex/common/RegistersTable;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/reandroid/dex/smali/model/SmaliRegisterSet$1;

    sget-object v1, Lcom/reandroid/dex/common/RegisterFormat;->NONE:Lcom/reandroid/dex/common/RegisterFormat;

    invoke-direct {v0, v1}, Lcom/reandroid/dex/smali/model/SmaliRegisterSet$1;-><init>(Lcom/reandroid/dex/common/RegisterFormat;)V

    sput-object v0, Lcom/reandroid/dex/smali/model/SmaliRegisterSet;->NO_REGISTER_SET:Lcom/reandroid/dex/smali/model/SmaliRegisterSet;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    sget-object v0, Lcom/reandroid/dex/common/RegisterFormat;->READ16:Lcom/reandroid/dex/common/RegisterFormat;

    invoke-direct {p0, v0}, Lcom/reandroid/dex/smali/model/SmaliRegisterSet;-><init>(Lcom/reandroid/dex/common/RegisterFormat;)V

    return-void
.end method

.method public constructor <init>(Lcom/reandroid/dex/common/RegisterFormat;)V
    .locals 0

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliSet;-><init>()V

    iput-object p1, p0, Lcom/reandroid/dex/smali/model/SmaliRegisterSet;->format:Lcom/reandroid/dex/common/RegisterFormat;

    return-void
.end method

.method private parseOutRangeRegisters(Lcom/reandroid/dex/smali/SmaliReader;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    const/16 v0, 0x7b

    invoke-static {p1, v0}, Lcom/reandroid/dex/smali/SmaliParseException;->expect(Lcom/reandroid/dex/smali/SmaliReader;C)V

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->get()B

    move-result v0

    const/16 v1, 0x7d

    if-eq v0, v1, :cond_0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliRegisterSet;->parseNext(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/smali/model/SmaliRegister;

    const/16 v0, 0x2e

    invoke-static {p1, v0}, Lcom/reandroid/dex/smali/SmaliParseException;->expect(Lcom/reandroid/dex/smali/SmaliReader;C)V

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespaces()Z

    invoke-static {p1, v0}, Lcom/reandroid/dex/smali/SmaliParseException;->expect(Lcom/reandroid/dex/smali/SmaliReader;C)V

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliRegisterSet;->parseNext(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/smali/model/SmaliRegister;

    :cond_0
    invoke-static {p1, v1}, Lcom/reandroid/dex/smali/SmaliParseException;->expect(Lcom/reandroid/dex/smali/SmaliReader;C)V

    return-void
.end method

.method private parseOutRegisters(Lcom/reandroid/dex/smali/SmaliReader;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    const/16 v0, 0x7b

    invoke-static {p1, v0}, Lcom/reandroid/dex/smali/SmaliParseException;->expect(Lcom/reandroid/dex/smali/SmaliReader;C)V

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->finished()Z

    move-result v1

    const/16 v2, 0x7d

    if-nez v1, :cond_1

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->get()B

    move-result v1

    if-eq v1, v2, :cond_1

    if-eqz v0, :cond_0

    const/16 v0, 0x2c

    invoke-static {p1, v0}, Lcom/reandroid/dex/smali/SmaliParseException;->expect(Lcom/reandroid/dex/smali/SmaliReader;C)V

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    :cond_0
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliRegisterSet;->parseNext(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/smali/model/SmaliRegister;

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    invoke-static {p1, v2}, Lcom/reandroid/dex/smali/SmaliParseException;->expect(Lcom/reandroid/dex/smali/SmaliReader;C)V

    return-void
.end method

.method private parseRegisters(Lcom/reandroid/dex/smali/SmaliReader;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliRegisterSet;->getFormat()Lcom/reandroid/dex/common/RegisterFormat;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/common/RegisterFormat;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    if-eqz v1, :cond_0

    const/16 v2, 0x2c

    invoke-static {p1, v2}, Lcom/reandroid/dex/smali/SmaliParseException;->expect(Lcom/reandroid/dex/smali/SmaliReader;C)V

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    :cond_0
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliRegisterSet;->parseNext(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/smali/model/SmaliRegister;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method


# virtual methods
.method public addRegister(ZI)V
    .locals 1

    new-instance v0, Lcom/reandroid/dex/smali/model/SmaliRegister;

    invoke-direct {v0}, Lcom/reandroid/dex/smali/model/SmaliRegister;-><init>()V

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/model/SmaliRegisterSet;->add(Lcom/reandroid/dex/smali/model/Smali;)Z

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/smali/model/SmaliRegister;->setParameter(Z)V

    invoke-virtual {v0, p2}, Lcom/reandroid/dex/smali/model/SmaliRegister;->setNumber(I)V

    return-void
.end method

.method public append(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliRegisterSet;->getFormat()Lcom/reandroid/dex/common/RegisterFormat;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/common/RegisterFormat;->isRange()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, " .. "

    goto :goto_0

    :cond_0
    const-string v1, ", "

    :goto_0
    invoke-virtual {v0}, Lcom/reandroid/dex/common/RegisterFormat;->isOut()Z

    move-result v2

    if-eqz v2, :cond_1

    const/16 v2, 0x7b

    invoke-virtual {p1, v2}, Lcom/reandroid/dex/smali/SmaliWriter;->append(C)Lcom/reandroid/dex/smali/SmaliWriter;

    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliRegisterSet;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v2, 0x0

    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/reandroid/dex/smali/model/SmaliRegister;

    if-eqz v2, :cond_2

    invoke-virtual {p1, v1}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    :cond_2
    invoke-virtual {v3, p1}, Lcom/reandroid/dex/smali/model/SmaliRegister;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    const/4 v2, 0x1

    goto :goto_1

    :cond_3
    invoke-virtual {v0}, Lcom/reandroid/dex/common/RegisterFormat;->isOut()Z

    move-result p0

    if-eqz p0, :cond_4

    const/16 p0, 0x7d

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(C)Lcom/reandroid/dex/smali/SmaliWriter;

    :cond_4
    return-void
.end method

.method public getFormat()Lcom/reandroid/dex/common/RegisterFormat;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliRegisterSet;->format:Lcom/reandroid/dex/common/RegisterFormat;

    return-object p0
.end method

.method public getRegister(I)Lcom/reandroid/dex/common/Register;
    .locals 0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliRegisterSet;->get(I)Lcom/reandroid/dex/smali/model/Smali;

    move-result-object p1

    check-cast p1, Lcom/reandroid/dex/smali/model/SmaliRegister;

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliRegisterSet;->getRegistersTable()Lcom/reandroid/dex/common/RegistersTable;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/model/SmaliRegister;->toRegister(Lcom/reandroid/dex/common/RegistersTable;)Lcom/reandroid/dex/common/Register;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getRegistersTable()Lcom/reandroid/dex/common/RegistersTable;
    .locals 1

    iget-object v0, p0, Lcom/reandroid/dex/smali/model/SmaliRegisterSet;->registersTable:Lcom/reandroid/dex/common/RegistersTable;

    if-nez v0, :cond_0

    const-class v0, Lcom/reandroid/dex/smali/model/SmaliMethod;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/model/SmaliRegisterSet;->getParentInstance(Ljava/lang/Class;)Lcom/reandroid/dex/smali/model/Smali;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/common/RegistersTable;

    return-object p0

    :cond_0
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

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliRegisterSet;->getFormat()Lcom/reandroid/dex/common/RegisterFormat;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/common/RegisterFormat;->isRange()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-direct {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliRegisterSet;->parseOutRangeRegisters(Lcom/reandroid/dex/smali/SmaliReader;)V

    return-void

    :cond_0
    invoke-virtual {v0}, Lcom/reandroid/dex/common/RegisterFormat;->isOut()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-direct {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliRegisterSet;->parseOutRegisters(Lcom/reandroid/dex/smali/SmaliReader;)V

    return-void

    :cond_1
    invoke-direct {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliRegisterSet;->parseRegisters(Lcom/reandroid/dex/smali/SmaliReader;)V

    return-void
.end method

.method public bridge synthetic parseNext(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/smali/model/Smali;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliRegisterSet;->parseNext(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/smali/model/SmaliRegister;

    move-result-object p0

    return-object p0
.end method

.method public parseNext(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/smali/model/SmaliRegister;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Lcom/reandroid/dex/smali/model/SmaliRegister;

    invoke-direct {v0}, Lcom/reandroid/dex/smali/model/SmaliRegister;-><init>()V

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/model/SmaliRegisterSet;->add(Lcom/reandroid/dex/smali/model/Smali;)Z

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/smali/model/SmaliRegister;->parse(Lcom/reandroid/dex/smali/SmaliReader;)V

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    return-object v0
.end method

.method public setRegistersTable(Lcom/reandroid/dex/common/RegistersTable;)V
    .locals 0

    iput-object p1, p0, Lcom/reandroid/dex/smali/model/SmaliRegisterSet;->registersTable:Lcom/reandroid/dex/common/RegistersTable;

    return-void
.end method
