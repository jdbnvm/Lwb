.class public Lcom/reandroid/dex/smali/model/SmaliSparseSwitchEntry;
.super Lcom/reandroid/dex/smali/model/SmaliSwitchEntry;


# instance fields
.field private final smaliValue:Lcom/reandroid/dex/smali/model/SmaliValueInteger;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliSwitchEntry;-><init>()V

    new-instance v0, Lcom/reandroid/dex/smali/model/SmaliValueInteger;

    invoke-direct {v0}, Lcom/reandroid/dex/smali/model/SmaliValueInteger;-><init>()V

    iput-object v0, p0, Lcom/reandroid/dex/smali/model/SmaliSparseSwitchEntry;->smaliValue:Lcom/reandroid/dex/smali/model/SmaliValueInteger;

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/smali/model/SmaliValueInteger;->setParent(Lcom/reandroid/dex/smali/model/Smali;)V

    return-void
.end method


# virtual methods
.method public append(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliSparseSwitchEntry;->getSmaliValue()Lcom/reandroid/dex/smali/model/SmaliValueInteger;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendOptional(Lcom/reandroid/dex/smali/SmaliFormat;)Z

    const-string v0, " -> "

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliSparseSwitchEntry;->getLabel()Lcom/reandroid/dex/smali/model/SmaliLabel;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliLabel;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    return-void
.end method

.method public getSmaliValue()Lcom/reandroid/dex/smali/model/SmaliValueInteger;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliSparseSwitchEntry;->smaliValue:Lcom/reandroid/dex/smali/model/SmaliValueInteger;

    return-object p0
.end method

.method public getValue()I
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliSparseSwitchEntry;->smaliValue:Lcom/reandroid/dex/smali/model/SmaliValueInteger;

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliValueInteger;->getValue()I

    move-result p0

    return p0
.end method

.method public parse(Lcom/reandroid/dex/smali/SmaliReader;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliSparseSwitchEntry;->getSmaliValue()Lcom/reandroid/dex/smali/model/SmaliValueInteger;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/smali/model/SmaliValueInteger;->parse(Lcom/reandroid/dex/smali/SmaliReader;)V

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipSpaces()Z

    const/16 v0, 0x2d

    invoke-static {p1, v0}, Lcom/reandroid/dex/smali/SmaliParseException;->expect(Lcom/reandroid/dex/smali/SmaliReader;C)V

    const/16 v0, 0x3e

    invoke-static {p1, v0}, Lcom/reandroid/dex/smali/SmaliParseException;->expect(Lcom/reandroid/dex/smali/SmaliReader;C)V

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipSpaces()Z

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliSparseSwitchEntry;->getLabel()Lcom/reandroid/dex/smali/model/SmaliLabel;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliLabel;->parse(Lcom/reandroid/dex/smali/SmaliReader;)V

    return-void
.end method

.method public setValue(I)V
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliSparseSwitchEntry;->smaliValue:Lcom/reandroid/dex/smali/model/SmaliValueInteger;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliValueInteger;->setValue(I)V

    return-void
.end method
