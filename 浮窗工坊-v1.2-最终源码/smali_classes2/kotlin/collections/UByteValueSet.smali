.class public final Lkotlin/collections/UByteValueSet;
.super Ljava/lang/Object;
.source "UByteValueSet.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u0016\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0008\u0000\u0018\u00002\u00020\u0001B\t\u0008F\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0019\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\tH\u0086\u0080\u0004\u00a2\u0006\u0004\u0008\n\u0010\u000bR\u000f\u0010\u0004\u001a\u00020\u0005X\u0082\u0084\u0008\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u000c"
    }
    d2 = {
        "Lkotlin/collections/UByteValueSet;",
        "",
        "<init>",
        "()V",
        "words",
        "",
        "add",
        "",
        "value",
        "Lkotlin/UByte;",
        "add-7apg3OU",
        "(B)Z",
        "kotlin-stdlib"
    }
    k = 0x1
    mv = {
        0x2,
        0x4,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field private final words:[J


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x4

    .line 14
    new-array v0, v0, [J

    iput-object v0, p0, Lkotlin/collections/UByteValueSet;->words:[J

    return-void
.end method


# virtual methods
.method public final add-7apg3OU(B)Z
    .locals 9

    and-int/lit16 v0, p1, 0xff

    and-int/lit8 p1, p1, 0x3f

    const-wide/16 v1, 0x1

    shl-long/2addr v1, p1

    shr-int/lit8 v0, v0, 0x6

    .line 21
    iget-object p0, p0, Lkotlin/collections/UByteValueSet;->words:[J

    aget-wide v3, p0, v0

    and-long v5, v3, v1

    const-wide/16 v7, 0x0

    cmp-long p1, v5, v7

    if-eqz p1, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    or-long/2addr v3, v1

    .line 22
    aput-wide v3, p0, v0

    const/4 p0, 0x1

    return p0
.end method
