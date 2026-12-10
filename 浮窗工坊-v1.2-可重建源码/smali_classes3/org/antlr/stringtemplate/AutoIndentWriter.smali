.class public Lorg/antlr/stringtemplate/AutoIndentWriter;
.super Ljava/lang/Object;
.source "AutoIndentWriter.java"

# interfaces
.implements Lorg/antlr/stringtemplate/StringTemplateWriter;


# instance fields
.field protected anchors:[I

.field protected anchors_sp:I

.field protected atStartOfLine:Z

.field protected charPosition:I

.field protected charPositionOfStartOfExpr:I

.field protected indents:Ljava/util/List;

.field protected lineWidth:I

.field protected newline:Ljava/lang/String;

.field protected out:Ljava/io/Writer;


# direct methods
.method public constructor <init>(Ljava/io/Writer;)V
    .locals 1

    .line 88
    const-string v0, "line.separator"

    invoke-static {v0}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lorg/antlr/stringtemplate/AutoIndentWriter;-><init>(Ljava/io/Writer;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/io/Writer;Ljava/lang/String;)V
    .locals 3

    .line 81
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 57
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/antlr/stringtemplate/AutoIndentWriter;->indents:Ljava/util/List;

    const/16 v1, 0xa

    .line 62
    new-array v1, v1, [I

    iput-object v1, p0, Lorg/antlr/stringtemplate/AutoIndentWriter;->anchors:[I

    const/4 v1, -0x1

    .line 63
    iput v1, p0, Lorg/antlr/stringtemplate/AutoIndentWriter;->anchors_sp:I

    const/4 v2, 0x1

    .line 69
    iput-boolean v2, p0, Lorg/antlr/stringtemplate/AutoIndentWriter;->atStartOfLine:Z

    const/4 v2, 0x0

    .line 76
    iput v2, p0, Lorg/antlr/stringtemplate/AutoIndentWriter;->charPosition:I

    .line 77
    iput v1, p0, Lorg/antlr/stringtemplate/AutoIndentWriter;->lineWidth:I

    .line 79
    iput v2, p0, Lorg/antlr/stringtemplate/AutoIndentWriter;->charPositionOfStartOfExpr:I

    .line 82
    iput-object p1, p0, Lorg/antlr/stringtemplate/AutoIndentWriter;->out:Ljava/io/Writer;

    const/4 p1, 0x0

    .line 83
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 84
    iput-object p2, p0, Lorg/antlr/stringtemplate/AutoIndentWriter;->newline:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method protected getIndentString(I)Ljava/lang/StringBuffer;
    .locals 2

    .line 245
    new-instance p0, Ljava/lang/StringBuffer;

    invoke-direct {p0}, Ljava/lang/StringBuffer;-><init>()V

    const/4 v0, 0x1

    :goto_0
    if-gt v0, p1, :cond_0

    const/16 v1, 0x20

    .line 247
    invoke-virtual {p0, v1}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-object p0
.end method

.method public getIndentationWidth()I
    .locals 3

    const/4 v0, 0x0

    move v1, v0

    .line 138
    :goto_0
    iget-object v2, p0, Lorg/antlr/stringtemplate/AutoIndentWriter;->indents:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v0, v2, :cond_1

    .line 139
    iget-object v2, p0, Lorg/antlr/stringtemplate/AutoIndentWriter;->indents:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-eqz v2, :cond_0

    .line 141
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    add-int/2addr v1, v2

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method public indent()I
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    move v1, v0

    .line 225
    :goto_0
    iget-object v2, p0, Lorg/antlr/stringtemplate/AutoIndentWriter;->indents:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v0, v2, :cond_1

    .line 226
    iget-object v2, p0, Lorg/antlr/stringtemplate/AutoIndentWriter;->indents:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-eqz v2, :cond_0

    .line 228
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    add-int/2addr v1, v3

    .line 229
    iget-object v3, p0, Lorg/antlr/stringtemplate/AutoIndentWriter;->out:Ljava/io/Writer;

    invoke-virtual {v3, v2}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 232
    :cond_1
    iget v0, p0, Lorg/antlr/stringtemplate/AutoIndentWriter;->charPosition:I

    add-int/2addr v0, v1

    iput v0, p0, Lorg/antlr/stringtemplate/AutoIndentWriter;->charPosition:I

    return v1
.end method

.method public indent(I)I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    :goto_0
    if-gt v0, p1, :cond_0

    .line 238
    iget-object v1, p0, Lorg/antlr/stringtemplate/AutoIndentWriter;->out:Ljava/io/Writer;

    const/16 v2, 0x20

    invoke-virtual {v1, v2}, Ljava/io/Writer;->write(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 240
    :cond_0
    iget v0, p0, Lorg/antlr/stringtemplate/AutoIndentWriter;->charPosition:I

    add-int/2addr v0, p1

    iput v0, p0, Lorg/antlr/stringtemplate/AutoIndentWriter;->charPosition:I

    return p1
.end method

.method public popAnchorPoint()V
    .locals 1

    .line 133
    iget v0, p0, Lorg/antlr/stringtemplate/AutoIndentWriter;->anchors_sp:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lorg/antlr/stringtemplate/AutoIndentWriter;->anchors_sp:I

    return-void
.end method

.method public popIndentation()Ljava/lang/String;
    .locals 1

    .line 119
    iget-object p0, p0, Lorg/antlr/stringtemplate/AutoIndentWriter;->indents:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-interface {p0, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public pushAnchorPoint()V
    .locals 4

    .line 123
    iget v0, p0, Lorg/antlr/stringtemplate/AutoIndentWriter;->anchors_sp:I

    add-int/lit8 v0, v0, 0x1

    iget-object v1, p0, Lorg/antlr/stringtemplate/AutoIndentWriter;->anchors:[I

    array-length v2, v1

    if-lt v0, v2, :cond_0

    .line 124
    array-length v0, v1

    shl-int/lit8 v0, v0, 0x1

    new-array v0, v0, [I

    .line 125
    array-length v2, v1

    add-int/lit8 v2, v2, -0x1

    const/4 v3, 0x0

    invoke-static {v1, v3, v0, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 126
    iput-object v0, p0, Lorg/antlr/stringtemplate/AutoIndentWriter;->anchors:[I

    move-object v1, v0

    .line 128
    :cond_0
    iget v0, p0, Lorg/antlr/stringtemplate/AutoIndentWriter;->anchors_sp:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/antlr/stringtemplate/AutoIndentWriter;->anchors_sp:I

    .line 129
    iget p0, p0, Lorg/antlr/stringtemplate/AutoIndentWriter;->charPosition:I

    aput p0, v1, v0

    return-void
.end method

.method public pushIndentation(Ljava/lang/String;)V
    .locals 3

    .line 106
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/AutoIndentWriter;->getIndentationWidth()I

    move-result v0

    .line 108
    iget v1, p0, Lorg/antlr/stringtemplate/AutoIndentWriter;->anchors_sp:I

    if-ltz v1, :cond_1

    iget-object v2, p0, Lorg/antlr/stringtemplate/AutoIndentWriter;->anchors:[I

    aget v1, v2, v1

    if-le v1, v0, :cond_1

    sub-int/2addr v1, v0

    .line 110
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/AutoIndentWriter;->getIndentString(I)Ljava/lang/StringBuffer;

    move-result-object v0

    if-eqz p1, :cond_0

    .line 111
    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 112
    :cond_0
    iget-object p0, p0, Lorg/antlr/stringtemplate/AutoIndentWriter;->indents:Ljava/util/List;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void

    .line 115
    :cond_1
    iget-object p0, p0, Lorg/antlr/stringtemplate/AutoIndentWriter;->indents:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public setLineWidth(I)V
    .locals 0

    .line 92
    iput p1, p0, Lorg/antlr/stringtemplate/AutoIndentWriter;->lineWidth:I

    return-void
.end method

.method public write(Ljava/lang/String;)I
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    move v1, v0

    move v2, v1

    .line 150
    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v1, v3, :cond_3

    .line 151
    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0xa

    const/16 v5, 0xd

    const/4 v6, 0x1

    if-eq v3, v5, :cond_1

    if-eq v3, v4, :cond_1

    .line 167
    iget-boolean v4, p0, Lorg/antlr/stringtemplate/AutoIndentWriter;->atStartOfLine:Z

    if-eqz v4, :cond_0

    .line 168
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/AutoIndentWriter;->indent()I

    move-result v4

    add-int/2addr v2, v4

    .line 169
    iput-boolean v0, p0, Lorg/antlr/stringtemplate/AutoIndentWriter;->atStartOfLine:Z

    :cond_0
    add-int/2addr v2, v6

    .line 172
    iget-object v4, p0, Lorg/antlr/stringtemplate/AutoIndentWriter;->out:Ljava/io/Writer;

    invoke-virtual {v4, v3}, Ljava/io/Writer;->write(I)V

    .line 173
    iget v3, p0, Lorg/antlr/stringtemplate/AutoIndentWriter;->charPosition:I

    add-int/2addr v3, v6

    iput v3, p0, Lorg/antlr/stringtemplate/AutoIndentWriter;->charPosition:I

    goto :goto_1

    .line 154
    :cond_1
    iput-boolean v6, p0, Lorg/antlr/stringtemplate/AutoIndentWriter;->atStartOfLine:Z

    const/4 v7, -0x1

    .line 155
    iput v7, p0, Lorg/antlr/stringtemplate/AutoIndentWriter;->charPosition:I

    .line 156
    iget-object v7, p0, Lorg/antlr/stringtemplate/AutoIndentWriter;->newline:Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    add-int/2addr v2, v7

    .line 157
    iget-object v7, p0, Lorg/antlr/stringtemplate/AutoIndentWriter;->out:Ljava/io/Writer;

    iget-object v8, p0, Lorg/antlr/stringtemplate/AutoIndentWriter;->newline:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 158
    iget v7, p0, Lorg/antlr/stringtemplate/AutoIndentWriter;->charPosition:I

    add-int/2addr v7, v2

    iput v7, p0, Lorg/antlr/stringtemplate/AutoIndentWriter;->charPosition:I

    if-ne v3, v5, :cond_2

    add-int/lit8 v3, v1, 0x1

    .line 160
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v5

    if-ge v3, v5, :cond_2

    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v5

    if-ne v5, v4, :cond_2

    move v1, v3

    :cond_2
    :goto_1
    add-int/2addr v1, v6

    goto :goto_0

    :cond_3
    return v2
.end method

.method public write(Ljava/lang/String;Ljava/lang/String;)I
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 189
    invoke-virtual {p0, p2}, Lorg/antlr/stringtemplate/AutoIndentWriter;->writeWrapSeparator(Ljava/lang/String;)I

    move-result p2

    .line 190
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/AutoIndentWriter;->write(Ljava/lang/String;)I

    move-result p0

    add-int/2addr p2, p0

    return p2
.end method

.method public writeSeparator(Ljava/lang/String;)I
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 179
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/AutoIndentWriter;->write(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public writeWrapSeparator(Ljava/lang/String;)I
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 197
    iget v0, p0, Lorg/antlr/stringtemplate/AutoIndentWriter;->lineWidth:I

    const/4 v1, -0x1

    const/4 v2, 0x0

    if-eq v0, v1, :cond_2

    if-eqz p1, :cond_2

    iget-boolean v1, p0, Lorg/antlr/stringtemplate/AutoIndentWriter;->atStartOfLine:Z

    if-nez v1, :cond_2

    iget v1, p0, Lorg/antlr/stringtemplate/AutoIndentWriter;->charPosition:I

    if-lt v1, v0, :cond_2

    move v0, v2

    move v1, v0

    .line 204
    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v0, v3, :cond_1

    .line 205
    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v3

    .line 215
    iget-object v4, p0, Lorg/antlr/stringtemplate/AutoIndentWriter;->out:Ljava/io/Writer;

    const/16 v5, 0xa

    add-int/lit8 v1, v1, 0x1

    if-ne v3, v5, :cond_0

    .line 208
    invoke-virtual {v4, v3}, Ljava/io/Writer;->write(I)V

    .line 209
    iput v2, p0, Lorg/antlr/stringtemplate/AutoIndentWriter;->charPosition:I

    .line 210
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/AutoIndentWriter;->indent()I

    move-result v3

    add-int/2addr v1, v3

    goto :goto_1

    .line 215
    :cond_0
    invoke-virtual {v4, v3}, Ljava/io/Writer;->write(I)V

    .line 216
    iget v3, p0, Lorg/antlr/stringtemplate/AutoIndentWriter;->charPosition:I

    add-int/lit8 v3, v3, 0x1

    iput v3, p0, Lorg/antlr/stringtemplate/AutoIndentWriter;->charPosition:I

    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return v1

    :cond_2
    return v2
.end method
