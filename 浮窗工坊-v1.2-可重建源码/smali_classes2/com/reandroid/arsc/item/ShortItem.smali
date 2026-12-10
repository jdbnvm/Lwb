.class public Lcom/reandroid/arsc/item/ShortItem;
.super Lcom/reandroid/arsc/item/BlockItem;
.source "ShortItem.java"

# interfaces
.implements Lcom/reandroid/arsc/item/IntegerReference;
.implements Lcom/reandroid/arsc/base/DirectStreamReader;


# static fields
.field public static final CREATOR:Lcom/reandroid/arsc/base/Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/arsc/base/Creator<",
            "Lcom/reandroid/arsc/item/ShortItem;",
            ">;"
        }
    .end annotation
.end field

.field public static final CREATOR_BIG_ENDIAN:Lcom/reandroid/arsc/base/Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/arsc/base/Creator<",
            "Lcom/reandroid/arsc/item/ShortItem;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final bigEndian:Z

.field private mCache:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 85
    new-instance v0, Lcom/reandroid/arsc/item/ShortItem$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/reandroid/arsc/item/ShortItem$$ExternalSyntheticLambda0;-><init>()V

    sput-object v0, Lcom/reandroid/arsc/item/ShortItem;->CREATOR:Lcom/reandroid/arsc/base/Creator;

    .line 87
    new-instance v0, Lcom/reandroid/arsc/item/ShortItem$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/reandroid/arsc/item/ShortItem$$ExternalSyntheticLambda1;-><init>()V

    sput-object v0, Lcom/reandroid/arsc/item/ShortItem;->CREATOR_BIG_ENDIAN:Lcom/reandroid/arsc/base/Creator;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    .line 32
    invoke-direct {p0, v0}, Lcom/reandroid/arsc/item/ShortItem;-><init>(Z)V

    return-void
.end method

.method public constructor <init>(S)V
    .locals 1

    const/4 v0, 0x0

    .line 35
    invoke-direct {p0, v0}, Lcom/reandroid/arsc/item/ShortItem;-><init>(Z)V

    .line 36
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/ShortItem;->set(S)V

    return-void
.end method

.method public constructor <init>(Z)V
    .locals 1

    const/4 v0, 0x2

    .line 28
    invoke-direct {p0, v0}, Lcom/reandroid/arsc/item/BlockItem;-><init>(I)V

    .line 29
    iput-boolean p1, p0, Lcom/reandroid/arsc/item/ShortItem;->bigEndian:Z

    return-void
.end method

.method static synthetic lambda$static$0()Lcom/reandroid/arsc/item/ShortItem;
    .locals 2

    .line 85
    new-instance v0, Lcom/reandroid/arsc/item/ShortItem;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/reandroid/arsc/item/ShortItem;-><init>(Z)V

    return-object v0
.end method

.method static synthetic lambda$static$1()Lcom/reandroid/arsc/item/ShortItem;
    .locals 2

    .line 87
    new-instance v0, Lcom/reandroid/arsc/item/ShortItem;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lcom/reandroid/arsc/item/ShortItem;-><init>(Z)V

    return-object v0
.end method


# virtual methods
.method public get()I
    .locals 0

    .line 54
    iget p0, p0, Lcom/reandroid/arsc/item/ShortItem;->mCache:I

    return p0
.end method

.method public getShort()S
    .locals 0

    .line 63
    iget p0, p0, Lcom/reandroid/arsc/item/ShortItem;->mCache:I

    int-to-short p0, p0

    return p0
.end method

.method protected onBytesChanged()V
    .locals 3

    .line 71
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ShortItem;->getBytesInternal()[B

    move-result-object v0

    .line 72
    iget-boolean v1, p0, Lcom/reandroid/arsc/item/ShortItem;->bigEndian:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 73
    invoke-static {v0, v2}, Lcom/reandroid/arsc/item/ShortItem;->getBigEndianShort([BI)I

    move-result v0

    goto :goto_0

    .line 75
    :cond_0
    invoke-static {v0, v2}, Lcom/reandroid/arsc/item/ShortItem;->getShortUnsigned([BI)I

    move-result v0

    .line 77
    :goto_0
    iput v0, p0, Lcom/reandroid/arsc/item/ShortItem;->mCache:I

    return-void
.end method

.method public set(I)V
    .locals 2

    .line 41
    iget v0, p0, Lcom/reandroid/arsc/item/ShortItem;->mCache:I

    if-ne p1, v0, :cond_0

    return-void

    .line 44
    :cond_0
    iput p1, p0, Lcom/reandroid/arsc/item/ShortItem;->mCache:I

    .line 45
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ShortItem;->getBytesInternal()[B

    move-result-object v0

    .line 46
    iget-boolean p0, p0, Lcom/reandroid/arsc/item/ShortItem;->bigEndian:Z

    const/4 v1, 0x0

    if-eqz p0, :cond_1

    .line 47
    invoke-static {v0, v1, p1}, Lcom/reandroid/arsc/item/ShortItem;->putBigEndianShort([BII)V

    return-void

    .line 49
    :cond_1
    invoke-static {v0, v1, p1}, Lcom/reandroid/arsc/item/ShortItem;->putShort([BII)V

    return-void
.end method

.method public set(S)V
    .locals 1

    const v0, 0xffff

    and-int/2addr p1, v0

    .line 57
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/ShortItem;->set(I)V

    return-void
.end method

.method public toHex()Ljava/lang/String;
    .locals 0

    .line 66
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ShortItem;->getShort()S

    move-result p0

    invoke-static {p0}, Lcom/reandroid/utils/HexUtil;->toHex4(S)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 82
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ShortItem;->get()I

    move-result p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public unsignedInt()I
    .locals 0

    .line 60
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ShortItem;->get()I

    move-result p0

    return p0
.end method
