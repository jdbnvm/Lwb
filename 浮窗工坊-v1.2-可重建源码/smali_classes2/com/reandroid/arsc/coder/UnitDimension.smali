.class public Lcom/reandroid/arsc/coder/UnitDimension;
.super Lcom/reandroid/arsc/coder/ComplexUnit;
.source "UnitDimension.java"


# static fields
.field public static final DIP:Lcom/reandroid/arsc/coder/UnitDimension;

.field public static final DP:Lcom/reandroid/arsc/coder/UnitDimension;

.field public static final IN:Lcom/reandroid/arsc/coder/UnitDimension;

.field public static final MM:Lcom/reandroid/arsc/coder/UnitDimension;

.field public static final PT:Lcom/reandroid/arsc/coder/UnitDimension;

.field public static final PX:Lcom/reandroid/arsc/coder/UnitDimension;

.field public static final SP:Lcom/reandroid/arsc/coder/UnitDimension;

.field private static final VALUES:[Lcom/reandroid/arsc/coder/UnitDimension;


# direct methods
.method static constructor <clinit>()V
    .locals 9

    .line 22
    new-instance v0, Lcom/reandroid/arsc/coder/UnitDimension;

    const/4 v1, 0x0

    const-string v2, "px"

    invoke-direct {v0, v1, v2}, Lcom/reandroid/arsc/coder/UnitDimension;-><init>(ILjava/lang/String;)V

    sput-object v0, Lcom/reandroid/arsc/coder/UnitDimension;->PX:Lcom/reandroid/arsc/coder/UnitDimension;

    .line 23
    new-instance v1, Lcom/reandroid/arsc/coder/UnitDimension;

    const-string v2, "dp"

    const/4 v3, 0x1

    invoke-direct {v1, v3, v2}, Lcom/reandroid/arsc/coder/UnitDimension;-><init>(ILjava/lang/String;)V

    sput-object v1, Lcom/reandroid/arsc/coder/UnitDimension;->DP:Lcom/reandroid/arsc/coder/UnitDimension;

    .line 24
    new-instance v2, Lcom/reandroid/arsc/coder/UnitDimension;

    const-string v4, "dip"

    invoke-direct {v2, v3, v4}, Lcom/reandroid/arsc/coder/UnitDimension;-><init>(ILjava/lang/String;)V

    sput-object v2, Lcom/reandroid/arsc/coder/UnitDimension;->DIP:Lcom/reandroid/arsc/coder/UnitDimension;

    .line 25
    new-instance v3, Lcom/reandroid/arsc/coder/UnitDimension;

    const/4 v4, 0x2

    const-string v5, "sp"

    invoke-direct {v3, v4, v5}, Lcom/reandroid/arsc/coder/UnitDimension;-><init>(ILjava/lang/String;)V

    sput-object v3, Lcom/reandroid/arsc/coder/UnitDimension;->SP:Lcom/reandroid/arsc/coder/UnitDimension;

    .line 26
    new-instance v4, Lcom/reandroid/arsc/coder/UnitDimension;

    const/4 v5, 0x3

    const-string v6, "pt"

    invoke-direct {v4, v5, v6}, Lcom/reandroid/arsc/coder/UnitDimension;-><init>(ILjava/lang/String;)V

    sput-object v4, Lcom/reandroid/arsc/coder/UnitDimension;->PT:Lcom/reandroid/arsc/coder/UnitDimension;

    .line 27
    new-instance v5, Lcom/reandroid/arsc/coder/UnitDimension;

    const/4 v6, 0x4

    const-string v7, "in"

    invoke-direct {v5, v6, v7}, Lcom/reandroid/arsc/coder/UnitDimension;-><init>(ILjava/lang/String;)V

    sput-object v5, Lcom/reandroid/arsc/coder/UnitDimension;->IN:Lcom/reandroid/arsc/coder/UnitDimension;

    .line 28
    new-instance v6, Lcom/reandroid/arsc/coder/UnitDimension;

    const/4 v7, 0x5

    const-string v8, "mm"

    invoke-direct {v6, v7, v8}, Lcom/reandroid/arsc/coder/UnitDimension;-><init>(ILjava/lang/String;)V

    sput-object v6, Lcom/reandroid/arsc/coder/UnitDimension;->MM:Lcom/reandroid/arsc/coder/UnitDimension;

    .line 30
    filled-new-array/range {v0 .. v6}, [Lcom/reandroid/arsc/coder/UnitDimension;

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/coder/UnitDimension;->VALUES:[Lcom/reandroid/arsc/coder/UnitDimension;

    return-void
.end method

.method private constructor <init>(ILjava/lang/String;)V
    .locals 0

    .line 41
    invoke-direct {p0, p1, p2}, Lcom/reandroid/arsc/coder/ComplexUnit;-><init>(ILjava/lang/String;)V

    return-void
.end method

.method public static fromPostfix(Ljava/lang/String;)Lcom/reandroid/arsc/coder/UnitDimension;
    .locals 5

    .line 74
    sget-object v0, Lcom/reandroid/arsc/coder/UnitDimension;->VALUES:[Lcom/reandroid/arsc/coder/UnitDimension;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 75
    invoke-virtual {v3, p0}, Lcom/reandroid/arsc/coder/UnitDimension;->hasPostfix(Ljava/lang/String;)Z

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

.method public static valueOf(I)Lcom/reandroid/arsc/coder/UnitDimension;
    .locals 5

    .line 54
    sget-object v0, Lcom/reandroid/arsc/coder/UnitDimension;->VALUES:[Lcom/reandroid/arsc/coder/UnitDimension;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 55
    invoke-virtual {v3}, Lcom/reandroid/arsc/coder/UnitDimension;->getFlag()I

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

.method public static valueOf(Ljava/lang/String;)Lcom/reandroid/arsc/coder/UnitDimension;
    .locals 6

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 65
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    .line 66
    sget-object v1, Lcom/reandroid/arsc/coder/UnitDimension;->VALUES:[Lcom/reandroid/arsc/coder/UnitDimension;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_2

    aget-object v4, v1, v3

    .line 67
    invoke-virtual {v4}, Lcom/reandroid/arsc/coder/UnitDimension;->getSymbol()Ljava/lang/String;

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

.method public static values()[Lcom/reandroid/arsc/coder/UnitDimension;
    .locals 1

    .line 50
    sget-object v0, Lcom/reandroid/arsc/coder/UnitDimension;->VALUES:[Lcom/reandroid/arsc/coder/UnitDimension;

    invoke-virtual {v0}, [Lcom/reandroid/arsc/coder/UnitDimension;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/reandroid/arsc/coder/UnitDimension;

    return-object v0
.end method


# virtual methods
.method public getValueType()Lcom/reandroid/arsc/value/ValueType;
    .locals 0

    .line 46
    sget-object p0, Lcom/reandroid/arsc/value/ValueType;->DIMENSION:Lcom/reandroid/arsc/value/ValueType;

    return-object p0
.end method
