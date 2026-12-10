.class public abstract Lcom/reandroid/dex/smali/model/SmaliCodeExceptionHandler;
.super Lcom/reandroid/dex/smali/model/SmaliCode;
.source "SmaliCodeExceptionHandler.java"

# interfaces
.implements Lcom/reandroid/dex/smali/SmaliRegion;


# instance fields
.field private final catchLabel:Lcom/reandroid/dex/smali/model/SmaliLabel;

.field private final end:Lcom/reandroid/dex/smali/model/SmaliLabel;

.field private final start:Lcom/reandroid/dex/smali/model/SmaliLabel;


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 29
    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliCode;-><init>()V

    .line 30
    new-instance v0, Lcom/reandroid/dex/smali/model/SmaliLabel;

    invoke-direct {v0}, Lcom/reandroid/dex/smali/model/SmaliLabel;-><init>()V

    iput-object v0, p0, Lcom/reandroid/dex/smali/model/SmaliCodeExceptionHandler;->start:Lcom/reandroid/dex/smali/model/SmaliLabel;

    .line 31
    new-instance v1, Lcom/reandroid/dex/smali/model/SmaliLabel;

    invoke-direct {v1}, Lcom/reandroid/dex/smali/model/SmaliLabel;-><init>()V

    iput-object v1, p0, Lcom/reandroid/dex/smali/model/SmaliCodeExceptionHandler;->end:Lcom/reandroid/dex/smali/model/SmaliLabel;

    .line 32
    new-instance v2, Lcom/reandroid/dex/smali/model/SmaliLabel;

    invoke-direct {v2}, Lcom/reandroid/dex/smali/model/SmaliLabel;-><init>()V

    iput-object v2, p0, Lcom/reandroid/dex/smali/model/SmaliCodeExceptionHandler;->catchLabel:Lcom/reandroid/dex/smali/model/SmaliLabel;

    .line 34
    invoke-virtual {v0, p0}, Lcom/reandroid/dex/smali/model/SmaliLabel;->setParent(Lcom/reandroid/dex/smali/model/Smali;)V

    .line 35
    invoke-virtual {v1, p0}, Lcom/reandroid/dex/smali/model/SmaliLabel;->setParent(Lcom/reandroid/dex/smali/model/Smali;)V

    .line 36
    invoke-virtual {v2, p0}, Lcom/reandroid/dex/smali/model/SmaliLabel;->setParent(Lcom/reandroid/dex/smali/model/Smali;)V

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

    .line 61
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliCodeExceptionHandler;->getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/smali/SmaliDirective;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    .line 62
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliCodeExceptionHandler;->appendType(Lcom/reandroid/dex/smali/SmaliWriter;)V

    const/16 v0, 0x7b

    .line 63
    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(C)Lcom/reandroid/dex/smali/SmaliWriter;

    .line 64
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliCodeExceptionHandler;->getStart()Lcom/reandroid/dex/smali/model/SmaliLabel;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/smali/model/SmaliLabel;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    .line 65
    const-string v0, " .. "

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    .line 66
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliCodeExceptionHandler;->getEnd()Lcom/reandroid/dex/smali/model/SmaliLabel;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/smali/model/SmaliLabel;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    const/16 v0, 0x7d

    .line 67
    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(C)Lcom/reandroid/dex/smali/SmaliWriter;

    const/16 v0, 0x20

    .line 68
    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(C)Lcom/reandroid/dex/smali/SmaliWriter;

    .line 69
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliCodeExceptionHandler;->getCatchLabel()Lcom/reandroid/dex/smali/model/SmaliLabel;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliLabel;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    return-void
.end method

.method public appendType(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    return-void
.end method

.method public getAddress()I
    .locals 0

    .line 40
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliCodeExceptionHandler;->getTryItem()Lcom/reandroid/dex/smali/model/SmaliCodeTryItem;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, -0x1

    return p0

    .line 44
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliCodeTryItem;->getAddress()I

    move-result p0

    return p0
.end method

.method public getCatchLabel()Lcom/reandroid/dex/smali/model/SmaliLabel;
    .locals 0

    .line 53
    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliCodeExceptionHandler;->catchLabel:Lcom/reandroid/dex/smali/model/SmaliLabel;

    return-object p0
.end method

.method public getEnd()Lcom/reandroid/dex/smali/model/SmaliLabel;
    .locals 0

    .line 50
    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliCodeExceptionHandler;->end:Lcom/reandroid/dex/smali/model/SmaliLabel;

    return-object p0
.end method

.method public getStart()Lcom/reandroid/dex/smali/model/SmaliLabel;
    .locals 0

    .line 47
    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliCodeExceptionHandler;->start:Lcom/reandroid/dex/smali/model/SmaliLabel;

    return-object p0
.end method

.method getTryItem()Lcom/reandroid/dex/smali/model/SmaliCodeTryItem;
    .locals 1

    .line 57
    const-class v0, Lcom/reandroid/dex/smali/model/SmaliCodeTryItem;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/model/SmaliCodeExceptionHandler;->getParentInstance(Ljava/lang/Class;)Lcom/reandroid/dex/smali/model/Smali;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/smali/model/SmaliCodeTryItem;

    return-object p0
.end method

.method public parse(Lcom/reandroid/dex/smali/SmaliReader;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 77
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipSpaces()Z

    .line 78
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliCodeExceptionHandler;->getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/reandroid/dex/smali/SmaliParseException;->expect(Lcom/reandroid/dex/smali/SmaliReader;Lcom/reandroid/dex/smali/SmaliDirective;)V

    .line 79
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliCodeExceptionHandler;->parseType(Lcom/reandroid/dex/smali/SmaliReader;)V

    .line 80
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipSpaces()Z

    const/16 v0, 0x7b

    .line 81
    invoke-static {p1, v0}, Lcom/reandroid/dex/smali/SmaliParseException;->expect(Lcom/reandroid/dex/smali/SmaliReader;C)V

    .line 82
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliCodeExceptionHandler;->getStart()Lcom/reandroid/dex/smali/model/SmaliLabel;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/smali/model/SmaliLabel;->parse(Lcom/reandroid/dex/smali/SmaliReader;)V

    .line 83
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipSpaces()Z

    const/16 v0, 0x2e

    .line 84
    invoke-static {p1, v0}, Lcom/reandroid/dex/smali/SmaliParseException;->expect(Lcom/reandroid/dex/smali/SmaliReader;C)V

    .line 85
    invoke-static {p1, v0}, Lcom/reandroid/dex/smali/SmaliParseException;->expect(Lcom/reandroid/dex/smali/SmaliReader;C)V

    .line 86
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliCodeExceptionHandler;->getEnd()Lcom/reandroid/dex/smali/model/SmaliLabel;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/smali/model/SmaliLabel;->parse(Lcom/reandroid/dex/smali/SmaliReader;)V

    .line 87
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipSpaces()Z

    const/16 v0, 0x7d

    .line 88
    invoke-static {p1, v0}, Lcom/reandroid/dex/smali/SmaliParseException;->expect(Lcom/reandroid/dex/smali/SmaliReader;C)V

    .line 89
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliCodeExceptionHandler;->getCatchLabel()Lcom/reandroid/dex/smali/model/SmaliLabel;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliLabel;->parse(Lcom/reandroid/dex/smali/SmaliReader;)V

    return-void
.end method

.method parseType(Lcom/reandroid/dex/smali/SmaliReader;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    return-void
.end method
