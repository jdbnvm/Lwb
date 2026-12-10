.class public Lcom/reandroid/dex/ins/ArrayDataEntry;
.super Lcom/reandroid/arsc/item/NumberBlock;
.source "ArrayDataEntry.java"

# interfaces
.implements Lcom/reandroid/dex/ins/PayloadEntry;


# direct methods
.method public constructor <init>(I)V
    .locals 0

    .line 31
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/item/NumberBlock;-><init>(I)V

    return-void
.end method

.method private appendFloatOrDoubleComment(Lcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 4

    if-eqz p1, :cond_2

    .line 53
    invoke-virtual {p2}, Lcom/reandroid/dex/smali/SmaliWriter;->isEnableComments()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 56
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ArrayDataEntry;->getLong()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long p0, v0, v2

    if-eqz p0, :cond_2

    const/4 p0, 0x0

    .line 60
    invoke-virtual {p1, p0}, Lcom/reandroid/dex/key/TypeKey;->setArrayDimension(I)Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    .line 61
    sget-object p1, Lcom/reandroid/dex/key/TypeKey;->TYPE_F:Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    long-to-int p0, v0

    .line 62
    invoke-static {p0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p0

    .line 63
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "f"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendComment(Ljava/lang/String;)V

    return-void

    .line 64
    :cond_0
    sget-object p1, Lcom/reandroid/dex/key/TypeKey;->TYPE_D:Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 65
    invoke-static {v0, v1}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide p0

    .line 66
    invoke-static {p0, p1}, Ljava/lang/Double;->toString(D)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendComment(Ljava/lang/String;)V

    return-void

    .line 67
    :cond_1
    sget-object p1, Lcom/reandroid/dex/key/TypeKey;->TYPE_C:Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    long-to-int p0, v0

    int-to-char p0, p0

    .line 69
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "\'"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendComment(Ljava/lang/String;)V

    :cond_2
    return-void
.end method

.method static synthetic lambda$newCreator$0(Lcom/reandroid/arsc/item/IntegerReference;)Lcom/reandroid/dex/ins/ArrayDataEntry;
    .locals 1

    .line 116
    new-instance v0, Lcom/reandroid/dex/ins/ArrayDataEntry;

    invoke-interface {p0}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result p0

    invoke-direct {v0, p0}, Lcom/reandroid/dex/ins/ArrayDataEntry;-><init>(I)V

    return-object v0
.end method

.method public static newCreator(Lcom/reandroid/arsc/item/IntegerReference;)Lcom/reandroid/arsc/base/Creator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/arsc/item/IntegerReference;",
            ")",
            "Lcom/reandroid/arsc/base/Creator<",
            "Lcom/reandroid/dex/ins/ArrayDataEntry;",
            ">;"
        }
    .end annotation

    .line 116
    new-instance v0, Lcom/reandroid/dex/ins/ArrayDataEntry$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/reandroid/dex/ins/ArrayDataEntry$$ExternalSyntheticLambda0;-><init>(Lcom/reandroid/arsc/item/IntegerReference;)V

    return-object v0
.end method


# virtual methods
.method public append(Lcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 48
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ArrayDataEntry;->width()I

    move-result v0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ArrayDataEntry;->getLong()J

    move-result-wide v1

    invoke-virtual {p2, v0, v1, v2}, Lcom/reandroid/dex/smali/SmaliWriter;->appendHex(IJ)V

    .line 49
    invoke-direct {p0, p1, p2}, Lcom/reandroid/dex/ins/ArrayDataEntry;->appendFloatOrDoubleComment(Lcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/smali/SmaliWriter;)V

    return-void
.end method

.method public append(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 44
    invoke-virtual {p0, v0, p1}, Lcom/reandroid/dex/ins/ArrayDataEntry;->append(Lcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/smali/SmaliWriter;)V

    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 2

    if-ne p1, p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    if-eqz p1, :cond_1

    .line 87
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    if-ne v0, v1, :cond_1

    .line 90
    check-cast p1, Lcom/reandroid/dex/ins/ArrayDataEntry;

    .line 91
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ArrayDataEntry;->getBytesInternal()[B

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/ins/ArrayDataEntry;->getBytesInternal()[B

    move-result-object p1

    invoke-static {p0, p1}, Lcom/reandroid/arsc/base/Block;->areEqual([B[B)Z

    move-result p0

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public fromSmali(Lcom/reandroid/dex/smali/model/SmaliValueX;)V
    .locals 2

    .line 35
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliValueX;->getValueAsLong()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/dex/ins/ArrayDataEntry;->set(J)V

    return-void
.end method

.method public getOwnerInstruction()Lcom/reandroid/dex/ins/InsArrayData;
    .locals 1

    .line 96
    const-class v0, Lcom/reandroid/dex/ins/InsArrayData;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/ArrayDataEntry;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/ins/InsArrayData;

    return-object p0
.end method

.method public bridge synthetic getOwnerInstruction()Lcom/reandroid/dex/ins/PayloadData;
    .locals 0

    .line 28
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ArrayDataEntry;->getOwnerInstruction()Lcom/reandroid/dex/ins/InsArrayData;

    move-result-object p0

    return-object p0
.end method

.method public hashCode()I
    .locals 0

    .line 79
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ArrayDataEntry;->getBytesInternal()[B

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/arsc/base/Block;->hashCodeOf([B)I

    move-result p0

    return p0
.end method

.method public merge(Lcom/reandroid/dex/ins/ArrayDataEntry;)V
    .locals 2

    .line 74
    invoke-virtual {p1}, Lcom/reandroid/dex/ins/ArrayDataEntry;->getLong()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/dex/ins/ArrayDataEntry;->set(J)V

    return-void
.end method

.method public toSmali()Lcom/reandroid/dex/smali/model/SmaliValueX;
    .locals 4

    .line 39
    new-instance v0, Lcom/reandroid/dex/smali/model/SmaliValueX;

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ArrayDataEntry;->width()I

    move-result v1

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ArrayDataEntry;->getLong()J

    move-result-wide v2

    invoke-direct {v0, v1, v2, v3}, Lcom/reandroid/dex/smali/model/SmaliValueX;-><init>(IJ)V

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 5

    .line 101
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 102
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ArrayDataEntry;->toHexString()Ljava/lang/String;

    move-result-object v1

    .line 103
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 104
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ArrayDataEntry;->width()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    const/16 p0, 0x74

    .line 106
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_0
    const/4 v2, 0x2

    if-ne v1, v2, :cond_1

    const/16 p0, 0x53

    .line 108
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_1
    const/16 v2, 0x8

    if-ne v1, v2, :cond_2

    .line 109
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/ArrayDataEntry;->getLong()J

    move-result-wide v1

    const-wide/32 v3, -0x80000000

    and-long/2addr v1, v3

    const-wide/16 v3, 0x0

    cmp-long p0, v1, v3

    if-eqz p0, :cond_2

    const/16 p0, 0x4c

    .line 110
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 112
    :cond_2
    :goto_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
