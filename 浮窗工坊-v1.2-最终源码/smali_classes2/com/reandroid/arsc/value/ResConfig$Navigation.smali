.class public final Lcom/reandroid/arsc/value/ResConfig$Navigation;
.super Lcom/reandroid/arsc/value/ResConfig$Flag;
.source "ResConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/arsc/value/ResConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Navigation"
.end annotation


# static fields
.field public static final DPAD:Lcom/reandroid/arsc/value/ResConfig$Navigation;

.field public static final MASK:I = 0xf

.field public static final NONAV:Lcom/reandroid/arsc/value/ResConfig$Navigation;

.field public static final TRACKBALL:Lcom/reandroid/arsc/value/ResConfig$Navigation;

.field public static final VALUES:[Lcom/reandroid/arsc/value/ResConfig$Navigation;

.field public static final WHEEL:Lcom/reandroid/arsc/value/ResConfig$Navigation;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 853
    new-instance v0, Lcom/reandroid/arsc/value/ResConfig$Navigation;

    const-string v1, "nonav"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/reandroid/arsc/value/ResConfig$Navigation;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/reandroid/arsc/value/ResConfig$Navigation;->NONAV:Lcom/reandroid/arsc/value/ResConfig$Navigation;

    .line 854
    new-instance v1, Lcom/reandroid/arsc/value/ResConfig$Navigation;

    const-string v2, "dpad"

    const/4 v3, 0x2

    invoke-direct {v1, v2, v3}, Lcom/reandroid/arsc/value/ResConfig$Navigation;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/reandroid/arsc/value/ResConfig$Navigation;->DPAD:Lcom/reandroid/arsc/value/ResConfig$Navigation;

    .line 855
    new-instance v2, Lcom/reandroid/arsc/value/ResConfig$Navigation;

    const-string v3, "trackball"

    const/4 v4, 0x3

    invoke-direct {v2, v3, v4}, Lcom/reandroid/arsc/value/ResConfig$Navigation;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lcom/reandroid/arsc/value/ResConfig$Navigation;->TRACKBALL:Lcom/reandroid/arsc/value/ResConfig$Navigation;

    .line 856
    new-instance v3, Lcom/reandroid/arsc/value/ResConfig$Navigation;

    const-string v4, "wheel"

    const/4 v5, 0x4

    invoke-direct {v3, v4, v5}, Lcom/reandroid/arsc/value/ResConfig$Navigation;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcom/reandroid/arsc/value/ResConfig$Navigation;->WHEEL:Lcom/reandroid/arsc/value/ResConfig$Navigation;

    .line 857
    filled-new-array {v0, v1, v2, v3}, [Lcom/reandroid/arsc/value/ResConfig$Navigation;

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/value/ResConfig$Navigation;->VALUES:[Lcom/reandroid/arsc/value/ResConfig$Navigation;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .line 864
    invoke-direct {p0, p1, p2}, Lcom/reandroid/arsc/value/ResConfig$Flag;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static fromQualifiers(Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$Navigation;
    .locals 1

    .line 873
    sget-object v0, Lcom/reandroid/arsc/value/ResConfig$Navigation;->VALUES:[Lcom/reandroid/arsc/value/ResConfig$Navigation;

    invoke-static {v0, p0}, Lcom/reandroid/arsc/value/ResConfig$Flag;->fromQualifiers([Lcom/reandroid/arsc/value/ResConfig$Flag;Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$Flag;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/value/ResConfig$Navigation;

    return-object p0
.end method

.method public static fromQualifiers([Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$Navigation;
    .locals 1

    .line 876
    sget-object v0, Lcom/reandroid/arsc/value/ResConfig$Navigation;->VALUES:[Lcom/reandroid/arsc/value/ResConfig$Navigation;

    invoke-static {v0, p0}, Lcom/reandroid/arsc/value/ResConfig$Flag;->fromQualifiers([Lcom/reandroid/arsc/value/ResConfig$Flag;[Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$Flag;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/value/ResConfig$Navigation;

    return-object p0
.end method

.method public static update(Lcom/reandroid/arsc/value/ResConfig$Navigation;I)I
    .locals 1

    const/16 v0, 0xf

    .line 879
    invoke-static {v0, p0, p1}, Lcom/reandroid/arsc/value/ResConfig$Flag;->update(ILcom/reandroid/arsc/value/ResConfig$Flag;I)I

    move-result p0

    return p0
.end method

.method public static valueOf(I)Lcom/reandroid/arsc/value/ResConfig$Navigation;
    .locals 2

    .line 867
    sget-object v0, Lcom/reandroid/arsc/value/ResConfig$Navigation;->VALUES:[Lcom/reandroid/arsc/value/ResConfig$Navigation;

    const/16 v1, 0xf

    invoke-static {v0, v1, p0}, Lcom/reandroid/arsc/value/ResConfig$Flag;->valueOf([Lcom/reandroid/arsc/value/ResConfig$Flag;II)Lcom/reandroid/arsc/value/ResConfig$Flag;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/value/ResConfig$Navigation;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$Navigation;
    .locals 1

    .line 870
    sget-object v0, Lcom/reandroid/arsc/value/ResConfig$Navigation;->VALUES:[Lcom/reandroid/arsc/value/ResConfig$Navigation;

    invoke-static {v0, p0}, Lcom/reandroid/arsc/value/ResConfig$Flag;->valueOf([Lcom/reandroid/arsc/value/ResConfig$Flag;Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$Flag;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/value/ResConfig$Navigation;

    return-object p0
.end method
