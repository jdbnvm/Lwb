.class public Lcom/reandroid/dex/smali/model/SmaliRegisterSet;
.super Lcom/reandroid/dex/smali/model/SmaliSet;
.source "SmaliRegisterSet.java"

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

    .line 160
    new-instance v0, Lcom/reandroid/dex/smali/model/SmaliRegisterSet$1;

    sget-object v1, Lcom/reandroid/dex/common/RegisterFormat;->NONE:Lcom/reandroid/dex/common/RegisterFormat;

    invoke-direct {v0, v1}, Lcom/reandroid/dex/smali/model/SmaliRegisterSet$1;-><init>(Lcom/reandroid/dex/common/RegisterFormat;)V

    sput-object v0, Lcom/reandroid/dex/smali/model/SmaliRegisterSet;->NO_REGISTER_SET:Lcom/reandroid/dex/smali/model/SmaliRegisterSet;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 40
    sget-object v0, Lcom/reandroid/dex/common/RegisterFormat;->READ16:Lcom/reandroid/dex/common/RegisterFormat;

    invoke-direct {p0, v0}, Lcom/reandroid/dex/smali/model/SmaliRegisterSet;-><init>(Lcom/reandroid/dex/common/RegisterFormat;)V

    return-void
.end method

.method public constructor <init>(Lcom/reandroid/dex/common/RegisterFormat;)V
    .locals 0

    .line 36
    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliSet;-><init>()V

    .line 37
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

    .line 140
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    const/16 v0, 0x7b

    .line 141
    invoke-static {p1, v0}, Lcom/reandroid/dex/smali/SmaliParseException;->expect(Lcom/reandroid/dex/smali/SmaliReader;C)V

    .line 142
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    .line 144
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->get()B

    move-result v0

    const/16 v1, 0x7d

    if-eq v0, v1, :cond_0

    .line 146
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliRegisterSet;->parseNext(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/smali/model/SmaliRegister;

    const/16 v0, 0x2e

    .line 148
    invoke-static {p1, v0}, Lcom/reandroid/dex/smali/SmaliParseException;->expect(Lcom/reandroid/dex/smali/SmaliReader;C)V

    .line 149
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespaces()Z

    .line 150
    invoke-static {p1, v0}, Lcom/reandroid/dex/smali/SmaliParseException;->expect(Lcom/reandroid/dex/smali/SmaliReader;C)V

    .line 151
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    .line 154
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliRegisterSet;->parseNext(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/smali/model/SmaliRegister;

    .line 157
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

    .line 125
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    const/16 v0, 0x7b

    .line 126
    invoke-static {p1, v0}, Lcom/reandroid/dex/smali/SmaliParseException;->expect(Lcom/reandroid/dex/smali/SmaliReader;C)V

    .line 127
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    const/4 v0, 0x0

    .line 129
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

    .line 131
    invoke-static {p1, v0}, Lcom/reandroid/dex/smali/SmaliParseException;->expect(Lcom/reandroid/dex/smali/SmaliReader;C)V

    .line 132
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    .line 134
    :cond_0
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliRegisterSet;->parseNext(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/smali/model/SmaliRegister;

    const/4 v0, 0x1

    goto :goto_0

    .line 137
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

    .line 114
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    .line 115
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliRegisterSet;->getFormat()Lcom/reandroid/dex/common/RegisterFormat;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/common/RegisterFormat;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    if-eqz v1, :cond_0

    const/16 v2, 0x2c

    .line 118
    invoke-static {p1, v2}, Lcom/reandroid/dex/smali/SmaliParseException;->expect(Lcom/reandroid/dex/smali/SmaliReader;C)V

    .line 119
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    .line 121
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

    .line 66
    new-instance v0, Lcom/reandroid/dex/smali/model/SmaliRegister;

    invoke-direct {v0}, Lcom/reandroid/dex/smali/model/SmaliRegister;-><init>()V

    .line 67
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/model/SmaliRegisterSet;->add(Lcom/reandroid/dex/smali/model/Smali;)Z

    .line 68
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/smali/model/SmaliRegister;->setParameter(Z)V

    .line 69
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

    .line 74
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliRegisterSet;->getFormat()Lcom/reandroid/dex/common/RegisterFormat;

    move-result-object v0

    .line 75
    invoke-virtual {v0}, Lcom/reandroid/dex/common/RegisterFormat;->isRange()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, " .. "

    goto :goto_0

    :cond_0
    const-string v1, ", "

    .line 76
    :goto_0
    invoke-virtual {v0}, Lcom/reandroid/dex/common/RegisterFormat;->isOut()Z

    move-result v2

    if-eqz v2, :cond_1

    const/16 v2, 0x7b

    .line 77
    invoke-virtual {p1, v2}, Lcom/reandroid/dex/smali/SmaliWriter;->append(C)Lcom/reandroid/dex/smali/SmaliWriter;

    .line 79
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

    .line 81
    invoke-virtual {p1, v1}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    .line 83
    :cond_2
    invoke-virtual {v3, p1}, Lcom/reandroid/dex/smali/model/SmaliRegister;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    const/4 v2, 0x1

    goto :goto_1

    .line 86
    :cond_3
    invoke-virtual {v0}, Lcom/reandroid/dex/common/RegisterFormat;->isOut()Z

    move-result p0

    if-eqz p0, :cond_4

    const/16 p0, 0x7d

    .line 87
    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(C)Lcom/reandroid/dex/smali/SmaliWriter;

    :cond_4
    return-void
.end method

.method public getFormat()Lcom/reandroid/dex/common/RegisterFormat;
    .locals 0

    .line 62
    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliRegisterSet;->format:Lcom/reandroid/dex/common/RegisterFormat;

    return-object p0
.end method

.method public getRegister(I)Lcom/reandroid/dex/common/Register;
    .locals 0

    .line 54
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliRegisterSet;->get(I)Lcom/reandroid/dex/smali/model/Smali;

    move-result-object p1

    check-cast p1, Lcom/reandroid/dex/smali/model/SmaliRegister;

    if-eqz p1, :cond_0

    .line 56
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

    .line 44
    iget-object v0, p0, Lcom/reandroid/dex/smali/model/SmaliRegisterSet;->registersTable:Lcom/reandroid/dex/common/RegistersTable;

    if-nez v0, :cond_0

    .line 46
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

    .line 93
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    .line 94
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliRegisterSet;->getFormat()Lcom/reandroid/dex/common/RegisterFormat;

    move-result-object v0

    .line 95
    invoke-virtual {v0}, Lcom/reandroid/dex/common/RegisterFormat;->isRange()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 96
    invoke-direct {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliRegisterSet;->parseOutRangeRegisters(Lcom/reandroid/dex/smali/SmaliReader;)V

    return-void

    .line 97
    :cond_0
    invoke-virtual {v0}, Lcom/reandroid/dex/common/RegisterFormat;->isOut()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 98
    invoke-direct {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliRegisterSet;->parseOutRegisters(Lcom/reandroid/dex/smali/SmaliReader;)V

    return-void

    .line 100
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

    .line 29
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

    .line 106
    new-instance v0, Lcom/reandroid/dex/smali/model/SmaliRegister;

    invoke-direct {v0}, Lcom/reandroid/dex/smali/model/SmaliRegister;-><init>()V

    .line 107
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/model/SmaliRegisterSet;->add(Lcom/reandroid/dex/smali/model/Smali;)Z

    .line 108
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/smali/model/SmaliRegister;->parse(Lcom/reandroid/dex/smali/SmaliReader;)V

    .line 109
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    return-object v0
.end method

.method public setRegistersTable(Lcom/reandroid/dex/common/RegistersTable;)V
    .locals 0

    .line 51
    iput-object p1, p0, Lcom/reandroid/dex/smali/model/SmaliRegisterSet;->registersTable:Lcom/reandroid/dex/common/RegistersTable;

    return-void
.end method
