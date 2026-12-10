.class public final enum Lcom/reandroid/arsc/chunk/SpecBlock$Flag;
.super Ljava/lang/Enum;
.source "SpecBlock.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/arsc/chunk/SpecBlock;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Flag"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/reandroid/arsc/chunk/SpecBlock$Flag;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/reandroid/arsc/chunk/SpecBlock$Flag;

.field public static final enum SPEC_PUBLIC:Lcom/reandroid/arsc/chunk/SpecBlock$Flag;

.field public static final enum SPEC_STAGED_API:Lcom/reandroid/arsc/chunk/SpecBlock$Flag;


# instance fields
.field private final flag:B


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 117
    new-instance v0, Lcom/reandroid/arsc/chunk/SpecBlock$Flag;

    const/4 v1, 0x0

    const/16 v2, 0x40

    const-string v3, "SPEC_PUBLIC"

    invoke-direct {v0, v3, v1, v2}, Lcom/reandroid/arsc/chunk/SpecBlock$Flag;-><init>(Ljava/lang/String;IB)V

    sput-object v0, Lcom/reandroid/arsc/chunk/SpecBlock$Flag;->SPEC_PUBLIC:Lcom/reandroid/arsc/chunk/SpecBlock$Flag;

    .line 118
    new-instance v1, Lcom/reandroid/arsc/chunk/SpecBlock$Flag;

    const/4 v2, 0x1

    const/16 v3, 0x20

    const-string v4, "SPEC_STAGED_API"

    invoke-direct {v1, v4, v2, v3}, Lcom/reandroid/arsc/chunk/SpecBlock$Flag;-><init>(Ljava/lang/String;IB)V

    sput-object v1, Lcom/reandroid/arsc/chunk/SpecBlock$Flag;->SPEC_STAGED_API:Lcom/reandroid/arsc/chunk/SpecBlock$Flag;

    .line 116
    filled-new-array {v0, v1}, [Lcom/reandroid/arsc/chunk/SpecBlock$Flag;

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/chunk/SpecBlock$Flag;->$VALUES:[Lcom/reandroid/arsc/chunk/SpecBlock$Flag;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IB)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(B)V"
        }
    .end annotation

    .line 121
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 122
    iput-byte p3, p0, Lcom/reandroid/arsc/chunk/SpecBlock$Flag;->flag:B

    return-void
.end method

.method public static isPublic(B)Z
    .locals 1

    .line 128
    sget-object v0, Lcom/reandroid/arsc/chunk/SpecBlock$Flag;->SPEC_PUBLIC:Lcom/reandroid/arsc/chunk/SpecBlock$Flag;

    iget-byte v0, v0, Lcom/reandroid/arsc/chunk/SpecBlock$Flag;->flag:B

    and-int/2addr p0, v0

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static isStagedApi(B)Z
    .locals 1

    .line 131
    sget-object v0, Lcom/reandroid/arsc/chunk/SpecBlock$Flag;->SPEC_STAGED_API:Lcom/reandroid/arsc/chunk/SpecBlock$Flag;

    iget-byte v0, v0, Lcom/reandroid/arsc/chunk/SpecBlock$Flag;->flag:B

    and-int/2addr p0, v0

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static toString(B)Ljava/lang/String;
    .locals 10

    .line 134
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    and-int/lit16 p0, p0, 0xff

    .line 138
    invoke-static {}, Lcom/reandroid/arsc/chunk/SpecBlock$Flag;->values()[Lcom/reandroid/arsc/chunk/SpecBlock$Flag;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    move v5, v4

    :goto_0
    const/16 v6, 0x7c

    if-ge v3, v2, :cond_2

    aget-object v7, v1, v3

    .line 139
    iget-byte v8, v7, Lcom/reandroid/arsc/chunk/SpecBlock$Flag;->flag:B

    and-int/lit16 v8, v8, 0xff

    and-int v9, v8, p0

    if-ne v9, v8, :cond_1

    if-eqz v5, :cond_0

    .line 144
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 146
    :cond_0
    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    or-int/2addr v4, v8

    const/4 v5, 0x1

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    if-eq v4, p0, :cond_4

    if-eqz v5, :cond_3

    .line 152
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_3
    int-to-byte p0, p0

    .line 154
    invoke-static {p0}, Lcom/reandroid/utils/HexUtil;->toHex2(B)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 156
    :cond_4
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/SpecBlock$Flag;
    .locals 1

    .line 116
    const-class v0, Lcom/reandroid/arsc/chunk/SpecBlock$Flag;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/chunk/SpecBlock$Flag;

    return-object p0
.end method

.method public static values()[Lcom/reandroid/arsc/chunk/SpecBlock$Flag;
    .locals 1

    .line 116
    sget-object v0, Lcom/reandroid/arsc/chunk/SpecBlock$Flag;->$VALUES:[Lcom/reandroid/arsc/chunk/SpecBlock$Flag;

    invoke-virtual {v0}, [Lcom/reandroid/arsc/chunk/SpecBlock$Flag;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/reandroid/arsc/chunk/SpecBlock$Flag;

    return-object v0
.end method


# virtual methods
.method public getFlag()B
    .locals 0

    .line 125
    iget-byte p0, p0, Lcom/reandroid/arsc/chunk/SpecBlock$Flag;->flag:B

    return p0
.end method
