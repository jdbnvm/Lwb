.class public Lcom/reandroid/apkeditor/protect/DexArrayPayloadConfuser;
.super Lcom/reandroid/apkeditor/protect/DexConfuseTask;
.source "DexArrayPayloadConfuser.java"


# instance fields
.field private final mRandom:Ljava/util/Random;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 30
    const-string v0, "array-data-confuser: "

    invoke-direct {p0, v0}, Lcom/reandroid/apkeditor/protect/DexConfuseTask;-><init>(Ljava/lang/String;)V

    .line 31
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    iput-object v0, p0, Lcom/reandroid/apkeditor/protect/DexArrayPayloadConfuser;->mRandom:Ljava/util/Random;

    return-void
.end method

.method private fillRandom([B)V
    .locals 4

    .line 68
    invoke-direct {p0}, Lcom/reandroid/apkeditor/protect/DexArrayPayloadConfuser;->getRandom()I

    move-result v0

    .line 69
    array-length v1, p1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    if-nez v0, :cond_0

    .line 72
    invoke-direct {p0}, Lcom/reandroid/apkeditor/protect/DexArrayPayloadConfuser;->getRandom()I

    move-result v0

    :cond_0
    and-int/lit16 v3, v0, 0xff

    int-to-byte v3, v3

    .line 74
    aput-byte v3, p1, v2

    ushr-int/lit8 v0, v0, 0x8

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private getRandom()I
    .locals 1

    .line 90
    iget-object p0, p0, Lcom/reandroid/apkeditor/protect/DexArrayPayloadConfuser;->mRandom:Ljava/util/Random;

    const v0, 0x7fffffff

    invoke-virtual {p0, v0}, Ljava/util/Random;->nextInt(I)I

    move-result p0

    return p0
.end method

.method private getRandomCount()I
    .locals 1

    .line 87
    iget-object p0, p0, Lcom/reandroid/apkeditor/protect/DexArrayPayloadConfuser;->mRandom:Ljava/util/Random;

    const/4 v0, 0x6

    invoke-virtual {p0, v0}, Ljava/util/Random;->nextInt(I)I

    move-result p0

    add-int/lit8 p0, p0, 0x1

    return p0
.end method

.method private getRandomWidth()I
    .locals 2

    .line 80
    iget-object p0, p0, Lcom/reandroid/apkeditor/protect/DexArrayPayloadConfuser;->mRandom:Ljava/util/Random;

    const/16 v0, 0x10

    invoke-virtual {p0, v0}, Ljava/util/Random;->nextInt(I)I

    move-result p0

    add-int/lit8 v0, p0, 0x3

    .line 81
    rem-int/lit8 v1, v0, 0x2

    if-nez v1, :cond_0

    add-int/lit8 p0, p0, 0x4

    return p0

    :cond_0
    return v0
.end method

.method private isBlankOrAlreadyConfused(Lcom/reandroid/dex/model/DexMethod;)Z
    .locals 2

    .line 54
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexMethod;->getInstructionsCount()I

    move-result p0

    const/4 v0, 0x1

    if-nez p0, :cond_0

    return v0

    :cond_0
    sub-int/2addr p0, v0

    .line 58
    invoke-virtual {p1, p0}, Lcom/reandroid/dex/model/DexMethod;->getInstruction(I)Lcom/reandroid/dex/model/DexInstruction;

    move-result-object p0

    .line 59
    sget-object p1, Lcom/reandroid/dex/ins/Opcode;->ARRAY_PAYLOAD:Lcom/reandroid/dex/ins/Opcode;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/DexInstruction;->is(Lcom/reandroid/dex/ins/Opcode;)Z

    move-result p1

    const/4 v1, 0x0

    if-nez p1, :cond_1

    return v1

    .line 62
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getIns()Lcom/reandroid/dex/ins/Ins;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/ins/InsArrayData;

    .line 63
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsArrayData;->getWidth()I

    move-result p0

    if-eqz p0, :cond_2

    const/16 p1, 0x8

    if-gt p0, p1, :cond_2

    .line 64
    rem-int/lit8 p0, p0, 0x2

    if-eq p0, v0, :cond_2

    return v1

    :cond_2
    return v0
.end method


# virtual methods
.method public apply(Lcom/reandroid/dex/model/DexMethod;)Z
    .locals 3

    .line 40
    invoke-direct {p0, p1}, Lcom/reandroid/apkeditor/protect/DexArrayPayloadConfuser;->isBlankOrAlreadyConfused(Lcom/reandroid/dex/model/DexMethod;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 43
    :cond_0
    sget-object v0, Lcom/reandroid/dex/ins/Opcode;->ARRAY_PAYLOAD:Lcom/reandroid/dex/ins/Opcode;

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/model/DexMethod;->addInstruction(Lcom/reandroid/dex/ins/Opcode;)Lcom/reandroid/dex/model/DexInstruction;

    move-result-object p1

    .line 44
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexInstruction;->getIns()Lcom/reandroid/dex/ins/Ins;

    move-result-object p1

    check-cast p1, Lcom/reandroid/dex/ins/InsArrayData;

    .line 45
    invoke-direct {p0}, Lcom/reandroid/apkeditor/protect/DexArrayPayloadConfuser;->getRandomWidth()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/ins/InsArrayData;->setWidth(I)V

    .line 46
    invoke-direct {p0}, Lcom/reandroid/apkeditor/protect/DexArrayPayloadConfuser;->getRandomCount()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/ins/InsArrayData;->setSize(I)V

    .line 47
    invoke-virtual {p1}, Lcom/reandroid/dex/ins/InsArrayData;->size()I

    move-result v0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 49
    invoke-virtual {p1, v1}, Lcom/reandroid/dex/ins/InsArrayData;->get(I)Lcom/reandroid/dex/ins/ArrayDataEntry;

    move-result-object v2

    invoke-virtual {v2}, Lcom/reandroid/dex/ins/ArrayDataEntry;->getBytes()[B

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/reandroid/apkeditor/protect/DexArrayPayloadConfuser;->fillRandom([B)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method public confuseLevel()I
    .locals 0

    const/4 p0, 0x1

    return p0
.end method
