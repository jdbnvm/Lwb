.class public Lcom/reandroid/dex/smali/model/SmaliDebugSetSourceFile;
.super Lcom/reandroid/dex/smali/model/SmaliDebugElement;
.source "SmaliDebugSetSourceFile.java"


# instance fields
.field private name:Lcom/reandroid/dex/key/StringKey;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 31
    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliDebugElement;-><init>()V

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

    .line 43
    invoke-super {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliDebugElement;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    .line 44
    const-string v0, ", "

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    .line 45
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliDebugSetSourceFile;->getName()Lcom/reandroid/dex/key/StringKey;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendOptional(Lcom/reandroid/dex/smali/SmaliFormat;)Z

    return-void
.end method

.method public getDebugElementType()Lcom/reandroid/dex/debug/DebugElementType;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/debug/DebugElementType<",
            "*>;"
        }
    .end annotation

    .line 58
    sget-object p0, Lcom/reandroid/dex/debug/DebugElementType;->SET_SOURCE_FILE:Lcom/reandroid/dex/debug/DebugElementType;

    return-object p0
.end method

.method public getName()Lcom/reandroid/dex/key/StringKey;
    .locals 0

    .line 35
    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliDebugSetSourceFile;->name:Lcom/reandroid/dex/key/StringKey;

    return-object p0
.end method

.method public parse(Lcom/reandroid/dex/smali/SmaliReader;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 49
    invoke-super {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliDebugElement;->parse(Lcom/reandroid/dex/smali/SmaliReader;)V

    .line 50
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    const/16 v0, 0x2c

    .line 51
    invoke-static {p1, v0}, Lcom/reandroid/dex/smali/SmaliParseException;->expect(Lcom/reandroid/dex/smali/SmaliReader;C)V

    .line 52
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    .line 53
    invoke-static {p1}, Lcom/reandroid/dex/key/StringKey;->read(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/StringKey;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliDebugSetSourceFile;->setName(Lcom/reandroid/dex/key/StringKey;)V

    return-void
.end method

.method public setName(Lcom/reandroid/dex/key/StringKey;)V
    .locals 0

    .line 38
    iput-object p1, p0, Lcom/reandroid/dex/smali/model/SmaliDebugSetSourceFile;->name:Lcom/reandroid/dex/key/StringKey;

    return-void
.end method
