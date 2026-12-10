.class public final Lcom/reandroid/arsc/value/ResConfig$UiModeType;
.super Lcom/reandroid/arsc/value/ResConfig$Flag;
.source "ResConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/arsc/value/ResConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "UiModeType"
.end annotation


# static fields
.field public static final APPLIANCE:Lcom/reandroid/arsc/value/ResConfig$UiModeType;

.field public static final CAR:Lcom/reandroid/arsc/value/ResConfig$UiModeType;

.field public static final DESK:Lcom/reandroid/arsc/value/ResConfig$UiModeType;

.field public static final GODZILLAUI:Lcom/reandroid/arsc/value/ResConfig$UiModeType;

.field public static final HUGEUI:Lcom/reandroid/arsc/value/ResConfig$UiModeType;

.field public static final LARGEUI:Lcom/reandroid/arsc/value/ResConfig$UiModeType;

.field public static final MASK:I = 0xf

.field public static final MEDIUMUI:Lcom/reandroid/arsc/value/ResConfig$UiModeType;

.field public static final NORMAL:Lcom/reandroid/arsc/value/ResConfig$UiModeType;

.field public static final SMALLUI:Lcom/reandroid/arsc/value/ResConfig$UiModeType;

.field public static final TELEVISION:Lcom/reandroid/arsc/value/ResConfig$UiModeType;

.field private static final VALUES:[Lcom/reandroid/arsc/value/ResConfig$UiModeType;

.field public static final VRHEADSET:Lcom/reandroid/arsc/value/ResConfig$UiModeType;

.field public static final WATCH:Lcom/reandroid/arsc/value/ResConfig$UiModeType;


# direct methods
.method static constructor <clinit>()V
    .locals 14

    .line 973
    new-instance v0, Lcom/reandroid/arsc/value/ResConfig$UiModeType;

    const-string v1, "normal"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/reandroid/arsc/value/ResConfig$UiModeType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/reandroid/arsc/value/ResConfig$UiModeType;->NORMAL:Lcom/reandroid/arsc/value/ResConfig$UiModeType;

    .line 974
    new-instance v1, Lcom/reandroid/arsc/value/ResConfig$UiModeType;

    const-string v2, "desk"

    const/4 v3, 0x2

    invoke-direct {v1, v2, v3}, Lcom/reandroid/arsc/value/ResConfig$UiModeType;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/reandroid/arsc/value/ResConfig$UiModeType;->DESK:Lcom/reandroid/arsc/value/ResConfig$UiModeType;

    .line 975
    new-instance v2, Lcom/reandroid/arsc/value/ResConfig$UiModeType;

    const-string v3, "car"

    const/4 v4, 0x3

    invoke-direct {v2, v3, v4}, Lcom/reandroid/arsc/value/ResConfig$UiModeType;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lcom/reandroid/arsc/value/ResConfig$UiModeType;->CAR:Lcom/reandroid/arsc/value/ResConfig$UiModeType;

    .line 976
    new-instance v3, Lcom/reandroid/arsc/value/ResConfig$UiModeType;

    const-string v4, "television"

    const/4 v5, 0x4

    invoke-direct {v3, v4, v5}, Lcom/reandroid/arsc/value/ResConfig$UiModeType;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcom/reandroid/arsc/value/ResConfig$UiModeType;->TELEVISION:Lcom/reandroid/arsc/value/ResConfig$UiModeType;

    .line 977
    new-instance v4, Lcom/reandroid/arsc/value/ResConfig$UiModeType;

    const-string v5, "appliance"

    const/4 v6, 0x5

    invoke-direct {v4, v5, v6}, Lcom/reandroid/arsc/value/ResConfig$UiModeType;-><init>(Ljava/lang/String;I)V

    sput-object v4, Lcom/reandroid/arsc/value/ResConfig$UiModeType;->APPLIANCE:Lcom/reandroid/arsc/value/ResConfig$UiModeType;

    .line 978
    new-instance v5, Lcom/reandroid/arsc/value/ResConfig$UiModeType;

    const-string v6, "watch"

    const/4 v7, 0x6

    invoke-direct {v5, v6, v7}, Lcom/reandroid/arsc/value/ResConfig$UiModeType;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lcom/reandroid/arsc/value/ResConfig$UiModeType;->WATCH:Lcom/reandroid/arsc/value/ResConfig$UiModeType;

    .line 979
    new-instance v6, Lcom/reandroid/arsc/value/ResConfig$UiModeType;

    const-string v7, "vrheadset"

    const/4 v8, 0x7

    invoke-direct {v6, v7, v8}, Lcom/reandroid/arsc/value/ResConfig$UiModeType;-><init>(Ljava/lang/String;I)V

    sput-object v6, Lcom/reandroid/arsc/value/ResConfig$UiModeType;->VRHEADSET:Lcom/reandroid/arsc/value/ResConfig$UiModeType;

    .line 980
    new-instance v7, Lcom/reandroid/arsc/value/ResConfig$UiModeType;

    const-string v8, "godzillaui"

    const/16 v9, 0xb

    invoke-direct {v7, v8, v9}, Lcom/reandroid/arsc/value/ResConfig$UiModeType;-><init>(Ljava/lang/String;I)V

    sput-object v7, Lcom/reandroid/arsc/value/ResConfig$UiModeType;->GODZILLAUI:Lcom/reandroid/arsc/value/ResConfig$UiModeType;

    .line 981
    new-instance v8, Lcom/reandroid/arsc/value/ResConfig$UiModeType;

    const-string v9, "smallui"

    const/16 v10, 0xc

    invoke-direct {v8, v9, v10}, Lcom/reandroid/arsc/value/ResConfig$UiModeType;-><init>(Ljava/lang/String;I)V

    sput-object v8, Lcom/reandroid/arsc/value/ResConfig$UiModeType;->SMALLUI:Lcom/reandroid/arsc/value/ResConfig$UiModeType;

    .line 982
    new-instance v9, Lcom/reandroid/arsc/value/ResConfig$UiModeType;

    const-string v10, "mediumui"

    const/16 v11, 0xd

    invoke-direct {v9, v10, v11}, Lcom/reandroid/arsc/value/ResConfig$UiModeType;-><init>(Ljava/lang/String;I)V

    sput-object v9, Lcom/reandroid/arsc/value/ResConfig$UiModeType;->MEDIUMUI:Lcom/reandroid/arsc/value/ResConfig$UiModeType;

    .line 983
    new-instance v10, Lcom/reandroid/arsc/value/ResConfig$UiModeType;

    const-string v11, "largeui"

    const/16 v12, 0xe

    invoke-direct {v10, v11, v12}, Lcom/reandroid/arsc/value/ResConfig$UiModeType;-><init>(Ljava/lang/String;I)V

    sput-object v10, Lcom/reandroid/arsc/value/ResConfig$UiModeType;->LARGEUI:Lcom/reandroid/arsc/value/ResConfig$UiModeType;

    .line 984
    new-instance v11, Lcom/reandroid/arsc/value/ResConfig$UiModeType;

    const-string v12, "hugeui"

    const/16 v13, 0xf

    invoke-direct {v11, v12, v13}, Lcom/reandroid/arsc/value/ResConfig$UiModeType;-><init>(Ljava/lang/String;I)V

    sput-object v11, Lcom/reandroid/arsc/value/ResConfig$UiModeType;->HUGEUI:Lcom/reandroid/arsc/value/ResConfig$UiModeType;

    .line 986
    filled-new-array/range {v0 .. v11}, [Lcom/reandroid/arsc/value/ResConfig$UiModeType;

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/value/ResConfig$UiModeType;->VALUES:[Lcom/reandroid/arsc/value/ResConfig$UiModeType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .line 1002
    invoke-direct {p0, p1, p2}, Lcom/reandroid/arsc/value/ResConfig$Flag;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static fromQualifiers(Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$UiModeType;
    .locals 1

    .line 1011
    sget-object v0, Lcom/reandroid/arsc/value/ResConfig$UiModeType;->VALUES:[Lcom/reandroid/arsc/value/ResConfig$UiModeType;

    invoke-static {v0, p0}, Lcom/reandroid/arsc/value/ResConfig$Flag;->fromQualifiers([Lcom/reandroid/arsc/value/ResConfig$Flag;Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$Flag;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/value/ResConfig$UiModeType;

    return-object p0
.end method

.method public static fromQualifiers([Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$UiModeType;
    .locals 1

    .line 1014
    sget-object v0, Lcom/reandroid/arsc/value/ResConfig$UiModeType;->VALUES:[Lcom/reandroid/arsc/value/ResConfig$UiModeType;

    invoke-static {v0, p0}, Lcom/reandroid/arsc/value/ResConfig$Flag;->fromQualifiers([Lcom/reandroid/arsc/value/ResConfig$Flag;[Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$Flag;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/value/ResConfig$UiModeType;

    return-object p0
.end method

.method public static update(Lcom/reandroid/arsc/value/ResConfig$UiModeType;I)I
    .locals 1

    const/16 v0, 0xf

    .line 1017
    invoke-static {v0, p0, p1}, Lcom/reandroid/arsc/value/ResConfig$Flag;->update(ILcom/reandroid/arsc/value/ResConfig$Flag;I)I

    move-result p0

    return p0
.end method

.method public static valueOf(I)Lcom/reandroid/arsc/value/ResConfig$UiModeType;
    .locals 2

    .line 1005
    sget-object v0, Lcom/reandroid/arsc/value/ResConfig$UiModeType;->VALUES:[Lcom/reandroid/arsc/value/ResConfig$UiModeType;

    const/16 v1, 0xf

    invoke-static {v0, v1, p0}, Lcom/reandroid/arsc/value/ResConfig$Flag;->valueOf([Lcom/reandroid/arsc/value/ResConfig$Flag;II)Lcom/reandroid/arsc/value/ResConfig$Flag;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/value/ResConfig$UiModeType;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$UiModeType;
    .locals 1

    .line 1008
    sget-object v0, Lcom/reandroid/arsc/value/ResConfig$UiModeType;->VALUES:[Lcom/reandroid/arsc/value/ResConfig$UiModeType;

    invoke-static {v0, p0}, Lcom/reandroid/arsc/value/ResConfig$Flag;->valueOf([Lcom/reandroid/arsc/value/ResConfig$Flag;Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$Flag;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/value/ResConfig$UiModeType;

    return-object p0
.end method
