.class public final Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutLong;
.super Lcom/reandroid/arsc/value/ResConfig$Flag;
.source "ResConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/arsc/value/ResConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ScreenLayoutLong"
.end annotation


# static fields
.field public static final LONG:Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutLong;

.field public static final MASK:I = 0x30

.field public static final NOTLONG:Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutLong;

.field public static final VALUES:[Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutLong;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 1081
    new-instance v0, Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutLong;

    const-string v1, "notlong"

    const/16 v2, 0x10

    invoke-direct {v0, v1, v2}, Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutLong;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutLong;->NOTLONG:Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutLong;

    .line 1082
    new-instance v1, Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutLong;

    const-string v2, "long"

    const/16 v3, 0x20

    invoke-direct {v1, v2, v3}, Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutLong;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutLong;->LONG:Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutLong;

    .line 1083
    filled-new-array {v0, v1}, [Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutLong;

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutLong;->VALUES:[Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutLong;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .line 1088
    invoke-direct {p0, p1, p2}, Lcom/reandroid/arsc/value/ResConfig$Flag;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static fromQualifiers(Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutLong;
    .locals 1

    .line 1097
    sget-object v0, Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutLong;->VALUES:[Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutLong;

    invoke-static {v0, p0}, Lcom/reandroid/arsc/value/ResConfig$Flag;->fromQualifiers([Lcom/reandroid/arsc/value/ResConfig$Flag;Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$Flag;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutLong;

    return-object p0
.end method

.method public static fromQualifiers([Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutLong;
    .locals 1

    .line 1100
    sget-object v0, Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutLong;->VALUES:[Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutLong;

    invoke-static {v0, p0}, Lcom/reandroid/arsc/value/ResConfig$Flag;->fromQualifiers([Lcom/reandroid/arsc/value/ResConfig$Flag;[Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$Flag;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutLong;

    return-object p0
.end method

.method public static update(Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutLong;I)I
    .locals 1

    const/16 v0, 0x30

    .line 1103
    invoke-static {v0, p0, p1}, Lcom/reandroid/arsc/value/ResConfig$Flag;->update(ILcom/reandroid/arsc/value/ResConfig$Flag;I)I

    move-result p0

    return p0
.end method

.method public static valueOf(I)Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutLong;
    .locals 2

    .line 1091
    sget-object v0, Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutLong;->VALUES:[Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutLong;

    const/16 v1, 0x30

    invoke-static {v0, v1, p0}, Lcom/reandroid/arsc/value/ResConfig$Flag;->valueOf([Lcom/reandroid/arsc/value/ResConfig$Flag;II)Lcom/reandroid/arsc/value/ResConfig$Flag;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutLong;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutLong;
    .locals 1

    .line 1094
    sget-object v0, Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutLong;->VALUES:[Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutLong;

    invoke-static {v0, p0}, Lcom/reandroid/arsc/value/ResConfig$Flag;->valueOf([Lcom/reandroid/arsc/value/ResConfig$Flag;Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$Flag;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutLong;

    return-object p0
.end method
