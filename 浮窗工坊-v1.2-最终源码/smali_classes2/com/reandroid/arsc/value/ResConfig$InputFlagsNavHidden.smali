.class public final Lcom/reandroid/arsc/value/ResConfig$InputFlagsNavHidden;
.super Lcom/reandroid/arsc/value/ResConfig$Flag;
.source "ResConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/arsc/value/ResConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "InputFlagsNavHidden"
.end annotation


# static fields
.field public static final MASK:I = 0xc

.field public static final NAVEXPOSED:Lcom/reandroid/arsc/value/ResConfig$InputFlagsNavHidden;

.field public static final NAVHIDDEN:Lcom/reandroid/arsc/value/ResConfig$InputFlagsNavHidden;

.field public static final VALUES:[Lcom/reandroid/arsc/value/ResConfig$InputFlagsNavHidden;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 915
    new-instance v0, Lcom/reandroid/arsc/value/ResConfig$InputFlagsNavHidden;

    const-string v1, "navexposed"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/reandroid/arsc/value/ResConfig$InputFlagsNavHidden;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/reandroid/arsc/value/ResConfig$InputFlagsNavHidden;->NAVEXPOSED:Lcom/reandroid/arsc/value/ResConfig$InputFlagsNavHidden;

    .line 916
    new-instance v1, Lcom/reandroid/arsc/value/ResConfig$InputFlagsNavHidden;

    const-string v2, "navhidden"

    const/16 v3, 0x8

    invoke-direct {v1, v2, v3}, Lcom/reandroid/arsc/value/ResConfig$InputFlagsNavHidden;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/reandroid/arsc/value/ResConfig$InputFlagsNavHidden;->NAVHIDDEN:Lcom/reandroid/arsc/value/ResConfig$InputFlagsNavHidden;

    .line 917
    filled-new-array {v0, v1}, [Lcom/reandroid/arsc/value/ResConfig$InputFlagsNavHidden;

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/value/ResConfig$InputFlagsNavHidden;->VALUES:[Lcom/reandroid/arsc/value/ResConfig$InputFlagsNavHidden;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .line 922
    invoke-direct {p0, p1, p2}, Lcom/reandroid/arsc/value/ResConfig$Flag;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static fromQualifiers(Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$InputFlagsNavHidden;
    .locals 1

    .line 931
    sget-object v0, Lcom/reandroid/arsc/value/ResConfig$InputFlagsNavHidden;->VALUES:[Lcom/reandroid/arsc/value/ResConfig$InputFlagsNavHidden;

    invoke-static {v0, p0}, Lcom/reandroid/arsc/value/ResConfig$Flag;->fromQualifiers([Lcom/reandroid/arsc/value/ResConfig$Flag;Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$Flag;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/value/ResConfig$InputFlagsNavHidden;

    return-object p0
.end method

.method public static fromQualifiers([Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$InputFlagsNavHidden;
    .locals 1

    .line 934
    sget-object v0, Lcom/reandroid/arsc/value/ResConfig$InputFlagsNavHidden;->VALUES:[Lcom/reandroid/arsc/value/ResConfig$InputFlagsNavHidden;

    invoke-static {v0, p0}, Lcom/reandroid/arsc/value/ResConfig$Flag;->fromQualifiers([Lcom/reandroid/arsc/value/ResConfig$Flag;[Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$Flag;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/value/ResConfig$InputFlagsNavHidden;

    return-object p0
.end method

.method public static update(Lcom/reandroid/arsc/value/ResConfig$InputFlagsNavHidden;I)I
    .locals 1

    const/16 v0, 0xc

    .line 937
    invoke-static {v0, p0, p1}, Lcom/reandroid/arsc/value/ResConfig$Flag;->update(ILcom/reandroid/arsc/value/ResConfig$Flag;I)I

    move-result p0

    return p0
.end method

.method public static valueOf(I)Lcom/reandroid/arsc/value/ResConfig$InputFlagsNavHidden;
    .locals 2

    .line 925
    sget-object v0, Lcom/reandroid/arsc/value/ResConfig$InputFlagsNavHidden;->VALUES:[Lcom/reandroid/arsc/value/ResConfig$InputFlagsNavHidden;

    const/16 v1, 0xc

    invoke-static {v0, v1, p0}, Lcom/reandroid/arsc/value/ResConfig$Flag;->valueOf([Lcom/reandroid/arsc/value/ResConfig$Flag;II)Lcom/reandroid/arsc/value/ResConfig$Flag;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/value/ResConfig$InputFlagsNavHidden;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$InputFlagsNavHidden;
    .locals 1

    .line 928
    sget-object v0, Lcom/reandroid/arsc/value/ResConfig$InputFlagsNavHidden;->VALUES:[Lcom/reandroid/arsc/value/ResConfig$InputFlagsNavHidden;

    invoke-static {v0, p0}, Lcom/reandroid/arsc/value/ResConfig$Flag;->valueOf([Lcom/reandroid/arsc/value/ResConfig$Flag;Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$Flag;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/value/ResConfig$InputFlagsNavHidden;

    return-object p0
.end method
