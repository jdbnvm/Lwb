.class Lcom/reandroid/dex/sections/MapList$FileSizeReference;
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
    name = "FileSizeReference"
.end annotation


# instance fields
.field private final mapList:Lcom/reandroid/dex/sections/MapList;


# direct methods
.method private constructor <init>(Lcom/reandroid/dex/sections/MapList;)V
    .locals 0

    .line 271
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 272
    iput-object p1, p0, Lcom/reandroid/dex/sections/MapList$FileSizeReference;->mapList:Lcom/reandroid/dex/sections/MapList;

    return-void
.end method

.method synthetic constructor <init>(Lcom/reandroid/dex/sections/MapList;Lcom/reandroid/dex/sections/MapList$1;)V
    .locals 0

    .line 267
    invoke-direct {p0, p1}, Lcom/reandroid/dex/sections/MapList$FileSizeReference;-><init>(Lcom/reandroid/dex/sections/MapList;)V

    return-void
.end method

.method private getHeaderBaseOffset()I
    .locals 0

    .line 282
    iget-object p0, p0, Lcom/reandroid/dex/sections/MapList$FileSizeReference;->mapList:Lcom/reandroid/dex/sections/MapList;

    invoke-virtual {p0}, Lcom/reandroid/dex/sections/MapList;->getSectionList()Lcom/reandroid/dex/sections/SectionList;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 284
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/SectionList;->getHeader()Lcom/reandroid/dex/header/DexHeader;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/header/DexHeader;->getOffsetReference()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object p0

    invoke-interface {p0}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public get()I
    .locals 2

    .line 276
    iget-object v0, p0, Lcom/reandroid/dex/sections/MapList$FileSizeReference;->mapList:Lcom/reandroid/dex/sections/MapList;

    invoke-virtual {v0}, Lcom/reandroid/dex/sections/MapList;->getOffset()I

    move-result v0

    iget-object v1, p0, Lcom/reandroid/dex/sections/MapList$FileSizeReference;->mapList:Lcom/reandroid/dex/sections/MapList;

    invoke-virtual {v1}, Lcom/reandroid/dex/sections/MapList;->countBytes()I

    move-result v1

    add-int/2addr v0, v1

    invoke-direct {p0}, Lcom/reandroid/dex/sections/MapList$FileSizeReference;->getHeaderBaseOffset()I

    move-result p0

    sub-int/2addr v0, p0

    return v0
.end method

.method public set(I)V
    .locals 0

    return-void
.end method
