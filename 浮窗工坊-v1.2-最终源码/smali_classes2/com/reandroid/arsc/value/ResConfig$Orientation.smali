.class public final Lcom/reandroid/arsc/value/ResConfig$Orientation;
.super Lcom/reandroid/arsc/value/ResConfig$Flag;
.source "ResConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/arsc/value/ResConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Orientation"
.end annotation


# static fields
.field public static final LAND:Lcom/reandroid/arsc/value/ResConfig$Orientation;

.field public static final MASK:I = 0xf

.field public static final PORT:Lcom/reandroid/arsc/value/ResConfig$Orientation;

.field public static final SQUARE:Lcom/reandroid/arsc/value/ResConfig$Orientation;

.field public static final VALUES:[Lcom/reandroid/arsc/value/ResConfig$Orientation;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 683
    new-instance v0, Lcom/reandroid/arsc/value/ResConfig$Orientation;

    const-string v1, "port"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/reandroid/arsc/value/ResConfig$Orientation;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/reandroid/arsc/value/ResConfig$Orientation;->PORT:Lcom/reandroid/arsc/value/ResConfig$Orientation;

    .line 684
    new-instance v1, Lcom/reandroid/arsc/value/ResConfig$Orientation;

    const-string v2, "land"

    const/4 v3, 0x2

    invoke-direct {v1, v2, v3}, Lcom/reandroid/arsc/value/ResConfig$Orientation;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/reandroid/arsc/value/ResConfig$Orientation;->LAND:Lcom/reandroid/arsc/value/ResConfig$Orientation;

    .line 685
    new-instance v2, Lcom/reandroid/arsc/value/ResConfig$Orientation;

    const-string v3, "square"

    const/4 v4, 0x3

    invoke-direct {v2, v3, v4}, Lcom/reandroid/arsc/value/ResConfig$Orientation;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lcom/reandroid/arsc/value/ResConfig$Orientation;->SQUARE:Lcom/reandroid/arsc/value/ResConfig$Orientation;

    .line 687
    filled-new-array {v0, v1, v2}, [Lcom/reandroid/arsc/value/ResConfig$Orientation;

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/value/ResConfig$Orientation;->VALUES:[Lcom/reandroid/arsc/value/ResConfig$Orientation;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .line 693
    invoke-direct {p0, p1, p2}, Lcom/reandroid/arsc/value/ResConfig$Flag;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static fromQualifiers(Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$Orientation;
    .locals 1

    .line 702
    sget-object v0, Lcom/reandroid/arsc/value/ResConfig$Orientation;->VALUES:[Lcom/reandroid/arsc/value/ResConfig$Orientation;

    invoke-static {v0, p0}, Lcom/reandroid/arsc/value/ResConfig$Flag;->fromQualifiers([Lcom/reandroid/arsc/value/ResConfig$Flag;Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$Flag;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/value/ResConfig$Orientation;

    return-object p0
.end method

.method public static fromQualifiers([Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$Orientation;
    .locals 1

    .line 705
    sget-object v0, Lcom/reandroid/arsc/value/ResConfig$Orientation;->VALUES:[Lcom/reandroid/arsc/value/ResConfig$Orientation;

    invoke-static {v0, p0}, Lcom/reandroid/arsc/value/ResConfig$Flag;->fromQualifiers([Lcom/reandroid/arsc/value/ResConfig$Flag;[Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$Flag;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/value/ResConfig$Orientation;

    return-object p0
.end method

.method public static update(Lcom/reandroid/arsc/value/ResConfig$Orientation;I)I
    .locals 1

    const/16 v0, 0xf

    .line 708
    invoke-static {v0, p0, p1}, Lcom/reandroid/arsc/value/ResConfig$Flag;->update(ILcom/reandroid/arsc/value/ResConfig$Flag;I)I

    move-result p0

    return p0
.end method

.method public static valueOf(I)Lcom/reandroid/arsc/value/ResConfig$Orientation;
    .locals 2

    .line 696
    sget-object v0, Lcom/reandroid/arsc/value/ResConfig$Orientation;->VALUES:[Lcom/reandroid/arsc/value/ResConfig$Orientation;

    const/16 v1, 0xf

    invoke-static {v0, v1, p0}, Lcom/reandroid/arsc/value/ResConfig$Flag;->valueOf([Lcom/reandroid/arsc/value/ResConfig$Flag;II)Lcom/reandroid/arsc/value/ResConfig$Flag;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/value/ResConfig$Orientation;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$Orientation;
    .locals 1

    .line 699
    sget-object v0, Lcom/reandroid/arsc/value/ResConfig$Orientation;->VALUES:[Lcom/reandroid/arsc/value/ResConfig$Orientation;

    invoke-static {v0, p0}, Lcom/reandroid/arsc/value/ResConfig$Flag;->valueOf([Lcom/reandroid/arsc/value/ResConfig$Flag;Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$Flag;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/value/ResConfig$Orientation;

    return-object p0
.end method
