.class public abstract Lcom/reandroid/arsc/coder/CoderComplexData;
.super Lcom/reandroid/arsc/coder/Coder;
.source "CoderComplexData.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Lcom/reandroid/arsc/coder/Coder;-><init>()V

    return-void
.end method


# virtual methods
.method canStartWith(C)Z
    .locals 0

    .line 35
    invoke-static {p1}, Lcom/reandroid/arsc/coder/CoderComplexData;->isNumberStart(C)Z

    move-result p0

    return p0
.end method

.method public encode(Ljava/lang/String;)Lcom/reandroid/arsc/coder/EncodeResult;
    .locals 3

    .line 21
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/coder/CoderComplexData;->parseUnit(Ljava/lang/String;)Lcom/reandroid/arsc/coder/ComplexUnit;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 25
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {p0}, Lcom/reandroid/arsc/coder/ComplexUnit;->getSymbol()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    sub-int/2addr v1, v2

    const/4 v2, 0x0

    invoke-virtual {p1, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 26
    invoke-static {p1}, Lcom/reandroid/arsc/coder/CoderComplexData;->parseFloat(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object p1

    if-nez p1, :cond_1

    return-object v0

    .line 30
    :cond_1
    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    invoke-static {p1, p0}, Lcom/reandroid/arsc/coder/ComplexUtil;->encodeComplex(FLcom/reandroid/arsc/coder/ComplexUnit;)I

    move-result p1

    .line 31
    new-instance v0, Lcom/reandroid/arsc/coder/EncodeResult;

    invoke-virtual {p0}, Lcom/reandroid/arsc/coder/ComplexUnit;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object p0

    invoke-direct {v0, p0, p1}, Lcom/reandroid/arsc/coder/EncodeResult;-><init>(Lcom/reandroid/arsc/value/ValueType;I)V

    return-object v0
.end method

.method abstract parseUnit(Ljava/lang/String;)Lcom/reandroid/arsc/coder/ComplexUnit;
.end method
