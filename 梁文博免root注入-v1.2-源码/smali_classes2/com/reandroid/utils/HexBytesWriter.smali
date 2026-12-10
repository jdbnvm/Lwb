.class public Lcom/reandroid/utils/HexBytesWriter;
.super Ljava/lang/Object;


# static fields
.field private static final DEFAULT_COLUMNS:I = 0x4

.field private static final DEFAULT_INDENT:I = 0x0

.field private static final DEFAULT_WIDTH:I = 0x10


# instance fields
.field private final byteArray:[B

.field private final columns:I

.field private decimalLineNumber:Z

.field private final indent:I

.field private lineNumber:I

.field private lineNumberFormat:Ljava/lang/String;

.field private mAppendString:Z

.field private mEncoding:Ljava/lang/String;

.field private showLineNumber:Z

.field private final width:I


# direct methods
.method public constructor <init>([B)V
    .locals 3

    const/4 v0, 0x4

    const/4 v1, 0x0

    const/16 v2, 0x10

    invoke-direct {p0, p1, v2, v0, v1}, Lcom/reandroid/utils/HexBytesWriter;-><init>([BIII)V

    return-void
.end method

.method public constructor <init>([BI)V
    .locals 2

    const/4 v0, 0x4

    const/4 v1, 0x0

    invoke-direct {p0, p1, p2, v0, v1}, Lcom/reandroid/utils/HexBytesWriter;-><init>([BIII)V

    return-void
.end method

.method public constructor <init>([BIII)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/reandroid/utils/HexBytesWriter;->mAppendString:Z

    iput-object p1, p0, Lcom/reandroid/utils/HexBytesWriter;->byteArray:[B

    if-gtz p2, :cond_0

    const/16 p1, 0x10

    goto :goto_0

    :cond_0
    move p1, p2

    :goto_0
    iput p1, p0, Lcom/reandroid/utils/HexBytesWriter;->width:I

    if-lez p3, :cond_1

    move p2, p3

    :cond_1
    iput p2, p0, Lcom/reandroid/utils/HexBytesWriter;->columns:I

    iput p4, p0, Lcom/reandroid/utils/HexBytesWriter;->indent:I

    return-void
.end method

.method private fillLastRow(Ljava/io/Writer;I)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lcom/reandroid/utils/HexBytesWriter;->width:I

    rem-int/2addr p2, v0

    sub-int/2addr v0, p2

    const/4 p2, 0x0

    :goto_0
    const/16 v1, 0x20

    if-ge p2, v0, :cond_1

    if-eqz p2, :cond_0

    iget v2, p0, Lcom/reandroid/utils/HexBytesWriter;->columns:I

    rem-int v2, p2, v2

    if-nez v2, :cond_0

    invoke-virtual {p1, v1}, Ljava/io/Writer;->write(I)V

    :cond_0
    invoke-virtual {p1, v1}, Ljava/io/Writer;->write(I)V

    invoke-virtual {p1, v1}, Ljava/io/Writer;->write(I)V

    invoke-virtual {p1, v1}, Ljava/io/Writer;->write(I)V

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_1
    iget p0, p0, Lcom/reandroid/utils/HexBytesWriter;->columns:I

    rem-int/2addr v0, p0

    if-nez v0, :cond_2

    invoke-virtual {p1, v1}, Ljava/io/Writer;->write(I)V

    :cond_2
    return-void
.end method

.method private getEncoding()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/reandroid/utils/HexBytesWriter;->mEncoding:Ljava/lang/String;

    if-nez v0, :cond_0

    const-string v0, "UTF-8"

    iput-object v0, p0, Lcom/reandroid/utils/HexBytesWriter;->mEncoding:Ljava/lang/String;

    :cond_0
    return-object v0
.end method

.method private initLineNumber(I)V
    .locals 2

    const/4 v0, 0x0

    iput v0, p0, Lcom/reandroid/utils/HexBytesWriter;->lineNumber:I

    iget-boolean v0, p0, Lcom/reandroid/utils/HexBytesWriter;->decimalLineNumber:Z

    if-eqz v0, :cond_0

    const/16 v0, 0xa

    goto :goto_0

    :cond_0
    const/16 v0, 0x10

    :goto_0
    const/4 v1, 0x1

    :goto_1
    if-le p1, v0, :cond_1

    add-int/lit8 v1, v1, 0x1

    div-int/2addr p1, v0

    goto :goto_1

    :cond_1
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "%0"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-boolean v0, p0, Lcom/reandroid/utils/HexBytesWriter;->decimalLineNumber:Z

    if-eqz v0, :cond_2

    const-string v0, "d"

    goto :goto_2

    :cond_2
    const-string v0, "x"

    :goto_2
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/reandroid/utils/HexBytesWriter;->lineNumberFormat:Ljava/lang/String;

    return-void
.end method

.method private printChar(Ljava/io/Writer;C)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 p0, 0x9

    const/16 v0, 0x5c

    if-eq p2, p0, :cond_2

    const/16 p0, 0xa

    if-eq p2, p0, :cond_1

    const/16 p0, 0xd

    if-eq p2, p0, :cond_0

    invoke-virtual {p1, p2}, Ljava/io/Writer;->write(I)V

    return-void

    :cond_0
    invoke-virtual {p1, v0}, Ljava/io/Writer;->write(I)V

    const/16 p0, 0x72

    invoke-virtual {p1, p0}, Ljava/io/Writer;->write(I)V

    return-void

    :cond_1
    invoke-virtual {p1, v0}, Ljava/io/Writer;->write(I)V

    const/16 p0, 0x6e

    invoke-virtual {p1, p0}, Ljava/io/Writer;->write(I)V

    return-void

    :cond_2
    invoke-virtual {p1, v0}, Ljava/io/Writer;->write(I)V

    const/16 p0, 0x74

    invoke-virtual {p1, p0}, Ljava/io/Writer;->write(I)V

    return-void
.end method

.method public static printHex([B)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    invoke-static {p0, v0, v0}, Lcom/reandroid/utils/HexBytesWriter;->toHex([BZZ)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static toHex([B)Ljava/lang/String;
    .locals 2

    if-nez p0, :cond_0

    const-string p0, "null"

    return-object p0

    :cond_0
    array-length v0, p0

    const/16 v1, 0x40

    if-le v0, v1, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    invoke-static {p0, v0}, Lcom/reandroid/utils/HexBytesWriter;->toHex([BZ)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static toHex([BZ)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Lcom/reandroid/utils/HexBytesWriter;->toHex([BZZ)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static toHex([BZZ)Ljava/lang/String;
    .locals 2

    if-nez p0, :cond_0

    const-string p0, "null"

    return-object p0

    :cond_0
    new-instance v0, Ljava/io/StringWriter;

    invoke-direct {v0}, Ljava/io/StringWriter;-><init>()V

    new-instance v1, Lcom/reandroid/utils/HexBytesWriter;

    invoke-direct {v1, p0}, Lcom/reandroid/utils/HexBytesWriter;-><init>([B)V

    invoke-virtual {v1, p1}, Lcom/reandroid/utils/HexBytesWriter;->setShowLineNumber(Z)V

    invoke-virtual {v1, p2}, Lcom/reandroid/utils/HexBytesWriter;->setAppendString(Z)V

    :try_start_0
    invoke-virtual {v1, v0}, Lcom/reandroid/utils/HexBytesWriter;->write(Ljava/io/Writer;)V

    invoke-virtual {v0}, Ljava/io/StringWriter;->flush()V

    invoke-virtual {v0}, Ljava/io/StringWriter;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    invoke-virtual {v0}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private writeHex(Ljava/io/Writer;B)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    and-int/lit16 p2, p2, 0xff

    const/4 p0, 0x2

    const/4 v0, 0x0

    invoke-static {v0, p2, p0}, Lcom/reandroid/utils/HexUtil;->toHex(Ljava/lang/String;II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    return-void
.end method

.method private writeIndent(Ljava/io/Writer;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    :goto_0
    iget v1, p0, Lcom/reandroid/utils/HexBytesWriter;->indent:I

    if-ge v0, v1, :cond_0

    const/16 v1, 0x20

    invoke-virtual {p1, v1}, Ljava/io/Writer;->write(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private writeLineNumber(Ljava/io/Writer;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-boolean v0, p0, Lcom/reandroid/utils/HexBytesWriter;->showLineNumber:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/reandroid/utils/HexBytesWriter;->lineNumberFormat:Ljava/lang/String;

    iget v1, p0, Lcom/reandroid/utils/HexBytesWriter;->lineNumber:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    iget-boolean v1, p0, Lcom/reandroid/utils/HexBytesWriter;->decimalLineNumber:Z

    if-nez v1, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v0

    :cond_1
    invoke-virtual {p1, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    const-string v0, ": "

    invoke-virtual {p1, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    iget p1, p0, Lcom/reandroid/utils/HexBytesWriter;->lineNumber:I

    iget v0, p0, Lcom/reandroid/utils/HexBytesWriter;->width:I

    add-int/2addr p1, v0

    iput p1, p0, Lcom/reandroid/utils/HexBytesWriter;->lineNumber:I

    return-void
.end method

.method private writeNewLine(Ljava/io/Writer;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 p0, 0xa

    invoke-virtual {p1, p0}, Ljava/io/Writer;->write(I)V

    return-void
.end method

.method private writeString(Ljava/io/Writer;II)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-boolean v0, p0, Lcom/reandroid/utils/HexBytesWriter;->mAppendString:Z

    if-eqz v0, :cond_2

    sub-int v0, p3, p2

    const/4 v1, 0x0

    if-gez v0, :cond_0

    move v0, v1

    :cond_0
    iget v2, p0, Lcom/reandroid/utils/HexBytesWriter;->width:I

    sub-int/2addr v2, p2

    if-lez v2, :cond_1

    invoke-direct {p0, p1, p3}, Lcom/reandroid/utils/HexBytesWriter;->fillLastRow(Ljava/io/Writer;I)V

    :cond_1
    const/16 p3, 0x20

    invoke-virtual {p1, p3}, Ljava/io/Writer;->write(I)V

    invoke-virtual {p1, p3}, Ljava/io/Writer;->write(I)V

    invoke-virtual {p1, p3}, Ljava/io/Writer;->write(I)V

    invoke-virtual {p1, p3}, Ljava/io/Writer;->write(I)V

    new-instance p3, Ljava/lang/String;

    iget-object v2, p0, Lcom/reandroid/utils/HexBytesWriter;->byteArray:[B

    invoke-direct {p0}, Lcom/reandroid/utils/HexBytesWriter;->getEncoding()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p3, v2, v0, p2, v3}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    invoke-virtual {p3}, Ljava/lang/String;->toCharArray()[C

    move-result-object p2

    array-length p3, p2

    :goto_0
    if-ge v1, p3, :cond_2

    aget-char v0, p2, v1

    invoke-direct {p0, p1, v0}, Lcom/reandroid/utils/HexBytesWriter;->printChar(Ljava/io/Writer;C)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method


# virtual methods
.method public setAppendString(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/reandroid/utils/HexBytesWriter;->mAppendString:Z

    return-void
.end method

.method public setDecimalLineNumber(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/reandroid/utils/HexBytesWriter;->decimalLineNumber:Z

    return-void
.end method

.method public setEncoding(Ljava/lang/String;)V
    .locals 1

    const-string v0, "UTF-16"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string p1, "UTF-8"

    :cond_0
    iput-object p1, p0, Lcom/reandroid/utils/HexBytesWriter;->mEncoding:Ljava/lang/String;

    return-void
.end method

.method public setShowLineNumber(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/reandroid/utils/HexBytesWriter;->showLineNumber:Z

    return-void
.end method

.method public write(Ljava/io/Writer;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/reandroid/utils/HexBytesWriter;->byteArray:[B

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x0

    array-length v0, v0

    invoke-virtual {p0, p1, v1, v0}, Lcom/reandroid/utils/HexBytesWriter;->write(Ljava/io/Writer;II)V

    return-void
.end method

.method public write(Ljava/io/Writer;II)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/reandroid/utils/HexBytesWriter;->byteArray:[B

    if-eqz v0, :cond_5

    array-length v1, v0

    invoke-direct {p0, v1}, Lcom/reandroid/utils/HexBytesWriter;->initLineNumber(I)V

    iget v1, p0, Lcom/reandroid/utils/HexBytesWriter;->width:I

    iget v2, p0, Lcom/reandroid/utils/HexBytesWriter;->columns:I

    const/4 v3, 0x0

    move v4, v3

    move v5, v4

    :goto_0
    if-ge v4, p3, :cond_4

    rem-int v6, v4, v1

    const/16 v7, 0x20

    const/4 v8, 0x1

    if-nez v6, :cond_1

    if-eqz v4, :cond_0

    invoke-direct {p0, p1, v5, v4}, Lcom/reandroid/utils/HexBytesWriter;->writeString(Ljava/io/Writer;II)V

    invoke-direct {p0, p1}, Lcom/reandroid/utils/HexBytesWriter;->writeNewLine(Ljava/io/Writer;)V

    move v5, v8

    goto :goto_1

    :cond_0
    move v5, v3

    :goto_1
    invoke-direct {p0, p1}, Lcom/reandroid/utils/HexBytesWriter;->writeIndent(Ljava/io/Writer;)V

    invoke-direct {p0, p1}, Lcom/reandroid/utils/HexBytesWriter;->writeLineNumber(Ljava/io/Writer;)V

    move v6, v3

    goto :goto_2

    :cond_1
    rem-int v6, v5, v2

    if-nez v6, :cond_2

    invoke-virtual {p1, v7}, Ljava/io/Writer;->write(I)V

    :cond_2
    move v6, v5

    move v5, v3

    :goto_2
    if-nez v5, :cond_3

    if-eqz v4, :cond_3

    invoke-virtual {p1, v7}, Ljava/io/Writer;->write(I)V

    :cond_3
    add-int/lit8 v5, v6, 0x1

    add-int v6, p2, v4

    aget-byte v6, v0, v6

    invoke-direct {p0, p1, v6}, Lcom/reandroid/utils/HexBytesWriter;->writeHex(Ljava/io/Writer;B)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_4
    if-lez v5, :cond_5

    invoke-direct {p0, p1, v5, p3}, Lcom/reandroid/utils/HexBytesWriter;->writeString(Ljava/io/Writer;II)V

    :cond_5
    return-void
.end method
