.class public final Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutSize;
.super Lcom/reandroid/arsc/value/ResConfig$Flag;
.source "ResConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/arsc/value/ResConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ScreenLayoutSize"
.end annotation


# static fields
.field public static final LARGE:Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutSize;

.field public static final MASK:I = 0xf

.field public static final NORMAL:Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutSize;

.field public static final SMALL:Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutSize;

.field public static final VALUES:[Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutSize;

.field public static final XLARGE:Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutSize;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 1050
    new-instance v0, Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutSize;

    const-string v1, "small"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutSize;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutSize;->SMALL:Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutSize;

    .line 1051
    new-instance v1, Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutSize;

    const-string v2, "normal"

    const/4 v3, 0x2

    invoke-direct {v1, v2, v3}, Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutSize;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutSize;->NORMAL:Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutSize;

    .line 1052
    new-instance v2, Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutSize;

    const-string v3, "large"

    const/4 v4, 0x3

    invoke-direct {v2, v3, v4}, Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutSize;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutSize;->LARGE:Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutSize;

    .line 1053
    new-instance v3, Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutSize;

    const-string v4, "xlarge"

    const/4 v5, 0x4

    invoke-direct {v3, v4, v5}, Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutSize;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutSize;->XLARGE:Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutSize;

    .line 1054
    filled-new-array {v0, v1, v2, v3}, [Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutSize;

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutSize;->VALUES:[Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutSize;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .line 1061
    invoke-direct {p0, p1, p2}, Lcom/reandroid/arsc/value/ResConfig$Flag;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static fromQualifiers(Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutSize;
    .locals 1

    .line 1070
    sget-object v0, Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutSize;->VALUES:[Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutSize;

    invoke-static {v0, p0}, Lcom/reandroid/arsc/value/ResConfig$Flag;->fromQualifiers([Lcom/reandroid/arsc/value/ResConfig$Flag;Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$Flag;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutSize;

    return-object p0
.end method

.method public static fromQualifiers([Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutSize;
    .locals 1

    .line 1073
    sget-object v0, Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutSize;->VALUES:[Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutSize;

    invoke-static {v0, p0}, Lcom/reandroid/arsc/value/ResConfig$Flag;->fromQualifiers([Lcom/reandroid/arsc/value/ResConfig$Flag;[Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$Flag;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutSize;

    return-object p0
.end method

.method public static update(Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutSize;I)I
    .locals 1

    const/16 v0, 0xf

    .line 1076
    invoke-static {v0, p0, p1}, Lcom/reandroid/arsc/value/ResConfig$Flag;->update(ILcom/reandroid/arsc/value/ResConfig$Flag;I)I

    move-result p0

    return p0
.end method

.method public static valueOf(I)Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutSize;
    .locals 2

    .line 1064
    sget-object v0, Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutSize;->VALUES:[Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutSize;

    const/16 v1, 0xf

    invoke-static {v0, v1, p0}, Lcom/reandroid/arsc/value/ResConfig$Flag;->valueOf([Lcom/reandroid/arsc/value/ResConfig$Flag;II)Lcom/reandroid/arsc/value/ResConfig$Flag;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutSize;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutSize;
    .locals 1

    .line 1067
    sget-object v0, Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutSize;->VALUES:[Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutSize;

    invoke-static {v0, p0}, Lcom/reandroid/arsc/value/ResConfig$Flag;->valueOf([Lcom/reandroid/arsc/value/ResConfig$Flag;Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$Flag;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutSize;

    return-object p0
.end method
