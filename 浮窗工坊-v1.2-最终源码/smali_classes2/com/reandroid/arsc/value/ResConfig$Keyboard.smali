.class public final Lcom/reandroid/arsc/value/ResConfig$Keyboard;
.super Lcom/reandroid/arsc/value/ResConfig$Flag;
.source "ResConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/arsc/value/ResConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Keyboard"
.end annotation


# static fields
.field public static final KEY12:Lcom/reandroid/arsc/value/ResConfig$Keyboard;

.field public static final MASK:I = 0xf

.field public static final NOKEYS:Lcom/reandroid/arsc/value/ResConfig$Keyboard;

.field public static final QWERTY:Lcom/reandroid/arsc/value/ResConfig$Keyboard;

.field public static final VALUES:[Lcom/reandroid/arsc/value/ResConfig$Keyboard;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 822
    new-instance v0, Lcom/reandroid/arsc/value/ResConfig$Keyboard;

    const-string v1, "nokeys"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/reandroid/arsc/value/ResConfig$Keyboard;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/reandroid/arsc/value/ResConfig$Keyboard;->NOKEYS:Lcom/reandroid/arsc/value/ResConfig$Keyboard;

    .line 823
    new-instance v1, Lcom/reandroid/arsc/value/ResConfig$Keyboard;

    const-string v2, "qwerty"

    const/4 v3, 0x2

    invoke-direct {v1, v2, v3}, Lcom/reandroid/arsc/value/ResConfig$Keyboard;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/reandroid/arsc/value/ResConfig$Keyboard;->QWERTY:Lcom/reandroid/arsc/value/ResConfig$Keyboard;

    .line 824
    new-instance v2, Lcom/reandroid/arsc/value/ResConfig$Keyboard;

    const-string v3, "12key"

    const/4 v4, 0x3

    invoke-direct {v2, v3, v4}, Lcom/reandroid/arsc/value/ResConfig$Keyboard;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lcom/reandroid/arsc/value/ResConfig$Keyboard;->KEY12:Lcom/reandroid/arsc/value/ResConfig$Keyboard;

    .line 826
    filled-new-array {v0, v1, v2}, [Lcom/reandroid/arsc/value/ResConfig$Keyboard;

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/value/ResConfig$Keyboard;->VALUES:[Lcom/reandroid/arsc/value/ResConfig$Keyboard;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .line 832
    invoke-direct {p0, p1, p2}, Lcom/reandroid/arsc/value/ResConfig$Flag;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static fromQualifiers(Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$Keyboard;
    .locals 1

    .line 841
    sget-object v0, Lcom/reandroid/arsc/value/ResConfig$Keyboard;->VALUES:[Lcom/reandroid/arsc/value/ResConfig$Keyboard;

    invoke-static {v0, p0}, Lcom/reandroid/arsc/value/ResConfig$Flag;->fromQualifiers([Lcom/reandroid/arsc/value/ResConfig$Flag;Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$Flag;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/value/ResConfig$Keyboard;

    return-object p0
.end method

.method public static fromQualifiers([Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$Keyboard;
    .locals 1

    .line 844
    sget-object v0, Lcom/reandroid/arsc/value/ResConfig$Keyboard;->VALUES:[Lcom/reandroid/arsc/value/ResConfig$Keyboard;

    invoke-static {v0, p0}, Lcom/reandroid/arsc/value/ResConfig$Flag;->fromQualifiers([Lcom/reandroid/arsc/value/ResConfig$Flag;[Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$Flag;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/value/ResConfig$Keyboard;

    return-object p0
.end method

.method public static update(Lcom/reandroid/arsc/value/ResConfig$Keyboard;I)I
    .locals 1

    const/16 v0, 0xf

    .line 847
    invoke-static {v0, p0, p1}, Lcom/reandroid/arsc/value/ResConfig$Flag;->update(ILcom/reandroid/arsc/value/ResConfig$Flag;I)I

    move-result p0

    return p0
.end method

.method public static valueOf(I)Lcom/reandroid/arsc/value/ResConfig$Keyboard;
    .locals 2

    .line 835
    sget-object v0, Lcom/reandroid/arsc/value/ResConfig$Keyboard;->VALUES:[Lcom/reandroid/arsc/value/ResConfig$Keyboard;

    const/16 v1, 0xf

    invoke-static {v0, v1, p0}, Lcom/reandroid/arsc/value/ResConfig$Flag;->valueOf([Lcom/reandroid/arsc/value/ResConfig$Flag;II)Lcom/reandroid/arsc/value/ResConfig$Flag;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/value/ResConfig$Keyboard;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$Keyboard;
    .locals 1

    .line 838
    sget-object v0, Lcom/reandroid/arsc/value/ResConfig$Keyboard;->VALUES:[Lcom/reandroid/arsc/value/ResConfig$Keyboard;

    invoke-static {v0, p0}, Lcom/reandroid/arsc/value/ResConfig$Flag;->valueOf([Lcom/reandroid/arsc/value/ResConfig$Flag;Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$Flag;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/value/ResConfig$Keyboard;

    return-object p0
.end method
