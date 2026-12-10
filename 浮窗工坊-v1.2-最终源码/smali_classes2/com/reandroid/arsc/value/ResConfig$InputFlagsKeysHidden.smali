.class public final Lcom/reandroid/arsc/value/ResConfig$InputFlagsKeysHidden;
.super Lcom/reandroid/arsc/value/ResConfig$Flag;
.source "ResConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/arsc/value/ResConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "InputFlagsKeysHidden"
.end annotation


# static fields
.field public static final KEYSEXPOSED:Lcom/reandroid/arsc/value/ResConfig$InputFlagsKeysHidden;

.field public static final KEYSHIDDEN:Lcom/reandroid/arsc/value/ResConfig$InputFlagsKeysHidden;

.field public static final KEYSSOFT:Lcom/reandroid/arsc/value/ResConfig$InputFlagsKeysHidden;

.field public static final MASK:I = 0x3

.field public static final VALUES:[Lcom/reandroid/arsc/value/ResConfig$InputFlagsKeysHidden;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 885
    new-instance v0, Lcom/reandroid/arsc/value/ResConfig$InputFlagsKeysHidden;

    const-string v1, "keysexposed"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/reandroid/arsc/value/ResConfig$InputFlagsKeysHidden;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/reandroid/arsc/value/ResConfig$InputFlagsKeysHidden;->KEYSEXPOSED:Lcom/reandroid/arsc/value/ResConfig$InputFlagsKeysHidden;

    .line 886
    new-instance v1, Lcom/reandroid/arsc/value/ResConfig$InputFlagsKeysHidden;

    const-string v2, "keyshidden"

    const/4 v3, 0x2

    invoke-direct {v1, v2, v3}, Lcom/reandroid/arsc/value/ResConfig$InputFlagsKeysHidden;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/reandroid/arsc/value/ResConfig$InputFlagsKeysHidden;->KEYSHIDDEN:Lcom/reandroid/arsc/value/ResConfig$InputFlagsKeysHidden;

    .line 887
    new-instance v2, Lcom/reandroid/arsc/value/ResConfig$InputFlagsKeysHidden;

    const-string v3, "keyssoft"

    const/4 v4, 0x3

    invoke-direct {v2, v3, v4}, Lcom/reandroid/arsc/value/ResConfig$InputFlagsKeysHidden;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lcom/reandroid/arsc/value/ResConfig$InputFlagsKeysHidden;->KEYSSOFT:Lcom/reandroid/arsc/value/ResConfig$InputFlagsKeysHidden;

    .line 888
    filled-new-array {v0, v1, v2}, [Lcom/reandroid/arsc/value/ResConfig$InputFlagsKeysHidden;

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/value/ResConfig$InputFlagsKeysHidden;->VALUES:[Lcom/reandroid/arsc/value/ResConfig$InputFlagsKeysHidden;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .line 894
    invoke-direct {p0, p1, p2}, Lcom/reandroid/arsc/value/ResConfig$Flag;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static fromQualifiers(Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$InputFlagsKeysHidden;
    .locals 1

    .line 903
    sget-object v0, Lcom/reandroid/arsc/value/ResConfig$InputFlagsKeysHidden;->VALUES:[Lcom/reandroid/arsc/value/ResConfig$InputFlagsKeysHidden;

    invoke-static {v0, p0}, Lcom/reandroid/arsc/value/ResConfig$Flag;->fromQualifiers([Lcom/reandroid/arsc/value/ResConfig$Flag;Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$Flag;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/value/ResConfig$InputFlagsKeysHidden;

    return-object p0
.end method

.method public static fromQualifiers([Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$InputFlagsKeysHidden;
    .locals 1

    .line 906
    sget-object v0, Lcom/reandroid/arsc/value/ResConfig$InputFlagsKeysHidden;->VALUES:[Lcom/reandroid/arsc/value/ResConfig$InputFlagsKeysHidden;

    invoke-static {v0, p0}, Lcom/reandroid/arsc/value/ResConfig$Flag;->fromQualifiers([Lcom/reandroid/arsc/value/ResConfig$Flag;[Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$Flag;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/value/ResConfig$InputFlagsKeysHidden;

    return-object p0
.end method

.method public static update(Lcom/reandroid/arsc/value/ResConfig$InputFlagsKeysHidden;I)I
    .locals 1

    const/4 v0, 0x3

    .line 909
    invoke-static {v0, p0, p1}, Lcom/reandroid/arsc/value/ResConfig$Flag;->update(ILcom/reandroid/arsc/value/ResConfig$Flag;I)I

    move-result p0

    return p0
.end method

.method public static valueOf(I)Lcom/reandroid/arsc/value/ResConfig$InputFlagsKeysHidden;
    .locals 2

    .line 897
    sget-object v0, Lcom/reandroid/arsc/value/ResConfig$InputFlagsKeysHidden;->VALUES:[Lcom/reandroid/arsc/value/ResConfig$InputFlagsKeysHidden;

    const/4 v1, 0x3

    invoke-static {v0, v1, p0}, Lcom/reandroid/arsc/value/ResConfig$Flag;->valueOf([Lcom/reandroid/arsc/value/ResConfig$Flag;II)Lcom/reandroid/arsc/value/ResConfig$Flag;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/value/ResConfig$InputFlagsKeysHidden;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$InputFlagsKeysHidden;
    .locals 1

    .line 900
    sget-object v0, Lcom/reandroid/arsc/value/ResConfig$InputFlagsKeysHidden;->VALUES:[Lcom/reandroid/arsc/value/ResConfig$InputFlagsKeysHidden;

    invoke-static {v0, p0}, Lcom/reandroid/arsc/value/ResConfig$Flag;->valueOf([Lcom/reandroid/arsc/value/ResConfig$Flag;Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$Flag;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/value/ResConfig$InputFlagsKeysHidden;

    return-object p0
.end method
