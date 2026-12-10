.class public Lcom/reandroid/arsc/header/TypeHeader;
.super Lcom/reandroid/arsc/header/HeaderBlock;
.source "TypeHeader.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/reandroid/arsc/header/TypeHeader$OffsetTypeChangedListener;
    }
.end annotation


# static fields
.field public static final OFFSET_16:I

.field public static final OFFSET_32:I

.field public static final OFFSET_SPARSE:I


# instance fields
.field private final config:Lcom/reandroid/arsc/value/ResConfig;

.field private final count:Lcom/reandroid/arsc/item/IntegerItem;

.field private final entriesStart:Lcom/reandroid/arsc/item/IntegerItem;

.field private final flags:Lcom/reandroid/arsc/item/ByteItem;

.field private final id:Lcom/reandroid/arsc/item/ByteItem;

.field private offsetTypeChangedListener:Lcom/reandroid/arsc/header/TypeHeader$OffsetTypeChangedListener;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x0

    .line 167
    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/arsc/header/TypeHeader;->OFFSET_32:I

    const/4 v0, 0x1

    .line 168
    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/arsc/header/TypeHeader;->OFFSET_SPARSE:I

    const/4 v0, 0x2

    .line 169
    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/arsc/header/TypeHeader;->OFFSET_16:I

    return-void
.end method

.method public constructor <init>()V
    .locals 6

    .line 40
    sget-object v0, Lcom/reandroid/arsc/chunk/ChunkType;->TYPE:Lcom/reandroid/arsc/chunk/ChunkType;

    iget-short v0, v0, Lcom/reandroid/arsc/chunk/ChunkType;->ID:S

    invoke-direct {p0, v0}, Lcom/reandroid/arsc/header/HeaderBlock;-><init>(S)V

    .line 42
    new-instance v0, Lcom/reandroid/arsc/item/ByteItem;

    invoke-direct {v0}, Lcom/reandroid/arsc/item/ByteItem;-><init>()V

    iput-object v0, p0, Lcom/reandroid/arsc/header/TypeHeader;->id:Lcom/reandroid/arsc/item/ByteItem;

    .line 43
    new-instance v1, Lcom/reandroid/arsc/item/ByteItem;

    invoke-direct {v1}, Lcom/reandroid/arsc/item/ByteItem;-><init>()V

    iput-object v1, p0, Lcom/reandroid/arsc/header/TypeHeader;->flags:Lcom/reandroid/arsc/item/ByteItem;

    .line 44
    new-instance v2, Lcom/reandroid/arsc/item/ShortItem;

    invoke-direct {v2}, Lcom/reandroid/arsc/item/ShortItem;-><init>()V

    .line 45
    new-instance v3, Lcom/reandroid/arsc/item/IntegerItem;

    invoke-direct {v3}, Lcom/reandroid/arsc/item/IntegerItem;-><init>()V

    iput-object v3, p0, Lcom/reandroid/arsc/header/TypeHeader;->count:Lcom/reandroid/arsc/item/IntegerItem;

    .line 46
    new-instance v4, Lcom/reandroid/arsc/item/IntegerItem;

    invoke-direct {v4}, Lcom/reandroid/arsc/item/IntegerItem;-><init>()V

    iput-object v4, p0, Lcom/reandroid/arsc/header/TypeHeader;->entriesStart:Lcom/reandroid/arsc/item/IntegerItem;

    .line 47
    new-instance v5, Lcom/reandroid/arsc/value/ResConfig;

    invoke-direct {v5}, Lcom/reandroid/arsc/value/ResConfig;-><init>()V

    iput-object v5, p0, Lcom/reandroid/arsc/header/TypeHeader;->config:Lcom/reandroid/arsc/value/ResConfig;

    .line 49
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/header/TypeHeader;->addChild(Lcom/reandroid/arsc/base/Block;)V

    .line 50
    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/header/TypeHeader;->addChild(Lcom/reandroid/arsc/base/Block;)V

    .line 51
    invoke-virtual {p0, v2}, Lcom/reandroid/arsc/header/TypeHeader;->addChild(Lcom/reandroid/arsc/base/Block;)V

    .line 52
    invoke-virtual {p0, v3}, Lcom/reandroid/arsc/header/TypeHeader;->addChild(Lcom/reandroid/arsc/base/Block;)V

    .line 53
    invoke-virtual {p0, v4}, Lcom/reandroid/arsc/header/TypeHeader;->addChild(Lcom/reandroid/arsc/base/Block;)V

    .line 54
    invoke-virtual {p0, v5}, Lcom/reandroid/arsc/header/TypeHeader;->addChild(Lcom/reandroid/arsc/base/Block;)V

    return-void
.end method

.method public constructor <init>(ZZ)V
    .locals 0

    .line 58
    invoke-direct {p0}, Lcom/reandroid/arsc/header/TypeHeader;-><init>()V

    .line 59
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/header/TypeHeader;->setSparse(Z)V

    .line 60
    invoke-virtual {p0, p2}, Lcom/reandroid/arsc/header/TypeHeader;->setOffset16(Z)V

    return-void
.end method

.method private notifyOffsetTypeChanged()V
    .locals 1

    .line 125
    iget-object v0, p0, Lcom/reandroid/arsc/header/TypeHeader;->offsetTypeChangedListener:Lcom/reandroid/arsc/header/TypeHeader$OffsetTypeChangedListener;

    if-eqz v0, :cond_0

    .line 127
    invoke-virtual {p0}, Lcom/reandroid/arsc/header/TypeHeader;->getOffsetType()I

    move-result p0

    invoke-interface {v0, p0}, Lcom/reandroid/arsc/header/TypeHeader$OffsetTypeChangedListener;->onOffsetTypeChanged(I)V

    :cond_0
    return-void
.end method

.method public static read(Lcom/reandroid/arsc/io/BlockReader;)Lcom/reandroid/arsc/header/TypeHeader;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 153
    new-instance v0, Lcom/reandroid/arsc/header/TypeHeader;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1}, Lcom/reandroid/arsc/header/TypeHeader;-><init>(ZZ)V

    .line 154
    invoke-virtual {p0}, Lcom/reandroid/arsc/io/BlockReader;->available()I

    move-result v1

    invoke-virtual {v0}, Lcom/reandroid/arsc/header/TypeHeader;->getMinimumSize()I

    move-result v2

    if-lt v1, v2, :cond_0

    .line 157
    invoke-virtual {p0}, Lcom/reandroid/arsc/io/BlockReader;->getPosition()I

    move-result v1

    .line 158
    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/header/TypeHeader;->readBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    .line 159
    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/io/BlockReader;->seek(I)V

    return-object v0

    .line 155
    :cond_0
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Too few bytes to read type header, available = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/arsc/io/BlockReader;->available()I

    move-result p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public getConfig()Lcom/reandroid/arsc/value/ResConfig;
    .locals 0

    .line 121
    iget-object p0, p0, Lcom/reandroid/arsc/header/TypeHeader;->config:Lcom/reandroid/arsc/value/ResConfig;

    return-object p0
.end method

.method public getCountItem()Lcom/reandroid/arsc/item/IntegerReference;
    .locals 0

    .line 115
    iget-object p0, p0, Lcom/reandroid/arsc/header/TypeHeader;->count:Lcom/reandroid/arsc/item/IntegerItem;

    return-object p0
.end method

.method public getEntriesStart()Lcom/reandroid/arsc/item/IntegerReference;
    .locals 0

    .line 118
    iget-object p0, p0, Lcom/reandroid/arsc/header/TypeHeader;->entriesStart:Lcom/reandroid/arsc/item/IntegerItem;

    return-object p0
.end method

.method public getFlags()Lcom/reandroid/arsc/item/ByteItem;
    .locals 0

    .line 112
    iget-object p0, p0, Lcom/reandroid/arsc/header/TypeHeader;->flags:Lcom/reandroid/arsc/item/ByteItem;

    return-object p0
.end method

.method public getId()Lcom/reandroid/arsc/item/ByteItem;
    .locals 0

    .line 109
    iget-object p0, p0, Lcom/reandroid/arsc/header/TypeHeader;->id:Lcom/reandroid/arsc/item/ByteItem;

    return-object p0
.end method

.method public getMinimumSize()I
    .locals 0

    const/16 p0, 0x24

    return p0
.end method

.method public getOffsetType()I
    .locals 0

    .line 80
    invoke-virtual {p0}, Lcom/reandroid/arsc/header/TypeHeader;->getFlags()Lcom/reandroid/arsc/item/ByteItem;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ByteItem;->get()I

    move-result p0

    and-int/lit8 p0, p0, 0x3

    return p0
.end method

.method public isOffset16()Z
    .locals 1

    .line 72
    invoke-virtual {p0}, Lcom/reandroid/arsc/header/TypeHeader;->getFlags()Lcom/reandroid/arsc/item/ByteItem;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ByteItem;->get()I

    move-result p0

    and-int/lit8 p0, p0, 0x3

    const/4 v0, 0x2

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isSparse()Z
    .locals 1

    .line 64
    invoke-virtual {p0}, Lcom/reandroid/arsc/header/TypeHeader;->getFlags()Lcom/reandroid/arsc/item/ByteItem;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ByteItem;->get()I

    move-result p0

    and-int/lit8 p0, p0, 0x3

    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    return v0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 136
    invoke-super {p0, p1}, Lcom/reandroid/arsc/header/HeaderBlock;->onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    .line 137
    invoke-direct {p0}, Lcom/reandroid/arsc/header/TypeHeader;->notifyOffsetTypeChanged()V

    return-void
.end method

.method public setOffset16(Z)V
    .locals 1

    .line 75
    invoke-virtual {p0}, Lcom/reandroid/arsc/header/TypeHeader;->isOffset16()Z

    move-result v0

    if-eq p1, v0, :cond_1

    if-eqz p1, :cond_0

    .line 76
    sget p1, Lcom/reandroid/arsc/header/TypeHeader;->OFFSET_16:I

    goto :goto_0

    :cond_0
    sget p1, Lcom/reandroid/arsc/header/TypeHeader;->OFFSET_32:I

    :goto_0
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/header/TypeHeader;->setOffsetType(I)V

    :cond_1
    return-void
.end method

.method public setOffsetType(I)V
    .locals 2

    .line 83
    invoke-virtual {p0}, Lcom/reandroid/arsc/header/TypeHeader;->getOffsetType()I

    move-result v0

    if-eq p1, v0, :cond_1

    .line 84
    sget v0, Lcom/reandroid/arsc/header/TypeHeader;->OFFSET_32:I

    if-eq p1, v0, :cond_0

    sget v0, Lcom/reandroid/arsc/header/TypeHeader;->OFFSET_16:I

    if-eq p1, v0, :cond_0

    sget v0, Lcom/reandroid/arsc/header/TypeHeader;->OFFSET_SPARSE:I

    if-eq p1, v0, :cond_0

    .line 85
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid offset type: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 87
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/header/TypeHeader;->getFlags()Lcom/reandroid/arsc/item/ByteItem;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/arsc/header/TypeHeader;->getFlags()Lcom/reandroid/arsc/item/ByteItem;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/arsc/item/ByteItem;->get()I

    move-result v1

    and-int/lit16 v1, v1, 0xfc

    or-int/2addr v1, p1

    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/item/ByteItem;->set(I)V

    .line 88
    invoke-direct {p0}, Lcom/reandroid/arsc/header/TypeHeader;->notifyOffsetTypeChanged()V

    :cond_1
    return-void
.end method

.method public setOffsetType(ZZ)V
    .locals 0

    if-eqz p1, :cond_0

    .line 94
    sget p1, Lcom/reandroid/arsc/header/TypeHeader;->OFFSET_SPARSE:I

    goto :goto_0

    :cond_0
    if-eqz p2, :cond_1

    .line 96
    sget p1, Lcom/reandroid/arsc/header/TypeHeader;->OFFSET_16:I

    goto :goto_0

    .line 98
    :cond_1
    sget p1, Lcom/reandroid/arsc/header/TypeHeader;->OFFSET_32:I

    .line 100
    :goto_0
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/header/TypeHeader;->setOffsetType(I)V

    return-void
.end method

.method public setOffsetTypeChangedListener(Lcom/reandroid/arsc/header/TypeHeader$OffsetTypeChangedListener;)V
    .locals 0

    .line 131
    iput-object p1, p0, Lcom/reandroid/arsc/header/TypeHeader;->offsetTypeChangedListener:Lcom/reandroid/arsc/header/TypeHeader$OffsetTypeChangedListener;

    return-void
.end method

.method public setSparse(Z)V
    .locals 1

    .line 67
    invoke-virtual {p0}, Lcom/reandroid/arsc/header/TypeHeader;->isSparse()Z

    move-result v0

    if-eq p1, v0, :cond_1

    if-eqz p1, :cond_0

    .line 68
    sget p1, Lcom/reandroid/arsc/header/TypeHeader;->OFFSET_SPARSE:I

    goto :goto_0

    :cond_0
    sget p1, Lcom/reandroid/arsc/header/TypeHeader;->OFFSET_32:I

    :goto_0
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/header/TypeHeader;->setOffsetType(I)V

    :cond_1
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 142
    invoke-virtual {p0}, Lcom/reandroid/arsc/header/TypeHeader;->getChunkType()Lcom/reandroid/arsc/chunk/ChunkType;

    move-result-object v0

    sget-object v1, Lcom/reandroid/arsc/chunk/ChunkType;->TYPE:Lcom/reandroid/arsc/chunk/ChunkType;

    if-eq v0, v1, :cond_0

    .line 143
    invoke-super {p0}, Lcom/reandroid/arsc/header/HeaderBlock;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 145
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " {id="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 146
    invoke-virtual {p0}, Lcom/reandroid/arsc/header/TypeHeader;->getId()Lcom/reandroid/arsc/item/ByteItem;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/arsc/item/ByteItem;->toHex()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", flags="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 147
    invoke-virtual {p0}, Lcom/reandroid/arsc/header/TypeHeader;->getFlags()Lcom/reandroid/arsc/item/ByteItem;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/arsc/item/ByteItem;->toHex()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", count="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 148
    invoke-virtual {p0}, Lcom/reandroid/arsc/header/TypeHeader;->getCountItem()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", entriesStart="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 149
    invoke-virtual {p0}, Lcom/reandroid/arsc/header/TypeHeader;->getEntriesStart()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", config="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 150
    invoke-virtual {p0}, Lcom/reandroid/arsc/header/TypeHeader;->getConfig()Lcom/reandroid/arsc/value/ResConfig;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    const/16 v0, 0x7d

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
