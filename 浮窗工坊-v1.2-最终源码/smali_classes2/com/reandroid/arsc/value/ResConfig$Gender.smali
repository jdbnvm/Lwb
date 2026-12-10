.class public final Lcom/reandroid/arsc/value/ResConfig$Gender;
.super Lcom/reandroid/arsc/value/ResConfig$Flag;
.source "ResConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/arsc/value/ResConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Gender"
.end annotation


# static fields
.field public static final FEMININE:Lcom/reandroid/arsc/value/ResConfig$Gender;

.field public static final MASCULINE:Lcom/reandroid/arsc/value/ResConfig$Gender;

.field public static final MASK:I = 0x3

.field public static final NEUTER:Lcom/reandroid/arsc/value/ResConfig$Gender;

.field public static final VALUES:[Lcom/reandroid/arsc/value/ResConfig$Gender;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 943
    new-instance v0, Lcom/reandroid/arsc/value/ResConfig$Gender;

    const-string v1, "neuter"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/reandroid/arsc/value/ResConfig$Gender;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/reandroid/arsc/value/ResConfig$Gender;->NEUTER:Lcom/reandroid/arsc/value/ResConfig$Gender;

    .line 944
    new-instance v1, Lcom/reandroid/arsc/value/ResConfig$Gender;

    const-string v2, "feminine"

    const/4 v3, 0x2

    invoke-direct {v1, v2, v3}, Lcom/reandroid/arsc/value/ResConfig$Gender;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/reandroid/arsc/value/ResConfig$Gender;->FEMININE:Lcom/reandroid/arsc/value/ResConfig$Gender;

    .line 945
    new-instance v2, Lcom/reandroid/arsc/value/ResConfig$Gender;

    const-string v3, "masculine"

    const/4 v4, 0x3

    invoke-direct {v2, v3, v4}, Lcom/reandroid/arsc/value/ResConfig$Gender;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lcom/reandroid/arsc/value/ResConfig$Gender;->MASCULINE:Lcom/reandroid/arsc/value/ResConfig$Gender;

    .line 946
    filled-new-array {v0, v1, v2}, [Lcom/reandroid/arsc/value/ResConfig$Gender;

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/value/ResConfig$Gender;->VALUES:[Lcom/reandroid/arsc/value/ResConfig$Gender;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .line 952
    invoke-direct {p0, p1, p2}, Lcom/reandroid/arsc/value/ResConfig$Flag;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static fromQualifiers(Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$Gender;
    .locals 1

    .line 961
    sget-object v0, Lcom/reandroid/arsc/value/ResConfig$Gender;->VALUES:[Lcom/reandroid/arsc/value/ResConfig$Gender;

    invoke-static {v0, p0}, Lcom/reandroid/arsc/value/ResConfig$Flag;->fromQualifiers([Lcom/reandroid/arsc/value/ResConfig$Flag;Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$Flag;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/value/ResConfig$Gender;

    return-object p0
.end method

.method public static fromQualifiers([Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$Gender;
    .locals 1

    .line 964
    sget-object v0, Lcom/reandroid/arsc/value/ResConfig$Gender;->VALUES:[Lcom/reandroid/arsc/value/ResConfig$Gender;

    invoke-static {v0, p0}, Lcom/reandroid/arsc/value/ResConfig$Flag;->fromQualifiers([Lcom/reandroid/arsc/value/ResConfig$Flag;[Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$Flag;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/value/ResConfig$Gender;

    return-object p0
.end method

.method public static update(Lcom/reandroid/arsc/value/ResConfig$Gender;I)I
    .locals 1

    const/4 v0, 0x3

    .line 967
    invoke-static {v0, p0, p1}, Lcom/reandroid/arsc/value/ResConfig$Flag;->update(ILcom/reandroid/arsc/value/ResConfig$Flag;I)I

    move-result p0

    return p0
.end method

.method public static valueOf(I)Lcom/reandroid/arsc/value/ResConfig$Gender;
    .locals 2

    .line 955
    sget-object v0, Lcom/reandroid/arsc/value/ResConfig$Gender;->VALUES:[Lcom/reandroid/arsc/value/ResConfig$Gender;

    const/4 v1, 0x3

    invoke-static {v0, v1, p0}, Lcom/reandroid/arsc/value/ResConfig$Flag;->valueOf([Lcom/reandroid/arsc/value/ResConfig$Flag;II)Lcom/reandroid/arsc/value/ResConfig$Flag;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/value/ResConfig$Gender;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$Gender;
    .locals 1

    .line 958
    sget-object v0, Lcom/reandroid/arsc/value/ResConfig$Gender;->VALUES:[Lcom/reandroid/arsc/value/ResConfig$Gender;

    invoke-static {v0, p0}, Lcom/reandroid/arsc/value/ResConfig$Flag;->valueOf([Lcom/reandroid/arsc/value/ResConfig$Flag;Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$Flag;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/value/ResConfig$Gender;

    return-object p0
.end method
