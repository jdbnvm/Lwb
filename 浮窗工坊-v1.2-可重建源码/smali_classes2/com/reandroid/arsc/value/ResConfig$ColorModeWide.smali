.class public final Lcom/reandroid/arsc/value/ResConfig$ColorModeWide;
.super Lcom/reandroid/arsc/value/ResConfig$Flag;
.source "ResConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/arsc/value/ResConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ColorModeWide"
.end annotation


# static fields
.field public static final MASK:I = 0x3

.field public static final NOWIDECG:Lcom/reandroid/arsc/value/ResConfig$ColorModeWide;

.field public static final VALUES:[Lcom/reandroid/arsc/value/ResConfig$ColorModeWide;

.field public static final WIDECG:Lcom/reandroid/arsc/value/ResConfig$ColorModeWide;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 1162
    new-instance v0, Lcom/reandroid/arsc/value/ResConfig$ColorModeWide;

    const-string v1, "nowidecg"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/reandroid/arsc/value/ResConfig$ColorModeWide;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/reandroid/arsc/value/ResConfig$ColorModeWide;->NOWIDECG:Lcom/reandroid/arsc/value/ResConfig$ColorModeWide;

    .line 1163
    new-instance v1, Lcom/reandroid/arsc/value/ResConfig$ColorModeWide;

    const-string v2, "widecg"

    const/4 v3, 0x2

    invoke-direct {v1, v2, v3}, Lcom/reandroid/arsc/value/ResConfig$ColorModeWide;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/reandroid/arsc/value/ResConfig$ColorModeWide;->WIDECG:Lcom/reandroid/arsc/value/ResConfig$ColorModeWide;

    .line 1164
    filled-new-array {v0, v1}, [Lcom/reandroid/arsc/value/ResConfig$ColorModeWide;

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/value/ResConfig$ColorModeWide;->VALUES:[Lcom/reandroid/arsc/value/ResConfig$ColorModeWide;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .line 1169
    invoke-direct {p0, p1, p2}, Lcom/reandroid/arsc/value/ResConfig$Flag;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static fromQualifiers(Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$ColorModeWide;
    .locals 1

    .line 1178
    sget-object v0, Lcom/reandroid/arsc/value/ResConfig$ColorModeWide;->VALUES:[Lcom/reandroid/arsc/value/ResConfig$ColorModeWide;

    invoke-static {v0, p0}, Lcom/reandroid/arsc/value/ResConfig$Flag;->fromQualifiers([Lcom/reandroid/arsc/value/ResConfig$Flag;Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$Flag;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/value/ResConfig$ColorModeWide;

    return-object p0
.end method

.method public static fromQualifiers([Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$ColorModeWide;
    .locals 1

    .line 1181
    sget-object v0, Lcom/reandroid/arsc/value/ResConfig$ColorModeWide;->VALUES:[Lcom/reandroid/arsc/value/ResConfig$ColorModeWide;

    invoke-static {v0, p0}, Lcom/reandroid/arsc/value/ResConfig$Flag;->fromQualifiers([Lcom/reandroid/arsc/value/ResConfig$Flag;[Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$Flag;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/value/ResConfig$ColorModeWide;

    return-object p0
.end method

.method public static update(Lcom/reandroid/arsc/value/ResConfig$ColorModeWide;I)I
    .locals 1

    const/4 v0, 0x3

    .line 1184
    invoke-static {v0, p0, p1}, Lcom/reandroid/arsc/value/ResConfig$Flag;->update(ILcom/reandroid/arsc/value/ResConfig$Flag;I)I

    move-result p0

    return p0
.end method

.method public static valueOf(I)Lcom/reandroid/arsc/value/ResConfig$ColorModeWide;
    .locals 2

    .line 1172
    sget-object v0, Lcom/reandroid/arsc/value/ResConfig$ColorModeWide;->VALUES:[Lcom/reandroid/arsc/value/ResConfig$ColorModeWide;

    const/4 v1, 0x3

    invoke-static {v0, v1, p0}, Lcom/reandroid/arsc/value/ResConfig$Flag;->valueOf([Lcom/reandroid/arsc/value/ResConfig$Flag;II)Lcom/reandroid/arsc/value/ResConfig$Flag;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/value/ResConfig$ColorModeWide;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$ColorModeWide;
    .locals 1

    .line 1175
    sget-object v0, Lcom/reandroid/arsc/value/ResConfig$ColorModeWide;->VALUES:[Lcom/reandroid/arsc/value/ResConfig$ColorModeWide;

    invoke-static {v0, p0}, Lcom/reandroid/arsc/value/ResConfig$Flag;->valueOf([Lcom/reandroid/arsc/value/ResConfig$Flag;Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$Flag;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/value/ResConfig$ColorModeWide;

    return-object p0
.end method
