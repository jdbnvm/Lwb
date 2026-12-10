.class public Lcom/reandroid/xml/kxml2/KXmlSerializer;
.super Ljava/lang/Object;

# interfaces
.implements Lorg/xmlpull/v1/XmlSerializer;


# static fields
.field private static final BUFFER_LEN:I = 0x2000


# instance fields
.field private auto:I

.field private depth:I

.field private elementStack:[Ljava/lang/String;

.field private enableIndentAttributes:Z

.field private encoding:Ljava/lang/String;

.field private firstAttributeWritten:Z

.field private indent:[Z

.field private indentAttributeReference:I

.field private mPos:I

.field private final mText:[C

.field private nspCounts:[I

.field private nspStack:[Ljava/lang/String;

.field private pending:Z

.field private unicode:Z

.field private writer:Ljava/io/Writer;


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x2000

    new-array v0, v0, [C

    iput-object v0, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->mText:[C

    const/16 v0, 0xc

    new-array v0, v0, [Ljava/lang/String;

    iput-object v0, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->elementStack:[Ljava/lang/String;

    const/4 v0, 0x4

    new-array v1, v0, [I

    iput-object v1, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->nspCounts:[I

    const/16 v1, 0x8

    new-array v1, v1, [Ljava/lang/String;

    iput-object v1, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->nspStack:[Ljava/lang/String;

    new-array v0, v0, [Z

    iput-object v0, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->indent:[Z

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->enableIndentAttributes:Z

    return-void
.end method

.method private append(C)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->mPos:I

    const/16 v1, 0x2000

    if-lt v0, v1, :cond_0

    invoke-direct {p0}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->flushBuffer()V

    :cond_0
    iget-object v0, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->mText:[C

    iget v1, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->mPos:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->mPos:I

    aput-char p1, v0, v1

    return-void
.end method

.method private append(Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-direct {p0, p1, v0, v1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(Ljava/lang/String;II)V

    return-void
.end method

.method private append(Ljava/lang/String;II)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    :goto_0
    if-lez p3, :cond_2

    iget v0, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->mPos:I

    const/16 v1, 0x2000

    if-ne v0, v1, :cond_0

    invoke-direct {p0}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->flushBuffer()V

    :cond_0
    iget v0, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->mPos:I

    rsub-int v1, v0, 0x2000

    if-le v1, p3, :cond_1

    move v1, p3

    :cond_1
    add-int v2, p2, v1

    iget-object v3, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->mText:[C

    invoke-virtual {p1, p2, v2, v3, v0}, Ljava/lang/String;->getChars(II[CI)V

    sub-int/2addr p3, v1

    iget p2, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->mPos:I

    add-int/2addr p2, v1

    iput p2, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->mPos:I

    move p2, v2

    goto :goto_0

    :cond_2
    return-void
.end method

.method private appendSpace(I)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    :goto_0
    if-lez p1, :cond_2

    iget v0, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->mPos:I

    const/16 v1, 0x2000

    if-ne v0, v1, :cond_0

    invoke-direct {p0}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->flushBuffer()V

    :cond_0
    iget v0, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->mPos:I

    rsub-int v1, v0, 0x2000

    if-le v1, p1, :cond_1

    move v1, p1

    :cond_1
    iget-object v2, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->mText:[C

    add-int v3, v0, v1

    const/16 v4, 0x20

    invoke-static {v2, v0, v3, v4}, Ljava/util/Arrays;->fill([CIIC)V

    sub-int/2addr p1, v1

    iget v0, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->mPos:I

    add-int/2addr v0, v1

    iput v0, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->mPos:I

    goto :goto_0

    :cond_2
    return-void
.end method

.method private attributeIndent()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->isEnableIndentAttributes()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->firstAttributeWritten:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->indent:[Z

    iget v1, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->depth:I

    aget-boolean v0, v0, v1

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->indentAttributeReference:I

    if-lez v0, :cond_0

    const/16 v1, 0xd

    invoke-direct {p0, v1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(C)V

    const/16 v1, 0xa

    invoke-direct {p0, v1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(C)V

    invoke-direct {p0, v0}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->appendSpace(I)V

    :cond_0
    return-void
.end method

.method private check(ZZ)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-boolean v0, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->pending:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget v0, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->depth:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->depth:I

    const/4 v2, 0x0

    iput-boolean v2, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->pending:Z

    iget-object v3, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->indent:[Z

    array-length v4, v3

    if-gt v4, v1, :cond_1

    add-int/lit8 v0, v0, 0x5

    new-array v0, v0, [Z

    invoke-static {v3, v2, v0, v2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iput-object v0, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->indent:[Z

    move-object v3, v0

    :cond_1
    iget v0, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->depth:I

    add-int/lit8 v1, v0, -0x1

    aget-boolean v1, v3, v1

    aput-boolean v1, v3, v0

    iget-object v1, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->nspCounts:[I

    add-int/lit8 v0, v0, -0x1

    aget v0, v1, v0

    :goto_0
    iget-object v1, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->nspCounts:[I

    iget v3, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->depth:I

    aget v4, v1, v3

    if-ge v0, v4, :cond_6

    if-nez p2, :cond_2

    const-string v1, " xmlns"

    invoke-direct {p0, v1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(Ljava/lang/String;)V

    :cond_2
    iget-object v1, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->nspStack:[Ljava/lang/String;

    shl-int/lit8 v3, v0, 0x1

    aget-object v1, v1, v3

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3

    if-nez p2, :cond_4

    const/16 v1, 0x3a

    invoke-direct {p0, v1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(C)V

    iget-object v1, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->nspStack:[Ljava/lang/String;

    aget-object v1, v1, v3

    invoke-direct {p0, v1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(Ljava/lang/String;)V

    goto :goto_1

    :cond_3
    invoke-virtual {p0}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->getNamespace()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_4

    iget-object v1, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->nspStack:[Ljava/lang/String;

    add-int/lit8 v4, v3, 0x1

    aget-object v1, v1, v4

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_4

    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Cannot set default namespace for elements in no namespace"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_4
    :goto_1
    if-nez p2, :cond_5

    const-string v1, "=\""

    invoke-direct {p0, v1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->nspStack:[Ljava/lang/String;

    add-int/lit8 v3, v3, 0x1

    aget-object v1, v1, v3

    const/16 v3, 0x22

    invoke-direct {p0, v1, v3}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->writeEscaped(Ljava/lang/String;I)V

    invoke-direct {p0, v3}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(C)V

    :cond_5
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_6
    array-length v0, v1

    add-int/lit8 v4, v3, 0x1

    if-gt v0, v4, :cond_7

    add-int/lit8 v0, v3, 0x8

    new-array v0, v0, [I

    add-int/lit8 v3, v3, 0x1

    invoke-static {v1, v2, v0, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iput-object v0, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->nspCounts:[I

    move-object v1, v0

    :cond_7
    iget v0, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->depth:I

    add-int/lit8 v2, v0, 0x1

    aget v0, v1, v0

    aput v0, v1, v2

    if-eqz p1, :cond_8

    if-nez p2, :cond_8

    const-string p1, " />"

    invoke-direct {p0, p1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(Ljava/lang/String;)V

    return-void

    :cond_8
    const/16 p1, 0x3e

    invoke-direct {p0, p1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(C)V

    return-void
.end method

.method private flushBuffer()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->mPos:I

    if-lez v0, :cond_0

    iget-object v1, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->writer:Ljava/io/Writer;

    iget-object v2, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->mText:[C

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3, v0}, Ljava/io/Writer;->write([CII)V

    iget-object v0, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->writer:Ljava/io/Writer;

    invoke-virtual {v0}, Ljava/io/Writer;->flush()V

    iput v3, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->mPos:I

    :cond_0
    return-void
.end method

.method private getPrefix(Ljava/lang/String;ZZ)Ljava/lang/String;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->nspCounts:[I

    iget v1, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->depth:I

    iget-object v2, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->nspStack:[Ljava/lang/String;

    add-int/lit8 v1, v1, 0x1

    aget v3, v0, v1

    shl-int/lit8 v3, v3, 0x1

    add-int/lit8 v3, v3, -0x2

    :goto_0
    const/4 v4, 0x0

    if-ltz v3, :cond_4

    add-int/lit8 v5, v3, 0x1

    aget-object v5, v2, v5

    invoke-virtual {v5, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    if-nez p2, :cond_0

    aget-object v5, v2, v3

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_3

    :cond_0
    aget-object v5, v2, v3

    add-int/lit8 v6, v3, 0x2

    :goto_1
    aget v7, v0, v1

    shl-int/lit8 v7, v7, 0x1

    if-ge v6, v7, :cond_1

    aget-object v7, v2, v6

    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_2

    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_1
    move-object v4, v5

    :cond_2
    if-eqz v4, :cond_3

    return-object v4

    :cond_3
    add-int/lit8 v3, v3, -0x2

    goto :goto_0

    :cond_4
    if-nez p3, :cond_5

    return-object v4

    :cond_5
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_6

    const-string p2, ""

    goto :goto_4

    :cond_6
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "n"

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p3, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->auto:I

    add-int/lit8 v3, p3, 0x1

    iput v3, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->auto:I

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    aget p3, v0, v1

    shl-int/lit8 p3, p3, 0x1

    add-int/lit8 p3, p3, -0x2

    :goto_2
    if-ltz p3, :cond_8

    aget-object v3, v2, p3

    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_7

    move-object p2, v4

    goto :goto_3

    :cond_7
    add-int/lit8 p3, p3, -0x2

    goto :goto_2

    :cond_8
    :goto_3
    if-eqz p2, :cond_6

    :goto_4
    iget-boolean p3, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->pending:Z

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->pending:Z

    invoke-virtual {p0, p2, p1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->setPrefix(Ljava/lang/String;Ljava/lang/String;)V

    iput-boolean p3, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->pending:Z

    return-object p2
.end method

.method private static reportInvalidCharacter(C)V
    .locals 3

    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Illegal character (U+"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, ")"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private writeEscaped(Ljava/lang/String;I)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_c

    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x9

    const-string v4, "&#"

    if-eq v2, v3, :cond_a

    const/16 v3, 0xa

    if-eq v2, v3, :cond_a

    const/16 v3, 0xd

    if-eq v2, v3, :cond_a

    const/16 v3, 0x26

    if-eq v2, v3, :cond_9

    const/16 v3, 0x3c

    if-eq v2, v3, :cond_8

    const/16 v3, 0x3e

    if-eq v2, v3, :cond_7

    if-ne v2, p2, :cond_1

    const/16 v3, 0x22

    if-ne v2, v3, :cond_0

    const-string v2, "&quot;"

    goto :goto_1

    :cond_0
    const-string v2, "&apos;"

    :goto_1
    invoke-direct {p0, v2}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(Ljava/lang/String;)V

    goto/16 :goto_2

    :cond_1
    const/16 v3, 0x20

    const-string v5, ";"

    if-lt v2, v3, :cond_2

    const v3, 0xd7ff

    if-le v2, v3, :cond_3

    :cond_2
    const v3, 0xe000

    if-lt v2, v3, :cond_5

    const v3, 0xfffd

    if-gt v2, v3, :cond_5

    :cond_3
    iget-boolean v3, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->unicode:Z

    if-nez v3, :cond_4

    const/16 v3, 0x7f

    if-lt v2, v3, :cond_4

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(Ljava/lang/String;)V

    goto :goto_2

    :cond_4
    invoke-direct {p0, v2}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(C)V

    goto :goto_2

    :cond_5
    invoke-static {v2}, Ljava/lang/Character;->isHighSurrogate(C)Z

    move-result v3

    if-eqz v3, :cond_6

    add-int/lit8 v3, v0, -0x1

    if-ge v1, v3, :cond_6

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-direct {p0, v2, v3}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->writeSurrogate(CC)V

    goto :goto_2

    :cond_6
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(Ljava/lang/String;)V

    goto :goto_2

    :cond_7
    const-string v2, "&gt;"

    invoke-direct {p0, v2}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(Ljava/lang/String;)V

    goto :goto_2

    :cond_8
    const-string v2, "&lt;"

    invoke-direct {p0, v2}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(Ljava/lang/String;)V

    goto :goto_2

    :cond_9
    const-string v2, "&amp;"

    invoke-direct {p0, v2}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(Ljava/lang/String;)V

    goto :goto_2

    :cond_a
    const/4 v3, -0x1

    if-ne p2, v3, :cond_b

    invoke-direct {p0, v2}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(C)V

    goto :goto_2

    :cond_b
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v3, 0x3b

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(Ljava/lang/String;)V

    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    :cond_c
    return-void
.end method

.method private writeSurrogate(CC)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-static {p2}, Ljava/lang/Character;->isLowSurrogate(C)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p1, p2}, Ljava/lang/Character;->toCodePoint(CC)I

    move-result p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "&#"

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ";"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(Ljava/lang/String;)V

    return-void

    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Bad surrogate pair (U+"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " U+"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-static {p2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ")"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-boolean v0, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->pending:Z

    if-eqz v0, :cond_4

    const-string v0, ""

    if-nez p1, :cond_0

    move-object p1, v0

    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_1

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0, v2}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->getPrefix(Ljava/lang/String;ZZ)Ljava/lang/String;

    move-result-object v0

    :cond_1
    invoke-direct {p0}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->attributeIndent()V

    const/16 p1, 0x20

    invoke-direct {p0, p1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(C)V

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_2

    invoke-direct {p0, v0}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(Ljava/lang/String;)V

    const/16 p1, 0x3a

    invoke-direct {p0, p1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(C)V

    :cond_2
    invoke-direct {p0, p2}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(Ljava/lang/String;)V

    const/16 p1, 0x3d

    invoke-direct {p0, p1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(C)V

    const/16 p1, 0x22

    invoke-virtual {p3, p1}, Ljava/lang/String;->indexOf(I)I

    move-result p2

    const/4 v0, -0x1

    if-eq p2, v0, :cond_3

    const/16 p1, 0x27

    :cond_3
    invoke-direct {p0, p1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(C)V

    invoke-direct {p0, p3, p1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->writeEscaped(Ljava/lang/String;I)V

    invoke-direct {p0, p1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(C)V

    iput-boolean v2, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->firstAttributeWritten:Z

    return-object p0

    :cond_4
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "illegal position for attribute"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public cdsect(Ljava/lang/String;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    invoke-direct {p0, v0, v0}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->check(ZZ)V

    const-string v1, "]]]]><![CDATA[>"

    const-string v2, "]]>"

    invoke-virtual {p1, v2, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "<![CDATA["

    invoke-direct {p0, v1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(Ljava/lang/String;)V

    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v0, v3, :cond_4

    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x20

    if-lt v3, v4, :cond_0

    const v4, 0xd7ff

    if-le v3, v4, :cond_3

    :cond_0
    const/16 v4, 0x9

    if-eq v3, v4, :cond_3

    const/16 v4, 0xa

    if-eq v3, v4, :cond_3

    const/16 v4, 0xd

    if-eq v3, v4, :cond_3

    const v4, 0xe000

    if-lt v3, v4, :cond_1

    const v4, 0xfffd

    if-le v3, v4, :cond_3

    :cond_1
    invoke-static {v3}, Ljava/lang/Character;->isHighSurrogate(C)Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    if-ge v0, v4, :cond_2

    invoke-direct {p0, v2}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(Ljava/lang/String;)V

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-direct {p0, v3, v4}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->writeSurrogate(CC)V

    invoke-direct {p0, v1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(Ljava/lang/String;)V

    goto :goto_1

    :cond_2
    invoke-static {v3}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->reportInvalidCharacter(C)V

    goto :goto_1

    :cond_3
    invoke-direct {p0, v3}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(C)V

    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_4
    invoke-direct {p0, v2}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(Ljava/lang/String;)V

    return-void
.end method

.method public comment(Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    invoke-direct {p0, v0, v0}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->check(ZZ)V

    const-string v0, "<!--"

    invoke-direct {p0, v0}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(Ljava/lang/String;)V

    const-string p1, "-->"

    invoke-direct {p0, p1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(Ljava/lang/String;)V

    return-void
.end method

.method public docdecl(Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "<!DOCTYPE"

    invoke-direct {p0, v0}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(Ljava/lang/String;)V

    const/16 p1, 0x3e

    invoke-direct {p0, p1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(C)V

    return-void
.end method

.method public endDocument()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    :goto_0
    iget v0, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->depth:I

    if-lez v0, :cond_0

    iget-object v1, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->elementStack:[Ljava/lang/String;

    mul-int/lit8 v2, v0, 0x3

    add-int/lit8 v2, v2, -0x3

    aget-object v2, v1, v2

    mul-int/lit8 v0, v0, 0x3

    add-int/lit8 v0, v0, -0x1

    aget-object v0, v1, v0

    invoke-virtual {p0, v2, v0}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->flush()V

    return-void
.end method

.method public endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-boolean v0, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->pending:Z

    const/4 v1, 0x1

    if-nez v0, :cond_0

    iget v0, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->depth:I

    sub-int/2addr v0, v1

    iput v0, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->depth:I

    :cond_0
    iget-object v0, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->elementStack:[Ljava/lang/String;

    iget v2, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->depth:I

    mul-int/lit8 v2, v2, 0x3

    if-nez p1, :cond_1

    aget-object v0, v0, v2

    if-nez v0, :cond_5

    goto :goto_0

    :cond_1
    aget-object v0, v0, v2

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    :goto_0
    iget-object v0, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->elementStack:[Ljava/lang/String;

    iget v2, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->depth:I

    mul-int/lit8 v2, v2, 0x3

    add-int/lit8 v2, v2, 0x2

    aget-object v0, v0, v2

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    iget-boolean p1, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->pending:Z

    if-eqz p1, :cond_2

    const/4 p1, 0x0

    invoke-direct {p0, v1, p1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->check(ZZ)V

    iget p1, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->depth:I

    sub-int/2addr p1, v1

    iput p1, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->depth:I

    goto :goto_1

    :cond_2
    iget-object p1, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->indent:[Z

    iget v0, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->depth:I

    add-int/2addr v0, v1

    aget-boolean p1, p1, v0

    if-eqz p1, :cond_3

    const/16 p1, 0xd

    invoke-direct {p0, p1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(C)V

    const/16 p1, 0xa

    invoke-direct {p0, p1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(C)V

    iget p1, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->depth:I

    shl-int/2addr p1, v1

    invoke-direct {p0, p1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->appendSpace(I)V

    :cond_3
    const-string p1, "</"

    invoke-direct {p0, p1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->elementStack:[Ljava/lang/String;

    iget v0, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->depth:I

    mul-int/lit8 v0, v0, 0x3

    add-int/2addr v0, v1

    aget-object p1, p1, v0

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4

    invoke-direct {p0, p1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(Ljava/lang/String;)V

    const/16 p1, 0x3a

    invoke-direct {p0, p1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(C)V

    :cond_4
    invoke-direct {p0, p2}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(Ljava/lang/String;)V

    const/16 p1, 0x3e

    invoke-direct {p0, p1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(C)V

    :goto_1
    iget-object p1, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->nspCounts:[I

    iget p2, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->depth:I

    add-int/lit8 v0, p2, 0x1

    aget p2, p1, p2

    aput p2, p1, v0

    return-object p0

    :cond_5
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "</{"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "}"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "> does not match start"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public endTag(ZLjava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-boolean v0, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->pending:Z

    const/4 v1, 0x1

    if-nez v0, :cond_0

    iget v0, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->depth:I

    sub-int/2addr v0, v1

    iput v0, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->depth:I

    :cond_0
    iget-object v0, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->elementStack:[Ljava/lang/String;

    iget v2, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->depth:I

    mul-int/lit8 v2, v2, 0x3

    if-nez p2, :cond_1

    aget-object v0, v0, v2

    if-nez v0, :cond_6

    goto :goto_0

    :cond_1
    aget-object v0, v0, v2

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    :goto_0
    iget-object v0, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->elementStack:[Ljava/lang/String;

    iget v2, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->depth:I

    mul-int/lit8 v2, v2, 0x3

    add-int/lit8 v2, v2, 0x2

    aget-object v0, v0, v2

    invoke-virtual {v0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    iget-boolean p2, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->pending:Z

    if-eqz p2, :cond_2

    invoke-direct {p0, v1, p1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->check(ZZ)V

    iget p1, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->depth:I

    sub-int/2addr p1, v1

    iput p1, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->depth:I

    goto :goto_1

    :cond_2
    iget-object p2, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->indent:[Z

    iget v0, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->depth:I

    add-int/2addr v0, v1

    aget-boolean p2, p2, v0

    if-eqz p2, :cond_3

    if-nez p1, :cond_3

    const/16 p2, 0xd

    invoke-direct {p0, p2}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(C)V

    const/16 p2, 0xa

    invoke-direct {p0, p2}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(C)V

    iget p2, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->depth:I

    shl-int/2addr p2, v1

    invoke-direct {p0, p2}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->appendSpace(I)V

    :cond_3
    if-nez p1, :cond_5

    const-string p1, "</"

    invoke-direct {p0, p1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->elementStack:[Ljava/lang/String;

    iget p2, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->depth:I

    mul-int/lit8 p2, p2, 0x3

    add-int/2addr p2, v1

    aget-object p1, p1, p2

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_4

    invoke-direct {p0, p1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(Ljava/lang/String;)V

    const/16 p1, 0x3a

    invoke-direct {p0, p1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(C)V

    :cond_4
    invoke-direct {p0, p3}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(Ljava/lang/String;)V

    const/16 p1, 0x3e

    invoke-direct {p0, p1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(C)V

    :cond_5
    :goto_1
    iget-object p1, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->nspCounts:[I

    iget p2, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->depth:I

    add-int/lit8 p3, p2, 0x1

    aget p2, p1, p2

    aput p2, p1, p3

    return-object p0

    :cond_6
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "</{"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "}"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "> does not match start"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public entityRef(Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    invoke-direct {p0, v0, v0}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->check(ZZ)V

    const/16 v0, 0x26

    invoke-direct {p0, v0}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(C)V

    invoke-direct {p0, p1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(Ljava/lang/String;)V

    const/16 p1, 0x3b

    invoke-direct {p0, p1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(C)V

    return-void
.end method

.method public flush()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    invoke-direct {p0, v0, v0}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->check(ZZ)V

    invoke-direct {p0}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->flushBuffer()V

    return-void
.end method

.method public getDepth()I
    .locals 1

    iget-boolean v0, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->pending:Z

    iget p0, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->depth:I

    if-eqz v0, :cond_0

    add-int/lit8 p0, p0, 0x1

    :cond_0
    return p0
.end method

.method public getFeature(Ljava/lang/String;)Z
    .locals 1

    const-string v0, "http://xmlpull.org/v1/doc/features.html#indent-output"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->indent:[Z

    iget p0, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->depth:I

    aget-boolean p0, p1, p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->getDepth()I

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    iget-object v0, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->elementStack:[Ljava/lang/String;

    invoke-virtual {p0}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->getDepth()I

    move-result p0

    mul-int/lit8 p0, p0, 0x3

    add-int/lit8 p0, p0, -0x1

    aget-object p0, v0, p0

    return-object p0
.end method

.method public getNamespace()Ljava/lang/String;
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->getDepth()I

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    iget-object v0, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->elementStack:[Ljava/lang/String;

    invoke-virtual {p0}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->getDepth()I

    move-result p0

    mul-int/lit8 p0, p0, 0x3

    add-int/lit8 p0, p0, -0x3

    aget-object p0, v0, p0

    return-object p0
.end method

.method public getPrefix(Ljava/lang/String;Z)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    :try_start_0
    invoke-direct {p0, p1, v0, p2}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->getPrefix(Ljava/lang/String;ZZ)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    new-instance p1, Ljava/lang/RuntimeException;

    invoke-virtual {p0}, Ljava/io/IOException;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public getProperty(Ljava/lang/String;)Ljava/lang/Object;
    .locals 2

    new-instance p0, Ljava/lang/RuntimeException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unsupported property: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public ignorableWhitespace(Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0, p1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    return-void
.end method

.method public isEnableIndentAttributes()Z
    .locals 0

    iget-boolean p0, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->enableIndentAttributes:Z

    return p0
.end method

.method public processingInstruction(Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    invoke-direct {p0, v0, v0}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->check(ZZ)V

    const-string v0, "<?"

    invoke-direct {p0, v0}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(Ljava/lang/String;)V

    const-string p1, "?>"

    invoke-direct {p0, p1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(Ljava/lang/String;)V

    return-void
.end method

.method public setEnableIndentAttributes(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->enableIndentAttributes:Z

    return-void
.end method

.method public setFeature(Ljava/lang/String;Z)V
    .locals 1

    const-string v0, "http://xmlpull.org/v1/doc/features.html#indent-output"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p1, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->indent:[Z

    iget v0, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->depth:I

    aput-boolean p2, p1, v0

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->firstAttributeWritten:Z

    return-void

    :cond_0
    new-instance p0, Ljava/lang/RuntimeException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Unsupported Feature: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public setOutput(Ljava/io/OutputStream;Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p1, :cond_2

    new-instance v0, Ljava/io/OutputStreamWriter;

    if-nez p2, :cond_0

    invoke-direct {v0, p1}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;)V

    goto :goto_0

    :cond_0
    invoke-direct {v0, p1, p2}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/lang/String;)V

    :goto_0
    invoke-virtual {p0, v0}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->setOutput(Ljava/io/Writer;)V

    iput-object p2, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->encoding:Ljava/lang/String;

    if-eqz p2, :cond_1

    sget-object p1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p2, p1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "utf"

    invoke-virtual {p1, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->unicode:Z

    :cond_1
    return-void

    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "os == null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public setOutput(Ljava/io/Writer;)V
    .locals 4

    iput-object p1, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->writer:Ljava/io/Writer;

    iget-object p1, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->nspCounts:[I

    const/4 v0, 0x0

    const/4 v1, 0x2

    aput v1, p1, v0

    const/4 v2, 0x1

    aput v1, p1, v2

    iget-object p1, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->nspStack:[Ljava/lang/String;

    const-string v3, ""

    aput-object v3, p1, v0

    aput-object v3, p1, v2

    const-string v2, "xml"

    aput-object v2, p1, v1

    const/4 v1, 0x3

    const-string v2, "http://www.w3.org/XML/1998/namespace"

    aput-object v2, p1, v1

    iput-boolean v0, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->pending:Z

    iput v0, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->auto:I

    iput v0, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->depth:I

    iput-boolean v0, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->unicode:Z

    return-void
.end method

.method public setPrefix(Ljava/lang/String;Ljava/lang/String;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    invoke-direct {p0, v0, v0}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->check(ZZ)V

    const-string v1, ""

    if-nez p1, :cond_0

    move-object p1, v1

    :cond_0
    if-nez p2, :cond_1

    move-object p2, v1

    :cond_1
    const/4 v1, 0x1

    invoke-direct {p0, p2, v1, v0}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->getPrefix(Ljava/lang/String;ZZ)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    return-void

    :cond_2
    iget-object v2, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->nspCounts:[I

    iget v3, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->depth:I

    add-int/2addr v3, v1

    aget v4, v2, v3

    add-int/lit8 v5, v4, 0x1

    aput v5, v2, v3

    shl-int/2addr v4, v1

    iget-object v1, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->nspStack:[Ljava/lang/String;

    array-length v2, v1

    add-int/lit8 v3, v4, 0x1

    if-ge v2, v3, :cond_3

    array-length v2, v1

    add-int/lit8 v2, v2, 0x10

    new-array v2, v2, [Ljava/lang/String;

    invoke-static {v1, v0, v2, v0, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iput-object v2, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->nspStack:[Ljava/lang/String;

    move-object v1, v2

    :cond_3
    aput-object p1, v1, v4

    aput-object p2, v1, v3

    return-void
.end method

.method public setProperty(Ljava/lang/String;Ljava/lang/Object;)V
    .locals 1

    new-instance p0, Ljava/lang/RuntimeException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Unsupported Property:"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public startDocument(Ljava/lang/String;Ljava/lang/Boolean;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "<?xml version=\'1.0\' "

    invoke-direct {p0, v0}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(Ljava/lang/String;)V

    if-eqz p1, :cond_0

    iput-object p1, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->encoding:Ljava/lang/String;

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "utf"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->unicode:Z

    :cond_0
    iget-object p1, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->encoding:Ljava/lang/String;

    const-string v0, "\' "

    if-eqz p1, :cond_1

    const-string p1, "encoding=\'"

    invoke-direct {p0, p1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->encoding:Ljava/lang/String;

    invoke-direct {p0, p1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(Ljava/lang/String;)V

    :cond_1
    if-eqz p2, :cond_3

    const-string p1, "standalone=\'"

    invoke-direct {p0, p1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_2

    const-string p1, "yes"

    goto :goto_0

    :cond_2
    const-string p1, "no"

    :goto_0
    invoke-direct {p0, p1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(Ljava/lang/String;)V

    :cond_3
    const-string p1, "?>"

    invoke-direct {p0, p1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(Ljava/lang/String;)V

    return-void
.end method

.method public startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    invoke-direct {p0, v0, v0}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->check(ZZ)V

    iput-boolean v0, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->firstAttributeWritten:Z

    iput v0, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->indentAttributeReference:I

    iget-object v1, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->indent:[Z

    iget v2, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->depth:I

    aget-boolean v1, v1, v2

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    const/16 v1, 0xd

    invoke-direct {p0, v1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(C)V

    const/16 v1, 0xa

    invoke-direct {p0, v1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(C)V

    iget v1, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->depth:I

    shl-int/2addr v1, v2

    invoke-direct {p0, v1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->appendSpace(I)V

    iput v1, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->indentAttributeReference:I

    :cond_0
    iget v1, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->depth:I

    mul-int/lit8 v1, v1, 0x3

    iget-object v3, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->elementStack:[Ljava/lang/String;

    array-length v4, v3

    add-int/lit8 v5, v1, 0x3

    if-ge v4, v5, :cond_1

    array-length v4, v3

    add-int/lit8 v4, v4, 0xc

    new-array v4, v4, [Ljava/lang/String;

    invoke-static {v3, v0, v4, v0, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iput-object v4, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->elementStack:[Ljava/lang/String;

    :cond_1
    if-nez p1, :cond_2

    const-string v0, ""

    goto :goto_0

    :cond_2
    invoke-direct {p0, p1, v2, v2}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->getPrefix(Ljava/lang/String;ZZ)Ljava/lang/String;

    move-result-object v0

    :goto_0
    if-eqz p1, :cond_4

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_4

    iget-object v3, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->nspCounts:[I

    iget v4, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->depth:I

    aget v3, v3, v4

    :goto_1
    iget-object v4, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->nspCounts:[I

    iget v5, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->depth:I

    add-int/2addr v5, v2

    aget v4, v4, v5

    if-ge v3, v4, :cond_4

    iget-object v4, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->nspStack:[Ljava/lang/String;

    shl-int/lit8 v5, v3, 0x1

    aget-object v4, v4, v5

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_3

    iget-object v4, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->nspStack:[Ljava/lang/String;

    add-int/lit8 v5, v5, 0x1

    aget-object v4, v4, v5

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_3

    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Cannot set default namespace for elements in no namespace"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_4
    iget-object v3, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->elementStack:[Ljava/lang/String;

    add-int/lit8 v4, v1, 0x1

    aput-object p1, v3, v1

    add-int/lit8 v1, v1, 0x2

    aput-object v0, v3, v4

    aput-object p2, v3, v1

    const/16 p1, 0x3c

    invoke-direct {p0, p1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(C)V

    iget p1, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->indentAttributeReference:I

    add-int/2addr p1, v2

    iput p1, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->indentAttributeReference:I

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_5

    invoke-direct {p0, v0}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(Ljava/lang/String;)V

    const/16 p1, 0x3a

    invoke-direct {p0, p1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(C)V

    iget p1, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->indentAttributeReference:I

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/2addr v0, v2

    add-int/2addr p1, v0

    iput p1, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->indentAttributeReference:I

    :cond_5
    invoke-direct {p0, p2}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p1

    const/16 p2, 0x14

    if-le p1, p2, :cond_6

    move p1, p2

    :cond_6
    iget p2, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->indentAttributeReference:I

    add-int/2addr p2, p1

    iput p2, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->indentAttributeReference:I

    iput-boolean v2, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->pending:Z

    return-object p0
.end method

.method public text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    invoke-direct {p0, v0, v0}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->check(ZZ)V

    iget-object v1, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->indent:[Z

    iget v2, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->depth:I

    aput-boolean v0, v1, v2

    const/4 v0, -0x1

    invoke-direct {p0, p1, v0}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->writeEscaped(Ljava/lang/String;I)V

    return-object p0
.end method

.method public text([CII)Lorg/xmlpull/v1/XmlSerializer;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Ljava/lang/String;

    invoke-direct {v0, p1, p2, p3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {p0, v0}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    return-object p0
.end method
