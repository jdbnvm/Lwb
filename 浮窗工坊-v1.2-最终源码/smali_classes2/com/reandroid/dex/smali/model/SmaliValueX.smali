.class public Lcom/reandroid/dex/smali/model/SmaliValueX;
.super Lcom/reandroid/dex/smali/model/SmaliValueNumber;
.source "SmaliValueX.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/smali/model/SmaliValueNumber<",
        "Lcom/reandroid/utils/NumberX;",
        ">;"
    }
.end annotation


# instance fields
.field private value:J

.field private width:I


# direct methods
.method public constructor <init>()V
    .locals 3

    const/4 v0, 0x1

    const-wide/16 v1, 0x0

    .line 39
    invoke-direct {p0, v0, v1, v2}, Lcom/reandroid/dex/smali/model/SmaliValueX;-><init>(IJ)V

    return-void
.end method

.method public constructor <init>(IJ)V
    .locals 0

    .line 34
    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliValueNumber;-><init>()V

    .line 35
    iput p1, p0, Lcom/reandroid/dex/smali/model/SmaliValueX;->width:I

    .line 36
    iput-wide p2, p0, Lcom/reandroid/dex/smali/model/SmaliValueX;->value:J

    return-void
.end method

.method public constructor <init>(Lcom/reandroid/utils/NumberX;)V
    .locals 3

    .line 42
    invoke-virtual {p1}, Lcom/reandroid/utils/NumberX;->width()I

    move-result v0

    invoke-virtual {p1}, Lcom/reandroid/utils/NumberX;->longValue()J

    move-result-wide v1

    invoke-direct {p0, v0, v1, v2}, Lcom/reandroid/dex/smali/model/SmaliValueX;-><init>(IJ)V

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

    .line 52
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliValueX;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliValueX;->getValueAsLong()J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lcom/reandroid/utils/NumberX;->toHexString(IJ)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    return-void
.end method

.method public bridge synthetic getKey()Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 28
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliValueX;->getKey()Lcom/reandroid/dex/key/PrimitiveKey;

    move-result-object p0

    return-object p0
.end method

.method public getKey()Lcom/reandroid/dex/key/PrimitiveKey;
    .locals 3

    .line 93
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliValueX;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliValueX;->getValueAsLong()J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lcom/reandroid/dex/key/PrimitiveKey;->of(IJ)Lcom/reandroid/dex/key/PrimitiveKey;

    move-result-object p0

    return-object p0
.end method

.method public getNumber()Lcom/reandroid/utils/NumberX;
    .locals 3

    .line 66
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliValueX;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliValueX;->getValueAsLong()J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lcom/reandroid/utils/NumberX;->valueOf(IJ)Lcom/reandroid/utils/NumberX;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getNumber()Ljava/lang/Number;
    .locals 0

    .line 28
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliValueX;->getNumber()Lcom/reandroid/utils/NumberX;

    move-result-object p0

    return-object p0
.end method

.method public getValueAsLong()J
    .locals 2

    .line 88
    iget-wide v0, p0, Lcom/reandroid/dex/smali/model/SmaliValueX;->value:J

    return-wide v0
.end method

.method public getValueType()Lcom/reandroid/dex/value/DexValueType;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/value/DexValueType<",
            "*>;"
        }
    .end annotation

    const/4 p0, 0x0

    return-object p0
.end method

.method public getWidth()I
    .locals 0

    .line 80
    iget p0, p0, Lcom/reandroid/dex/smali/model/SmaliValueX;->width:I

    return p0
.end method

.method public parse(Lcom/reandroid/dex/smali/SmaliReader;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 56
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipSpaces()Z

    .line 57
    invoke-static {p1}, Lcom/reandroid/dex/smali/model/SmaliValueNumber;->createNumber(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/smali/model/SmaliValueNumber;

    move-result-object v0

    .line 58
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/smali/model/SmaliValueNumber;->parse(Lcom/reandroid/dex/smali/SmaliReader;)V

    .line 59
    invoke-virtual {v0}, Lcom/reandroid/dex/smali/model/SmaliValueNumber;->getValueAsLong()J

    move-result-wide v0

    .line 60
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliValueX;->getWidth()I

    move-result p1

    invoke-static {v0, v1}, Lcom/reandroid/utils/NumberX;->widthOfSigned(J)I

    move-result v2

    invoke-static {p1, v2}, Lcom/reandroid/utils/NumbersUtil;->max(II)I

    move-result p1

    .line 61
    invoke-virtual {p0, p1, v0, v1}, Lcom/reandroid/dex/smali/model/SmaliValueX;->set(IJ)V

    return-void
.end method

.method public set(IJ)V
    .locals 0

    .line 74
    iput p1, p0, Lcom/reandroid/dex/smali/model/SmaliValueX;->width:I

    .line 75
    iput-wide p2, p0, Lcom/reandroid/dex/smali/model/SmaliValueX;->value:J

    return-void
.end method

.method public setKey(Lcom/reandroid/dex/key/Key;)V
    .locals 2

    .line 97
    move-object v0, p1

    check-cast v0, Lcom/reandroid/dex/key/PrimitiveKey;

    .line 98
    invoke-virtual {v0}, Lcom/reandroid/dex/key/PrimitiveKey;->isNumber()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 99
    invoke-virtual {v0}, Lcom/reandroid/dex/key/PrimitiveKey;->width()I

    move-result p1

    invoke-virtual {v0}, Lcom/reandroid/dex/key/PrimitiveKey;->getValueAsLong()J

    move-result-wide v0

    invoke-virtual {p0, p1, v0, v1}, Lcom/reandroid/dex/smali/model/SmaliValueX;->set(IJ)V

    return-void

    .line 101
    :cond_0
    new-instance p0, Ljava/lang/NumberFormatException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Incompatible key: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 102
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public setNumber(Lcom/reandroid/utils/NumberX;)V
    .locals 3

    .line 71
    invoke-virtual {p1}, Lcom/reandroid/utils/NumberX;->width()I

    move-result v0

    invoke-virtual {p1}, Lcom/reandroid/utils/NumberX;->longValue()J

    move-result-wide v1

    invoke-virtual {p0, v0, v1, v2}, Lcom/reandroid/dex/smali/model/SmaliValueX;->set(IJ)V

    return-void
.end method

.method public bridge synthetic setNumber(Ljava/lang/Number;)V
    .locals 0

    .line 28
    check-cast p1, Lcom/reandroid/utils/NumberX;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliValueX;->setNumber(Lcom/reandroid/utils/NumberX;)V

    return-void
.end method

.method public setWidth(I)V
    .locals 0

    .line 83
    iput p1, p0, Lcom/reandroid/dex/smali/model/SmaliValueX;->width:I

    return-void
.end method
