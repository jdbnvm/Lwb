.class public Lcom/reandroid/dex/reference/InsIdSectionReference;
.super Lcom/reandroid/dex/reference/IdSectionReference;
.source "InsIdSectionReference.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/reference/IdSectionReference<",
        "Lcom/reandroid/dex/id/IdItem;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Lcom/reandroid/dex/ins/SizeXIns;)V
    .locals 1

    .line 30
    sget v0, Lcom/reandroid/dex/base/UsageMarker;->USAGE_INSTRUCTION:I

    invoke-direct {p0, p1, v0}, Lcom/reandroid/dex/reference/IdSectionReference;-><init>(Lcom/reandroid/dex/common/SectionTool;I)V

    return-void
.end method

.method private validateType(Lcom/reandroid/dex/id/IdItem;)Lcom/reandroid/dex/id/IdItem;
    .locals 4

    .line 69
    invoke-virtual {p1}, Lcom/reandroid/dex/id/IdItem;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object v0

    .line 70
    instance-of v1, v0, Lcom/reandroid/dex/key/TypeKey;

    if-eqz v1, :cond_0

    .line 71
    move-object v1, v0

    check-cast v1, Lcom/reandroid/dex/key/TypeKey;

    .line 72
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/InsIdSectionReference;->getItem()Lcom/reandroid/dex/id/IdItem;

    move-result-object v2

    if-eqz v2, :cond_0

    invoke-virtual {v1}, Lcom/reandroid/dex/key/TypeKey;->isTypeObject()Z

    move-result v1

    if-nez v1, :cond_0

    .line 73
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/InsIdSectionReference;->getSectionTool()Lcom/reandroid/dex/ins/SizeXIns;

    move-result-object v1

    sget-object v2, Lcom/reandroid/dex/ins/Opcode;->CONST_CLASS:Lcom/reandroid/dex/ins/Opcode;

    invoke-virtual {v1, v2}, Lcom/reandroid/dex/ins/SizeXIns;->is(Lcom/reandroid/dex/ins/Opcode;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 74
    new-instance v1, Lcom/reandroid/dex/base/DexException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Unexpected type \'"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\', "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/reference/InsIdSectionReference;->buildTrace(Lcom/reandroid/dex/id/IdItem;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0}, Lcom/reandroid/dex/base/DexException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_0
    return-object p1
.end method


# virtual methods
.method protected buildTrace(Lcom/reandroid/dex/id/IdItem;)Ljava/lang/String;
    .locals 1

    .line 81
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/InsIdSectionReference;->getSectionTool()Lcom/reandroid/dex/ins/SizeXIns;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/InsIdSectionReference;->get()I

    move-result p0

    invoke-static {v0, p1, p0}, Lcom/reandroid/dex/ins/SizeXIns;->buildTrace(Lcom/reandroid/dex/ins/SizeXIns;Lcom/reandroid/dex/id/IdItem;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public get()I
    .locals 0

    .line 40
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/InsIdSectionReference;->getSectionTool()Lcom/reandroid/dex/ins/SizeXIns;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/SizeXIns;->getData()I

    move-result p0

    return p0
.end method

.method protected bridge synthetic getSectionTool()Lcom/reandroid/dex/common/SectionTool;
    .locals 0

    .line 27
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/InsIdSectionReference;->getSectionTool()Lcom/reandroid/dex/ins/SizeXIns;

    move-result-object p0

    return-object p0
.end method

.method protected getSectionTool()Lcom/reandroid/dex/ins/SizeXIns;
    .locals 0

    .line 35
    invoke-super {p0}, Lcom/reandroid/dex/reference/IdSectionReference;->getSectionTool()Lcom/reandroid/dex/common/SectionTool;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/ins/SizeXIns;

    return-object p0
.end method

.method public getSectionType()Lcom/reandroid/dex/sections/SectionType;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/sections/SectionType<",
            "Lcom/reandroid/dex/id/IdItem;",
            ">;"
        }
    .end annotation

    .line 60
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/InsIdSectionReference;->getSectionTool()Lcom/reandroid/dex/ins/SizeXIns;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/SizeXIns;->getSectionType()Lcom/reandroid/dex/sections/SectionType;

    move-result-object p0

    return-object p0
.end method

.method protected onSetKey(I)I
    .locals 1

    const v0, 0xffff

    if-le p1, v0, :cond_0

    .line 50
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/InsIdSectionReference;->getSectionTool()Lcom/reandroid/dex/ins/SizeXIns;

    move-result-object p0

    sget-object v0, Lcom/reandroid/dex/ins/Opcode;->CONST_STRING:Lcom/reandroid/dex/ins/Opcode;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/SizeXIns;->is(Lcom/reandroid/dex/ins/Opcode;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    return p1
.end method

.method public set(I)V
    .locals 0

    .line 44
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/InsIdSectionReference;->getSectionTool()Lcom/reandroid/dex/ins/SizeXIns;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/SizeXIns;->setData(I)V

    return-void
.end method

.method public validateReplace(Lcom/reandroid/dex/id/IdItem;)Lcom/reandroid/dex/id/IdItem;
    .locals 0

    .line 65
    invoke-super {p0, p1}, Lcom/reandroid/dex/reference/IdSectionReference;->validateReplace(Lcom/reandroid/dex/id/IdItem;)Lcom/reandroid/dex/id/IdItem;

    move-result-object p1

    .line 66
    invoke-direct {p0, p1}, Lcom/reandroid/dex/reference/InsIdSectionReference;->validateType(Lcom/reandroid/dex/id/IdItem;)Lcom/reandroid/dex/id/IdItem;

    move-result-object p0

    return-object p0
.end method
