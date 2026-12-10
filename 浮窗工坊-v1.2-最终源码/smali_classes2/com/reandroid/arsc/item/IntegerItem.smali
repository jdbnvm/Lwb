.class public Lcom/reandroid/arsc/item/IntegerItem;
.super Lcom/reandroid/arsc/item/BlockItem;
.source "IntegerItem.java"

# interfaces
.implements Lcom/reandroid/arsc/item/ReferenceItem;
.implements Lcom/reandroid/arsc/base/DirectStreamReader;


# static fields
.field public static final CREATOR:Lcom/reandroid/arsc/base/Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/arsc/base/Creator<",
            "Lcom/reandroid/arsc/item/IntegerItem;",
            ">;"
        }
    .end annotation
.end field

.field public static final CREATOR_BIG_ENDIAN:Lcom/reandroid/arsc/base/Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/arsc/base/Creator<",
            "Lcom/reandroid/arsc/item/IntegerItem;",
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

    .line 84
    new-instance v0, Lcom/reandroid/arsc/item/IntegerItem$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/reandroid/arsc/item/IntegerItem$$ExternalSyntheticLambda0;-><init>()V

    sput-object v0, Lcom/reandroid/arsc/item/IntegerItem;->CREATOR:Lcom/reandroid/arsc/base/Creator;

    .line 86
    new-instance v0, Lcom/reandroid/arsc/item/IntegerItem$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/reandroid/arsc/item/IntegerItem$$ExternalSyntheticLambda1;-><init>()V

    sput-object v0, Lcom/reandroid/arsc/item/IntegerItem;->CREATOR_BIG_ENDIAN:Lcom/reandroid/arsc/base/Creator;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    .line 33
    invoke-direct {p0, v0}, Lcom/reandroid/arsc/item/IntegerItem;-><init>(Z)V

    return-void
.end method

.method public constructor <init>(I)V
    .locals 1

    const/4 v0, 0x0

    .line 36
    invoke-direct {p0, v0}, Lcom/reandroid/arsc/item/IntegerItem;-><init>(Z)V

    .line 37
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/IntegerItem;->set(I)V

    return-void
.end method

.method public constructor <init>(Z)V
    .locals 1

    const/4 v0, 0x4

    .line 29
    invoke-direct {p0, v0}, Lcom/reandroid/arsc/item/BlockItem;-><init>(I)V

    .line 30
    iput-boolean p1, p0, Lcom/reandroid/arsc/item/IntegerItem;->bigEndian:Z

    return-void
.end method

.method static synthetic lambda$static$0()Lcom/reandroid/arsc/item/IntegerItem;
    .locals 2

    .line 84
    new-instance v0, Lcom/reandroid/arsc/item/IntegerItem;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/reandroid/arsc/item/IntegerItem;-><init>(Z)V

    return-object v0
.end method

.method static synthetic lambda$static$1()Lcom/reandroid/arsc/item/IntegerItem;
    .locals 2

    .line 86
    new-instance v0, Lcom/reandroid/arsc/item/IntegerItem;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lcom/reandroid/arsc/item/IntegerItem;-><init>(Z)V

    return-object v0
.end method


# virtual methods
.method public get()I
    .locals 0

    .line 56
    iget p0, p0, Lcom/reandroid/arsc/item/IntegerItem;->mCache:I

    return p0
.end method

.method public getReferredParent(Ljava/lang/Class;)Lcom/reandroid/arsc/base/Block;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Lcom/reandroid/arsc/base/Block;",
            ">(",
            "Ljava/lang/Class<",
            "TT1;>;)TT1;"
        }
    .end annotation

    .line 60
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/IntegerItem;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/base/Block;

    return-object p0
.end method

.method protected onBytesChanged()V
    .locals 3

    .line 71
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/IntegerItem;->getBytesInternal()[B

    move-result-object v0

    .line 72
    iget-boolean v1, p0, Lcom/reandroid/arsc/item/IntegerItem;->bigEndian:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 73
    invoke-static {v0, v2}, Lcom/reandroid/arsc/item/IntegerItem;->getBigEndianInteger([BI)I

    move-result v0

    goto :goto_0

    .line 75
    :cond_0
    invoke-static {v0, v2}, Lcom/reandroid/arsc/item/IntegerItem;->getInteger([BI)I

    move-result v0

    .line 77
    :goto_0
    iput v0, p0, Lcom/reandroid/arsc/item/IntegerItem;->mCache:I

    return-void
.end method

.method public set(I)V
    .locals 2

    .line 42
    iget v0, p0, Lcom/reandroid/arsc/item/IntegerItem;->mCache:I

    if-ne p1, v0, :cond_0

    return-void

    .line 46
    :cond_0
    iput p1, p0, Lcom/reandroid/arsc/item/IntegerItem;->mCache:I

    .line 47
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/IntegerItem;->getBytesInternal()[B

    move-result-object v0

    .line 48
    iget-boolean p0, p0, Lcom/reandroid/arsc/item/IntegerItem;->bigEndian:Z

    const/4 v1, 0x0

    if-eqz p0, :cond_1

    .line 49
    invoke-static {v0, v1, p1}, Lcom/reandroid/arsc/item/IntegerItem;->putBigEndianInteger([BII)V

    return-void

    .line 51
    :cond_1
    invoke-static {v0, v1, p1}, Lcom/reandroid/arsc/item/IntegerItem;->putInteger([BII)V

    return-void
.end method

.method public toHex()Ljava/lang/String;
    .locals 0

    .line 66
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/IntegerItem;->get()I

    move-result p0

    invoke-static {p0}, Lcom/reandroid/utils/HexUtil;->toHex8(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 81
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/IntegerItem;->get()I

    move-result p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public unsignedLong()J
    .locals 4

    .line 63
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/IntegerItem;->get()I

    move-result p0

    int-to-long v0, p0

    const-wide v2, 0xffffffffL

    and-long/2addr v0, v2

    return-wide v0
.end method
