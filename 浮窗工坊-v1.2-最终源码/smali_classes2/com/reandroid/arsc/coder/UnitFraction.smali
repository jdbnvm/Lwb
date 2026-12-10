.class public Lcom/reandroid/arsc/coder/UnitFraction;
.super Lcom/reandroid/arsc/coder/ComplexUnit;
.source "UnitFraction.java"


# static fields
.field public static final FRACTION:Lcom/reandroid/arsc/coder/UnitFraction;

.field public static final FRACTION_PARENT:Lcom/reandroid/arsc/coder/UnitFraction;

.field private static final VALUES:[Lcom/reandroid/arsc/coder/UnitFraction;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 21
    new-instance v0, Lcom/reandroid/arsc/coder/UnitFraction;

    const/4 v1, 0x0

    const-string v2, "%"

    invoke-direct {v0, v1, v2}, Lcom/reandroid/arsc/coder/UnitFraction;-><init>(ILjava/lang/String;)V

    sput-object v0, Lcom/reandroid/arsc/coder/UnitFraction;->FRACTION:Lcom/reandroid/arsc/coder/UnitFraction;

    .line 22
    new-instance v1, Lcom/reandroid/arsc/coder/UnitFraction;

    const/4 v2, 0x1

    const-string v3, "%p"

    invoke-direct {v1, v2, v3}, Lcom/reandroid/arsc/coder/UnitFraction;-><init>(ILjava/lang/String;)V

    sput-object v1, Lcom/reandroid/arsc/coder/UnitFraction;->FRACTION_PARENT:Lcom/reandroid/arsc/coder/UnitFraction;

    .line 24
    filled-new-array {v0, v1}, [Lcom/reandroid/arsc/coder/UnitFraction;

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/coder/UnitFraction;->VALUES:[Lcom/reandroid/arsc/coder/UnitFraction;

    return-void
.end method

.method constructor <init>(ILjava/lang/String;)V
    .locals 0

    .line 30
    invoke-direct {p0, p1, p2}, Lcom/reandroid/arsc/coder/ComplexUnit;-><init>(ILjava/lang/String;)V

    return-void
.end method

.method public static fromPostfix(Ljava/lang/String;)Lcom/reandroid/arsc/coder/UnitFraction;
    .locals 5

    .line 67
    sget-object v0, Lcom/reandroid/arsc/coder/UnitFraction;->VALUES:[Lcom/reandroid/arsc/coder/UnitFraction;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 68
    invoke-virtual {v3, p0}, Lcom/reandroid/arsc/coder/UnitFraction;->hasPostfix(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public static valueOf(I)Lcom/reandroid/arsc/coder/UnitFraction;
    .locals 5

    .line 47
    sget-object v0, Lcom/reandroid/arsc/coder/UnitFraction;->VALUES:[Lcom/reandroid/arsc/coder/UnitFraction;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 48
    invoke-virtual {v3}, Lcom/reandroid/arsc/coder/UnitFraction;->getFlag()I

    move-result v4

    if-ne p0, v4, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/reandroid/arsc/coder/UnitFraction;
    .locals 6

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 58
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    .line 59
    sget-object v1, Lcom/reandroid/arsc/coder/UnitFraction;->VALUES:[Lcom/reandroid/arsc/coder/UnitFraction;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_2

    aget-object v4, v1, v3

    .line 60
    invoke-virtual {v4}, Lcom/reandroid/arsc/coder/UnitFraction;->getSymbol()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    return-object v4

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method public static values()[Lcom/reandroid/arsc/coder/UnitFraction;
    .locals 1

    .line 43
    sget-object v0, Lcom/reandroid/arsc/coder/UnitFraction;->VALUES:[Lcom/reandroid/arsc/coder/UnitFraction;

    invoke-virtual {v0}, [Lcom/reandroid/arsc/coder/UnitFraction;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/reandroid/arsc/coder/UnitFraction;

    return-object v0
.end method


# virtual methods
.method public getValueType()Lcom/reandroid/arsc/value/ValueType;
    .locals 0

    .line 39
    sget-object p0, Lcom/reandroid/arsc/value/ValueType;->FRACTION:Lcom/reandroid/arsc/value/ValueType;

    return-object p0
.end method

.method public isFraction()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method
