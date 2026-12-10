.class public Lcom/reandroid/dex/dexopt/MethodEncodingType;
.super Ljava/lang/Object;
.source "MethodEncodingType.java"


# static fields
.field public static final HOT:Lcom/reandroid/dex/dexopt/MethodEncodingType;

.field public static final INLINE_CACHE_MEGAMORPHIC_ENCODING:Lcom/reandroid/dex/dexopt/MethodEncodingType;

.field public static final INLINE_CACHE_MISSING_TYPES_ENCODING:Lcom/reandroid/dex/dexopt/MethodEncodingType;

.field public static final POST_STARTUP:Lcom/reandroid/dex/dexopt/MethodEncodingType;

.field public static final STARTUP:Lcom/reandroid/dex/dexopt/MethodEncodingType;

.field private static final VALUES:[Lcom/reandroid/dex/dexopt/MethodEncodingType;


# instance fields
.field private final flag:I

.field private final name:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 30
    new-instance v0, Lcom/reandroid/dex/dexopt/MethodEncodingType;

    const/4 v1, 0x1

    const-string v2, "HOT"

    invoke-direct {v0, v1, v2}, Lcom/reandroid/dex/dexopt/MethodEncodingType;-><init>(ILjava/lang/String;)V

    sput-object v0, Lcom/reandroid/dex/dexopt/MethodEncodingType;->HOT:Lcom/reandroid/dex/dexopt/MethodEncodingType;

    .line 31
    new-instance v1, Lcom/reandroid/dex/dexopt/MethodEncodingType;

    const/4 v2, 0x2

    const-string v3, "STARTUP"

    invoke-direct {v1, v2, v3}, Lcom/reandroid/dex/dexopt/MethodEncodingType;-><init>(ILjava/lang/String;)V

    sput-object v1, Lcom/reandroid/dex/dexopt/MethodEncodingType;->STARTUP:Lcom/reandroid/dex/dexopt/MethodEncodingType;

    .line 32
    new-instance v2, Lcom/reandroid/dex/dexopt/MethodEncodingType;

    const/4 v3, 0x4

    const-string v4, "POST_STARTUP"

    invoke-direct {v2, v3, v4}, Lcom/reandroid/dex/dexopt/MethodEncodingType;-><init>(ILjava/lang/String;)V

    sput-object v2, Lcom/reandroid/dex/dexopt/MethodEncodingType;->POST_STARTUP:Lcom/reandroid/dex/dexopt/MethodEncodingType;

    .line 33
    new-instance v3, Lcom/reandroid/dex/dexopt/MethodEncodingType;

    const/16 v4, 0x40

    const-string v5, "INLINE_CACHE_MISSING_TYPES_ENCODING"

    invoke-direct {v3, v4, v5}, Lcom/reandroid/dex/dexopt/MethodEncodingType;-><init>(ILjava/lang/String;)V

    sput-object v3, Lcom/reandroid/dex/dexopt/MethodEncodingType;->INLINE_CACHE_MISSING_TYPES_ENCODING:Lcom/reandroid/dex/dexopt/MethodEncodingType;

    .line 35
    new-instance v4, Lcom/reandroid/dex/dexopt/MethodEncodingType;

    const/16 v5, 0x80

    const-string v6, "INLINE_CACHE_MEGAMORPHIC_ENCODING"

    invoke-direct {v4, v5, v6}, Lcom/reandroid/dex/dexopt/MethodEncodingType;-><init>(ILjava/lang/String;)V

    sput-object v4, Lcom/reandroid/dex/dexopt/MethodEncodingType;->INLINE_CACHE_MEGAMORPHIC_ENCODING:Lcom/reandroid/dex/dexopt/MethodEncodingType;

    .line 38
    filled-new-array {v0, v1, v2, v3, v4}, [Lcom/reandroid/dex/dexopt/MethodEncodingType;

    move-result-object v0

    sput-object v0, Lcom/reandroid/dex/dexopt/MethodEncodingType;->VALUES:[Lcom/reandroid/dex/dexopt/MethodEncodingType;

    return-void
.end method

.method private constructor <init>(ILjava/lang/String;)V
    .locals 0

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 51
    iput p1, p0, Lcom/reandroid/dex/dexopt/MethodEncodingType;->flag:I

    .line 52
    iput-object p2, p0, Lcom/reandroid/dex/dexopt/MethodEncodingType;->name:Ljava/lang/String;

    return-void
.end method

.method public static isPcMapSize(I)Z
    .locals 0

    .line 104
    invoke-static {p0}, Lcom/reandroid/dex/dexopt/MethodEncodingType;->valueOf(I)Lcom/reandroid/dex/dexopt/MethodEncodingType;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/dex/dexopt/MethodEncodingType;->isPcMapSize(Lcom/reandroid/dex/dexopt/MethodEncodingType;)Z

    move-result p0

    return p0
.end method

.method public static isPcMapSize(Lcom/reandroid/dex/dexopt/MethodEncodingType;)Z
    .locals 0

    if-eqz p0, :cond_0

    .line 108
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/MethodEncodingType;->isPcMapSize()Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public static valueOf(I)Lcom/reandroid/dex/dexopt/MethodEncodingType;
    .locals 5

    .line 86
    sget-object v0, Lcom/reandroid/dex/dexopt/MethodEncodingType;->VALUES:[Lcom/reandroid/dex/dexopt/MethodEncodingType;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 87
    iget v4, v3, Lcom/reandroid/dex/dexopt/MethodEncodingType;->flag:I

    if-ne v4, p0, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/reandroid/dex/dexopt/MethodEncodingType;
    .locals 5

    .line 95
    sget-object v0, Lcom/reandroid/dex/dexopt/MethodEncodingType;->VALUES:[Lcom/reandroid/dex/dexopt/MethodEncodingType;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 96
    iget-object v4, v3, Lcom/reandroid/dex/dexopt/MethodEncodingType;->name:Ljava/lang/String;

    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 0

    if-ne p1, p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public flag()I
    .locals 0

    .line 56
    iget p0, p0, Lcom/reandroid/dex/dexopt/MethodEncodingType;->flag:I

    return p0
.end method

.method public hashCode()I
    .locals 0

    .line 77
    iget p0, p0, Lcom/reandroid/dex/dexopt/MethodEncodingType;->flag:I

    return p0
.end method

.method public isPcMapSize()Z
    .locals 1

    .line 65
    sget-object v0, Lcom/reandroid/dex/dexopt/MethodEncodingType;->HOT:Lcom/reandroid/dex/dexopt/MethodEncodingType;

    if-eq p0, v0, :cond_0

    sget-object v0, Lcom/reandroid/dex/dexopt/MethodEncodingType;->STARTUP:Lcom/reandroid/dex/dexopt/MethodEncodingType;

    if-eq p0, v0, :cond_0

    sget-object v0, Lcom/reandroid/dex/dexopt/MethodEncodingType;->POST_STARTUP:Lcom/reandroid/dex/dexopt/MethodEncodingType;

    if-eq p0, v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public name()Ljava/lang/String;
    .locals 0

    .line 60
    iget-object p0, p0, Lcom/reandroid/dex/dexopt/MethodEncodingType;->name:Ljava/lang/String;

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 82
    iget-object p0, p0, Lcom/reandroid/dex/dexopt/MethodEncodingType;->name:Ljava/lang/String;

    return-object p0
.end method
