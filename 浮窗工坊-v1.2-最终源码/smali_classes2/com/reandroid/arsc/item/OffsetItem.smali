.class public abstract Lcom/reandroid/arsc/item/OffsetItem;
.super Lcom/reandroid/arsc/item/BlockItem;
.source "OffsetItem.java"

# interfaces
.implements Lcom/reandroid/arsc/base/DirectStreamReader;
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/reandroid/arsc/item/OffsetItem$Helper;,
        Lcom/reandroid/arsc/item/OffsetItem$Sparse;,
        Lcom/reandroid/arsc/item/OffsetItem$Offset32;,
        Lcom/reandroid/arsc/item/OffsetItem$Offset16;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/arsc/item/BlockItem;",
        "Lcom/reandroid/arsc/base/DirectStreamReader;",
        "Ljava/lang/Comparable<",
        "Lcom/reandroid/arsc/item/OffsetItem;",
        ">;"
    }
.end annotation


# static fields
.field public static final CREATOR_OFFSET16:Lcom/reandroid/arsc/base/Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/arsc/base/Creator<",
            "Lcom/reandroid/arsc/item/OffsetItem;",
            ">;"
        }
    .end annotation
.end field

.field public static final CREATOR_OFFSET32:Lcom/reandroid/arsc/base/Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/arsc/base/Creator<",
            "Lcom/reandroid/arsc/item/OffsetItem;",
            ">;"
        }
    .end annotation
.end field

.field public static final CREATOR_SPARSE:Lcom/reandroid/arsc/base/Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/arsc/base/Creator<",
            "Lcom/reandroid/arsc/item/OffsetItem;",
            ">;"
        }
    .end annotation
.end field

.field public static NO_ENTRY:I

.field public static NO_ENTRY16:I


# instance fields
.field private mOffset:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, -0x1

    .line 31
    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/arsc/item/OffsetItem;->NO_ENTRY:I

    const v0, 0xffff

    .line 32
    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/arsc/item/OffsetItem;->NO_ENTRY16:I

    .line 34
    invoke-static {}, Lcom/reandroid/arsc/item/OffsetItem$Helper;->init16()Lcom/reandroid/arsc/base/Creator;

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/item/OffsetItem;->CREATOR_OFFSET16:Lcom/reandroid/arsc/base/Creator;

    .line 35
    invoke-static {}, Lcom/reandroid/arsc/item/OffsetItem$Helper;->init32()Lcom/reandroid/arsc/base/Creator;

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/item/OffsetItem;->CREATOR_OFFSET32:Lcom/reandroid/arsc/base/Creator;

    .line 36
    invoke-static {}, Lcom/reandroid/arsc/item/OffsetItem$Helper;->initSparse()Lcom/reandroid/arsc/base/Creator;

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/item/OffsetItem;->CREATOR_SPARSE:Lcom/reandroid/arsc/base/Creator;

    return-void
.end method

.method protected constructor <init>()V
    .locals 1

    const/4 v0, 0x4

    .line 44
    invoke-direct {p0, v0}, Lcom/reandroid/arsc/item/OffsetItem;-><init>(I)V

    return-void
.end method

.method protected constructor <init>(I)V
    .locals 0

    .line 41
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/item/BlockItem;-><init>(I)V

    return-void
.end method


# virtual methods
.method public compareIdx(Lcom/reandroid/arsc/item/OffsetItem;)I
    .locals 0

    if-ne p1, p0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 136
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/OffsetItem;->getIdx()I

    move-result p0

    invoke-virtual {p1}, Lcom/reandroid/arsc/item/OffsetItem;->getIdx()I

    move-result p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/CompareUtil;->compare(II)I

    move-result p0

    return p0
.end method

.method public compareOffset(Lcom/reandroid/arsc/item/OffsetItem;)I
    .locals 0

    if-ne p1, p0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 130
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/OffsetItem;->getOffset()I

    move-result p0

    invoke-virtual {p1}, Lcom/reandroid/arsc/item/OffsetItem;->getOffset()I

    move-result p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/CompareUtil;->compare(II)I

    move-result p0

    return p0
.end method

.method public compareTo(Lcom/reandroid/arsc/item/OffsetItem;)I
    .locals 0

    .line 140
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/OffsetItem;->compareIdx(Lcom/reandroid/arsc/item/OffsetItem;)I

    move-result p0

    return p0
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 28
    check-cast p1, Lcom/reandroid/arsc/item/OffsetItem;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/OffsetItem;->compareTo(Lcom/reandroid/arsc/item/OffsetItem;)I

    move-result p0

    return p0
.end method

.method public getIdx()I
    .locals 0

    .line 58
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/OffsetItem;->getIndex()I

    move-result p0

    return p0
.end method

.method public getOffset()I
    .locals 0

    .line 48
    iget p0, p0, Lcom/reandroid/arsc/item/OffsetItem;->mOffset:I

    return p0
.end method

.method public isNoEntry()Z
    .locals 1

    .line 73
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/OffsetItem;->getOffset()I

    move-result p0

    sget v0, Lcom/reandroid/arsc/item/OffsetItem;->NO_ENTRY:I

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method protected onBytesChanged()V
    .locals 1

    .line 68
    invoke-super {p0}, Lcom/reandroid/arsc/item/BlockItem;->onBytesChanged()V

    .line 69
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/OffsetItem;->readOffset()I

    move-result v0

    iput v0, p0, Lcom/reandroid/arsc/item/OffsetItem;->mOffset:I

    return-void
.end method

.method protected abstract readOffset()I
.end method

.method public readTarget(Lcom/reandroid/arsc/io/BlockReader;Lcom/reandroid/arsc/base/Block;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 86
    invoke-virtual {p0, p1, p2, v0}, Lcom/reandroid/arsc/item/OffsetItem;->readTarget(Lcom/reandroid/arsc/io/BlockReader;Lcom/reandroid/arsc/base/Block;Z)V

    return-void
.end method

.method public readTarget(Lcom/reandroid/arsc/io/BlockReader;Lcom/reandroid/arsc/base/Block;Z)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 89
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/OffsetItem;->isNoEntry()Z

    move-result v0

    .line 90
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/OffsetItem;->getOffset()I

    move-result v1

    if-nez v0, :cond_2

    .line 92
    invoke-virtual {p1}, Lcom/reandroid/arsc/io/BlockReader;->getPosition()I

    move-result v2

    invoke-virtual {p1}, Lcom/reandroid/arsc/io/BlockReader;->available()I

    move-result v3

    add-int/2addr v2, v3

    if-ltz v1, :cond_0

    if-le v1, v2, :cond_2

    :cond_0
    if-eqz p3, :cond_1

    .line 97
    sget v1, Lcom/reandroid/arsc/item/OffsetItem;->NO_ENTRY:I

    .line 98
    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/item/OffsetItem;->setOffset(I)V

    const/4 v0, 0x1

    goto :goto_0

    .line 95
    :cond_1
    new-instance p0, Ljava/io/IOException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Offset "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " is out of range "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 103
    :cond_2
    :goto_0
    invoke-virtual {p2, v0}, Lcom/reandroid/arsc/base/Block;->setNull(Z)V

    if-nez v0, :cond_3

    .line 105
    invoke-virtual {p1}, Lcom/reandroid/arsc/io/BlockReader;->getPosition()I

    move-result p3

    .line 106
    invoke-virtual {p1, v1}, Lcom/reandroid/arsc/io/BlockReader;->seek(I)V

    .line 108
    :try_start_0
    invoke-virtual {p2, p1}, Lcom/reandroid/arsc/base/Block;->readBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 112
    invoke-virtual {p1}, Lcom/reandroid/arsc/io/BlockReader;->getPosition()I

    move-result p0

    if-ge p0, p3, :cond_3

    .line 114
    invoke-virtual {p1, p3}, Lcom/reandroid/arsc/io/BlockReader;->seek(I)V

    return-void

    :catch_0
    move-exception p1

    .line 110
    new-instance p2, Ljava/io/IOException;

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "Error at:"

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/OffsetItem;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p2, p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2

    :cond_3
    return-void
.end method

.method public setIdx(I)V
    .locals 0

    return-void
.end method

.method public setOffset(I)V
    .locals 1

    .line 51
    iget v0, p0, Lcom/reandroid/arsc/item/OffsetItem;->mOffset:I

    if-eq p1, v0, :cond_0

    .line 52
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/OffsetItem;->writeOffset(I)V

    .line 53
    iput p1, p0, Lcom/reandroid/arsc/item/OffsetItem;->mOffset:I

    :cond_0
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 144
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 146
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/OffsetItem;->getIdx()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 147
    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 148
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/OffsetItem;->isNoEntry()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 149
    const-string p0, "NO_ENTRY"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 151
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/OffsetItem;->getOffset()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    :goto_0
    const/16 p0, 0x29

    .line 153
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 154
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public updateOffset(Lcom/reandroid/arsc/base/Block;I)I
    .locals 1

    .line 77
    invoke-virtual {p1}, Lcom/reandroid/arsc/base/Block;->isNull()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 78
    sget p1, Lcom/reandroid/arsc/item/OffsetItem;->NO_ENTRY:I

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/OffsetItem;->setOffset(I)V

    return p2

    .line 80
    :cond_0
    invoke-virtual {p0, p2}, Lcom/reandroid/arsc/item/OffsetItem;->setOffset(I)V

    .line 81
    invoke-virtual {p1}, Lcom/reandroid/arsc/base/Block;->countBytes()I

    move-result p0

    add-int/2addr p2, p0

    return p2
.end method

.method protected validateValueRange(I)V
    .locals 2

    .line 120
    sget p0, Lcom/reandroid/arsc/item/OffsetItem;->NO_ENTRY:I

    if-eq p1, p0, :cond_0

    const/high16 p0, -0x10000

    and-int/2addr p0, p1

    if-eqz p0, :cond_0

    .line 121
    new-instance p0, Ljava/lang/NumberFormatException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Value out of range [0 - 0xffff]: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x1

    .line 122
    invoke-static {p1, v1}, Lcom/reandroid/utils/HexUtil;->toHex(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_0
    return-void
.end method

.method protected abstract writeOffset(I)V
.end method
