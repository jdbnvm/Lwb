.class public Lcom/reandroid/dex/ins/RegisterReference$Editor;
.super Lcom/reandroid/dex/ins/RegisterReference;
.source "RegisterReference.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/dex/ins/RegisterReference;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Editor"
.end annotation


# instance fields
.field private final mBaseRegisterReference:Lcom/reandroid/dex/ins/RegisterReference;

.field private final number:I

.field private final parameter:Z


# direct methods
.method public constructor <init>(Lcom/reandroid/dex/ins/RegisterReference;)V
    .locals 2

    const/4 v0, 0x0

    .line 94
    invoke-virtual {p1}, Lcom/reandroid/dex/ins/RegisterReference;->getIndex()I

    move-result v1

    invoke-direct {p0, v0, v0, v1}, Lcom/reandroid/dex/ins/RegisterReference;-><init>(Lcom/reandroid/dex/common/RegistersTable;Lcom/reandroid/dex/ins/RegistersSet;I)V

    .line 95
    iput-object p1, p0, Lcom/reandroid/dex/ins/RegisterReference$Editor;->mBaseRegisterReference:Lcom/reandroid/dex/ins/RegisterReference;

    .line 96
    invoke-virtual {p1}, Lcom/reandroid/dex/ins/RegisterReference;->getNumber()I

    move-result v0

    iput v0, p0, Lcom/reandroid/dex/ins/RegisterReference$Editor;->number:I

    .line 97
    invoke-virtual {p1}, Lcom/reandroid/dex/ins/RegisterReference;->isParameter()Z

    move-result p1

    iput-boolean p1, p0, Lcom/reandroid/dex/ins/RegisterReference$Editor;->parameter:Z

    return-void
.end method

.method private isChanged()Z
    .locals 3

    .line 105
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/RegisterReference$Editor;->getBaseReg()Lcom/reandroid/dex/ins/RegisterReference;

    move-result-object v0

    .line 106
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/RegisterReference$Editor;->isParameter()Z

    move-result v1

    invoke-virtual {v0}, Lcom/reandroid/dex/ins/RegisterReference;->isParameter()Z

    move-result v2

    if-ne v1, v2, :cond_0

    .line 107
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/RegisterReference$Editor;->getNumber()I

    move-result v1

    invoke-virtual {v0}, Lcom/reandroid/dex/ins/RegisterReference;->getNumber()I

    move-result v2

    if-ne v1, v2, :cond_0

    .line 108
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/RegisterReference$Editor;->getValue()I

    move-result p0

    invoke-virtual {v0}, Lcom/reandroid/dex/ins/RegisterReference;->getValue()I

    move-result v0

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public apply()V
    .locals 1

    .line 101
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/RegisterReference$Editor;->getBaseReg()Lcom/reandroid/dex/ins/RegisterReference;

    move-result-object v0

    .line 102
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/RegisterReference$Editor;->getValue()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/ins/RegisterReference;->setRegisterValue(I)V

    return-void
.end method

.method public getBaseReg()Lcom/reandroid/dex/ins/RegisterReference;
    .locals 0

    .line 140
    iget-object p0, p0, Lcom/reandroid/dex/ins/RegisterReference$Editor;->mBaseRegisterReference:Lcom/reandroid/dex/ins/RegisterReference;

    return-object p0
.end method

.method public getIndex()I
    .locals 0

    .line 129
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/RegisterReference$Editor;->getBaseReg()Lcom/reandroid/dex/ins/RegisterReference;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/RegisterReference;->getIndex()I

    move-result p0

    return p0
.end method

.method public getNumber()I
    .locals 0

    .line 121
    iget p0, p0, Lcom/reandroid/dex/ins/RegisterReference$Editor;->number:I

    return p0
.end method

.method public getRegistersSet()Lcom/reandroid/dex/ins/RegistersSet;
    .locals 0

    .line 137
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/RegisterReference$Editor;->getBaseReg()Lcom/reandroid/dex/ins/RegisterReference;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/RegisterReference;->getRegistersSet()Lcom/reandroid/dex/ins/RegistersSet;

    move-result-object p0

    return-object p0
.end method

.method public getRegistersTable()Lcom/reandroid/dex/common/RegistersTable;
    .locals 0

    .line 133
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/RegisterReference$Editor;->getBaseReg()Lcom/reandroid/dex/ins/RegisterReference;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/RegisterReference;->getRegistersTable()Lcom/reandroid/dex/common/RegistersTable;

    move-result-object p0

    return-object p0
.end method

.method public getValue()I
    .locals 2

    .line 112
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/RegisterReference$Editor;->getNumber()I

    move-result v0

    .line 113
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/RegisterReference$Editor;->isParameter()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 114
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/RegisterReference$Editor;->getLocalRegistersCount()I

    move-result p0

    add-int/2addr v0, p0

    :cond_0
    return v0
.end method

.method public isParameter()Z
    .locals 0

    .line 125
    iget-boolean p0, p0, Lcom/reandroid/dex/ins/RegisterReference$Editor;->parameter:Z

    return p0
.end method
