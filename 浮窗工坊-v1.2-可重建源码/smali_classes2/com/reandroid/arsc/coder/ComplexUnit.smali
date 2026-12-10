.class public abstract Lcom/reandroid/arsc/coder/ComplexUnit;
.super Ljava/lang/Object;
.source "ComplexUnit.java"


# instance fields
.field private final flag:I

.field private final symbol:Ljava/lang/String;


# direct methods
.method constructor <init>(ILjava/lang/String;)V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    iput p1, p0, Lcom/reandroid/arsc/coder/ComplexUnit;->flag:I

    .line 25
    iput-object p2, p0, Lcom/reandroid/arsc/coder/ComplexUnit;->symbol:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 0

    if-ne p1, p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public getFlag()I
    .locals 0

    .line 32
    iget p0, p0, Lcom/reandroid/arsc/coder/ComplexUnit;->flag:I

    return p0
.end method

.method public getSymbol()Ljava/lang/String;
    .locals 0

    .line 36
    iget-object p0, p0, Lcom/reandroid/arsc/coder/ComplexUnit;->symbol:Ljava/lang/String;

    return-object p0
.end method

.method public abstract getValueType()Lcom/reandroid/arsc/value/ValueType;
.end method

.method public hasPostfix(Ljava/lang/String;)Z
    .locals 0

    .line 40
    iget-object p0, p0, Lcom/reandroid/arsc/coder/ComplexUnit;->symbol:Ljava/lang/String;

    invoke-virtual {p1, p0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public hashCode()I
    .locals 0

    .line 47
    iget-object p0, p0, Lcom/reandroid/arsc/coder/ComplexUnit;->symbol:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result p0

    return p0
.end method

.method public isFraction()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 55
    invoke-virtual {p0}, Lcom/reandroid/arsc/coder/ComplexUnit;->getSymbol()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
