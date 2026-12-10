.class Lcom/reandroid/dex/sections/MapList$DataStartReference;
.super Ljava/lang/Object;
.source "MapList.java"

# interfaces
.implements Lcom/reandroid/arsc/item/IntegerReference;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/dex/sections/MapList;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "DataStartReference"
.end annotation


# instance fields
.field private final mapList:Lcom/reandroid/dex/sections/MapList;


# direct methods
.method private constructor <init>(Lcom/reandroid/dex/sections/MapList;)V
    .locals 0

    .line 211
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 212
    iput-object p1, p0, Lcom/reandroid/dex/sections/MapList$DataStartReference;->mapList:Lcom/reandroid/dex/sections/MapList;

    return-void
.end method

.method synthetic constructor <init>(Lcom/reandroid/dex/sections/MapList;Lcom/reandroid/dex/sections/MapList$1;)V
    .locals 0

    .line 207
    invoke-direct {p0, p1}, Lcom/reandroid/dex/sections/MapList$DataStartReference;-><init>(Lcom/reandroid/dex/sections/MapList;)V

    return-void
.end method


# virtual methods
.method public get()I
    .locals 2

    .line 217
    iget-object p0, p0, Lcom/reandroid/dex/sections/MapList$DataStartReference;->mapList:Lcom/reandroid/dex/sections/MapList;

    .line 218
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/MapList;->hasMultiLayoutVersion()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 221
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/MapList;->getDataStartItem()Lcom/reandroid/dex/sections/MapItem;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 223
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/MapItem;->getOffset()Lcom/reandroid/dex/base/ParallelReference;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/base/ParallelReference;->get()I

    move-result p0

    return p0

    :cond_1
    return v1
.end method

.method public set(I)V
    .locals 0

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 233
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/MapList$DataStartReference;->get()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
