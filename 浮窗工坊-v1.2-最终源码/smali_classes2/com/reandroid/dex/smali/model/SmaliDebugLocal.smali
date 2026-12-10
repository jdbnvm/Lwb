.class public Lcom/reandroid/dex/smali/model/SmaliDebugLocal;
.super Lcom/reandroid/dex/smali/model/SmaliDebugRegister;
.source "SmaliDebugLocal.java"


# instance fields
.field private name:Lcom/reandroid/dex/key/StringKey;

.field private signature:Lcom/reandroid/dex/key/StringKey;

.field private type:Lcom/reandroid/dex/key/TypeKey;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 33
    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliDebugRegister;-><init>()V

    return-void
.end method


# virtual methods
.method public append(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 70
    invoke-super {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliDebugRegister;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    .line 71
    const-string v0, ", "

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    .line 72
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliDebugLocal;->getName()Lcom/reandroid/dex/key/StringKey;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/reandroid/dex/smali/SmaliWriter;->appendOptional(Lcom/reandroid/dex/smali/SmaliFormat;)Z

    const/16 v1, 0x3a

    .line 73
    invoke-virtual {p1, v1}, Lcom/reandroid/dex/smali/SmaliWriter;->append(C)Lcom/reandroid/dex/smali/SmaliWriter;

    .line 74
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliDebugLocal;->getType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/reandroid/dex/smali/SmaliWriter;->appendOptional(Lcom/reandroid/dex/smali/SmaliFormat;)Z

    .line 75
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliDebugLocal;->getSignature()Lcom/reandroid/dex/key/StringKey;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 77
    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    .line 78
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/StringKey;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    :cond_0
    return-void
.end method

.method public getDebugElementType()Lcom/reandroid/dex/debug/DebugElementType;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/debug/DebugElementType<",
            "+",
            "Lcom/reandroid/dex/debug/DebugStartLocalBlock;",
            ">;"
        }
    .end annotation

    .line 61
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliDebugLocal;->isExtended()Z

    move-result p0

    if-eqz p0, :cond_0

    .line 62
    sget-object p0, Lcom/reandroid/dex/debug/DebugElementType;->START_LOCAL_EXTENDED:Lcom/reandroid/dex/debug/DebugElementType;

    return-object p0

    .line 64
    :cond_0
    sget-object p0, Lcom/reandroid/dex/debug/DebugElementType;->START_LOCAL:Lcom/reandroid/dex/debug/DebugElementType;

    return-object p0
.end method

.method public getName()Lcom/reandroid/dex/key/StringKey;
    .locals 0

    .line 37
    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliDebugLocal;->name:Lcom/reandroid/dex/key/StringKey;

    return-object p0
.end method

.method public getSignature()Lcom/reandroid/dex/key/StringKey;
    .locals 0

    .line 50
    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliDebugLocal;->signature:Lcom/reandroid/dex/key/StringKey;

    return-object p0
.end method

.method public getType()Lcom/reandroid/dex/key/TypeKey;
    .locals 0

    .line 43
    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliDebugLocal;->type:Lcom/reandroid/dex/key/TypeKey;

    return-object p0
.end method

.method public isExtended()Z
    .locals 0

    .line 56
    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliDebugLocal;->signature:Lcom/reandroid/dex/key/StringKey;

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public parse(Lcom/reandroid/dex/smali/SmaliReader;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 84
    invoke-super {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliDebugRegister;->parse(Lcom/reandroid/dex/smali/SmaliReader;)V

    .line 85
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    const/16 v0, 0x2c

    .line 86
    invoke-static {p1, v0}, Lcom/reandroid/dex/smali/SmaliParseException;->expect(Lcom/reandroid/dex/smali/SmaliReader;C)V

    .line 87
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    .line 88
    invoke-static {p1}, Lcom/reandroid/dex/key/StringKey;->read(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/StringKey;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/smali/model/SmaliDebugLocal;->setName(Lcom/reandroid/dex/key/StringKey;)V

    .line 89
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipSpaces()Z

    const/16 v1, 0x3a

    .line 90
    invoke-static {p1, v1}, Lcom/reandroid/dex/smali/SmaliParseException;->expect(Lcom/reandroid/dex/smali/SmaliReader;C)V

    .line 91
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipSpaces()Z

    .line 92
    invoke-static {p1}, Lcom/reandroid/dex/key/TypeKey;->read(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/smali/model/SmaliDebugLocal;->setType(Lcom/reandroid/dex/key/TypeKey;)V

    .line 93
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipSpaces()Z

    .line 94
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->get()B

    move-result v1

    if-ne v1, v0, :cond_0

    const/4 v0, 0x1

    .line 95
    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliReader;->skip(I)V

    .line 96
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    .line 97
    invoke-static {p1}, Lcom/reandroid/dex/key/StringKey;->read(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/StringKey;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliDebugLocal;->setSignature(Lcom/reandroid/dex/key/StringKey;)V

    :cond_0
    return-void
.end method

.method public setName(Lcom/reandroid/dex/key/StringKey;)V
    .locals 0

    .line 40
    iput-object p1, p0, Lcom/reandroid/dex/smali/model/SmaliDebugLocal;->name:Lcom/reandroid/dex/key/StringKey;

    return-void
.end method

.method public setSignature(Lcom/reandroid/dex/key/StringKey;)V
    .locals 0

    .line 53
    iput-object p1, p0, Lcom/reandroid/dex/smali/model/SmaliDebugLocal;->signature:Lcom/reandroid/dex/key/StringKey;

    return-void
.end method

.method public setType(Lcom/reandroid/dex/key/TypeKey;)V
    .locals 0

    .line 46
    iput-object p1, p0, Lcom/reandroid/dex/smali/model/SmaliDebugLocal;->type:Lcom/reandroid/dex/key/TypeKey;

    return-void
.end method
