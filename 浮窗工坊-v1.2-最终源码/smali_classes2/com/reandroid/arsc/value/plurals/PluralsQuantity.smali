.class public final enum Lcom/reandroid/arsc/value/plurals/PluralsQuantity;
.super Ljava/lang/Enum;
.source "PluralsQuantity.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/reandroid/arsc/value/plurals/PluralsQuantity;",
        ">;"
    }
.end annotation

.annotation runtime Ljava/lang/Deprecated;
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/reandroid/arsc/value/plurals/PluralsQuantity;

.field public static final enum FEW:Lcom/reandroid/arsc/value/plurals/PluralsQuantity;

.field public static final enum MANY:Lcom/reandroid/arsc/value/plurals/PluralsQuantity;

.field public static final enum ONE:Lcom/reandroid/arsc/value/plurals/PluralsQuantity;

.field public static final enum OTHER:Lcom/reandroid/arsc/value/plurals/PluralsQuantity;

.field public static final enum TWO:Lcom/reandroid/arsc/value/plurals/PluralsQuantity;

.field public static final enum ZERO:Lcom/reandroid/arsc/value/plurals/PluralsQuantity;


# instance fields
.field private final mId:S


# direct methods
.method static constructor <clinit>()V
    .locals 9

    .line 26
    new-instance v0, Lcom/reandroid/arsc/value/plurals/PluralsQuantity;

    const-string v1, "OTHER"

    const/4 v2, 0x0

    const/4 v3, 0x4

    invoke-direct {v0, v1, v2, v3}, Lcom/reandroid/arsc/value/plurals/PluralsQuantity;-><init>(Ljava/lang/String;IS)V

    sput-object v0, Lcom/reandroid/arsc/value/plurals/PluralsQuantity;->OTHER:Lcom/reandroid/arsc/value/plurals/PluralsQuantity;

    .line 27
    new-instance v1, Lcom/reandroid/arsc/value/plurals/PluralsQuantity;

    const-string v2, "ZERO"

    const/4 v4, 0x1

    const/4 v5, 0x5

    invoke-direct {v1, v2, v4, v5}, Lcom/reandroid/arsc/value/plurals/PluralsQuantity;-><init>(Ljava/lang/String;IS)V

    sput-object v1, Lcom/reandroid/arsc/value/plurals/PluralsQuantity;->ZERO:Lcom/reandroid/arsc/value/plurals/PluralsQuantity;

    .line 28
    new-instance v2, Lcom/reandroid/arsc/value/plurals/PluralsQuantity;

    const/4 v4, 0x2

    const/4 v6, 0x6

    const-string v7, "ONE"

    invoke-direct {v2, v7, v4, v6}, Lcom/reandroid/arsc/value/plurals/PluralsQuantity;-><init>(Ljava/lang/String;IS)V

    sput-object v2, Lcom/reandroid/arsc/value/plurals/PluralsQuantity;->ONE:Lcom/reandroid/arsc/value/plurals/PluralsQuantity;

    move v4, v3

    .line 29
    new-instance v3, Lcom/reandroid/arsc/value/plurals/PluralsQuantity;

    const/4 v6, 0x3

    const/4 v7, 0x7

    const-string v8, "TWO"

    invoke-direct {v3, v8, v6, v7}, Lcom/reandroid/arsc/value/plurals/PluralsQuantity;-><init>(Ljava/lang/String;IS)V

    sput-object v3, Lcom/reandroid/arsc/value/plurals/PluralsQuantity;->TWO:Lcom/reandroid/arsc/value/plurals/PluralsQuantity;

    move v6, v4

    .line 30
    new-instance v4, Lcom/reandroid/arsc/value/plurals/PluralsQuantity;

    const-string v7, "FEW"

    const/16 v8, 0x8

    invoke-direct {v4, v7, v6, v8}, Lcom/reandroid/arsc/value/plurals/PluralsQuantity;-><init>(Ljava/lang/String;IS)V

    sput-object v4, Lcom/reandroid/arsc/value/plurals/PluralsQuantity;->FEW:Lcom/reandroid/arsc/value/plurals/PluralsQuantity;

    move v6, v5

    .line 31
    new-instance v5, Lcom/reandroid/arsc/value/plurals/PluralsQuantity;

    const-string v7, "MANY"

    const/16 v8, 0x9

    invoke-direct {v5, v7, v6, v8}, Lcom/reandroid/arsc/value/plurals/PluralsQuantity;-><init>(Ljava/lang/String;IS)V

    sput-object v5, Lcom/reandroid/arsc/value/plurals/PluralsQuantity;->MANY:Lcom/reandroid/arsc/value/plurals/PluralsQuantity;

    .line 24
    filled-new-array/range {v0 .. v5}, [Lcom/reandroid/arsc/value/plurals/PluralsQuantity;

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/value/plurals/PluralsQuantity;->$VALUES:[Lcom/reandroid/arsc/value/plurals/PluralsQuantity;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IS)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(S)V"
        }
    .end annotation

    .line 34
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 35
    iput-short p3, p0, Lcom/reandroid/arsc/value/plurals/PluralsQuantity;->mId:S

    return-void
.end method

.method public static value(Ljava/lang/String;)Lcom/reandroid/arsc/value/plurals/PluralsQuantity;
    .locals 6

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 64
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object p0

    .line 65
    invoke-static {}, Lcom/reandroid/arsc/value/plurals/PluralsQuantity;->values()[Lcom/reandroid/arsc/value/plurals/PluralsQuantity;

    move-result-object v1

    .line 66
    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_2

    aget-object v4, v1, v3

    .line 67
    invoke-virtual {v4}, Lcom/reandroid/arsc/value/plurals/PluralsQuantity;->name()Ljava/lang/String;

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

.method public static valueOf(Lcom/reandroid/arsc/value/ResValueMap;)Lcom/reandroid/arsc/value/plurals/PluralsQuantity;
    .locals 1

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 57
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResValueMap;->getNameId()I

    move-result p0

    const v0, 0xffff

    and-int/2addr p0, v0

    int-to-short p0, p0

    .line 58
    invoke-static {p0}, Lcom/reandroid/arsc/value/plurals/PluralsQuantity;->valueOf(S)Lcom/reandroid/arsc/value/plurals/PluralsQuantity;

    move-result-object p0

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/reandroid/arsc/value/plurals/PluralsQuantity;
    .locals 1

    .line 24
    const-class v0, Lcom/reandroid/arsc/value/plurals/PluralsQuantity;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/value/plurals/PluralsQuantity;

    return-object p0
.end method

.method public static valueOf(S)Lcom/reandroid/arsc/value/plurals/PluralsQuantity;
    .locals 5

    .line 45
    invoke-static {}, Lcom/reandroid/arsc/value/plurals/PluralsQuantity;->values()[Lcom/reandroid/arsc/value/plurals/PluralsQuantity;

    move-result-object v0

    .line 46
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 47
    iget-short v4, v3, Lcom/reandroid/arsc/value/plurals/PluralsQuantity;->mId:S

    if-ne p0, v4, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public static values()[Lcom/reandroid/arsc/value/plurals/PluralsQuantity;
    .locals 1

    .line 24
    sget-object v0, Lcom/reandroid/arsc/value/plurals/PluralsQuantity;->$VALUES:[Lcom/reandroid/arsc/value/plurals/PluralsQuantity;

    invoke-virtual {v0}, [Lcom/reandroid/arsc/value/plurals/PluralsQuantity;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/reandroid/arsc/value/plurals/PluralsQuantity;

    return-object v0
.end method


# virtual methods
.method public getId()S
    .locals 0

    .line 38
    iget-short p0, p0, Lcom/reandroid/arsc/value/plurals/PluralsQuantity;->mId:S

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 42
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/plurals/PluralsQuantity;->name()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
