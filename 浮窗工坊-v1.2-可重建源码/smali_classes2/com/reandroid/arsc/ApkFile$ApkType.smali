.class public final enum Lcom/reandroid/arsc/ApkFile$ApkType;
.super Ljava/lang/Enum;
.source "ApkFile.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/arsc/ApkFile;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "ApkType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/reandroid/arsc/ApkFile$ApkType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/reandroid/arsc/ApkFile$ApkType;

.field public static final enum BASE:Lcom/reandroid/arsc/ApkFile$ApkType;

.field public static final enum CORE:Lcom/reandroid/arsc/ApkFile$ApkType;

.field public static final enum SPLIT:Lcom/reandroid/arsc/ApkFile$ApkType;

.field public static final enum UNKNOWN:Lcom/reandroid/arsc/ApkFile$ApkType;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 50
    new-instance v0, Lcom/reandroid/arsc/ApkFile$ApkType;

    const-string v1, "BASE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/reandroid/arsc/ApkFile$ApkType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/reandroid/arsc/ApkFile$ApkType;->BASE:Lcom/reandroid/arsc/ApkFile$ApkType;

    .line 51
    new-instance v1, Lcom/reandroid/arsc/ApkFile$ApkType;

    const-string v2, "SPLIT"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Lcom/reandroid/arsc/ApkFile$ApkType;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/reandroid/arsc/ApkFile$ApkType;->SPLIT:Lcom/reandroid/arsc/ApkFile$ApkType;

    .line 52
    new-instance v2, Lcom/reandroid/arsc/ApkFile$ApkType;

    const-string v3, "CORE"

    const/4 v4, 0x2

    invoke-direct {v2, v3, v4}, Lcom/reandroid/arsc/ApkFile$ApkType;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lcom/reandroid/arsc/ApkFile$ApkType;->CORE:Lcom/reandroid/arsc/ApkFile$ApkType;

    .line 53
    new-instance v3, Lcom/reandroid/arsc/ApkFile$ApkType;

    const-string v4, "UNKNOWN"

    const/4 v5, 0x3

    invoke-direct {v3, v4, v5}, Lcom/reandroid/arsc/ApkFile$ApkType;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcom/reandroid/arsc/ApkFile$ApkType;->UNKNOWN:Lcom/reandroid/arsc/ApkFile$ApkType;

    .line 49
    filled-new-array {v0, v1, v2, v3}, [Lcom/reandroid/arsc/ApkFile$ApkType;

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/ApkFile$ApkType;->$VALUES:[Lcom/reandroid/arsc/ApkFile$ApkType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 49
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/reandroid/arsc/ApkFile$ApkType;
    .locals 1

    .line 49
    const-class v0, Lcom/reandroid/arsc/ApkFile$ApkType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/ApkFile$ApkType;

    return-object p0
.end method

.method public static values()[Lcom/reandroid/arsc/ApkFile$ApkType;
    .locals 1

    .line 49
    sget-object v0, Lcom/reandroid/arsc/ApkFile$ApkType;->$VALUES:[Lcom/reandroid/arsc/ApkFile$ApkType;

    invoke-virtual {v0}, [Lcom/reandroid/arsc/ApkFile$ApkType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/reandroid/arsc/ApkFile$ApkType;

    return-object v0
.end method
