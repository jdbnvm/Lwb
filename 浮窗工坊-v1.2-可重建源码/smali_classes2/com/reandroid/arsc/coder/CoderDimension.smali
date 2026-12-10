.class public Lcom/reandroid/arsc/coder/CoderDimension;
.super Lcom/reandroid/arsc/coder/CoderComplexData;
.source "CoderDimension.java"


# static fields
.field public static final INS:Lcom/reandroid/arsc/coder/CoderDimension;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 36
    new-instance v0, Lcom/reandroid/arsc/coder/CoderDimension;

    invoke-direct {v0}, Lcom/reandroid/arsc/coder/CoderDimension;-><init>()V

    sput-object v0, Lcom/reandroid/arsc/coder/CoderDimension;->INS:Lcom/reandroid/arsc/coder/CoderDimension;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Lcom/reandroid/arsc/coder/CoderComplexData;-><init>()V

    return-void
.end method


# virtual methods
.method public decode(I)Ljava/lang/String;
    .locals 0

    const/4 p0, 0x0

    .line 29
    invoke-static {p0, p1}, Lcom/reandroid/arsc/coder/ComplexUtil;->decodeComplex(ZI)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getValueType()Lcom/reandroid/arsc/value/ValueType;
    .locals 0

    .line 33
    sget-object p0, Lcom/reandroid/arsc/value/ValueType;->DIMENSION:Lcom/reandroid/arsc/value/ValueType;

    return-object p0
.end method

.method parseUnit(Ljava/lang/String;)Lcom/reandroid/arsc/coder/ComplexUnit;
    .locals 0

    .line 24
    invoke-static {p1}, Lcom/reandroid/arsc/coder/UnitDimension;->fromPostfix(Ljava/lang/String;)Lcom/reandroid/arsc/coder/UnitDimension;

    move-result-object p0

    return-object p0
.end method
