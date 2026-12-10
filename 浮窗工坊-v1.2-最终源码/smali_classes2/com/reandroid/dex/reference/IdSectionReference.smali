.class public abstract Lcom/reandroid/dex/reference/IdSectionReference;
.super Ljava/lang/Object;
.source "IdSectionReference.java"

# interfaces
.implements Lcom/reandroid/dex/reference/IdReference;
.implements Lcom/reandroid/dex/smali/SmaliFormat;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lcom/reandroid/dex/id/IdItem;",
        ">",
        "Ljava/lang/Object;",
        "Lcom/reandroid/dex/reference/IdReference<",
        "TT;>;",
        "Lcom/reandroid/dex/smali/SmaliFormat;"
    }
.end annotation


# instance fields
.field private item:Lcom/reandroid/dex/id/IdItem;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field

.field private final sectionTool:Lcom/reandroid/dex/common/SectionTool;

.field private final usage:I


# direct methods
.method public constructor <init>(Lcom/reandroid/dex/common/SectionTool;I)V
    .locals 0

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    iput-object p1, p0, Lcom/reandroid/dex/reference/IdSectionReference;->sectionTool:Lcom/reandroid/dex/common/SectionTool;

    .line 39
    iput p2, p0, Lcom/reandroid/dex/reference/IdSectionReference;->usage:I

    return-void
.end method

.method static toDebugString(Lcom/reandroid/dex/id/IdItem;)Ljava/lang/String;
    .locals 4

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 181
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/id/IdItem;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    if-nez p0, :cond_1

    return-object v0

    .line 185
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_2

    return-object v0

    .line 189
    :cond_2
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    const/16 v2, 0x64

    if-le v0, v2, :cond_3

    .line 190
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "..."

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 192
    :cond_3
    const-string v0, "\""

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_4

    .line 193
    invoke-virtual {p0, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 195
    :cond_4
    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 196
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr v0, v3

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_5
    return-object p0
.end method

.method private updateUsage()V
    .locals 1

    .line 103
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IdSectionReference;->getItem()Lcom/reandroid/dex/id/IdItem;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 105
    iget p0, p0, Lcom/reandroid/dex/reference/IdSectionReference;->usage:I

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/id/IdItem;->addUsageType(I)V

    :cond_0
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

    .line 136
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IdSectionReference;->getItem()Lcom/reandroid/dex/id/IdItem;

    move-result-object v0

    if-nez v0, :cond_0

    .line 138
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "error reference = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IdSectionReference;->get()I

    move-result p0

    const/4 v1, 0x1

    invoke-static {p0, v1}, Lcom/reandroid/utils/HexUtil;->toHex(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendComment(Ljava/lang/String;)V

    return-void

    .line 140
    :cond_0
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/id/IdItem;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    return-void
.end method

.method protected buildTrace(Lcom/reandroid/dex/id/IdItem;)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 123
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, ", key = \'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 124
    invoke-static {p1}, Lcom/reandroid/dex/reference/IdSectionReference;->toDebugString(Lcom/reandroid/dex/id/IdItem;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_0

    .line 126
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IdSectionReference;->get()I

    move-result p0

    const/4 p1, 0x1

    invoke-static {p0, p1}, Lcom/reandroid/utils/HexUtil;->toHex(II)Ljava/lang/String;

    move-result-object p1

    .line 129
    :cond_0
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p0, 0x27

    .line 130
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 131
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_2

    .line 149
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-ne v2, v3, :cond_2

    .line 152
    check-cast p1, Lcom/reandroid/dex/reference/IdSectionReference;

    .line 153
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IdSectionReference;->getItem()Lcom/reandroid/dex/id/IdItem;

    move-result-object v2

    .line 154
    invoke-virtual {p1}, Lcom/reandroid/dex/reference/IdSectionReference;->getItem()Lcom/reandroid/dex/id/IdItem;

    move-result-object v3

    if-eqz v2, :cond_1

    if-eqz v3, :cond_1

    .line 156
    invoke-virtual {v2}, Lcom/reandroid/dex/id/IdItem;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    invoke-virtual {v3}, Lcom/reandroid/dex/id/IdItem;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0

    .line 158
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IdSectionReference;->getSectionTool()Lcom/reandroid/dex/common/SectionTool;

    move-result-object v2

    invoke-virtual {p1}, Lcom/reandroid/dex/reference/IdSectionReference;->getSectionTool()Lcom/reandroid/dex/common/SectionTool;

    move-result-object v3

    if-ne v2, v3, :cond_2

    .line 159
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IdSectionReference;->get()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/reference/IdSectionReference;->get()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    return v0

    :cond_2
    return v1
.end method

.method public abstract get()I
.end method

.method public bridge synthetic getItem()Lcom/reandroid/dex/common/SectionItem;
    .locals 0

    .line 30
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IdSectionReference;->getItem()Lcom/reandroid/dex/id/IdItem;

    move-result-object p0

    return-object p0
.end method

.method public getItem()Lcom/reandroid/dex/id/IdItem;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 63
    iget-object p0, p0, Lcom/reandroid/dex/reference/IdSectionReference;->item:Lcom/reandroid/dex/id/IdItem;

    return-object p0
.end method

.method public getKey()Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 89
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IdSectionReference;->getItem()Lcom/reandroid/dex/id/IdItem;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 91
    invoke-virtual {p0}, Lcom/reandroid/dex/id/IdItem;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method protected getSectionTool()Lcom/reandroid/dex/common/SectionTool;
    .locals 0

    .line 43
    iget-object p0, p0, Lcom/reandroid/dex/reference/IdSectionReference;->sectionTool:Lcom/reandroid/dex/common/SectionTool;

    return-object p0
.end method

.method public abstract getSectionType()Lcom/reandroid/dex/sections/SectionType;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/sections/SectionType<",
            "TT;>;"
        }
    .end annotation
.end method

.method public hashCode()I
    .locals 0

    .line 163
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IdSectionReference;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 167
    :cond_0
    invoke-static {p0}, Lcom/reandroid/utils/ObjectsUtil;->hash(Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method protected onSetKey(I)I
    .locals 0

    return p1
.end method

.method public pullItem()V
    .locals 3

    .line 98
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IdSectionReference;->getSectionTool()Lcom/reandroid/dex/common/SectionTool;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IdSectionReference;->getSectionType()Lcom/reandroid/dex/sections/SectionType;

    move-result-object v1

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IdSectionReference;->get()I

    move-result v2

    invoke-interface {v0, v1, v2}, Lcom/reandroid/dex/common/SectionTool;->getSectionItem(Lcom/reandroid/dex/sections/SectionType;I)Lcom/reandroid/dex/common/SectionItem;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/id/IdItem;

    iput-object v0, p0, Lcom/reandroid/dex/reference/IdSectionReference;->item:Lcom/reandroid/dex/id/IdItem;

    .line 99
    invoke-direct {p0}, Lcom/reandroid/dex/reference/IdSectionReference;->updateUsage()V

    return-void
.end method

.method public refresh()V
    .locals 1

    .line 48
    iget-object v0, p0, Lcom/reandroid/dex/reference/IdSectionReference;->item:Lcom/reandroid/dex/id/IdItem;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/reference/IdSectionReference;->validateReplace(Lcom/reandroid/dex/id/IdItem;)Lcom/reandroid/dex/id/IdItem;

    move-result-object v0

    .line 49
    iput-object v0, p0, Lcom/reandroid/dex/reference/IdSectionReference;->item:Lcom/reandroid/dex/id/IdItem;

    .line 50
    invoke-virtual {v0}, Lcom/reandroid/dex/id/IdItem;->getIdx()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/reference/IdSectionReference;->set(I)V

    .line 51
    invoke-direct {p0}, Lcom/reandroid/dex/reference/IdSectionReference;->updateUsage()V

    return-void
.end method

.method public abstract set(I)V
.end method

.method public bridge synthetic setItem(Lcom/reandroid/dex/common/SectionItem;)V
    .locals 0

    .line 30
    check-cast p1, Lcom/reandroid/dex/id/IdItem;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/reference/IdSectionReference;->setItem(Lcom/reandroid/dex/id/IdItem;)V

    return-void
.end method

.method public setItem(Lcom/reandroid/dex/id/IdItem;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 68
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/reference/IdSectionReference;->validateReplace(Lcom/reandroid/dex/id/IdItem;)Lcom/reandroid/dex/id/IdItem;

    move-result-object p1

    .line 69
    iput-object p1, p0, Lcom/reandroid/dex/reference/IdSectionReference;->item:Lcom/reandroid/dex/id/IdItem;

    .line 70
    invoke-virtual {p1}, Lcom/reandroid/dex/id/IdItem;->getIdx()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/reference/IdSectionReference;->set(I)V

    .line 71
    invoke-direct {p0}, Lcom/reandroid/dex/reference/IdSectionReference;->updateUsage()V

    return-void
.end method

.method public setKey(Lcom/reandroid/dex/key/Key;)V
    .locals 2

    .line 76
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IdSectionReference;->getSectionTool()Lcom/reandroid/dex/common/SectionTool;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IdSectionReference;->getSectionType()Lcom/reandroid/dex/sections/SectionType;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/reandroid/dex/common/SectionTool;->getOrCreateSection(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/Section;

    move-result-object v0

    .line 77
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/sections/Section;->getOrCreate(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/common/SectionItem;

    move-result-object p1

    check-cast p1, Lcom/reandroid/dex/id/IdItem;

    .line 78
    iput-object p1, p0, Lcom/reandroid/dex/reference/IdSectionReference;->item:Lcom/reandroid/dex/id/IdItem;

    .line 79
    invoke-virtual {p1}, Lcom/reandroid/dex/id/IdItem;->getIdx()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/reference/IdSectionReference;->onSetKey(I)I

    move-result p1

    .line 80
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/reference/IdSectionReference;->set(I)V

    .line 81
    invoke-direct {p0}, Lcom/reandroid/dex/reference/IdSectionReference;->updateUsage()V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 171
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IdSectionReference;->getItem()Lcom/reandroid/dex/id/IdItem;

    move-result-object v0

    if-nez v0, :cond_0

    .line 173
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IdSectionReference;->getSectionType()Lcom/reandroid/dex/sections/SectionType;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/dex/sections/SectionType;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ": "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IdSectionReference;->get()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 175
    :cond_0
    invoke-virtual {v0}, Lcom/reandroid/dex/id/IdItem;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public validate()V
    .locals 1

    .line 110
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IdSectionReference;->getItem()Lcom/reandroid/dex/id/IdItem;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/reference/IdSectionReference;->validateReplace(Lcom/reandroid/dex/id/IdItem;)Lcom/reandroid/dex/id/IdItem;

    return-void
.end method

.method protected validateReplace(Lcom/reandroid/dex/id/IdItem;)Lcom/reandroid/dex/id/IdItem;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)TT;"
        }
    .end annotation

    if-eqz p1, :cond_1

    .line 116
    invoke-virtual {p1}, Lcom/reandroid/dex/id/IdItem;->getReplace()Lcom/reandroid/dex/common/SectionItem;

    move-result-object p1

    check-cast p1, Lcom/reandroid/dex/id/IdItem;

    if-eqz p1, :cond_0

    return-object p1

    .line 118
    :cond_0
    new-instance p1, Lcom/reandroid/dex/base/DexException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid id item: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IdSectionReference;->getItem()Lcom/reandroid/dex/id/IdItem;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/reference/IdSectionReference;->buildTrace(Lcom/reandroid/dex/id/IdItem;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Lcom/reandroid/dex/base/DexException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 114
    :cond_1
    new-instance p1, Lcom/reandroid/dex/base/DexException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "null id item: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IdSectionReference;->getItem()Lcom/reandroid/dex/id/IdItem;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/reference/IdSectionReference;->buildTrace(Lcom/reandroid/dex/id/IdItem;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Lcom/reandroid/dex/base/DexException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
