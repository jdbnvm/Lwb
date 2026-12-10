.class public Lcom/reandroid/dex/ins/PackedSwitchDataList;
.super Lcom/reandroid/arsc/container/CountedBlockList;
.source "PackedSwitchDataList.java"

# interfaces
.implements Lcom/reandroid/dex/smali/SmaliFormat;
.implements Lcom/reandroid/dex/program/InstructionLabelSet;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/arsc/container/CountedBlockList<",
        "Lcom/reandroid/dex/ins/PackedSwitchEntry;",
        ">;",
        "Lcom/reandroid/dex/smali/SmaliFormat;",
        "Lcom/reandroid/dex/program/InstructionLabelSet;"
    }
.end annotation


# instance fields
.field private final switchData:Lcom/reandroid/dex/ins/InsPackedSwitchData;


# direct methods
.method public constructor <init>(Lcom/reandroid/dex/ins/InsPackedSwitchData;Lcom/reandroid/arsc/item/IntegerReference;)V
    .locals 1

    .line 36
    sget-object v0, Lcom/reandroid/dex/ins/InsPackedSwitchData;->CREATOR:Lcom/reandroid/arsc/base/Creator;

    invoke-direct {p0, v0, p2}, Lcom/reandroid/arsc/container/CountedBlockList;-><init>(Lcom/reandroid/arsc/base/Creator;Lcom/reandroid/arsc/item/IntegerReference;)V

    .line 37
    iput-object p1, p0, Lcom/reandroid/dex/ins/PackedSwitchDataList;->switchData:Lcom/reandroid/dex/ins/InsPackedSwitchData;

    return-void
.end method


# virtual methods
.method public append(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 81
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/PackedSwitchDataList;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 83
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/ins/PackedSwitchDataList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/ins/PackedSwitchEntry;

    invoke-virtual {v2, p1}, Lcom/reandroid/dex/ins/PackedSwitchEntry;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public fromSmali(Lcom/reandroid/dex/smali/model/SmaliPayloadPackedSwitch;)V
    .locals 4

    .line 65
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliPayloadPackedSwitch;->getEntries()Lcom/reandroid/dex/smali/model/SmaliSet;

    move-result-object p1

    .line 66
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliSet;->size()I

    move-result v0

    .line 67
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/PackedSwitchDataList;->setSize(I)V

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 69
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/ins/PackedSwitchDataList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/ins/PackedSwitchEntry;

    invoke-virtual {p1, v1}, Lcom/reandroid/dex/smali/model/SmaliSet;->get(I)Lcom/reandroid/dex/smali/model/Smali;

    move-result-object v3

    check-cast v3, Lcom/reandroid/dex/smali/model/SmaliPackedSwitchEntry;

    invoke-virtual {v2, v3}, Lcom/reandroid/dex/ins/PackedSwitchEntry;->fromSmali(Lcom/reandroid/dex/smali/model/SmaliPackedSwitchEntry;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public getBaseAddress()I
    .locals 0

    .line 44
    iget-object p0, p0, Lcom/reandroid/dex/ins/PackedSwitchDataList;->switchData:Lcom/reandroid/dex/ins/InsPackedSwitchData;

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsPackedSwitchData;->getSwitch()Lcom/reandroid/dex/ins/InsPackedSwitch;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 48
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsPackedSwitch;->getAddress()I

    move-result p0

    return p0
.end method

.method public getFirstKey()I
    .locals 0

    .line 41
    iget-object p0, p0, Lcom/reandroid/dex/ins/PackedSwitchDataList;->switchData:Lcom/reandroid/dex/ins/InsPackedSwitchData;

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsPackedSwitchData;->getFirstKey()I

    move-result p0

    return p0
.end method

.method public getLabels()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/ins/PackedSwitchEntry;",
            ">;"
        }
    .end annotation

    .line 89
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/PackedSwitchDataList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getSwitchData()Lcom/reandroid/dex/ins/InsPackedSwitchData;
    .locals 0

    .line 51
    iget-object p0, p0, Lcom/reandroid/dex/ins/PackedSwitchDataList;->switchData:Lcom/reandroid/dex/ins/InsPackedSwitchData;

    return-object p0
.end method

.method public merge(Lcom/reandroid/dex/ins/PackedSwitchDataList;)V
    .locals 4

    .line 58
    invoke-virtual {p1}, Lcom/reandroid/dex/ins/PackedSwitchDataList;->size()I

    move-result v0

    .line 59
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/PackedSwitchDataList;->setSize(I)V

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 61
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/ins/PackedSwitchDataList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/ins/PackedSwitchEntry;

    invoke-virtual {p1, v1}, Lcom/reandroid/dex/ins/PackedSwitchDataList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v3

    check-cast v3, Lcom/reandroid/dex/ins/PackedSwitchEntry;

    invoke-virtual {v2, v3}, Lcom/reandroid/dex/ins/PackedSwitchEntry;->merge(Lcom/reandroid/dex/ins/PackedSwitchEntry;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method onDataChange(II)V
    .locals 0

    .line 54
    iget-object p0, p0, Lcom/reandroid/dex/ins/PackedSwitchDataList;->switchData:Lcom/reandroid/dex/ins/InsPackedSwitchData;

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/ins/InsPackedSwitchData;->onDataChange(II)V

    return-void
.end method

.method public toSmali(Lcom/reandroid/dex/smali/model/SmaliPayloadPackedSwitch;)V
    .locals 3

    .line 73
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/PackedSwitchDataList;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 75
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/ins/PackedSwitchDataList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/ins/PackedSwitchEntry;

    invoke-virtual {v2}, Lcom/reandroid/dex/ins/PackedSwitchEntry;->toSmali()Lcom/reandroid/dex/smali/model/SmaliPackedSwitchEntry;

    move-result-object v2

    invoke-virtual {p1, v2}, Lcom/reandroid/dex/smali/model/SmaliPayloadPackedSwitch;->addEntry(Lcom/reandroid/dex/smali/model/Smali;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method
