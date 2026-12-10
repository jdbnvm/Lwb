.class public final enum Lcom/reandroid/arsc/value/AttributeType;
.super Ljava/lang/Enum;
.source "AttributeType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/reandroid/arsc/value/AttributeType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/reandroid/arsc/value/AttributeType;

.field public static final enum FEW:Lcom/reandroid/arsc/value/AttributeType;

.field public static final enum FORMATS:Lcom/reandroid/arsc/value/AttributeType;

.field public static final enum L10N:Lcom/reandroid/arsc/value/AttributeType;

.field public static final enum MANY:Lcom/reandroid/arsc/value/AttributeType;

.field public static final enum MAX:Lcom/reandroid/arsc/value/AttributeType;

.field public static final enum MIN:Lcom/reandroid/arsc/value/AttributeType;

.field public static final enum ONE:Lcom/reandroid/arsc/value/AttributeType;

.field public static final enum OTHER:Lcom/reandroid/arsc/value/AttributeType;

.field public static final enum TWO:Lcom/reandroid/arsc/value/AttributeType;

.field private static final VALUES:[Lcom/reandroid/arsc/value/AttributeType;

.field public static final enum ZERO:Lcom/reandroid/arsc/value/AttributeType;


# instance fields
.field private final id:I


# direct methods
.method static constructor <clinit>()V
    .locals 13

    .line 22
    new-instance v0, Lcom/reandroid/arsc/value/AttributeType;

    const/4 v1, 0x0

    const/high16 v2, 0x1000000

    const-string v3, "FORMATS"

    invoke-direct {v0, v3, v1, v2}, Lcom/reandroid/arsc/value/AttributeType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/reandroid/arsc/value/AttributeType;->FORMATS:Lcom/reandroid/arsc/value/AttributeType;

    .line 23
    new-instance v1, Lcom/reandroid/arsc/value/AttributeType;

    const/4 v2, 0x1

    const v3, 0x1000001

    const-string v4, "MIN"

    invoke-direct {v1, v4, v2, v3}, Lcom/reandroid/arsc/value/AttributeType;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcom/reandroid/arsc/value/AttributeType;->MIN:Lcom/reandroid/arsc/value/AttributeType;

    .line 24
    new-instance v2, Lcom/reandroid/arsc/value/AttributeType;

    const/4 v3, 0x2

    const v4, 0x1000002

    const-string v5, "MAX"

    invoke-direct {v2, v5, v3, v4}, Lcom/reandroid/arsc/value/AttributeType;-><init>(Ljava/lang/String;II)V

    sput-object v2, Lcom/reandroid/arsc/value/AttributeType;->MAX:Lcom/reandroid/arsc/value/AttributeType;

    .line 25
    new-instance v3, Lcom/reandroid/arsc/value/AttributeType;

    const/4 v4, 0x3

    const v5, 0x1000003

    const-string v6, "L10N"

    invoke-direct {v3, v6, v4, v5}, Lcom/reandroid/arsc/value/AttributeType;-><init>(Ljava/lang/String;II)V

    sput-object v3, Lcom/reandroid/arsc/value/AttributeType;->L10N:Lcom/reandroid/arsc/value/AttributeType;

    .line 27
    new-instance v4, Lcom/reandroid/arsc/value/AttributeType;

    const/4 v5, 0x4

    const v6, 0x1000004

    const-string v7, "OTHER"

    invoke-direct {v4, v7, v5, v6}, Lcom/reandroid/arsc/value/AttributeType;-><init>(Ljava/lang/String;II)V

    sput-object v4, Lcom/reandroid/arsc/value/AttributeType;->OTHER:Lcom/reandroid/arsc/value/AttributeType;

    .line 28
    new-instance v5, Lcom/reandroid/arsc/value/AttributeType;

    const/4 v6, 0x5

    const v7, 0x1000005

    const-string v8, "ZERO"

    invoke-direct {v5, v8, v6, v7}, Lcom/reandroid/arsc/value/AttributeType;-><init>(Ljava/lang/String;II)V

    sput-object v5, Lcom/reandroid/arsc/value/AttributeType;->ZERO:Lcom/reandroid/arsc/value/AttributeType;

    .line 29
    new-instance v6, Lcom/reandroid/arsc/value/AttributeType;

    const/4 v7, 0x6

    const v8, 0x1000006

    const-string v9, "ONE"

    invoke-direct {v6, v9, v7, v8}, Lcom/reandroid/arsc/value/AttributeType;-><init>(Ljava/lang/String;II)V

    sput-object v6, Lcom/reandroid/arsc/value/AttributeType;->ONE:Lcom/reandroid/arsc/value/AttributeType;

    .line 30
    new-instance v7, Lcom/reandroid/arsc/value/AttributeType;

    const/4 v8, 0x7

    const v9, 0x1000007

    const-string v10, "TWO"

    invoke-direct {v7, v10, v8, v9}, Lcom/reandroid/arsc/value/AttributeType;-><init>(Ljava/lang/String;II)V

    sput-object v7, Lcom/reandroid/arsc/value/AttributeType;->TWO:Lcom/reandroid/arsc/value/AttributeType;

    .line 31
    new-instance v8, Lcom/reandroid/arsc/value/AttributeType;

    const/16 v9, 0x8

    const v10, 0x1000008

    const-string v11, "FEW"

    invoke-direct {v8, v11, v9, v10}, Lcom/reandroid/arsc/value/AttributeType;-><init>(Ljava/lang/String;II)V

    sput-object v8, Lcom/reandroid/arsc/value/AttributeType;->FEW:Lcom/reandroid/arsc/value/AttributeType;

    .line 32
    new-instance v9, Lcom/reandroid/arsc/value/AttributeType;

    const/16 v10, 0x9

    const v11, 0x1000009

    const-string v12, "MANY"

    invoke-direct {v9, v12, v10, v11}, Lcom/reandroid/arsc/value/AttributeType;-><init>(Ljava/lang/String;II)V

    sput-object v9, Lcom/reandroid/arsc/value/AttributeType;->MANY:Lcom/reandroid/arsc/value/AttributeType;

    .line 20
    filled-new-array/range {v0 .. v9}, [Lcom/reandroid/arsc/value/AttributeType;

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/value/AttributeType;->$VALUES:[Lcom/reandroid/arsc/value/AttributeType;

    .line 84
    invoke-static {}, Lcom/reandroid/arsc/value/AttributeType;->values()[Lcom/reandroid/arsc/value/AttributeType;

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/value/AttributeType;->VALUES:[Lcom/reandroid/arsc/value/AttributeType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 35
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 36
    iput p3, p0, Lcom/reandroid/arsc/value/AttributeType;->id:I

    return-void
.end method

.method public static fromName(Ljava/lang/String;)Lcom/reandroid/arsc/value/AttributeType;
    .locals 6

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 72
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object p0

    .line 73
    const-string v1, "FORMAT"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 74
    sget-object p0, Lcom/reandroid/arsc/value/AttributeType;->FORMATS:Lcom/reandroid/arsc/value/AttributeType;

    return-object p0

    .line 76
    :cond_1
    sget-object v1, Lcom/reandroid/arsc/value/AttributeType;->VALUES:[Lcom/reandroid/arsc/value/AttributeType;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_3

    aget-object v4, v1, v3

    .line 77
    invoke-virtual {v4}, Lcom/reandroid/arsc/value/AttributeType;->name()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    return-object v4

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    return-object v0
.end method

.method public static valueOf(I)Lcom/reandroid/arsc/value/AttributeType;
    .locals 6

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 60
    :cond_0
    sget-object v1, Lcom/reandroid/arsc/value/AttributeType;->VALUES:[Lcom/reandroid/arsc/value/AttributeType;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_2

    aget-object v4, v1, v3

    .line 61
    invoke-virtual {v4}, Lcom/reandroid/arsc/value/AttributeType;->getId()I

    move-result v5

    if-ne v5, p0, :cond_1

    return-object v4

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/reandroid/arsc/value/AttributeType;
    .locals 1

    .line 20
    const-class v0, Lcom/reandroid/arsc/value/AttributeType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/value/AttributeType;

    return-object p0
.end method

.method public static values()[Lcom/reandroid/arsc/value/AttributeType;
    .locals 1

    .line 20
    sget-object v0, Lcom/reandroid/arsc/value/AttributeType;->$VALUES:[Lcom/reandroid/arsc/value/AttributeType;

    invoke-virtual {v0}, [Lcom/reandroid/arsc/value/AttributeType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/reandroid/arsc/value/AttributeType;

    return-object v0
.end method


# virtual methods
.method public getId()I
    .locals 0

    .line 40
    iget p0, p0, Lcom/reandroid/arsc/value/AttributeType;->id:I

    return p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    .line 49
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/AttributeType;->name()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/StringsUtil;->toLowercase(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public isPlural()Z
    .locals 1

    .line 44
    iget p0, p0, Lcom/reandroid/arsc/value/AttributeType;->id:I

    const v0, 0xffff

    and-int/2addr p0, v0

    const/4 v0, 0x4

    if-lt p0, v0, :cond_0

    const/16 v0, 0x9

    if-gt p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 53
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/AttributeType;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
