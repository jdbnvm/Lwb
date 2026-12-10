.class public Lcom/reandroid/arsc/item/LongItem;
.super Lcom/reandroid/arsc/item/BlockItem;
.source "LongItem.java"

# interfaces
.implements Lcom/reandroid/arsc/item/LongReference;
.implements Lcom/reandroid/arsc/base/DirectStreamReader;


# static fields
.field public static final CREATOR:Lcom/reandroid/arsc/base/Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/arsc/base/Creator<",
            "Lcom/reandroid/arsc/item/LongItem;",
            ">;"
        }
    .end annotation
.end field

.field public static final CREATOR_BIG_ENDIAN:Lcom/reandroid/arsc/base/Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/arsc/base/Creator<",
            "Lcom/reandroid/arsc/item/LongItem;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final bigEndian:Z

.field private mCache:J


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 81
    new-instance v0, Lcom/reandroid/arsc/item/LongItem$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/reandroid/arsc/item/LongItem$$ExternalSyntheticLambda0;-><init>()V

    sput-object v0, Lcom/reandroid/arsc/item/LongItem;->CREATOR:Lcom/reandroid/arsc/base/Creator;

    .line 83
    new-instance v0, Lcom/reandroid/arsc/item/LongItem$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/reandroid/arsc/item/LongItem$$ExternalSyntheticLambda1;-><init>()V

    sput-object v0, Lcom/reandroid/arsc/item/LongItem;->CREATOR_BIG_ENDIAN:Lcom/reandroid/arsc/base/Creator;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    .line 32
    invoke-direct {p0, v0}, Lcom/reandroid/arsc/item/LongItem;-><init>(Z)V

    return-void
.end method

.method public constructor <init>(Z)V
    .locals 1

    const/16 v0, 0x8

    .line 28
    invoke-direct {p0, v0}, Lcom/reandroid/arsc/item/BlockItem;-><init>(I)V

    .line 29
    iput-boolean p1, p0, Lcom/reandroid/arsc/item/LongItem;->bigEndian:Z

    return-void
.end method

.method static synthetic lambda$static$0()Lcom/reandroid/arsc/item/LongItem;
    .locals 2

    .line 81
    new-instance v0, Lcom/reandroid/arsc/item/LongItem;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/reandroid/arsc/item/LongItem;-><init>(Z)V

    return-object v0
.end method

.method static synthetic lambda$static$1()Lcom/reandroid/arsc/item/LongItem;
    .locals 2

    .line 83
    new-instance v0, Lcom/reandroid/arsc/item/LongItem;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lcom/reandroid/arsc/item/LongItem;-><init>(Z)V

    return-object v0
.end method


# virtual methods
.method public get()I
    .locals 2

    .line 54
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/LongItem;->getLong()J

    move-result-wide v0

    long-to-int p0, v0

    return p0
.end method

.method public getLong()J
    .locals 2

    .line 50
    iget-wide v0, p0, Lcom/reandroid/arsc/item/LongItem;->mCache:J

    return-wide v0
.end method

.method protected onBytesChanged()V
    .locals 3

    .line 67
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/LongItem;->getBytesInternal()[B

    move-result-object v0

    .line 68
    iget-boolean v1, p0, Lcom/reandroid/arsc/item/LongItem;->bigEndian:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 69
    invoke-static {v0, v2}, Lcom/reandroid/arsc/item/LongItem;->getBigEndianLong([BI)J

    move-result-wide v0

    goto :goto_0

    .line 71
    :cond_0
    invoke-static {v0, v2}, Lcom/reandroid/arsc/item/LongItem;->getLong([BI)J

    move-result-wide v0

    .line 73
    :goto_0
    iput-wide v0, p0, Lcom/reandroid/arsc/item/LongItem;->mCache:J

    return-void
.end method

.method public set(I)V
    .locals 4

    int-to-long v0, p1

    const-wide v2, 0xffffffffL

    and-long/2addr v0, v2

    .line 58
    invoke-virtual {p0, v0, v1}, Lcom/reandroid/arsc/item/LongItem;->set(J)V

    return-void
.end method

.method public set(J)V
    .locals 2

    .line 37
    iget-wide v0, p0, Lcom/reandroid/arsc/item/LongItem;->mCache:J

    cmp-long v0, p1, v0

    if-nez v0, :cond_0

    return-void

    .line 40
    :cond_0
    iput-wide p1, p0, Lcom/reandroid/arsc/item/LongItem;->mCache:J

    .line 41
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/LongItem;->getBytesInternal()[B

    move-result-object v0

    .line 42
    iget-boolean p0, p0, Lcom/reandroid/arsc/item/LongItem;->bigEndian:Z

    const/4 v1, 0x0

    if-eqz p0, :cond_1

    .line 43
    invoke-static {v0, v1, p1, p2}, Lcom/reandroid/arsc/item/LongItem;->putBigEndianLong([BIJ)V

    return-void

    .line 45
    :cond_1
    invoke-static {v0, v1, p1, p2}, Lcom/reandroid/arsc/item/LongItem;->putLong([BIJ)V

    return-void
.end method

.method public toHex()Ljava/lang/String;
    .locals 2

    .line 61
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/LongItem;->getLong()J

    move-result-wide v0

    const/16 p0, 0x10

    invoke-static {v0, v1, p0}, Lcom/reandroid/utils/HexUtil;->toHex(JI)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 78
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/LongItem;->getLong()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
