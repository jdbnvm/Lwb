.class public Lcom/reandroid/xml/kxml2/KXmlSerializer;
.super Ljava/lang/Object;
.source "KXmlSerializer.java"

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

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x2000

    .line 31
    new-array v0, v0, [C

    iput-object v0, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->mText:[C

    const/16 v0, 0xc

    .line 37
    new-array v0, v0, [Ljava/lang/String;

    iput-object v0, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->elementStack:[Ljava/lang/String;

    const/4 v0, 0x4

    .line 38
    new-array v1, v0, [I

    iput-object v1, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->nspCounts:[I

    const/16 v1, 0x8

    .line 39
    new-array v1, v1, [Ljava/lang/String;

    iput-object v1, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->nspStack:[Ljava/lang/String;

    .line 40
    new-array v0, v0, [Z

    iput-object v0, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->indent:[Z

    const/4 v0, 0x1

    .line 46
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

    .line 59
    iget v0, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->mPos:I

    const/16 v1, 0x2000

    if-lt v0, v1, :cond_0

    .line 60
    invoke-direct {p0}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->flushBuffer()V

    .line 62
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

    .line 97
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

    .line 67
    iget v0, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->mPos:I

    const/16 v1, 0x2000

    if-ne v0, v1, :cond_0

    .line 68
    invoke-direct {p0}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->flushBuffer()V

    .line 70
    :cond_0
    iget v0, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->mPos:I

    rsub-int v1, v0, 0x2000

    if-le v1, p3, :cond_1

    move v1, p3

    :cond_1
    add-int v2, p2, v1

    .line 74
    iget-object v3, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->mText:[C

    invoke-virtual {p1, p2, v2, v3, v0}, Ljava/lang/String;->getChars(II[CI)V

    sub-int/2addr p3, v1

    .line 77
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

    .line 83
    iget v0, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->mPos:I

    const/16 v1, 0x2000

    if-ne v0, v1, :cond_0

    .line 84
    invoke-direct {p0}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->flushBuffer()V

    .line 86
    :cond_0
    iget v0, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->mPos:I

    rsub-int v1, v0, 0x2000

    if-le v1, p1, :cond_1

    move v1, p1

    .line 90
    :cond_1
    iget-object v2, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->mText:[C

    add-int v3, v0, v1

    const/16 v4, 0x20

    invoke-static {v2, v0, v3, v4}, Ljava/util/Arrays;->fill([CIIC)V

    sub-int/2addr p1, v1

    .line 92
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

    .line 612
    invoke-virtual {p0}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->isEnableIndentAttributes()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->firstAttributeWritten:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->indent:[Z

    iget v1, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->depth:I

    aget-boolean v0, v0, v1

    if-eqz v0, :cond_0

    .line 615
    iget v0, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->indentAttributeReference:I

    if-lez v0, :cond_0

    const/16 v1, 0xd

    .line 619
    invoke-direct {p0, v1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(C)V

    const/16 v1, 0xa

    .line 620
    invoke-direct {p0, v1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(C)V

    .line 621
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

    .line 109
    iget-boolean v0, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->pending:Z

    if-nez v0, :cond_0

    return-void

    .line 113
    :cond_0
    iget v0, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->depth:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->depth:I

    const/4 v2, 0x0

    .line 114
    iput-boolean v2, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->pending:Z

    .line 116
    iget-object v3, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->indent:[Z

    array-length v4, v3

    if-gt v4, v1, :cond_1

    add-int/lit8 v0, v0, 0x5

    .line 117
    new-array v0, v0, [Z

    .line 118
    invoke-static {v3, v2, v0, v2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 119
    iput-object v0, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->indent:[Z

    move-object v3, v0

    .line 121
    :cond_1
    iget v0, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->depth:I

    add-int/lit8 v1, v0, -0x1

    aget-boolean v1, v3, v1

    aput-boolean v1, v3, v0

    .line 123
    iget-object v1, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->nspCounts:[I

    add-int/lit8 v0, v0, -0x1

    aget v0, v1, v0

    :goto_0
    iget-object v1, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->nspCounts:[I

    iget v3, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->depth:I

    aget v4, v1, v3

    if-ge v0, v4, :cond_6

    if-nez p2, :cond_2

    .line 125
    const-string v1, " xmlns"

    invoke-direct {p0, v1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(Ljava/lang/String;)V

    .line 127
    :cond_2
    iget-object v1, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->nspStack:[Ljava/lang/String;

    shl-int/lit8 v3, v0, 0x1

    aget-object v1, v1, v3

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3

    if-nez p2, :cond_4

    const/16 v1, 0x3a

    .line 129
    invoke-direct {p0, v1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(C)V

    .line 130
    iget-object v1, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->nspStack:[Ljava/lang/String;

    aget-object v1, v1, v3

    invoke-direct {p0, v1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(Ljava/lang/String;)V

    goto :goto_1

    .line 132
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

    .line 133
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Cannot set default namespace for elements in no namespace"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_4
    :goto_1
    if-nez p2, :cond_5

    .line 136
    const-string v1, "=\""

    invoke-direct {p0, v1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(Ljava/lang/String;)V

    .line 137
    iget-object v1, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->nspStack:[Ljava/lang/String;

    add-int/lit8 v3, v3, 0x1

    aget-object v1, v1, v3

    const/16 v3, 0x22

    invoke-direct {p0, v1, v3}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->writeEscaped(Ljava/lang/String;I)V

    .line 138
    invoke-direct {p0, v3}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(C)V

    :cond_5
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 142
    :cond_6
    array-length v0, v1

    add-int/lit8 v4, v3, 0x1

    if-gt v0, v4, :cond_7

    add-int/lit8 v0, v3, 0x8

    .line 143
    new-array v0, v0, [I

    add-int/lit8 v3, v3, 0x1

    .line 144
    invoke-static {v1, v2, v0, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 145
    iput-object v0, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->nspCounts:[I

    move-object v1, v0

    .line 148
    :cond_7
    iget v0, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->depth:I

    add-int/lit8 v2, v0, 0x1

    aget v0, v1, v0

    aput v0, v1, v2

    if-eqz p1, :cond_8

    if-nez p2, :cond_8

    .line 150
    const-string p1, " />"

    invoke-direct {p0, p1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(Ljava/lang/String;)V

    return-void

    :cond_8
    const/16 p1, 0x3e

    .line 152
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

    .line 101
    iget v0, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->mPos:I

    if-lez v0, :cond_0

    .line 102
    iget-object v1, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->writer:Ljava/io/Writer;

    iget-object v2, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->mText:[C

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3, v0}, Ljava/io/Writer;->write([CII)V

    .line 103
    iget-object v0, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->writer:Ljava/io/Writer;

    invoke-virtual {v0}, Ljava/io/Writer;->flush()V

    .line 104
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

    .line 238
    iget-object v0, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->nspCounts:[I

    .line 239
    iget v1, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->depth:I

    .line 240
    iget-object v2, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->nspStack:[Ljava/lang/String;

    add-int/lit8 v1, v1, 0x1

    .line 242
    aget v3, v0, v1

    shl-int/lit8 v3, v3, 0x1

    add-int/lit8 v3, v3, -0x2

    :goto_0
    const/4 v4, 0x0

    if-ltz v3, :cond_4

    add-int/lit8 v5, v3, 0x1

    .line 243
    aget-object v5, v2, v5

    invoke-virtual {v5, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    if-nez p2, :cond_0

    aget-object v5, v2, v3

    .line 245
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_3

    .line 246
    :cond_0
    aget-object v5, v2, v3

    add-int/lit8 v6, v3, 0x2

    .line 247
    :goto_1
    aget v7, v0, v1

    shl-int/lit8 v7, v7, 0x1

    if-ge v6, v7, :cond_1

    .line 248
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

    .line 264
    :cond_5
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_6

    .line 265
    const-string p2, ""

    goto :goto_4

    .line 268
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

    .line 269
    aget p3, v0, v1

    shl-int/lit8 p3, p3, 0x1

    add-int/lit8 p3, p3, -0x2

    :goto_2
    if-ltz p3, :cond_8

    .line 270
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

    .line 279
    :goto_4
    iget-boolean p3, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->pending:Z

    const/4 v0, 0x0

    .line 280
    iput-boolean v0, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->pending:Z

    .line 281
    invoke-virtual {p0, p2, p1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->setPrefix(Ljava/lang/String;Ljava/lang/String;)V

    .line 282
    iput-boolean p3, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->pending:Z

    return-object p2
.end method

.method private static reportInvalidCharacter(C)V
    .locals 3

    .line 200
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

    .line 157
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_c

    .line 159
    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x9

    .line 160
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

    .line 180
    const-string v2, "&quot;"

    goto :goto_1

    :cond_0
    const-string v2, "&apos;"

    :goto_1
    invoke-direct {p0, v2}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(Ljava/lang/String;)V

    goto/16 :goto_2

    :cond_1
    const/16 v3, 0x20

    .line 183
    const-string v5, ";"

    if-lt v2, v3, :cond_2

    const v3, 0xd7ff

    if-le v2, v3, :cond_3

    :cond_2
    const v3, 0xe000

    if-lt v2, v3, :cond_5

    const v3, 0xfffd

    if-gt v2, v3, :cond_5

    .line 185
    :cond_3
    iget-boolean v3, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->unicode:Z

    if-nez v3, :cond_4

    const/16 v3, 0x7f

    if-lt v2, v3, :cond_4

    .line 188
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

    .line 186
    :cond_4
    invoke-direct {p0, v2}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(C)V

    goto :goto_2

    .line 190
    :cond_5
    invoke-static {v2}, Ljava/lang/Character;->isHighSurrogate(C)Z

    move-result v3

    if-eqz v3, :cond_6

    add-int/lit8 v3, v0, -0x1

    if-ge v1, v3, :cond_6

    add-int/lit8 v1, v1, 0x1

    .line 191
    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-direct {p0, v2, v3}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->writeSurrogate(CC)V

    goto :goto_2

    .line 194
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

    .line 173
    :cond_7
    const-string v2, "&gt;"

    invoke-direct {p0, v2}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(Ljava/lang/String;)V

    goto :goto_2

    .line 176
    :cond_8
    const-string v2, "&lt;"

    invoke-direct {p0, v2}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(Ljava/lang/String;)V

    goto :goto_2

    .line 170
    :cond_9
    const-string v2, "&amp;"

    invoke-direct {p0, v2}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(Ljava/lang/String;)V

    goto :goto_2

    :cond_a
    const/4 v3, -0x1

    if-ne p2, v3, :cond_b

    .line 165
    invoke-direct {p0, v2}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(C)V

    goto :goto_2

    .line 167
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

    .line 588
    invoke-static {p2}, Ljava/lang/Character;->isLowSurrogate(C)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 592
    invoke-static {p1, p2}, Ljava/lang/Character;->toCodePoint(CC)I

    move-result p1

    .line 593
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

    .line 589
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

    .line 590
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

    .line 436
    iget-boolean v0, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->pending:Z

    if-eqz v0, :cond_4

    .line 439
    const-string v0, ""

    if-nez p1, :cond_0

    move-object p1, v0

    .line 442
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_1

    const/4 v0, 0x0

    .line 443
    invoke-direct {p0, p1, v0, v2}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->getPrefix(Ljava/lang/String;ZZ)Ljava/lang/String;

    move-result-object v0

    .line 444
    :cond_1
    invoke-direct {p0}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->attributeIndent()V

    const/16 p1, 0x20

    .line 445
    invoke-direct {p0, p1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(C)V

    .line 446
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_2

    .line 447
    invoke-direct {p0, v0}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(Ljava/lang/String;)V

    const/16 p1, 0x3a

    .line 448
    invoke-direct {p0, p1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(C)V

    .line 450
    :cond_2
    invoke-direct {p0, p2}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(Ljava/lang/String;)V

    const/16 p1, 0x3d

    .line 451
    invoke-direct {p0, p1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(C)V

    const/16 p1, 0x22

    .line 452
    invoke-virtual {p3, p1}, Ljava/lang/String;->indexOf(I)I

    move-result p2

    const/4 v0, -0x1

    if-eq p2, v0, :cond_3

    const/16 p1, 0x27

    .line 453
    :cond_3
    invoke-direct {p0, p1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(C)V

    .line 454
    invoke-direct {p0, p3, p1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->writeEscaped(Ljava/lang/String;I)V

    .line 455
    invoke-direct {p0, p1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(C)V

    .line 456
    iput-boolean v2, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->firstAttributeWritten:Z

    return-object p0

    .line 437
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

    .line 565
    invoke-direct {p0, v0, v0}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->check(ZZ)V

    .line 566
    const-string v1, "]]]]><![CDATA[>"

    const-string v2, "]]>"

    invoke-virtual {p1, v2, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    .line 567
    const-string v1, "<![CDATA["

    invoke-direct {p0, v1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(Ljava/lang/String;)V

    .line 568
    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v0, v3, :cond_4

    .line 569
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

    .line 575
    :cond_1
    invoke-static {v3}, Ljava/lang/Character;->isHighSurrogate(C)Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    if-ge v0, v4, :cond_2

    .line 577
    invoke-direct {p0, v2}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(Ljava/lang/String;)V

    add-int/lit8 v0, v0, 0x1

    .line 578
    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-direct {p0, v3, v4}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->writeSurrogate(CC)V

    .line 579
    invoke-direct {p0, v1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(Ljava/lang/String;)V

    goto :goto_1

    .line 581
    :cond_2
    invoke-static {v3}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->reportInvalidCharacter(C)V

    goto :goto_1

    .line 574
    :cond_3
    invoke-direct {p0, v3}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(C)V

    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 584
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

    .line 597
    invoke-direct {p0, v0, v0}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->check(ZZ)V

    .line 598
    const-string v0, "<!--"

    invoke-direct {p0, v0}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(Ljava/lang/String;)V

    .line 599
    invoke-direct {p0, p1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(Ljava/lang/String;)V

    .line 600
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

    .line 204
    const-string v0, "<!DOCTYPE"

    invoke-direct {p0, v0}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(Ljava/lang/String;)V

    .line 205
    invoke-direct {p0, p1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(Ljava/lang/String;)V

    const/16 p1, 0x3e

    .line 206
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

    .line 210
    :goto_0
    iget v0, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->depth:I

    if-lez v0, :cond_0

    .line 211
    iget-object v1, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->elementStack:[Ljava/lang/String;

    mul-int/lit8 v2, v0, 0x3

    add-int/lit8 v2, v2, -0x3

    aget-object v2, v1, v2

    mul-int/lit8 v0, v0, 0x3

    add-int/lit8 v0, v0, -0x1

    aget-object v0, v1, v0

    invoke-virtual {p0, v2, v0}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    goto :goto_0

    .line 213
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

    .line 466
    iget-boolean v0, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->pending:Z

    const/4 v1, 0x1

    if-nez v0, :cond_0

    .line 467
    iget v0, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->depth:I

    sub-int/2addr v0, v1

    iput v0, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->depth:I

    .line 469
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

    .line 472
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    :goto_0
    iget-object v0, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->elementStack:[Ljava/lang/String;

    iget v2, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->depth:I

    mul-int/lit8 v2, v2, 0x3

    add-int/lit8 v2, v2, 0x2

    aget-object v0, v0, v2

    .line 473
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 477
    iget-boolean p1, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->pending:Z

    if-eqz p1, :cond_2

    const/4 p1, 0x0

    .line 478
    invoke-direct {p0, v1, p1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->check(ZZ)V

    .line 479
    iget p1, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->depth:I

    sub-int/2addr p1, v1

    iput p1, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->depth:I

    goto :goto_1

    .line 482
    :cond_2
    iget-object p1, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->indent:[Z

    iget v0, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->depth:I

    add-int/2addr v0, v1

    aget-boolean p1, p1, v0

    if-eqz p1, :cond_3

    const/16 p1, 0xd

    .line 483
    invoke-direct {p0, p1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(C)V

    const/16 p1, 0xa

    .line 484
    invoke-direct {p0, p1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(C)V

    .line 485
    iget p1, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->depth:I

    shl-int/2addr p1, v1

    invoke-direct {p0, p1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->appendSpace(I)V

    .line 487
    :cond_3
    const-string p1, "</"

    invoke-direct {p0, p1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(Ljava/lang/String;)V

    .line 488
    iget-object p1, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->elementStack:[Ljava/lang/String;

    iget v0, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->depth:I

    mul-int/lit8 v0, v0, 0x3

    add-int/2addr v0, v1

    aget-object p1, p1, v0

    .line 489
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4

    .line 490
    invoke-direct {p0, p1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(Ljava/lang/String;)V

    const/16 p1, 0x3a

    .line 491
    invoke-direct {p0, p1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(C)V

    .line 493
    :cond_4
    invoke-direct {p0, p2}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(Ljava/lang/String;)V

    const/16 p1, 0x3e

    .line 494
    invoke-direct {p0, p1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(C)V

    .line 497
    :goto_1
    iget-object p1, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->nspCounts:[I

    iget p2, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->depth:I

    add-int/lit8 v0, p2, 0x1

    aget p2, p1, p2

    aput p2, p1, v0

    return-object p0

    .line 474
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

    .line 501
    iget-boolean v0, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->pending:Z

    const/4 v1, 0x1

    if-nez v0, :cond_0

    .line 502
    iget v0, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->depth:I

    sub-int/2addr v0, v1

    iput v0, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->depth:I

    .line 504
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

    .line 507
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    :goto_0
    iget-object v0, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->elementStack:[Ljava/lang/String;

    iget v2, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->depth:I

    mul-int/lit8 v2, v2, 0x3

    add-int/lit8 v2, v2, 0x2

    aget-object v0, v0, v2

    .line 508
    invoke-virtual {v0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 512
    iget-boolean p2, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->pending:Z

    if-eqz p2, :cond_2

    .line 513
    invoke-direct {p0, v1, p1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->check(ZZ)V

    .line 514
    iget p1, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->depth:I

    sub-int/2addr p1, v1

    iput p1, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->depth:I

    goto :goto_1

    .line 516
    :cond_2
    iget-object p2, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->indent:[Z

    iget v0, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->depth:I

    add-int/2addr v0, v1

    aget-boolean p2, p2, v0

    if-eqz p2, :cond_3

    if-nez p1, :cond_3

    const/16 p2, 0xd

    .line 518
    invoke-direct {p0, p2}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(C)V

    const/16 p2, 0xa

    .line 519
    invoke-direct {p0, p2}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(C)V

    .line 520
    iget p2, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->depth:I

    shl-int/2addr p2, v1

    invoke-direct {p0, p2}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->appendSpace(I)V

    :cond_3
    if-nez p1, :cond_5

    .line 524
    const-string p1, "</"

    invoke-direct {p0, p1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(Ljava/lang/String;)V

    .line 525
    iget-object p1, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->elementStack:[Ljava/lang/String;

    iget p2, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->depth:I

    mul-int/lit8 p2, p2, 0x3

    add-int/2addr p2, v1

    aget-object p1, p1, p2

    .line 526
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_4

    .line 527
    invoke-direct {p0, p1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(Ljava/lang/String;)V

    const/16 p1, 0x3a

    .line 528
    invoke-direct {p0, p1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(C)V

    .line 530
    :cond_4
    invoke-direct {p0, p3}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(Ljava/lang/String;)V

    const/16 p1, 0x3e

    .line 531
    invoke-direct {p0, p1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(C)V

    .line 535
    :cond_5
    :goto_1
    iget-object p1, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->nspCounts:[I

    iget p2, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->depth:I

    add-int/lit8 p3, p2, 0x1

    aget p2, p1, p2

    aput p2, p1, p3

    return-object p0

    .line 509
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

    .line 217
    invoke-direct {p0, v0, v0}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->check(ZZ)V

    const/16 v0, 0x26

    .line 218
    invoke-direct {p0, v0}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(C)V

    .line 219
    invoke-direct {p0, p1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(Ljava/lang/String;)V

    const/16 p1, 0x3b

    .line 220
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

    .line 461
    invoke-direct {p0, v0, v0}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->check(ZZ)V

    .line 462
    invoke-direct {p0}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->flushBuffer()V

    return-void
.end method

.method public getDepth()I
    .locals 1

    .line 548
    iget-boolean v0, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->pending:Z

    iget p0, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->depth:I

    if-eqz v0, :cond_0

    add-int/lit8 p0, p0, 0x1

    :cond_0
    return p0
.end method

.method public getFeature(Ljava/lang/String;)Z
    .locals 1

    .line 224
    const-string v0, "http://xmlpull.org/v1/doc/features.html#indent-output"

    .line 225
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

    .line 544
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

    .line 540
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

    .line 230
    :try_start_0
    invoke-direct {p0, p1, v0, p2}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->getPrefix(Ljava/lang/String;ZZ)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    .line 233
    new-instance p1, Ljava/lang/RuntimeException;

    invoke-virtual {p0}, Ljava/io/IOException;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public getProperty(Ljava/lang/String;)Ljava/lang/Object;
    .locals 2

    .line 288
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

    .line 292
    invoke-virtual {p0, p1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    return-void
.end method

.method public isEnableIndentAttributes()Z
    .locals 0

    .line 52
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

    .line 605
    invoke-direct {p0, v0, v0}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->check(ZZ)V

    .line 606
    const-string v0, "<?"

    invoke-direct {p0, v0}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(Ljava/lang/String;)V

    .line 607
    invoke-direct {p0, p1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(Ljava/lang/String;)V

    .line 608
    const-string p1, "?>"

    invoke-direct {p0, p1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(Ljava/lang/String;)V

    return-void
.end method

.method public setEnableIndentAttributes(Z)V
    .locals 0

    .line 55
    iput-boolean p1, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->enableIndentAttributes:Z

    return-void
.end method

.method public setFeature(Ljava/lang/String;Z)V
    .locals 1

    .line 296
    const-string v0, "http://xmlpull.org/v1/doc/features.html#indent-output"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 297
    iget-object p1, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->indent:[Z

    iget v0, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->depth:I

    aput-boolean p2, p1, v0

    const/4 p1, 0x0

    .line 298
    iput-boolean p1, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->firstAttributeWritten:Z

    return-void

    .line 300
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

    .line 355
    new-instance v0, Ljava/io/OutputStreamWriter;

    if-nez p2, :cond_0

    invoke-direct {v0, p1}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;)V

    goto :goto_0

    :cond_0
    invoke-direct {v0, p1, p2}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/lang/String;)V

    :goto_0
    invoke-virtual {p0, v0}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->setOutput(Ljava/io/Writer;)V

    .line 358
    iput-object p2, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->encoding:Ljava/lang/String;

    if-eqz p2, :cond_1

    .line 359
    sget-object p1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p2, p1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "utf"

    invoke-virtual {p1, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, 0x1

    .line 360
    iput-boolean p1, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->unicode:Z

    :cond_1
    return-void

    .line 353
    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "os == null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public setOutput(Ljava/io/Writer;)V
    .locals 4

    .line 336
    iput-object p1, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->writer:Ljava/io/Writer;

    .line 337
    iget-object p1, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->nspCounts:[I

    const/4 v0, 0x0

    const/4 v1, 0x2

    aput v1, p1, v0

    const/4 v2, 0x1

    .line 338
    aput v1, p1, v2

    .line 339
    iget-object p1, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->nspStack:[Ljava/lang/String;

    const-string v3, ""

    aput-object v3, p1, v0

    .line 340
    aput-object v3, p1, v2

    .line 341
    const-string v2, "xml"

    aput-object v2, p1, v1

    const/4 v1, 0x3

    .line 342
    const-string v2, "http://www.w3.org/XML/1998/namespace"

    aput-object v2, p1, v1

    .line 343
    iput-boolean v0, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->pending:Z

    .line 344
    iput v0, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->auto:I

    .line 345
    iput v0, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->depth:I

    .line 347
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

    .line 311
    invoke-direct {p0, v0, v0}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->check(ZZ)V

    .line 312
    const-string v1, ""

    if-nez p1, :cond_0

    move-object p1, v1

    :cond_0
    if-nez p2, :cond_1

    move-object p2, v1

    :cond_1
    const/4 v1, 0x1

    .line 318
    invoke-direct {p0, p2, v1, v0}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->getPrefix(Ljava/lang/String;ZZ)Ljava/lang/String;

    move-result-object v2

    .line 319
    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    return-void

    .line 323
    :cond_2
    iget-object v2, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->nspCounts:[I

    iget v3, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->depth:I

    add-int/2addr v3, v1

    aget v4, v2, v3

    add-int/lit8 v5, v4, 0x1

    aput v5, v2, v3

    shl-int/2addr v4, v1

    .line 325
    iget-object v1, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->nspStack:[Ljava/lang/String;

    array-length v2, v1

    add-int/lit8 v3, v4, 0x1

    if-ge v2, v3, :cond_3

    .line 326
    array-length v2, v1

    add-int/lit8 v2, v2, 0x10

    new-array v2, v2, [Ljava/lang/String;

    .line 327
    invoke-static {v1, v0, v2, v0, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 328
    iput-object v2, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->nspStack:[Ljava/lang/String;

    move-object v1, v2

    .line 331
    :cond_3
    aput-object p1, v1, v4

    .line 332
    aput-object p2, v1, v3

    return-void
.end method

.method public setProperty(Ljava/lang/String;Ljava/lang/Object;)V
    .locals 1

    .line 305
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

    .line 365
    const-string v0, "<?xml version=\'1.0\' "

    invoke-direct {p0, v0}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(Ljava/lang/String;)V

    if-eqz p1, :cond_0

    .line 368
    iput-object p1, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->encoding:Ljava/lang/String;

    .line 369
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "utf"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    .line 370
    iput-boolean p1, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->unicode:Z

    .line 373
    :cond_0
    iget-object p1, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->encoding:Ljava/lang/String;

    const-string v0, "\' "

    if-eqz p1, :cond_1

    .line 374
    const-string p1, "encoding=\'"

    invoke-direct {p0, p1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(Ljava/lang/String;)V

    .line 375
    iget-object p1, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->encoding:Ljava/lang/String;

    invoke-direct {p0, p1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(Ljava/lang/String;)V

    .line 376
    invoke-direct {p0, v0}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(Ljava/lang/String;)V

    :cond_1
    if-eqz p2, :cond_3

    .line 379
    const-string p1, "standalone=\'"

    invoke-direct {p0, p1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(Ljava/lang/String;)V

    .line 380
    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_2

    const-string p1, "yes"

    goto :goto_0

    :cond_2
    const-string p1, "no"

    :goto_0
    invoke-direct {p0, p1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(Ljava/lang/String;)V

    .line 381
    invoke-direct {p0, v0}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(Ljava/lang/String;)V

    .line 383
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

    .line 388
    invoke-direct {p0, v0, v0}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->check(ZZ)V

    .line 389
    iput-boolean v0, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->firstAttributeWritten:Z

    .line 390
    iput v0, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->indentAttributeReference:I

    .line 391
    iget-object v1, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->indent:[Z

    iget v2, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->depth:I

    aget-boolean v1, v1, v2

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    const/16 v1, 0xd

    .line 392
    invoke-direct {p0, v1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(C)V

    const/16 v1, 0xa

    .line 393
    invoke-direct {p0, v1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(C)V

    .line 394
    iget v1, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->depth:I

    shl-int/2addr v1, v2

    .line 395
    invoke-direct {p0, v1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->appendSpace(I)V

    .line 396
    iput v1, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->indentAttributeReference:I

    .line 398
    :cond_0
    iget v1, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->depth:I

    mul-int/lit8 v1, v1, 0x3

    .line 399
    iget-object v3, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->elementStack:[Ljava/lang/String;

    array-length v4, v3

    add-int/lit8 v5, v1, 0x3

    if-ge v4, v5, :cond_1

    .line 400
    array-length v4, v3

    add-int/lit8 v4, v4, 0xc

    new-array v4, v4, [Ljava/lang/String;

    .line 401
    invoke-static {v3, v0, v4, v0, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 402
    iput-object v4, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->elementStack:[Ljava/lang/String;

    :cond_1
    if-nez p1, :cond_2

    .line 404
    const-string v0, ""

    goto :goto_0

    .line 405
    :cond_2
    invoke-direct {p0, p1, v2, v2}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->getPrefix(Ljava/lang/String;ZZ)Ljava/lang/String;

    move-result-object v0

    :goto_0
    if-eqz p1, :cond_4

    .line 407
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_4

    .line 408
    iget-object v3, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->nspCounts:[I

    iget v4, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->depth:I

    aget v3, v3, v4

    :goto_1
    iget-object v4, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->nspCounts:[I

    iget v5, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->depth:I

    add-int/2addr v5, v2

    aget v4, v4, v5

    if-ge v3, v4, :cond_4

    .line 409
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

    .line 410
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Cannot set default namespace for elements in no namespace"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 414
    :cond_4
    iget-object v3, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->elementStack:[Ljava/lang/String;

    add-int/lit8 v4, v1, 0x1

    aput-object p1, v3, v1

    add-int/lit8 v1, v1, 0x2

    .line 415
    aput-object v0, v3, v4

    .line 416
    aput-object p2, v3, v1

    const/16 p1, 0x3c

    .line 417
    invoke-direct {p0, p1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(C)V

    .line 418
    iget p1, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->indentAttributeReference:I

    add-int/2addr p1, v2

    iput p1, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->indentAttributeReference:I

    .line 419
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_5

    .line 420
    invoke-direct {p0, v0}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(Ljava/lang/String;)V

    const/16 p1, 0x3a

    .line 421
    invoke-direct {p0, p1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(C)V

    .line 422
    iget p1, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->indentAttributeReference:I

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/2addr v0, v2

    add-int/2addr p1, v0

    iput p1, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->indentAttributeReference:I

    .line 424
    :cond_5
    invoke-direct {p0, p2}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->append(Ljava/lang/String;)V

    .line 425
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p1

    const/16 p2, 0x14

    if-le p1, p2, :cond_6

    move p1, p2

    .line 429
    :cond_6
    iget p2, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->indentAttributeReference:I

    add-int/2addr p2, p1

    iput p2, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->indentAttributeReference:I

    .line 430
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

    .line 552
    invoke-direct {p0, v0, v0}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->check(ZZ)V

    .line 553
    iget-object v1, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->indent:[Z

    iget v2, p0, Lcom/reandroid/xml/kxml2/KXmlSerializer;->depth:I

    aput-boolean v0, v1, v2

    const/4 v0, -0x1

    .line 554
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

    .line 560
    new-instance v0, Ljava/lang/String;

    invoke-direct {v0, p1, p2, p3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {p0, v0}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    return-object p0
.end method
