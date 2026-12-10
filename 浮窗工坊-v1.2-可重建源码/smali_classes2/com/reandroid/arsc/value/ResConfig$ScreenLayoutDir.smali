.class public final Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutDir;
.super Lcom/reandroid/arsc/value/ResConfig$Flag;
.source "ResConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/arsc/value/ResConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ScreenLayoutDir"
.end annotation


# static fields
.field public static final LDLTR:Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutDir;

.field public static final LDRTL:Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutDir;

.field public static final MASK:I = 0xc0

.field public static final VALUES:[Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutDir;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 1108
    new-instance v0, Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutDir;

    const-string v1, "ldltr"

    const/16 v2, 0x40

    invoke-direct {v0, v1, v2}, Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutDir;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutDir;->LDLTR:Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutDir;

    .line 1109
    new-instance v1, Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutDir;

    const-string v2, "ldrtl"

    const/16 v3, 0x80

    invoke-direct {v1, v2, v3}, Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutDir;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutDir;->LDRTL:Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutDir;

    .line 1110
    filled-new-array {v0, v1}, [Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutDir;

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutDir;->VALUES:[Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutDir;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .line 1115
    invoke-direct {p0, p1, p2}, Lcom/reandroid/arsc/value/ResConfig$Flag;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static fromQualifiers(Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutDir;
    .locals 1

    .line 1124
    sget-object v0, Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutDir;->VALUES:[Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutDir;

    invoke-static {v0, p0}, Lcom/reandroid/arsc/value/ResConfig$Flag;->fromQualifiers([Lcom/reandroid/arsc/value/ResConfig$Flag;Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$Flag;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutDir;

    return-object p0
.end method

.method public static fromQualifiers([Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutDir;
    .locals 1

    .line 1127
    sget-object v0, Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutDir;->VALUES:[Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutDir;

    invoke-static {v0, p0}, Lcom/reandroid/arsc/value/ResConfig$Flag;->fromQualifiers([Lcom/reandroid/arsc/value/ResConfig$Flag;[Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$Flag;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutDir;

    return-object p0
.end method

.method public static update(Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutDir;I)I
    .locals 1

    const/16 v0, 0xc0

    .line 1130
    invoke-static {v0, p0, p1}, Lcom/reandroid/arsc/value/ResConfig$Flag;->update(ILcom/reandroid/arsc/value/ResConfig$Flag;I)I

    move-result p0

    return p0
.end method

.method public static valueOf(I)Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutDir;
    .locals 2

    .line 1118
    sget-object v0, Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutDir;->VALUES:[Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutDir;

    const/16 v1, 0xc0

    invoke-static {v0, v1, p0}, Lcom/reandroid/arsc/value/ResConfig$Flag;->valueOf([Lcom/reandroid/arsc/value/ResConfig$Flag;II)Lcom/reandroid/arsc/value/ResConfig$Flag;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutDir;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutDir;
    .locals 1

    .line 1121
    sget-object v0, Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutDir;->VALUES:[Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutDir;

    invoke-static {v0, p0}, Lcom/reandroid/arsc/value/ResConfig$Flag;->valueOf([Lcom/reandroid/arsc/value/ResConfig$Flag;Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$Flag;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutDir;

    return-object p0
.end method
