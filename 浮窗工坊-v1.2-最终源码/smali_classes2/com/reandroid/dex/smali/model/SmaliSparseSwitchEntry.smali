.class public Lcom/reandroid/dex/smali/model/SmaliSparseSwitchEntry;
.super Lcom/reandroid/dex/smali/model/SmaliSwitchEntry;
.source "SmaliSparseSwitchEntry.java"


# instance fields
.field private final smaliValue:Lcom/reandroid/dex/smali/model/SmaliValueInteger;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 29
    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliSwitchEntry;-><init>()V

    .line 30
    new-instance v0, Lcom/reandroid/dex/smali/model/SmaliValueInteger;

    invoke-direct {v0}, Lcom/reandroid/dex/smali/model/SmaliValueInteger;-><init>()V

    iput-object v0, p0, Lcom/reandroid/dex/smali/model/SmaliSparseSwitchEntry;->smaliValue:Lcom/reandroid/dex/smali/model/SmaliValueInteger;

    .line 31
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

    .line 47
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliSparseSwitchEntry;->getSmaliValue()Lcom/reandroid/dex/smali/model/SmaliValueInteger;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendOptional(Lcom/reandroid/dex/smali/SmaliFormat;)Z

    .line 48
    const-string v0, " -> "

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    .line 49
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliSparseSwitchEntry;->getLabel()Lcom/reandroid/dex/smali/model/SmaliLabel;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliLabel;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    return-void
.end method

.method public getSmaliValue()Lcom/reandroid/dex/smali/model/SmaliValueInteger;
    .locals 0

    .line 42
    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliSparseSwitchEntry;->smaliValue:Lcom/reandroid/dex/smali/model/SmaliValueInteger;

    return-object p0
.end method

.method public getValue()I
    .locals 0

    .line 35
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

    .line 54
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    .line 55
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliSparseSwitchEntry;->getSmaliValue()Lcom/reandroid/dex/smali/model/SmaliValueInteger;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/smali/model/SmaliValueInteger;->parse(Lcom/reandroid/dex/smali/SmaliReader;)V

    .line 56
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipSpaces()Z

    const/16 v0, 0x2d

    .line 57
    invoke-static {p1, v0}, Lcom/reandroid/dex/smali/SmaliParseException;->expect(Lcom/reandroid/dex/smali/SmaliReader;C)V

    const/16 v0, 0x3e

    .line 58
    invoke-static {p1, v0}, Lcom/reandroid/dex/smali/SmaliParseException;->expect(Lcom/reandroid/dex/smali/SmaliReader;C)V

    .line 59
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipSpaces()Z

    .line 60
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliSparseSwitchEntry;->getLabel()Lcom/reandroid/dex/smali/model/SmaliLabel;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliLabel;->parse(Lcom/reandroid/dex/smali/SmaliReader;)V

    return-void
.end method

.method public setValue(I)V
    .locals 0

    .line 38
    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliSparseSwitchEntry;->smaliValue:Lcom/reandroid/dex/smali/model/SmaliValueInteger;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliValueInteger;->setValue(I)V

    return-void
.end method
