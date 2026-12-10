.class Lcom/reandroid/dex/smali/SmaliReader$SmaliTextPosition;
.super Lcom/reandroid/common/TextPosition;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/dex/smali/SmaliReader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "SmaliTextPosition"
.end annotation


# instance fields
.field private byteSource:Lcom/reandroid/common/ByteSource;

.field private final position:I

.field private final withDescription:Z


# direct methods
.method public constructor <init>(Lcom/reandroid/common/ByteSource;IZ)V
    .locals 0

    invoke-direct {p0}, Lcom/reandroid/common/TextPosition;-><init>()V

    iput-object p1, p0, Lcom/reandroid/dex/smali/SmaliReader$SmaliTextPosition;->byteSource:Lcom/reandroid/common/ByteSource;

    iput p2, p0, Lcom/reandroid/dex/smali/SmaliReader$SmaliTextPosition;->position:I

    iput-boolean p3, p0, Lcom/reandroid/dex/smali/SmaliReader$SmaliTextPosition;->withDescription:Z

    return-void
.end method

.method private computePositionDescription(Lcom/reandroid/common/ByteSource;)Ljava/lang/String;
    .locals 6

    iget-boolean v0, p0, Lcom/reandroid/dex/smali/SmaliReader$SmaliTextPosition;->withDescription:Z

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    iget p0, p0, Lcom/reandroid/dex/smali/SmaliReader$SmaliTextPosition;->position:I

    invoke-interface {p1}, Lcom/reandroid/common/ByteSource;->length()I

    move-result v0

    if-lt p0, v0, :cond_1

    const-string p0, "EOF"

    return-object p0

    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\n"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move v1, p0

    :goto_0
    invoke-interface {p1, v1}, Lcom/reandroid/common/ByteSource;->read(I)B

    move-result v2

    const/16 v3, 0xa

    if-eq v2, v3, :cond_2

    if-eqz v1, :cond_2

    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    :cond_2
    invoke-interface {p1, v1}, Lcom/reandroid/common/ByteSource;->read(I)B

    move-result v2

    if-ne v2, v3, :cond_3

    add-int/lit8 v1, v1, 0x1

    :cond_3
    sub-int v2, p0, v1

    const/16 v4, 0x26

    if-le v2, v4, :cond_4

    add-int/lit8 v1, p0, -0x26

    :cond_4
    invoke-interface {p1}, Lcom/reandroid/common/ByteSource;->length()I

    move-result v2

    sub-int/2addr v2, p0

    const/4 v5, 0x1

    if-le v2, v5, :cond_5

    invoke-interface {p1, v1, v3}, Lcom/reandroid/common/ByteSource;->indexOf(IB)I

    move-result v2

    goto :goto_1

    :cond_5
    const/4 v2, -0x1

    :goto_1
    if-gez v2, :cond_7

    if-nez p0, :cond_6

    move v2, v1

    goto :goto_2

    :cond_6
    move v2, p0

    :goto_2
    invoke-interface {p1}, Lcom/reandroid/common/ByteSource;->length()I

    move-result v5

    sub-int/2addr v5, p0

    add-int/2addr v2, v5

    :cond_7
    sub-int v5, v2, p0

    if-le v5, v4, :cond_8

    add-int/lit8 v2, p0, 0x26

    :cond_8
    move v4, v1

    :goto_3
    if-ge v4, v2, :cond_9

    invoke-interface {p1, v4}, Lcom/reandroid/common/ByteSource;->read(I)B

    move-result v5

    and-int/lit16 v5, v5, 0xff

    int-to-char v5, v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    :cond_9
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_4
    if-ge v1, p0, :cond_a

    const/16 p1, 0x20

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    :cond_a
    const/16 p0, 0x5e

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private computeValues()V
    .locals 9

    iget-object v0, p0, Lcom/reandroid/dex/smali/SmaliReader$SmaliTextPosition;->byteSource:Lcom/reandroid/common/ByteSource;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/reandroid/dex/smali/SmaliReader$SmaliTextPosition;->byteSource:Lcom/reandroid/common/ByteSource;

    const/4 v2, 0x1

    :try_start_0
    iget v3, p0, Lcom/reandroid/dex/smali/SmaliReader$SmaliTextPosition;->position:I

    invoke-interface {v0}, Lcom/reandroid/common/ByteSource;->length()I

    move-result v4

    invoke-static {v3, v4}, Lcom/reandroid/utils/NumbersUtil;->min(II)I

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 v4, 0x0

    move v5, v2

    move v6, v5

    :goto_0
    if-ge v4, v3, :cond_2

    :try_start_1
    invoke-interface {v0, v4}, Lcom/reandroid/common/ByteSource;->read(I)B

    move-result v7

    const/16 v8, 0xa

    if-ne v7, v8, :cond_1

    add-int/lit8 v5, v5, 0x1

    move v6, v2

    goto :goto_1

    :cond_1
    add-int/lit8 v6, v6, 0x1

    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_2
    invoke-direct {p0, v0}, Lcom/reandroid/dex/smali/SmaliReader$SmaliTextPosition;->computePositionDescription(Lcom/reandroid/common/ByteSource;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/SmaliReader$SmaliTextPosition;->setDescription(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_3

    :catchall_0
    move-exception v0

    move v2, v5

    goto :goto_2

    :catchall_1
    move-exception v0

    move v6, v2

    :goto_2
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/SmaliReader$SmaliTextPosition;->setDescription(Ljava/lang/String;)V

    move v5, v2

    :goto_3
    invoke-virtual {p0, v5}, Lcom/reandroid/dex/smali/SmaliReader$SmaliTextPosition;->setLineNumber(I)V

    invoke-virtual {p0, v6}, Lcom/reandroid/dex/smali/SmaliReader$SmaliTextPosition;->setColumnNumber(I)V

    iput-object v1, p0, Lcom/reandroid/dex/smali/SmaliReader$SmaliTextPosition;->byteSource:Lcom/reandroid/common/ByteSource;

    return-void
.end method


# virtual methods
.method public getColumnNumber()I
    .locals 0

    invoke-direct {p0}, Lcom/reandroid/dex/smali/SmaliReader$SmaliTextPosition;->computeValues()V

    invoke-super {p0}, Lcom/reandroid/common/TextPosition;->getColumnNumber()I

    move-result p0

    return p0
.end method

.method public getLineNumber()I
    .locals 0

    invoke-direct {p0}, Lcom/reandroid/dex/smali/SmaliReader$SmaliTextPosition;->computeValues()V

    invoke-super {p0}, Lcom/reandroid/common/TextPosition;->getLineNumber()I

    move-result p0

    return p0
.end method
