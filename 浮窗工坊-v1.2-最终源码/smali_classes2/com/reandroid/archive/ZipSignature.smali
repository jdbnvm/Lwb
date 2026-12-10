.class public final enum Lcom/reandroid/archive/ZipSignature;
.super Ljava/lang/Enum;
.source "ZipSignature.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/reandroid/archive/ZipSignature;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/reandroid/archive/ZipSignature;

.field public static final enum CENTRAL_FILE:Lcom/reandroid/archive/ZipSignature;

.field public static final enum DATA_DESCRIPTOR:Lcom/reandroid/archive/ZipSignature;

.field public static final enum END_RECORD:Lcom/reandroid/archive/ZipSignature;

.field public static final enum LOCAL_FILE:Lcom/reandroid/archive/ZipSignature;

.field private static final VALUES:[Lcom/reandroid/archive/ZipSignature;

.field public static final enum ZIP64_LOCATOR:Lcom/reandroid/archive/ZipSignature;

.field public static final enum ZIP64_RECORD:Lcom/reandroid/archive/ZipSignature;


# instance fields
.field private final value:I


# direct methods
.method static constructor <clinit>()V
    .locals 9

    .line 19
    new-instance v0, Lcom/reandroid/archive/ZipSignature;

    const/4 v1, 0x0

    const v2, 0x2014b50

    const-string v3, "CENTRAL_FILE"

    invoke-direct {v0, v3, v1, v2}, Lcom/reandroid/archive/ZipSignature;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/reandroid/archive/ZipSignature;->CENTRAL_FILE:Lcom/reandroid/archive/ZipSignature;

    .line 20
    new-instance v1, Lcom/reandroid/archive/ZipSignature;

    const/4 v2, 0x1

    const v3, 0x4034b50

    const-string v4, "LOCAL_FILE"

    invoke-direct {v1, v4, v2, v3}, Lcom/reandroid/archive/ZipSignature;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcom/reandroid/archive/ZipSignature;->LOCAL_FILE:Lcom/reandroid/archive/ZipSignature;

    .line 21
    new-instance v2, Lcom/reandroid/archive/ZipSignature;

    const/4 v3, 0x2

    const v4, 0x8074b50

    const-string v5, "DATA_DESCRIPTOR"

    invoke-direct {v2, v5, v3, v4}, Lcom/reandroid/archive/ZipSignature;-><init>(Ljava/lang/String;II)V

    sput-object v2, Lcom/reandroid/archive/ZipSignature;->DATA_DESCRIPTOR:Lcom/reandroid/archive/ZipSignature;

    .line 22
    new-instance v3, Lcom/reandroid/archive/ZipSignature;

    const/4 v4, 0x3

    const v5, 0x6064b50

    const-string v6, "ZIP64_RECORD"

    invoke-direct {v3, v6, v4, v5}, Lcom/reandroid/archive/ZipSignature;-><init>(Ljava/lang/String;II)V

    sput-object v3, Lcom/reandroid/archive/ZipSignature;->ZIP64_RECORD:Lcom/reandroid/archive/ZipSignature;

    .line 23
    new-instance v4, Lcom/reandroid/archive/ZipSignature;

    const/4 v5, 0x4

    const v6, 0x7064b50

    const-string v7, "ZIP64_LOCATOR"

    invoke-direct {v4, v7, v5, v6}, Lcom/reandroid/archive/ZipSignature;-><init>(Ljava/lang/String;II)V

    sput-object v4, Lcom/reandroid/archive/ZipSignature;->ZIP64_LOCATOR:Lcom/reandroid/archive/ZipSignature;

    .line 24
    new-instance v5, Lcom/reandroid/archive/ZipSignature;

    const/4 v6, 0x5

    const v7, 0x6054b50

    const-string v8, "END_RECORD"

    invoke-direct {v5, v8, v6, v7}, Lcom/reandroid/archive/ZipSignature;-><init>(Ljava/lang/String;II)V

    sput-object v5, Lcom/reandroid/archive/ZipSignature;->END_RECORD:Lcom/reandroid/archive/ZipSignature;

    .line 18
    filled-new-array/range {v0 .. v5}, [Lcom/reandroid/archive/ZipSignature;

    move-result-object v0

    sput-object v0, Lcom/reandroid/archive/ZipSignature;->$VALUES:[Lcom/reandroid/archive/ZipSignature;

    .line 42
    invoke-static {}, Lcom/reandroid/archive/ZipSignature;->values()[Lcom/reandroid/archive/ZipSignature;

    move-result-object v0

    sput-object v0, Lcom/reandroid/archive/ZipSignature;->VALUES:[Lcom/reandroid/archive/ZipSignature;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 28
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 29
    iput p3, p0, Lcom/reandroid/archive/ZipSignature;->value:I

    return-void
.end method

.method public static valueOf(I)Lcom/reandroid/archive/ZipSignature;
    .locals 5

    .line 35
    sget-object v0, Lcom/reandroid/archive/ZipSignature;->VALUES:[Lcom/reandroid/archive/ZipSignature;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 36
    invoke-virtual {v3}, Lcom/reandroid/archive/ZipSignature;->getValue()I

    move-result v4

    if-ne p0, v4, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/reandroid/archive/ZipSignature;
    .locals 1

    .line 18
    const-class v0, Lcom/reandroid/archive/ZipSignature;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/reandroid/archive/ZipSignature;

    return-object p0
.end method

.method public static values()[Lcom/reandroid/archive/ZipSignature;
    .locals 1

    .line 18
    sget-object v0, Lcom/reandroid/archive/ZipSignature;->$VALUES:[Lcom/reandroid/archive/ZipSignature;

    invoke-virtual {v0}, [Lcom/reandroid/archive/ZipSignature;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/reandroid/archive/ZipSignature;

    return-object v0
.end method


# virtual methods
.method public getValue()I
    .locals 0

    .line 32
    iget p0, p0, Lcom/reandroid/archive/ZipSignature;->value:I

    return p0
.end method
