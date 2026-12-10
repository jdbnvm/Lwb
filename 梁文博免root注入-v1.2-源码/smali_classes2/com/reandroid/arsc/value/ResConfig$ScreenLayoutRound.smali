.class public final Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutRound;
.super Lcom/reandroid/arsc/value/ResConfig$Flag;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/arsc/value/ResConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ScreenLayoutRound"
.end annotation


# static fields
.field public static final MASK:I = 0x3

.field public static final NOTROUND:Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutRound;

.field public static final ROUND:Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutRound;

.field public static final VALUES:[Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutRound;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    new-instance v0, Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutRound;

    const-string v1, "notround"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutRound;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutRound;->NOTROUND:Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutRound;

    new-instance v1, Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutRound;

    const-string v2, "round"

    const/4 v3, 0x2

    invoke-direct {v1, v2, v3}, Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutRound;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutRound;->ROUND:Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutRound;

    filled-new-array {v0, v1}, [Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutRound;

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutRound;->VALUES:[Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutRound;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/reandroid/arsc/value/ResConfig$Flag;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static fromQualifiers(Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutRound;
    .locals 1

    sget-object v0, Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutRound;->VALUES:[Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutRound;

    invoke-static {v0, p0}, Lcom/reandroid/arsc/value/ResConfig$Flag;->fromQualifiers([Lcom/reandroid/arsc/value/ResConfig$Flag;Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$Flag;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutRound;

    return-object p0
.end method

.method public static fromQualifiers([Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutRound;
    .locals 1

    sget-object v0, Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutRound;->VALUES:[Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutRound;

    invoke-static {v0, p0}, Lcom/reandroid/arsc/value/ResConfig$Flag;->fromQualifiers([Lcom/reandroid/arsc/value/ResConfig$Flag;[Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$Flag;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutRound;

    return-object p0
.end method

.method public static update(Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutRound;I)I
    .locals 1

    const/4 v0, 0x3

    invoke-static {v0, p0, p1}, Lcom/reandroid/arsc/value/ResConfig$Flag;->update(ILcom/reandroid/arsc/value/ResConfig$Flag;I)I

    move-result p0

    return p0
.end method

.method public static valueOf(I)Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutRound;
    .locals 2

    sget-object v0, Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutRound;->VALUES:[Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutRound;

    const/4 v1, 0x3

    invoke-static {v0, v1, p0}, Lcom/reandroid/arsc/value/ResConfig$Flag;->valueOf([Lcom/reandroid/arsc/value/ResConfig$Flag;II)Lcom/reandroid/arsc/value/ResConfig$Flag;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutRound;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutRound;
    .locals 1

    sget-object v0, Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutRound;->VALUES:[Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutRound;

    invoke-static {v0, p0}, Lcom/reandroid/arsc/value/ResConfig$Flag;->valueOf([Lcom/reandroid/arsc/value/ResConfig$Flag;Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$Flag;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutRound;

    return-object p0
.end method
