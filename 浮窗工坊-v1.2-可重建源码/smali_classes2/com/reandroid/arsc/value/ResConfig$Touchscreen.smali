.class public final Lcom/reandroid/arsc/value/ResConfig$Touchscreen;
.super Lcom/reandroid/arsc/value/ResConfig$Flag;
.source "ResConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/arsc/value/ResConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Touchscreen"
.end annotation


# static fields
.field public static final FINGER:Lcom/reandroid/arsc/value/ResConfig$Touchscreen;

.field public static final MASK:I = 0xf

.field public static final NOTOUCH:Lcom/reandroid/arsc/value/ResConfig$Touchscreen;

.field public static final STYLUS:Lcom/reandroid/arsc/value/ResConfig$Touchscreen;

.field public static final VALUES:[Lcom/reandroid/arsc/value/ResConfig$Touchscreen;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 714
    new-instance v0, Lcom/reandroid/arsc/value/ResConfig$Touchscreen;

    const-string v1, "notouch"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/reandroid/arsc/value/ResConfig$Touchscreen;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/reandroid/arsc/value/ResConfig$Touchscreen;->NOTOUCH:Lcom/reandroid/arsc/value/ResConfig$Touchscreen;

    .line 715
    new-instance v1, Lcom/reandroid/arsc/value/ResConfig$Touchscreen;

    const-string v2, "stylus"

    const/4 v3, 0x2

    invoke-direct {v1, v2, v3}, Lcom/reandroid/arsc/value/ResConfig$Touchscreen;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/reandroid/arsc/value/ResConfig$Touchscreen;->STYLUS:Lcom/reandroid/arsc/value/ResConfig$Touchscreen;

    .line 716
    new-instance v2, Lcom/reandroid/arsc/value/ResConfig$Touchscreen;

    const-string v3, "finger"

    const/4 v4, 0x3

    invoke-direct {v2, v3, v4}, Lcom/reandroid/arsc/value/ResConfig$Touchscreen;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lcom/reandroid/arsc/value/ResConfig$Touchscreen;->FINGER:Lcom/reandroid/arsc/value/ResConfig$Touchscreen;

    .line 718
    filled-new-array {v0, v1, v2}, [Lcom/reandroid/arsc/value/ResConfig$Touchscreen;

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/value/ResConfig$Touchscreen;->VALUES:[Lcom/reandroid/arsc/value/ResConfig$Touchscreen;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .line 724
    invoke-direct {p0, p1, p2}, Lcom/reandroid/arsc/value/ResConfig$Flag;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static fromQualifiers(Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$Touchscreen;
    .locals 1

    .line 733
    sget-object v0, Lcom/reandroid/arsc/value/ResConfig$Touchscreen;->VALUES:[Lcom/reandroid/arsc/value/ResConfig$Touchscreen;

    invoke-static {v0, p0}, Lcom/reandroid/arsc/value/ResConfig$Flag;->fromQualifiers([Lcom/reandroid/arsc/value/ResConfig$Flag;Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$Flag;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/value/ResConfig$Touchscreen;

    return-object p0
.end method

.method public static fromQualifiers([Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$Touchscreen;
    .locals 1

    .line 736
    sget-object v0, Lcom/reandroid/arsc/value/ResConfig$Touchscreen;->VALUES:[Lcom/reandroid/arsc/value/ResConfig$Touchscreen;

    invoke-static {v0, p0}, Lcom/reandroid/arsc/value/ResConfig$Flag;->fromQualifiers([Lcom/reandroid/arsc/value/ResConfig$Flag;[Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$Flag;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/value/ResConfig$Touchscreen;

    return-object p0
.end method

.method public static update(Lcom/reandroid/arsc/value/ResConfig$Touchscreen;I)I
    .locals 1

    const/16 v0, 0xf

    .line 739
    invoke-static {v0, p0, p1}, Lcom/reandroid/arsc/value/ResConfig$Flag;->update(ILcom/reandroid/arsc/value/ResConfig$Flag;I)I

    move-result p0

    return p0
.end method

.method public static valueOf(I)Lcom/reandroid/arsc/value/ResConfig$Touchscreen;
    .locals 2

    .line 727
    sget-object v0, Lcom/reandroid/arsc/value/ResConfig$Touchscreen;->VALUES:[Lcom/reandroid/arsc/value/ResConfig$Touchscreen;

    const/16 v1, 0xf

    invoke-static {v0, v1, p0}, Lcom/reandroid/arsc/value/ResConfig$Flag;->valueOf([Lcom/reandroid/arsc/value/ResConfig$Flag;II)Lcom/reandroid/arsc/value/ResConfig$Flag;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/value/ResConfig$Touchscreen;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$Touchscreen;
    .locals 1

    .line 730
    sget-object v0, Lcom/reandroid/arsc/value/ResConfig$Touchscreen;->VALUES:[Lcom/reandroid/arsc/value/ResConfig$Touchscreen;

    invoke-static {v0, p0}, Lcom/reandroid/arsc/value/ResConfig$Flag;->valueOf([Lcom/reandroid/arsc/value/ResConfig$Flag;Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$Flag;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/value/ResConfig$Touchscreen;

    return-object p0
.end method
