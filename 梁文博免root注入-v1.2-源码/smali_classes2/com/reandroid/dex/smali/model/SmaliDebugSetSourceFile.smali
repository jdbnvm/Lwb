.class public Lcom/reandroid/dex/smali/model/SmaliDebugSetSourceFile;
.super Lcom/reandroid/dex/smali/model/SmaliDebugElement;


# instance fields
.field private name:Lcom/reandroid/dex/key/StringKey;


# direct methods
.method public constructor <init>()V
    .locals 0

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

    invoke-super {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliDebugElement;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    const-string v0, ", "

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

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

    sget-object p0, Lcom/reandroid/dex/debug/DebugElementType;->SET_SOURCE_FILE:Lcom/reandroid/dex/debug/DebugElementType;

    return-object p0
.end method

.method public getName()Lcom/reandroid/dex/key/StringKey;
    .locals 0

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

    invoke-super {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliDebugElement;->parse(Lcom/reandroid/dex/smali/SmaliReader;)V

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    const/16 v0, 0x2c

    invoke-static {p1, v0}, Lcom/reandroid/dex/smali/SmaliParseException;->expect(Lcom/reandroid/dex/smali/SmaliReader;C)V

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    invoke-static {p1}, Lcom/reandroid/dex/key/StringKey;->read(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/StringKey;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliDebugSetSourceFile;->setName(Lcom/reandroid/dex/key/StringKey;)V

    return-void
.end method

.method public setName(Lcom/reandroid/dex/key/StringKey;)V
    .locals 0

    iput-object p1, p0, Lcom/reandroid/dex/smali/model/SmaliDebugSetSourceFile;->name:Lcom/reandroid/dex/key/StringKey;

    return-void
.end method
