.class public final Lcom/reandroid/arsc/value/ResConfig$UiModeNight;
.super Lcom/reandroid/arsc/value/ResConfig$Flag;
.source "ResConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/arsc/value/ResConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "UiModeNight"
.end annotation


# static fields
.field public static final MASK:I = 0x30

.field public static final NIGHT:Lcom/reandroid/arsc/value/ResConfig$UiModeNight;

.field public static final NOTNIGHT:Lcom/reandroid/arsc/value/ResConfig$UiModeNight;

.field private static final VALUES:[Lcom/reandroid/arsc/value/ResConfig$UiModeNight;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 1022
    new-instance v0, Lcom/reandroid/arsc/value/ResConfig$UiModeNight;

    const-string v1, "notnight"

    const/16 v2, 0x10

    invoke-direct {v0, v1, v2}, Lcom/reandroid/arsc/value/ResConfig$UiModeNight;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/reandroid/arsc/value/ResConfig$UiModeNight;->NOTNIGHT:Lcom/reandroid/arsc/value/ResConfig$UiModeNight;

    .line 1023
    new-instance v1, Lcom/reandroid/arsc/value/ResConfig$UiModeNight;

    const-string v2, "night"

    const/16 v3, 0x20

    invoke-direct {v1, v2, v3}, Lcom/reandroid/arsc/value/ResConfig$UiModeNight;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/reandroid/arsc/value/ResConfig$UiModeNight;->NIGHT:Lcom/reandroid/arsc/value/ResConfig$UiModeNight;

    .line 1024
    filled-new-array {v0, v1}, [Lcom/reandroid/arsc/value/ResConfig$UiModeNight;

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/value/ResConfig$UiModeNight;->VALUES:[Lcom/reandroid/arsc/value/ResConfig$UiModeNight;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .line 1029
    invoke-direct {p0, p1, p2}, Lcom/reandroid/arsc/value/ResConfig$Flag;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static fromQualifiers(Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$UiModeNight;
    .locals 1

    .line 1038
    sget-object v0, Lcom/reandroid/arsc/value/ResConfig$UiModeNight;->VALUES:[Lcom/reandroid/arsc/value/ResConfig$UiModeNight;

    invoke-static {v0, p0}, Lcom/reandroid/arsc/value/ResConfig$Flag;->fromQualifiers([Lcom/reandroid/arsc/value/ResConfig$Flag;Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$Flag;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/value/ResConfig$UiModeNight;

    return-object p0
.end method

.method public static fromQualifiers([Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$UiModeNight;
    .locals 1

    .line 1041
    sget-object v0, Lcom/reandroid/arsc/value/ResConfig$UiModeNight;->VALUES:[Lcom/reandroid/arsc/value/ResConfig$UiModeNight;

    invoke-static {v0, p0}, Lcom/reandroid/arsc/value/ResConfig$Flag;->fromQualifiers([Lcom/reandroid/arsc/value/ResConfig$Flag;[Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$Flag;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/value/ResConfig$UiModeNight;

    return-object p0
.end method

.method public static update(Lcom/reandroid/arsc/value/ResConfig$UiModeNight;I)I
    .locals 1

    const/16 v0, 0x30

    .line 1044
    invoke-static {v0, p0, p1}, Lcom/reandroid/arsc/value/ResConfig$Flag;->update(ILcom/reandroid/arsc/value/ResConfig$Flag;I)I

    move-result p0

    return p0
.end method

.method public static valueOf(I)Lcom/reandroid/arsc/value/ResConfig$UiModeNight;
    .locals 2

    .line 1032
    sget-object v0, Lcom/reandroid/arsc/value/ResConfig$UiModeNight;->VALUES:[Lcom/reandroid/arsc/value/ResConfig$UiModeNight;

    const/16 v1, 0x30

    invoke-static {v0, v1, p0}, Lcom/reandroid/arsc/value/ResConfig$Flag;->valueOf([Lcom/reandroid/arsc/value/ResConfig$Flag;II)Lcom/reandroid/arsc/value/ResConfig$Flag;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/value/ResConfig$UiModeNight;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$UiModeNight;
    .locals 1

    .line 1035
    sget-object v0, Lcom/reandroid/arsc/value/ResConfig$UiModeNight;->VALUES:[Lcom/reandroid/arsc/value/ResConfig$UiModeNight;

    invoke-static {v0, p0}, Lcom/reandroid/arsc/value/ResConfig$Flag;->valueOf([Lcom/reandroid/arsc/value/ResConfig$Flag;Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$Flag;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/value/ResConfig$UiModeNight;

    return-object p0
.end method
