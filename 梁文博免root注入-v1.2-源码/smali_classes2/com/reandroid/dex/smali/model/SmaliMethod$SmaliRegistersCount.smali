.class public Lcom/reandroid/dex/smali/model/SmaliMethod$SmaliRegistersCount;
.super Lcom/reandroid/dex/smali/model/Smali;

# interfaces
.implements Lcom/reandroid/dex/smali/SmaliRegion;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/dex/smali/model/SmaliMethod;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SmaliRegistersCount"
.end annotation


# instance fields
.field private directive:Lcom/reandroid/dex/smali/SmaliDirective;

.field private value:I


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/Smali;-><init>()V

    sget-object v0, Lcom/reandroid/dex/smali/SmaliDirective;->LOCALS:Lcom/reandroid/dex/smali/SmaliDirective;

    iput-object v0, p0, Lcom/reandroid/dex/smali/model/SmaliMethod$SmaliRegistersCount;->directive:Lcom/reandroid/dex/smali/SmaliDirective;

    return-void
.end method

.method private setDirective(Lcom/reandroid/dex/smali/SmaliDirective;)V
    .locals 0

    iput-object p1, p0, Lcom/reandroid/dex/smali/model/SmaliMethod$SmaliRegistersCount;->directive:Lcom/reandroid/dex/smali/SmaliDirective;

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

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->getWriterSetting()Lcom/reandroid/dex/smali/SmaliWriterSetting;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/reandroid/dex/smali/SmaliWriterSetting;->isLocalRegistersCount()Z

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/model/SmaliMethod$SmaliRegistersCount;->setLocalsMode(Z)V

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliMethod$SmaliRegistersCount;->getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/smali/SmaliDirective;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliMethod$SmaliRegistersCount;->getValue()I

    move-result p0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendInteger(I)V

    return-void
.end method

.method public getLocals()I
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliMethod$SmaliRegistersCount;->getValue()I

    move-result v0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliMethod$SmaliRegistersCount;->isLocalsMode()Z

    move-result v1

    if-nez v1, :cond_0

    const-class v1, Lcom/reandroid/dex/smali/model/SmaliMethod;

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/smali/model/SmaliMethod$SmaliRegistersCount;->getParent(Ljava/lang/Class;)Lcom/reandroid/dex/smali/model/Smali;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/smali/model/SmaliMethod;

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliMethod;->getParameterRegistersCount()I

    move-result p0

    sub-int/2addr v0, p0

    :cond_0
    return v0
.end method

.method public getRegisters()I
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliMethod$SmaliRegistersCount;->getValue()I

    move-result v0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliMethod$SmaliRegistersCount;->isLocalsMode()Z

    move-result v1

    if-eqz v1, :cond_0

    const-class v1, Lcom/reandroid/dex/smali/model/SmaliMethod;

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/smali/model/SmaliMethod$SmaliRegistersCount;->getParent(Ljava/lang/Class;)Lcom/reandroid/dex/smali/model/Smali;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/smali/model/SmaliMethod;

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliMethod;->getParameterRegistersCount()I

    move-result p0

    add-int/2addr v0, p0

    :cond_0
    return v0
.end method

.method public getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliMethod$SmaliRegistersCount;->directive:Lcom/reandroid/dex/smali/SmaliDirective;

    return-object p0
.end method

.method public getValue()I
    .locals 0

    iget p0, p0, Lcom/reandroid/dex/smali/model/SmaliMethod$SmaliRegistersCount;->value:I

    return p0
.end method

.method public isLocalsMode()Z
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliMethod$SmaliRegistersCount;->getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;

    move-result-object p0

    sget-object v0, Lcom/reandroid/dex/smali/SmaliDirective;->LOCALS:Lcom/reandroid/dex/smali/SmaliDirective;

    if-ne p0, v0, :cond_0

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

    invoke-static {p1}, Lcom/reandroid/dex/smali/SmaliDirective;->parse(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/smali/SmaliDirective;

    move-result-object v0

    sget-object v1, Lcom/reandroid/dex/smali/SmaliDirective;->LOCALS:Lcom/reandroid/dex/smali/SmaliDirective;

    if-eq v0, v1, :cond_0

    sget-object v1, Lcom/reandroid/dex/smali/SmaliDirective;->REGISTERS:Lcom/reandroid/dex/smali/SmaliDirective;

    if-eq v0, v1, :cond_0

    new-instance p0, Lcom/reandroid/dex/smali/SmaliParseException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "expecting \'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lcom/reandroid/dex/smali/SmaliDirective;->LOCALS:Lcom/reandroid/dex/smali/SmaliDirective;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\', or \'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lcom/reandroid/dex/smali/SmaliDirective;->REGISTERS:Lcom/reandroid/dex/smali/SmaliDirective;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, p1}, Lcom/reandroid/dex/smali/SmaliParseException;-><init>(Ljava/lang/String;Lcom/reandroid/dex/smali/SmaliReader;)V

    throw p0

    :cond_0
    invoke-direct {p0, v0}, Lcom/reandroid/dex/smali/model/SmaliMethod$SmaliRegistersCount;->setDirective(Lcom/reandroid/dex/smali/SmaliDirective;)V

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipSpaces()Z

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->readInteger()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliMethod$SmaliRegistersCount;->setValue(I)V

    return-void
.end method

.method public setLocalsMode(Z)V
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliMethod$SmaliRegistersCount;->isLocalsMode()Z

    move-result v0

    if-ne p1, v0, :cond_0

    return-void

    :cond_0
    if-eqz p1, :cond_1

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliMethod$SmaliRegistersCount;->getLocals()I

    move-result p1

    sget-object v0, Lcom/reandroid/dex/smali/SmaliDirective;->LOCALS:Lcom/reandroid/dex/smali/SmaliDirective;

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliMethod$SmaliRegistersCount;->getRegisters()I

    move-result p1

    sget-object v0, Lcom/reandroid/dex/smali/SmaliDirective;->REGISTERS:Lcom/reandroid/dex/smali/SmaliDirective;

    :goto_0
    invoke-direct {p0, v0}, Lcom/reandroid/dex/smali/model/SmaliMethod$SmaliRegistersCount;->setDirective(Lcom/reandroid/dex/smali/SmaliDirective;)V

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliMethod$SmaliRegistersCount;->setValue(I)V

    return-void
.end method

.method public setValue(I)V
    .locals 0

    iput p1, p0, Lcom/reandroid/dex/smali/model/SmaliMethod$SmaliRegistersCount;->value:I

    return-void
.end method
