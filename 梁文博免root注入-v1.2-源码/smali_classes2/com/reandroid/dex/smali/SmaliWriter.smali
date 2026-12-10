.class public Lcom/reandroid/dex/smali/SmaliWriter;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Appendable;
.implements Ljava/io/Closeable;


# static fields
.field private static final INDENT_STEP:I = 0x4


# instance fields
.field private columnNumber:I

.field private comment:Ljava/lang/StringBuilder;

.field private currentRegistersTable:Lcom/reandroid/dex/common/RegistersTable;

.field private indent:I

.field private indentRequested:Z

.field private lineNumber:I

.field private outputStream:Ljava/io/OutputStream;

.field private sequentialLabelFactory:Lcom/reandroid/dex/smali/formatters/SequentialLabelFactory;

.field private stateWritingFields:Z

.field private stateWritingInstructions:Z

.field private state_new_line:Z

.field private writer:Ljava/io/Writer;

.field private writerSetting:Lcom/reandroid/dex/smali/SmaliWriterSetting;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput v0, p0, Lcom/reandroid/dex/smali/SmaliWriter;->lineNumber:I

    iput-boolean v0, p0, Lcom/reandroid/dex/smali/SmaliWriter;->state_new_line:Z

    return-void
.end method

.method public constructor <init>(Lcom/reandroid/dex/smali/SmaliWriterSetting;)V
    .locals 0

    invoke-direct {p0}, Lcom/reandroid/dex/smali/SmaliWriter;-><init>()V

    iput-object p1, p0, Lcom/reandroid/dex/smali/SmaliWriter;->writerSetting:Lcom/reandroid/dex/smali/SmaliWriterSetting;

    return-void
.end method

.method public constructor <init>(Ljava/io/Writer;)V
    .locals 0

    invoke-direct {p0}, Lcom/reandroid/dex/smali/SmaliWriter;-><init>()V

    iput-object p1, p0, Lcom/reandroid/dex/smali/SmaliWriter;->writer:Ljava/io/Writer;

    return-void
.end method

.method private escapeCommentCharacters(Ljava/lang/StringBuilder;Ljava/lang/String;)V
    .locals 4

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p0

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p0, :cond_8

    invoke-virtual {p2, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v2, 0xa

    const/16 v3, 0x5c

    if-ne v1, v2, :cond_0

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/16 v1, 0x6e

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_1

    :cond_0
    const/16 v2, 0x9

    if-ne v1, v2, :cond_1

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/16 v1, 0x74

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_1

    :cond_1
    const/16 v2, 0xd

    if-ne v1, v2, :cond_2

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/16 v1, 0x72

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_1

    :cond_2
    const/16 v2, 0x8

    if-ne v1, v2, :cond_3

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/16 v1, 0x62

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_1

    :cond_3
    const/16 v2, 0xc

    if-ne v1, v2, :cond_4

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/16 v1, 0x66

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_1

    :cond_4
    const/16 v2, 0x20

    if-ne v1, v2, :cond_5

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_1

    :cond_5
    if-lt v1, v2, :cond_7

    invoke-static {v1}, Ljava/lang/Character;->isDefined(C)Z

    move-result v2

    if-eqz v2, :cond_7

    const/16 v2, 0x85

    if-eq v1, v2, :cond_6

    const/16 v2, 0x2028

    if-eq v1, v2, :cond_6

    const/16 v2, 0x2029

    if-eq v1, v2, :cond_6

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_1

    :cond_6
    invoke-static {p1, v1}, Lcom/reandroid/dex/common/DexUtils;->encodeToHexChar(Ljava/lang/StringBuilder;C)V

    goto :goto_1

    :cond_7
    invoke-static {p1, v1}, Lcom/reandroid/dex/common/DexUtils;->encodeToHexChar(Ljava/lang/StringBuilder;C)V

    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_8
    return-void
.end method

.method private flushComment()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/reandroid/dex/smali/SmaliWriter;->comment:Ljava/lang/StringBuilder;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/reandroid/dex/smali/SmaliWriter;->comment:Ljava/lang/StringBuilder;

    return-void
.end method

.method private flushIndent()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-boolean v0, p0, Lcom/reandroid/dex/smali/SmaliWriter;->indentRequested:Z

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/reandroid/dex/smali/SmaliWriter;->writeIndent()V

    :cond_0
    return-void
.end method

.method private getOrCreateSequentialLabelFactory()Lcom/reandroid/dex/smali/formatters/SequentialLabelFactory;
    .locals 2

    iget-object v0, p0, Lcom/reandroid/dex/smali/SmaliWriter;->sequentialLabelFactory:Lcom/reandroid/dex/smali/formatters/SequentialLabelFactory;

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliWriter;->getWriterSetting()Lcom/reandroid/dex/smali/SmaliWriterSetting;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Lcom/reandroid/dex/smali/SmaliWriterSetting;->isSequentialLabel()Z

    move-result v1

    if-eqz v1, :cond_0

    if-nez v0, :cond_1

    new-instance v0, Lcom/reandroid/dex/smali/formatters/SequentialLabelFactory;

    invoke-direct {v0}, Lcom/reandroid/dex/smali/formatters/SequentialLabelFactory;-><init>()V

    iput-object v0, p0, Lcom/reandroid/dex/smali/SmaliWriter;->sequentialLabelFactory:Lcom/reandroid/dex/smali/formatters/SequentialLabelFactory;

    return-object v0

    :cond_0
    const/4 p0, 0x0

    return-object p0

    :cond_1
    return-object v0
.end method

.method public static toString(Lcom/reandroid/dex/smali/SmaliFormat;)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Lcom/reandroid/dex/smali/SmaliWriter;

    invoke-direct {v0}, Lcom/reandroid/dex/smali/SmaliWriter;-><init>()V

    invoke-static {v0, p0}, Lcom/reandroid/dex/smali/SmaliWriter;->toString(Lcom/reandroid/dex/smali/SmaliWriter;Lcom/reandroid/dex/smali/SmaliFormat;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static toString(Lcom/reandroid/dex/smali/SmaliWriter;Lcom/reandroid/dex/smali/SmaliFormat;)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Ljava/io/StringWriter;

    invoke-direct {v0}, Ljava/io/StringWriter;-><init>()V

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->setWriter(Ljava/io/Writer;)V

    invoke-interface {p1, p0}, Lcom/reandroid/dex/smali/SmaliFormat;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliWriter;->close()V

    invoke-virtual {v0}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static toStringSafe(Lcom/reandroid/dex/smali/SmaliFormat;)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x1

    invoke-static {p0, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->toStringSafe(Lcom/reandroid/dex/smali/SmaliFormat;Z)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static toStringSafe(Lcom/reandroid/dex/smali/SmaliFormat;Z)Ljava/lang/String;
    .locals 3

    if-nez p0, :cond_0

    const-string p0, "# null"

    return-object p0

    :cond_0
    new-instance v0, Ljava/io/StringWriter;

    invoke-direct {v0}, Ljava/io/StringWriter;-><init>()V

    new-instance v1, Lcom/reandroid/dex/smali/SmaliWriter;

    invoke-direct {v1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;-><init>(Ljava/io/Writer;)V

    if-nez p1, :cond_1

    invoke-virtual {v1}, Lcom/reandroid/dex/smali/SmaliWriter;->getWriterSetting()Lcom/reandroid/dex/smali/SmaliWriterSetting;

    move-result-object p1

    if-nez p1, :cond_1

    new-instance p1, Lcom/reandroid/dex/smali/SmaliWriterSetting;

    invoke-direct {p1}, Lcom/reandroid/dex/smali/SmaliWriterSetting;-><init>()V

    const/4 v2, 0x0

    invoke-virtual {p1, v2}, Lcom/reandroid/dex/smali/SmaliWriterSetting;->setEnableComments(Z)V

    invoke-virtual {v1, p1}, Lcom/reandroid/dex/smali/SmaliWriter;->setWriterSetting(Lcom/reandroid/dex/smali/SmaliWriterSetting;)V

    :cond_1
    :try_start_0
    invoke-interface {p0, v1}, Lcom/reandroid/dex/smali/SmaliFormat;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    invoke-virtual {v1}, Lcom/reandroid/dex/smali/SmaliWriter;->close()V

    invoke-virtual {v0}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "# "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/io/IOException;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private write(C)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0}, Lcom/reandroid/dex/smali/SmaliWriter;->flushIndent()V

    iget-object v0, p0, Lcom/reandroid/dex/smali/SmaliWriter;->writer:Ljava/io/Writer;

    invoke-virtual {v0, p1}, Ljava/io/Writer;->append(C)Ljava/io/Writer;

    iget p1, p0, Lcom/reandroid/dex/smali/SmaliWriter;->columnNumber:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/reandroid/dex/smali/SmaliWriter;->columnNumber:I

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/reandroid/dex/smali/SmaliWriter;->state_new_line:Z

    return-void
.end method

.method private write(Ljava/lang/CharSequence;II)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    :goto_0
    if-ge p2, p3, :cond_0

    invoke-interface {p1, p2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v0

    invoke-direct {p0, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->write(C)V

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private writeIndent()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/reandroid/dex/smali/SmaliWriter;->indentRequested:Z

    iget-object v1, p0, Lcom/reandroid/dex/smali/SmaliWriter;->writer:Ljava/io/Writer;

    iget p0, p0, Lcom/reandroid/dex/smali/SmaliWriter;->indent:I

    :goto_0
    if-ge v0, p0, :cond_0

    const/16 v2, 0x20

    invoke-virtual {v1, v2}, Ljava/io/Writer;->append(C)Ljava/io/Writer;

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method public append(C)Lcom/reandroid/dex/smali/SmaliWriter;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0, p1}, Lcom/reandroid/dex/smali/SmaliWriter;->write(C)V

    return-object p0
.end method

.method public append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    invoke-direct {p0, p1, v0, v1}, Lcom/reandroid/dex/smali/SmaliWriter;->write(Ljava/lang/CharSequence;II)V

    return-object p0
.end method

.method public append(Ljava/lang/CharSequence;II)Lcom/reandroid/dex/smali/SmaliWriter;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0, p1, p2, p3}, Lcom/reandroid/dex/smali/SmaliWriter;->write(Ljava/lang/CharSequence;II)V

    return-object p0
.end method

.method public bridge synthetic append(C)Ljava/lang/Appendable;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/SmaliWriter;->append(C)Lcom/reandroid/dex/smali/SmaliWriter;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic append(Ljava/lang/CharSequence;II)Ljava/lang/Appendable;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0, p1, p2, p3}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;II)Lcom/reandroid/dex/smali/SmaliWriter;

    move-result-object p0

    return-object p0
.end method

.method public append(D)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-static {p1, p2}, Ljava/lang/Double;->toString(D)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    return-void
.end method

.method public append(F)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-static {p1}, Ljava/lang/Float;->toString(F)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    const/16 p1, 0x66

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/SmaliWriter;->append(C)Lcom/reandroid/dex/smali/SmaliWriter;

    return-void
.end method

.method public appendAll(Ljava/util/Iterator;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator<",
            "+",
            "Lcom/reandroid/dex/smali/SmaliFormat;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendAll(Ljava/util/Iterator;Z)V

    return-void
.end method

.method public appendAll(Ljava/util/Iterator;Z)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator<",
            "+",
            "Lcom/reandroid/dex/smali/SmaliFormat;",
            ">;Z)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    if-eqz p2, :cond_0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliWriter;->newLine()V

    :cond_0
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/smali/SmaliFormat;

    invoke-interface {v0, p0}, Lcom/reandroid/dex/smali/SmaliFormat;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public appendAllWithDoubleNewLine(Ljava/util/Iterator;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator<",
            "+",
            "Lcom/reandroid/dex/smali/SmaliFormat;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lcom/reandroid/dex/smali/SmaliWriter;->state_new_line:Z

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliWriter;->newLine()V

    :cond_0
    iget v0, p0, Lcom/reandroid/dex/smali/SmaliWriter;->indent:I

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliWriter;->newLine()V

    :cond_1
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/smali/SmaliFormat;

    invoke-interface {v0, p0}, Lcom/reandroid/dex/smali/SmaliFormat;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    goto :goto_0

    :cond_2
    return-void
.end method

.method public appendAllWithIndent(Ljava/util/Iterator;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator<",
            "+",
            "Lcom/reandroid/dex/smali/SmaliFormat;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliWriter;->indentPlus()V

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliWriter;->newLine()V

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/smali/SmaliFormat;

    invoke-interface {v0, p0}, Lcom/reandroid/dex/smali/SmaliFormat;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliWriter;->indentMinus()V

    :cond_2
    return-void
.end method

.method public appendComment(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendComment(Ljava/lang/String;Z)V

    return-void
.end method

.method public appendComment(Ljava/lang/String;Z)V
    .locals 2

    invoke-static {p1}, Lcom/reandroid/utils/StringsUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_4

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliWriter;->isEnableComments()Z

    move-result v0

    if-eqz v0, :cond_4

    if-eqz p2, :cond_0

    :try_start_0
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliWriter;->newLine()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    iget-object p2, p0, Lcom/reandroid/dex/smali/SmaliWriter;->comment:Ljava/lang/StringBuilder;

    const/16 v0, 0x20

    if-eqz p2, :cond_1

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/reandroid/dex/smali/SmaliWriter;->columnNumber:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/reandroid/dex/smali/SmaliWriter;->columnNumber:I

    goto :goto_0

    :cond_1
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    iput-object p2, p0, Lcom/reandroid/dex/smali/SmaliWriter;->comment:Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/reandroid/dex/smali/SmaliWriter;->indent:I

    if-nez v1, :cond_2

    iget v1, p0, Lcom/reandroid/dex/smali/SmaliWriter;->columnNumber:I

    if-eqz v1, :cond_3

    :cond_2
    const-string v1, "    "

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_3
    const/16 v1, 0x23

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/reandroid/dex/smali/SmaliWriter;->columnNumber:I

    add-int/lit8 v0, v0, 0x2

    iput v0, p0, Lcom/reandroid/dex/smali/SmaliWriter;->columnNumber:I

    :goto_0
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    invoke-direct {p0, p2, p1}, Lcom/reandroid/dex/smali/SmaliWriter;->escapeCommentCharacters(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->length()I

    move-result p1

    sub-int/2addr p1, v0

    iget p2, p0, Lcom/reandroid/dex/smali/SmaliWriter;->columnNumber:I

    add-int/2addr p2, p1

    iput p2, p0, Lcom/reandroid/dex/smali/SmaliWriter;->columnNumber:I

    :cond_4
    return-void
.end method

.method public appendCommentNewLine(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendComment(Ljava/lang/String;Z)V

    return-void
.end method

.method public appendHex(B)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-static {p1}, Lcom/reandroid/utils/HexUtil;->toSignedHex(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    const/16 p1, 0x74

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/SmaliWriter;->append(C)Lcom/reandroid/dex/smali/SmaliWriter;

    return-void
.end method

.method public appendHex(I)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-static {p1}, Lcom/reandroid/utils/HexUtil;->toSignedHex(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/SmaliWriter;->appendResourceIdComment(I)V

    return-void
.end method

.method public appendHex(IJ)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-static {p2, p3}, Lcom/reandroid/utils/HexUtil;->toSignedHex(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    const/16 p1, 0x74

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/SmaliWriter;->append(C)Lcom/reandroid/dex/smali/SmaliWriter;

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    if-ne p1, v0, :cond_1

    const/16 p1, 0x53

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/SmaliWriter;->append(C)Lcom/reandroid/dex/smali/SmaliWriter;

    goto :goto_0

    :cond_1
    const/16 v0, 0x8

    if-ne p1, v0, :cond_2

    const-wide/32 v0, -0x80000000

    and-long/2addr v0, p2

    const-wide/16 v2, 0x0

    cmp-long p1, v0, v2

    if-eqz p1, :cond_2

    const/16 p1, 0x4c

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/SmaliWriter;->append(C)Lcom/reandroid/dex/smali/SmaliWriter;

    :cond_2
    :goto_0
    invoke-virtual {p0, p2, p3}, Lcom/reandroid/dex/smali/SmaliWriter;->appendResourceIdComment(J)V

    return-void
.end method

.method public appendHex(J)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-static {p1, p2}, Lcom/reandroid/utils/HexUtil;->toSignedHex(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    const/16 v0, 0x4c

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(C)Lcom/reandroid/dex/smali/SmaliWriter;

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/smali/SmaliWriter;->appendResourceIdComment(J)V

    return-void
.end method

.method public appendHex(S)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-static {p1}, Lcom/reandroid/utils/HexUtil;->toSignedHex(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    const/16 p1, 0x53

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/SmaliWriter;->append(C)Lcom/reandroid/dex/smali/SmaliWriter;

    return-void
.end method

.method public appendInteger(I)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    return-void
.end method

.method public appendLabelName(Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliWriter;->getSequentialLabelFactory()Lcom/reandroid/dex/smali/formatters/SequentialLabelFactory;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/smali/formatters/SequentialLabelFactory;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :cond_0
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    return-void
.end method

.method public appendModifiers(Ljava/util/Iterator;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator<",
            "+",
            "Lcom/reandroid/dex/common/Modifier;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/common/Modifier;

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/common/Modifier;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public appendOptional(Lcom/reandroid/dex/smali/SmaliFormat;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p1, :cond_0

    invoke-interface {p1, p0}, Lcom/reandroid/dex/smali/SmaliFormat;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public appendOptional(Lcom/reandroid/dex/smali/SmaliFormat;Ljava/lang/String;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliWriter;->newLine()V

    invoke-virtual {p0, p2}, Lcom/reandroid/dex/smali/SmaliWriter;->appendCommentNewLine(Ljava/lang/String;)V

    invoke-interface {p1, p0}, Lcom/reandroid/dex/smali/SmaliFormat;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    const/4 p0, 0x1

    return p0
.end method

.method public appendRegister(I)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliWriter;->getCurrentRegistersTable()Lcom/reandroid/dex/common/RegistersTable;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-interface {v0, p1}, Lcom/reandroid/dex/common/RegistersTable;->getRegisterFor(I)Lcom/reandroid/dex/common/Register;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/common/Register;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    return-void

    :cond_0
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Current registers table not set"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public appendRequired(Lcom/reandroid/dex/smali/SmaliFormat;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p1, :cond_0

    invoke-interface {p1, p0}, Lcom/reandroid/dex/smali/SmaliFormat;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    return-void

    :cond_0
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Null SmaliFormat"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public appendResourceIdComment(I)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliWriter;->getWriterSetting()Lcom/reandroid/dex/smali/SmaliWriterSetting;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0, p0, p1}, Lcom/reandroid/dex/smali/SmaliWriterSetting;->writeResourceIdComment(Lcom/reandroid/dex/smali/SmaliWriter;I)V

    :cond_0
    return-void
.end method

.method public appendResourceIdComment(J)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliWriter;->getWriterSetting()Lcom/reandroid/dex/smali/SmaliWriterSetting;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0, p0, p1, p2}, Lcom/reandroid/dex/smali/SmaliWriterSetting;->writeResourceIdComment(Lcom/reandroid/dex/smali/SmaliWriter;J)V

    :cond_0
    return-void
.end method

.method public buildLabels(Ljava/util/Iterator;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator<",
            "+",
            "Lcom/reandroid/dex/program/InstructionLabel;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Lcom/reandroid/dex/smali/SmaliWriter;->getOrCreateSequentialLabelFactory()Lcom/reandroid/dex/smali/formatters/SequentialLabelFactory;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/formatters/SequentialLabelFactory;->build(Ljava/util/Iterator;)V

    :cond_0
    return-void
.end method

.method public clearSequentialLabels()V
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliWriter;->getSequentialLabelFactory()Lcom/reandroid/dex/smali/formatters/SequentialLabelFactory;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/formatters/SequentialLabelFactory;->reset()V

    :cond_0
    return-void
.end method

.method public close()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/reandroid/dex/smali/SmaliWriter;->writer:Ljava/io/Writer;

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/reandroid/dex/smali/SmaliWriter;->flushComment()V

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/reandroid/dex/smali/SmaliWriter;->writer:Ljava/io/Writer;

    invoke-virtual {v0}, Ljava/io/Writer;->close()V

    iget-object v0, p0, Lcom/reandroid/dex/smali/SmaliWriter;->outputStream:Ljava/io/OutputStream;

    iput-object v1, p0, Lcom/reandroid/dex/smali/SmaliWriter;->outputStream:Ljava/io/OutputStream;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V

    :cond_0
    return-void
.end method

.method public getColumnNumber()I
    .locals 0

    iget p0, p0, Lcom/reandroid/dex/smali/SmaliWriter;->columnNumber:I

    return p0
.end method

.method public getCommentAppender()Ljava/lang/Appendable;
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliWriter;->isEnableComments()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    iget-object v0, p0, Lcom/reandroid/dex/smali/SmaliWriter;->comment:Ljava/lang/StringBuilder;

    if-nez v0, :cond_3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v0, p0, Lcom/reandroid/dex/smali/SmaliWriter;->comment:Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/reandroid/dex/smali/SmaliWriter;->indent:I

    if-nez v1, :cond_1

    iget v1, p0, Lcom/reandroid/dex/smali/SmaliWriter;->columnNumber:I

    if-eqz v1, :cond_2

    :cond_1
    const-string v1, "    "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_2
    const/16 v1, 0x23

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/16 v1, 0x20

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/reandroid/dex/smali/SmaliWriter;->columnNumber:I

    add-int/lit8 v1, v1, 0x2

    iput v1, p0, Lcom/reandroid/dex/smali/SmaliWriter;->columnNumber:I

    :cond_3
    return-object v0
.end method

.method public getCurrentRegistersTable()Lcom/reandroid/dex/common/RegistersTable;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/smali/SmaliWriter;->currentRegistersTable:Lcom/reandroid/dex/common/RegistersTable;

    return-object p0
.end method

.method public getLineNumber()I
    .locals 0

    iget p0, p0, Lcom/reandroid/dex/smali/SmaliWriter;->lineNumber:I

    return p0
.end method

.method public getSequentialLabelFactory()Lcom/reandroid/dex/smali/formatters/SequentialLabelFactory;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/smali/SmaliWriter;->sequentialLabelFactory:Lcom/reandroid/dex/smali/formatters/SequentialLabelFactory;

    return-object p0
.end method

.method public getWriterSetting()Lcom/reandroid/dex/smali/SmaliWriterSetting;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/smali/SmaliWriter;->writerSetting:Lcom/reandroid/dex/smali/SmaliWriterSetting;

    return-object p0
.end method

.method public indentMinus()V
    .locals 1

    iget v0, p0, Lcom/reandroid/dex/smali/SmaliWriter;->indent:I

    add-int/lit8 v0, v0, -0x4

    iput v0, p0, Lcom/reandroid/dex/smali/SmaliWriter;->indent:I

    if-gez v0, :cond_0

    const/4 v0, 0x0

    iput v0, p0, Lcom/reandroid/dex/smali/SmaliWriter;->indent:I

    :cond_0
    return-void
.end method

.method public indentPlus()V
    .locals 1

    iget v0, p0, Lcom/reandroid/dex/smali/SmaliWriter;->indent:I

    add-int/lit8 v0, v0, 0x4

    iput v0, p0, Lcom/reandroid/dex/smali/SmaliWriter;->indent:I

    return-void
.end method

.method public indentReset()V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Lcom/reandroid/dex/smali/SmaliWriter;->indent:I

    return-void
.end method

.method public isCommentUnicodeStrings()Z
    .locals 3

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliWriter;->getWriterSetting()Lcom/reandroid/dex/smali/SmaliWriterSetting;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/reandroid/dex/smali/SmaliWriterSetting;->isEnableComments()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {v0}, Lcom/reandroid/dex/smali/SmaliWriterSetting;->isCommentUnicodeStrings()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/reandroid/dex/smali/SmaliWriter;->stateWritingFields:Z

    if-nez v0, :cond_0

    iget-boolean p0, p0, Lcom/reandroid/dex/smali/SmaliWriter;->stateWritingInstructions:Z

    if-nez p0, :cond_0

    return v1

    :cond_0
    const/4 p0, 0x1

    return p0

    :cond_1
    return v1
.end method

.method public isEnableComments()Z
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliWriter;->getWriterSetting()Lcom/reandroid/dex/smali/SmaliWriterSetting;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliWriterSetting;->isEnableComments()Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public isLocalRegistersCount()Z
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliWriter;->getWriterSetting()Lcom/reandroid/dex/smali/SmaliWriterSetting;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliWriterSetting;->isLocalRegistersCount()Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public newLine()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->newLine(I)V

    return-void
.end method

.method public newLine(I)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lcom/reandroid/dex/smali/SmaliWriter;->lineNumber:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    iget v0, p0, Lcom/reandroid/dex/smali/SmaliWriter;->columnNumber:I

    if-eqz v0, :cond_1

    :cond_0
    if-nez p1, :cond_2

    :cond_1
    return-void

    :cond_2
    invoke-direct {p0}, Lcom/reandroid/dex/smali/SmaliWriter;->flushComment()V

    const/4 v0, 0x0

    move v2, v0

    :goto_0
    if-ge v2, p1, :cond_3

    iget-object v3, p0, Lcom/reandroid/dex/smali/SmaliWriter;->writer:Ljava/io/Writer;

    const/16 v4, 0xa

    invoke-virtual {v3, v4}, Ljava/io/Writer;->append(C)Ljava/io/Writer;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    iput v0, p0, Lcom/reandroid/dex/smali/SmaliWriter;->columnNumber:I

    iget v0, p0, Lcom/reandroid/dex/smali/SmaliWriter;->lineNumber:I

    add-int/2addr v0, p1

    iput v0, p0, Lcom/reandroid/dex/smali/SmaliWriter;->lineNumber:I

    iput-boolean v1, p0, Lcom/reandroid/dex/smali/SmaliWriter;->state_new_line:Z

    iput-boolean v1, p0, Lcom/reandroid/dex/smali/SmaliWriter;->indentRequested:Z

    return-void
.end method

.method public newLineDouble()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->newLine(I)V

    return-void
.end method

.method public onWriteClass(Lcom/reandroid/dex/key/TypeKey;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliWriter;->getWriterSetting()Lcom/reandroid/dex/smali/SmaliWriterSetting;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/reandroid/dex/smali/SmaliWriterSetting;->isEnableComments()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0, p0, p1}, Lcom/reandroid/dex/smali/SmaliWriterSetting;->writeClassComment(Lcom/reandroid/dex/smali/SmaliWriter;Lcom/reandroid/dex/key/TypeKey;)V

    :cond_0
    return-void
.end method

.method public onWriteMethod(Lcom/reandroid/dex/key/MethodKey;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliWriter;->getWriterSetting()Lcom/reandroid/dex/smali/SmaliWriterSetting;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/reandroid/dex/smali/SmaliWriterSetting;->isEnableComments()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0, p0, p1}, Lcom/reandroid/dex/smali/SmaliWriterSetting;->writeMethodComment(Lcom/reandroid/dex/smali/SmaliWriter;Lcom/reandroid/dex/key/MethodKey;)V

    :cond_0
    return-void
.end method

.method public reset()V
    .locals 2

    const/4 v0, 0x0

    iput v0, p0, Lcom/reandroid/dex/smali/SmaliWriter;->indent:I

    const/4 v1, 0x1

    iput v1, p0, Lcom/reandroid/dex/smali/SmaliWriter;->lineNumber:I

    iput v0, p0, Lcom/reandroid/dex/smali/SmaliWriter;->columnNumber:I

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/reandroid/dex/smali/SmaliWriter;->comment:Ljava/lang/StringBuilder;

    iput-boolean v0, p0, Lcom/reandroid/dex/smali/SmaliWriter;->indentRequested:Z

    return-void
.end method

.method public setCurrentRegistersTable(Lcom/reandroid/dex/common/RegistersTable;)V
    .locals 0

    iput-object p1, p0, Lcom/reandroid/dex/smali/SmaliWriter;->currentRegistersTable:Lcom/reandroid/dex/common/RegistersTable;

    if-nez p1, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliWriter;->clearSequentialLabels()V

    :cond_0
    return-void
.end method

.method public setSequentialLabelFactory(Lcom/reandroid/dex/smali/formatters/SequentialLabelFactory;)V
    .locals 0

    iput-object p1, p0, Lcom/reandroid/dex/smali/SmaliWriter;->sequentialLabelFactory:Lcom/reandroid/dex/smali/formatters/SequentialLabelFactory;

    return-void
.end method

.method public setStateWritingFields(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/reandroid/dex/smali/SmaliWriter;->stateWritingFields:Z

    return-void
.end method

.method public setStateWritingInstructions(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/reandroid/dex/smali/SmaliWriter;->stateWritingInstructions:Z

    return-void
.end method

.method public setWriter(Ljava/io/File;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-static {p1}, Lcom/reandroid/utils/io/FileUtil;->outputStream(Ljava/io/File;)Ljava/io/OutputStream;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/SmaliWriter;->setWriter(Ljava/io/OutputStream;)V

    return-void
.end method

.method public setWriter(Ljava/io/OutputStream;)V
    .locals 2

    new-instance v0, Ljava/io/OutputStreamWriter;

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, p1, v1}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/nio/charset/Charset;)V

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->setWriter(Ljava/io/Writer;)V

    iput-object p1, p0, Lcom/reandroid/dex/smali/SmaliWriter;->outputStream:Ljava/io/OutputStream;

    return-void
.end method

.method public setWriter(Ljava/io/Writer;)V
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliWriter;->reset()V

    iget-object v0, p0, Lcom/reandroid/dex/smali/SmaliWriter;->writer:Ljava/io/Writer;

    if-eq p1, v0, :cond_0

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/reandroid/dex/smali/SmaliWriter;->outputStream:Ljava/io/OutputStream;

    :cond_0
    iput-object p1, p0, Lcom/reandroid/dex/smali/SmaliWriter;->writer:Ljava/io/Writer;

    return-void
.end method

.method public setWriterSetting(Lcom/reandroid/dex/smali/SmaliWriterSetting;)V
    .locals 0

    iput-object p1, p0, Lcom/reandroid/dex/smali/SmaliWriter;->writerSetting:Lcom/reandroid/dex/smali/SmaliWriterSetting;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "line = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliWriter;->getLineNumber()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", column = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliWriter;->getColumnNumber()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
