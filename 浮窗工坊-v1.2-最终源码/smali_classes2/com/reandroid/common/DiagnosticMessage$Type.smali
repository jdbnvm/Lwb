.class public final enum Lcom/reandroid/common/DiagnosticMessage$Type;
.super Ljava/lang/Enum;
.source "DiagnosticMessage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/common/DiagnosticMessage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Type"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/reandroid/common/DiagnosticMessage$Type;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/reandroid/common/DiagnosticMessage$Type;

.field public static final enum DEBUG:Lcom/reandroid/common/DiagnosticMessage$Type;

.field public static final enum ERROR:Lcom/reandroid/common/DiagnosticMessage$Type;

.field public static final enum INFO:Lcom/reandroid/common/DiagnosticMessage$Type;

.field public static final enum VERBOSE:Lcom/reandroid/common/DiagnosticMessage$Type;

.field public static final enum WARN:Lcom/reandroid/common/DiagnosticMessage$Type;


# instance fields
.field simpleName:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 8

    .line 85
    new-instance v0, Lcom/reandroid/common/DiagnosticMessage$Type;

    const/4 v1, 0x0

    const-string v2, "I"

    const-string v3, "INFO"

    invoke-direct {v0, v3, v1, v2}, Lcom/reandroid/common/DiagnosticMessage$Type;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/reandroid/common/DiagnosticMessage$Type;->INFO:Lcom/reandroid/common/DiagnosticMessage$Type;

    .line 86
    new-instance v1, Lcom/reandroid/common/DiagnosticMessage$Type;

    const/4 v2, 0x1

    const-string v3, "W"

    const-string v4, "WARN"

    invoke-direct {v1, v4, v2, v3}, Lcom/reandroid/common/DiagnosticMessage$Type;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v1, Lcom/reandroid/common/DiagnosticMessage$Type;->WARN:Lcom/reandroid/common/DiagnosticMessage$Type;

    .line 87
    new-instance v2, Lcom/reandroid/common/DiagnosticMessage$Type;

    const/4 v3, 0x2

    const-string v4, "E"

    const-string v5, "ERROR"

    invoke-direct {v2, v5, v3, v4}, Lcom/reandroid/common/DiagnosticMessage$Type;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v2, Lcom/reandroid/common/DiagnosticMessage$Type;->ERROR:Lcom/reandroid/common/DiagnosticMessage$Type;

    .line 88
    new-instance v3, Lcom/reandroid/common/DiagnosticMessage$Type;

    const/4 v4, 0x3

    const-string v5, "V"

    const-string v6, "VERBOSE"

    invoke-direct {v3, v6, v4, v5}, Lcom/reandroid/common/DiagnosticMessage$Type;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v3, Lcom/reandroid/common/DiagnosticMessage$Type;->VERBOSE:Lcom/reandroid/common/DiagnosticMessage$Type;

    .line 89
    new-instance v4, Lcom/reandroid/common/DiagnosticMessage$Type;

    const/4 v5, 0x4

    const-string v6, "D"

    const-string v7, "DEBUG"

    invoke-direct {v4, v7, v5, v6}, Lcom/reandroid/common/DiagnosticMessage$Type;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v4, Lcom/reandroid/common/DiagnosticMessage$Type;->DEBUG:Lcom/reandroid/common/DiagnosticMessage$Type;

    .line 83
    filled-new-array {v0, v1, v2, v3, v4}, [Lcom/reandroid/common/DiagnosticMessage$Type;

    move-result-object v0

    sput-object v0, Lcom/reandroid/common/DiagnosticMessage$Type;->$VALUES:[Lcom/reandroid/common/DiagnosticMessage$Type;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 93
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 94
    iput-object p3, p0, Lcom/reandroid/common/DiagnosticMessage$Type;->simpleName:Ljava/lang/String;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/reandroid/common/DiagnosticMessage$Type;
    .locals 1

    .line 83
    const-class v0, Lcom/reandroid/common/DiagnosticMessage$Type;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/reandroid/common/DiagnosticMessage$Type;

    return-object p0
.end method

.method public static values()[Lcom/reandroid/common/DiagnosticMessage$Type;
    .locals 1

    .line 83
    sget-object v0, Lcom/reandroid/common/DiagnosticMessage$Type;->$VALUES:[Lcom/reandroid/common/DiagnosticMessage$Type;

    invoke-virtual {v0}, [Lcom/reandroid/common/DiagnosticMessage$Type;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/reandroid/common/DiagnosticMessage$Type;

    return-object v0
.end method


# virtual methods
.method public getName()Ljava/lang/String;
    .locals 0

    .line 97
    iget-object p0, p0, Lcom/reandroid/common/DiagnosticMessage$Type;->simpleName:Ljava/lang/String;

    return-object p0
.end method
