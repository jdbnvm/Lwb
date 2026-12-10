.class public Lcom/reandroid/dex/smali/model/SmaliLabel;
.super Lcom/reandroid/dex/smali/model/SmaliCode;


# instance fields
.field private labelName:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliCode;-><init>()V

    return-void
.end method

.method private searchAddress()I
    .locals 3

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliLabel;->getCodeSet()Lcom/reandroid/dex/smali/model/SmaliCodeSet;

    move-result-object v0

    const/4 v1, -0x1

    if-nez v0, :cond_0

    return v1

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliLabel;->getParent()Lcom/reandroid/dex/smali/model/Smali;

    move-result-object v2

    if-eq v0, v2, :cond_2

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/smali/model/SmaliCodeSet;->indexOf(Lcom/reandroid/dex/smali/model/Smali;)I

    move-result p0

    if-gez p0, :cond_1

    return v1

    :cond_1
    invoke-virtual {v0, p0}, Lcom/reandroid/dex/smali/model/SmaliCodeSet;->get(I)Lcom/reandroid/dex/smali/model/Smali;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/smali/model/SmaliLabel;

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliLabel;->getAddress()I

    move-result p0

    return p0

    :cond_2
    invoke-virtual {v0, p0}, Lcom/reandroid/dex/smali/model/SmaliCodeSet;->indexOf(Lcom/reandroid/dex/smali/model/Smali;)I

    move-result p0

    add-int/lit8 p0, p0, 0x1

    const-class v2, Lcom/reandroid/dex/smali/model/SmaliInstruction;

    invoke-virtual {v0, p0, v2}, Lcom/reandroid/dex/smali/model/SmaliCodeSet;->iterator(ILjava/lang/Class;)Ljava/util/Iterator;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/smali/model/SmaliInstruction;

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->getAddress()I

    move-result p0

    return p0

    :cond_3
    invoke-virtual {v0}, Lcom/reandroid/dex/smali/model/SmaliCodeSet;->getNullInstruction()Lcom/reandroid/dex/smali/model/SmaliInstruction;

    move-result-object p0

    if-eqz p0, :cond_4

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->getAddress()I

    move-result p0

    return p0

    :cond_4
    return v1
.end method

.method private setLabelNameInternal(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/reandroid/dex/smali/model/SmaliLabel;->labelName:Ljava/lang/String;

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

    const/16 v0, 0x3a

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(C)Lcom/reandroid/dex/smali/SmaliWriter;

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliLabel;->getLabelName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 1

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    instance-of v0, p1, Lcom/reandroid/dex/smali/model/SmaliLabel;

    if-nez v0, :cond_1

    const/4 p0, 0x0

    return p0

    :cond_1
    check-cast p1, Lcom/reandroid/dex/smali/model/SmaliLabel;

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliLabel;->getLabelName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliLabel;->getLabelName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public getAddress()I
    .locals 0

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliLabel;->searchAddress()I

    move-result p0

    return p0
.end method

.method public getIntegerData()I
    .locals 3

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliLabel;->getAddress()I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    return v0

    :cond_0
    new-instance v0, Lcom/reandroid/dex/base/DexException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Missing target label \'"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliLabel;->getLabelName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliLabel;->buildOrigin()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/reandroid/dex/base/DexException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getLabelName()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliLabel;->labelName:Ljava/lang/String;

    return-object p0
.end method

.method public getTargetInstruction()Lcom/reandroid/dex/smali/model/SmaliInstruction;
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliLabel;->getCodeSet()Lcom/reandroid/dex/smali/model/SmaliCodeSet;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    :cond_0
    invoke-virtual {v0, p0}, Lcom/reandroid/dex/smali/model/SmaliCodeSet;->indexOf(Lcom/reandroid/dex/smali/model/Smali;)I

    move-result p0

    if-gez p0, :cond_1

    return-object v1

    :cond_1
    add-int/lit8 p0, p0, 0x1

    const-class v1, Lcom/reandroid/dex/smali/model/SmaliInstruction;

    invoke-virtual {v0, p0, v1}, Lcom/reandroid/dex/smali/model/SmaliCodeSet;->iterator(ILjava/lang/Class;)Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/collection/CollectionUtil;->getFirst(Ljava/util/Iterator;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/smali/model/SmaliInstruction;

    if-nez p0, :cond_2

    invoke-virtual {v0}, Lcom/reandroid/dex/smali/model/SmaliCodeSet;->getNullInstruction()Lcom/reandroid/dex/smali/model/SmaliInstruction;

    move-result-object p0

    :cond_2
    return-object p0
.end method

.method public hashCode()I
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliLabel;->getLabelName()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public parse(Lcom/reandroid/dex/smali/SmaliReader;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespaces()Z

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->getCurrentOrigin()Lcom/reandroid/common/Origin;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/model/SmaliLabel;->setOrigin(Lcom/reandroid/common/Origin;)V

    const/16 v0, 0x3a

    invoke-static {p1, v0}, Lcom/reandroid/dex/smali/SmaliParseException;->expect(Lcom/reandroid/dex/smali/SmaliReader;C)V

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->indexOfWhiteSpaceOrComment()I

    move-result v0

    const/16 v1, 0x7d

    invoke-virtual {p1, v1}, Lcom/reandroid/dex/smali/SmaliReader;->indexOfBeforeLineEnd(C)I

    move-result v1

    if-ltz v1, :cond_0

    if-ge v1, v0, :cond_0

    move v0, v1

    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->position()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliReader;->readString(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliLabel;->setLabelNameInternal(Ljava/lang/String;)V

    return-void
.end method

.method public setLabelName(Ljava/lang/String;)V
    .locals 2

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x3a

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    :cond_0
    invoke-direct {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliLabel;->setLabelNameInternal(Ljava/lang/String;)V

    return-void
.end method
