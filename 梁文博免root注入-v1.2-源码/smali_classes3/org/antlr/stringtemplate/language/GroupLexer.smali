.class public Lorg/antlr/stringtemplate/language/GroupLexer;
.super Lantlr/CharScanner;

# interfaces
.implements Lorg/antlr/stringtemplate/language/GroupParserTokenTypes;
.implements Lantlr/TokenStream;


# static fields
.field public static final _tokenSet_0:Lantlr/collections/impl/BitSet;

.field public static final _tokenSet_1:Lantlr/collections/impl/BitSet;

.field public static final _tokenSet_2:Lantlr/collections/impl/BitSet;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lorg/antlr/stringtemplate/language/GroupLexer;->mk_tokenSet_0()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lorg/antlr/stringtemplate/language/GroupLexer;->_tokenSet_0:Lantlr/collections/impl/BitSet;

    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lorg/antlr/stringtemplate/language/GroupLexer;->mk_tokenSet_1()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lorg/antlr/stringtemplate/language/GroupLexer;->_tokenSet_1:Lantlr/collections/impl/BitSet;

    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lorg/antlr/stringtemplate/language/GroupLexer;->mk_tokenSet_2()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lorg/antlr/stringtemplate/language/GroupLexer;->_tokenSet_2:Lantlr/collections/impl/BitSet;

    return-void
.end method

.method public constructor <init>(Lantlr/InputBuffer;)V
    .locals 1

    new-instance v0, Lantlr/LexerSharedInputState;

    invoke-direct {v0, p1}, Lantlr/LexerSharedInputState;-><init>(Lantlr/InputBuffer;)V

    invoke-direct {p0, v0}, Lorg/antlr/stringtemplate/language/GroupLexer;-><init>(Lantlr/LexerSharedInputState;)V

    return-void
.end method

.method public constructor <init>(Lantlr/LexerSharedInputState;)V
    .locals 3

    invoke-direct {p0, p1}, Lantlr/CharScanner;-><init>(Lantlr/LexerSharedInputState;)V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->caseSensitiveLiterals:Z

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/GroupLexer;->setCaseSensitive(Z)V

    new-instance p1, Ljava/util/Hashtable;

    invoke-direct {p1}, Ljava/util/Hashtable;-><init>()V

    iput-object p1, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->literals:Ljava/util/Hashtable;

    iget-object p1, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->literals:Ljava/util/Hashtable;

    new-instance v0, Lantlr/ANTLRHashString;

    const-string v1, "default"

    invoke-direct {v0, v1, p0}, Lantlr/ANTLRHashString;-><init>(Ljava/lang/String;Lantlr/CharScanner;)V

    new-instance v1, Ljava/lang/Integer;

    const/16 v2, 0x15

    invoke-direct {v1, v2}, Ljava/lang/Integer;-><init>(I)V

    invoke-virtual {p1, v0, v1}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p1, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->literals:Ljava/util/Hashtable;

    new-instance v0, Lantlr/ANTLRHashString;

    const-string v1, "group"

    invoke-direct {v0, v1, p0}, Lantlr/ANTLRHashString;-><init>(Ljava/lang/String;Lantlr/CharScanner;)V

    new-instance v1, Ljava/lang/Integer;

    const/4 v2, 0x4

    invoke-direct {v1, v2}, Ljava/lang/Integer;-><init>(I)V

    invoke-virtual {p1, v0, v1}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p1, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->literals:Ljava/util/Hashtable;

    new-instance v0, Lantlr/ANTLRHashString;

    const-string v1, "implements"

    invoke-direct {v0, v1, p0}, Lantlr/ANTLRHashString;-><init>(Ljava/lang/String;Lantlr/CharScanner;)V

    new-instance p0, Ljava/lang/Integer;

    const/4 v1, 0x7

    invoke-direct {p0, v1}, Ljava/lang/Integer;-><init>(I)V

    invoke-virtual {p1, v0, p0}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Ljava/io/InputStream;)V
    .locals 1

    new-instance v0, Lantlr/ByteBuffer;

    invoke-direct {v0, p1}, Lantlr/ByteBuffer;-><init>(Ljava/io/InputStream;)V

    invoke-direct {p0, v0}, Lorg/antlr/stringtemplate/language/GroupLexer;-><init>(Lantlr/InputBuffer;)V

    return-void
.end method

.method public constructor <init>(Ljava/io/Reader;)V
    .locals 1

    new-instance v0, Lantlr/CharBuffer;

    invoke-direct {v0, p1}, Lantlr/CharBuffer;-><init>(Ljava/io/Reader;)V

    invoke-direct {p0, v0}, Lorg/antlr/stringtemplate/language/GroupLexer;-><init>(Lantlr/InputBuffer;)V

    return-void
.end method

.method private static final mk_tokenSet_0()[J
    .locals 4

    const/16 v0, 0x800

    new-array v0, v0, [J

    const/4 v1, 0x0

    const-wide v2, -0x400000001L

    aput-wide v2, v0, v1

    const/4 v1, 0x1

    :goto_0
    const/16 v2, 0x3fe

    if-gt v1, v2, :cond_0

    const-wide/16 v2, -0x1

    aput-wide v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    const/16 v1, 0x3ff

    const-wide v2, 0x7fffffffffffffffL

    aput-wide v2, v0, v1

    return-object v0
.end method

.method private static final mk_tokenSet_1()[J
    .locals 4

    const/16 v0, 0x800

    new-array v0, v0, [J

    const/4 v1, 0x0

    const-wide v2, -0x400000001L

    aput-wide v2, v0, v1

    const/4 v1, 0x1

    const-wide/32 v2, -0x10000001

    aput-wide v2, v0, v1

    const/4 v1, 0x2

    :goto_0
    const/16 v2, 0x3fe

    if-gt v1, v2, :cond_0

    const-wide/16 v2, -0x1

    aput-wide v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    const/16 v1, 0x3ff

    const-wide v2, 0x7fffffffffffffffL

    aput-wide v2, v0, v1

    return-object v0
.end method

.method private static final mk_tokenSet_2()[J
    .locals 4

    const/16 v0, 0x800

    new-array v0, v0, [J

    const/4 v1, 0x0

    const-wide/16 v2, -0x2401

    aput-wide v2, v0, v1

    const/4 v1, 0x1

    :goto_0
    const/16 v2, 0x3fe

    if-gt v1, v2, :cond_0

    const-wide/16 v2, -0x1

    aput-wide v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    const/16 v1, 0x3ff

    const-wide v2, 0x7fffffffffffffffL

    aput-wide v2, v0, v1

    return-object v0
.end method


# virtual methods
.method public final mANONYMOUS_TEMPLATE(Z)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/CharStreamException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    iget-object v1, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v1}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v1

    const/16 v2, 0x7b

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(C)V

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2, v1}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    :goto_0
    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v2

    const/16 v3, 0x7d

    if-eq v2, v3, :cond_5

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v2

    const v4, 0xfffe

    const/16 v5, 0xd

    const/16 v6, 0xa

    const/4 v7, 0x2

    if-eq v2, v6, :cond_0

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v2

    if-ne v2, v5, :cond_3

    :cond_0
    invoke-virtual {p0, v7}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v2

    if-ltz v2, :cond_3

    invoke-virtual {p0, v7}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v2

    if-gt v2, v4, :cond_3

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v2

    if-eq v2, v6, :cond_2

    if-ne v2, v5, :cond_1

    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(C)V

    goto :goto_1

    :cond_1
    new-instance p1, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v0

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/GroupLexer;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/GroupLexer;->getLine()I

    move-result v2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/GroupLexer;->getColumn()I

    move-result p0

    invoke-direct {p1, v0, v1, v2, p0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw p1

    :cond_2
    :goto_1
    invoke-virtual {p0, v6}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(C)V

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/GroupLexer;->newline()V

    goto :goto_0

    :cond_3
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v2

    const/16 v5, 0x5c

    if-ne v2, v5, :cond_4

    invoke-virtual {p0, v7}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v2

    if-ne v2, v3, :cond_4

    iget-object v1, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v1}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v1

    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(C)V

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2, v1}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(C)V

    goto :goto_0

    :cond_4
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v2

    if-ltz v2, :cond_5

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v1

    if-gt v1, v4, :cond_5

    invoke-virtual {p0, v7}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v1

    if-ltz v1, :cond_5

    invoke-virtual {p0, v7}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v1

    if-gt v1, v4, :cond_5

    const v1, 0xffff

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupLexer;->matchNot(C)V

    goto/16 :goto_0

    :cond_5
    iget-object v1, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v1}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v1

    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(C)V

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2, v1}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    if-eqz p1, :cond_6

    const/16 p1, 0x12

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/GroupLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v2

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-direct {v1, v2, v0, v3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {p1, v1}, Lantlr/Token;->setText(Ljava/lang/String;)V

    goto :goto_2

    :cond_6
    const/4 p1, 0x0

    :goto_2
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->_returnToken:Lantlr/Token;

    return-void
.end method

.method public final mASSIGN(Z)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/CharStreamException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/16 v1, 0x3d

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(C)V

    if-eqz p1, :cond_0

    const/16 p1, 0x11

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/GroupLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v2

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-direct {v1, v2, v0, v3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {p1, v1}, Lantlr/Token;->setText(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->_returnToken:Lantlr/Token;

    return-void
.end method

.method public final mAT(Z)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/CharStreamException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/16 v1, 0x40

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(C)V

    if-eqz p1, :cond_0

    const/16 p1, 0xa

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/GroupLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v2

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-direct {v1, v2, v0, v3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {p1, v1}, Lantlr/Token;->setText(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->_returnToken:Lantlr/Token;

    return-void
.end method

.method public final mBIGSTRING(Z)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/CharStreamException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    iget-object v1, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v1}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v1

    const-string v2, "<<"

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(Ljava/lang/String;)V

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2, v1}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v2

    const v3, 0xfffe

    const/16 v4, 0xd

    const/4 v5, 0x2

    const/16 v6, 0xa

    if-eq v2, v6, :cond_0

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v2

    if-ne v2, v4, :cond_3

    :cond_0
    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v2

    if-ltz v2, :cond_3

    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v2

    if-gt v2, v3, :cond_3

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v2

    if-eq v2, v6, :cond_2

    if-ne v2, v4, :cond_1

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(C)V

    iget-object v7, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v7, v2}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    goto :goto_0

    :cond_1
    new-instance p1, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v0

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/GroupLexer;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/GroupLexer;->getLine()I

    move-result v2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/GroupLexer;->getColumn()I

    move-result p0

    invoke-direct {p1, v0, v1, v2, p0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw p1

    :cond_2
    :goto_0
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    invoke-virtual {p0, v6}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(C)V

    iget-object v7, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v7, v2}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/GroupLexer;->newline()V

    goto :goto_1

    :cond_3
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v2

    if-ltz v2, :cond_e

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v2

    if-gt v2, v3, :cond_e

    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v2

    if-ltz v2, :cond_e

    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v2

    if-gt v2, v3, :cond_e

    :goto_1
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v2

    const/16 v7, 0x3e

    if-ne v2, v7, :cond_4

    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v2

    if-eq v2, v7, :cond_c

    :cond_4
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v2

    const/4 v8, 0x3

    if-ne v2, v4, :cond_5

    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v2

    if-ne v2, v6, :cond_5

    invoke-virtual {p0, v8}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v2

    if-ne v2, v7, :cond_5

    const/4 v2, 0x4

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v2

    if-ne v2, v7, :cond_5

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(C)V

    iget-object v7, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v7, v2}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    invoke-virtual {p0, v6}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(C)V

    iget-object v7, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v7, v2}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/GroupLexer;->newline()V

    goto :goto_1

    :cond_5
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v2

    if-ne v2, v6, :cond_6

    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v2

    if-ltz v2, :cond_6

    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v2

    if-gt v2, v3, :cond_6

    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v2

    if-ne v2, v7, :cond_6

    invoke-virtual {p0, v8}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v2

    if-ne v2, v7, :cond_6

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    invoke-virtual {p0, v6}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(C)V

    iget-object v7, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v7, v2}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/GroupLexer;->newline()V

    goto :goto_1

    :cond_6
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v2

    if-eq v2, v6, :cond_7

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v2

    if-ne v2, v4, :cond_a

    :cond_7
    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v2

    if-ltz v2, :cond_a

    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v2

    if-gt v2, v3, :cond_a

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v2

    if-eq v2, v6, :cond_9

    if-ne v2, v4, :cond_8

    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(C)V

    goto :goto_2

    :cond_8
    new-instance p1, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v0

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/GroupLexer;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/GroupLexer;->getLine()I

    move-result v2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/GroupLexer;->getColumn()I

    move-result p0

    invoke-direct {p1, v0, v1, v2, p0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw p1

    :cond_9
    :goto_2
    invoke-virtual {p0, v6}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(C)V

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/GroupLexer;->newline()V

    goto/16 :goto_1

    :cond_a
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v2

    const/16 v8, 0x5c

    if-ne v2, v8, :cond_b

    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v2

    if-ne v2, v7, :cond_b

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    invoke-virtual {p0, v8}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(C)V

    iget-object v8, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v8, v2}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    invoke-virtual {p0, v7}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(C)V

    goto/16 :goto_1

    :cond_b
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v2

    if-ltz v2, :cond_c

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v2

    if-gt v2, v3, :cond_c

    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v2

    if-ltz v2, :cond_c

    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v2

    if-gt v2, v3, :cond_c

    const v2, 0xffff

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/GroupLexer;->matchNot(C)V

    goto/16 :goto_1

    :cond_c
    iget-object v1, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v1}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v1

    const-string v2, ">>"

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(Ljava/lang/String;)V

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2, v1}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    if-eqz p1, :cond_d

    const/16 p1, 0x10

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/GroupLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v2

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-direct {v1, v2, v0, v3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {p1, v1}, Lantlr/Token;->setText(Ljava/lang/String;)V

    goto :goto_3

    :cond_d
    const/4 p1, 0x0

    :goto_3
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->_returnToken:Lantlr/Token;

    return-void

    :cond_e
    new-instance p1, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v0

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/GroupLexer;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/GroupLexer;->getLine()I

    move-result v2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/GroupLexer;->getColumn()I

    move-result p0

    invoke-direct {p1, v0, v1, v2, p0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw p1
.end method

.method public final mCOLON(Z)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/CharStreamException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/16 v1, 0x3a

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(C)V

    if-eqz p1, :cond_0

    const/4 p1, 0x6

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/GroupLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v2

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-direct {v1, v2, v0, v3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {p1, v1}, Lantlr/Token;->setText(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->_returnToken:Lantlr/Token;

    return-void
.end method

.method public final mCOMMA(Z)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/CharStreamException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/16 v1, 0x2c

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(C)V

    if-eqz p1, :cond_0

    const/16 p1, 0x8

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/GroupLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v2

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-direct {v1, v2, v0, v3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {p1, v1}, Lantlr/Token;->setText(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->_returnToken:Lantlr/Token;

    return-void
.end method

.method public final mDEFINED_TO_BE(Z)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/CharStreamException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const-string v1, "::="

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(Ljava/lang/String;)V

    if-eqz p1, :cond_0

    const/16 p1, 0xe

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/GroupLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v2

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-direct {v1, v2, v0, v3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {p1, v1}, Lantlr/Token;->setText(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->_returnToken:Lantlr/Token;

    return-void
.end method

.method public final mDOT(Z)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/CharStreamException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/16 v1, 0x2e

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(C)V

    if-eqz p1, :cond_0

    const/16 p1, 0xb

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/GroupLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v2

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-direct {v1, v2, v0, v3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {p1, v1}, Lantlr/Token;->setText(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->_returnToken:Lantlr/Token;

    return-void
.end method

.method public final mID(Z)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/CharStreamException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v2

    const/16 v3, 0x7a

    const/16 v4, 0x61

    const/16 v5, 0x5a

    const/16 v6, 0x41

    const/16 v7, 0x5f

    packed-switch v2, :pswitch_data_0

    :pswitch_0
    new-instance p1, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v0

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/GroupLexer;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/GroupLexer;->getLine()I

    move-result v2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/GroupLexer;->getColumn()I

    move-result p0

    invoke-direct {p1, v0, v1, v2, p0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw p1

    :pswitch_1
    invoke-virtual {p0, v4, v3}, Lorg/antlr/stringtemplate/language/GroupLexer;->matchRange(CC)V

    goto :goto_0

    :pswitch_2
    invoke-virtual {p0, v7}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(C)V

    goto :goto_0

    :pswitch_3
    invoke-virtual {p0, v6, v5}, Lorg/antlr/stringtemplate/language/GroupLexer;->matchRange(CC)V

    :goto_0
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v2

    const/16 v8, 0x2d

    if-eq v2, v8, :cond_2

    if-eq v2, v7, :cond_1

    packed-switch v2, :pswitch_data_1

    packed-switch v2, :pswitch_data_2

    packed-switch v2, :pswitch_data_3

    const/4 v1, 0x5

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupLexer;->testLiteralsTable(I)I

    move-result v1

    if-eqz p1, :cond_0

    const/4 p1, -0x1

    if-eq v1, p1, :cond_0

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v2

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-direct {v1, v2, v0, v3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {p1, v1}, Lantlr/Token;->setText(Ljava/lang/String;)V

    goto :goto_1

    :cond_0
    const/4 p1, 0x0

    :goto_1
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->_returnToken:Lantlr/Token;

    return-void

    :pswitch_4
    invoke-virtual {p0, v4, v3}, Lorg/antlr/stringtemplate/language/GroupLexer;->matchRange(CC)V

    goto :goto_0

    :pswitch_5
    invoke-virtual {p0, v6, v5}, Lorg/antlr/stringtemplate/language/GroupLexer;->matchRange(CC)V

    goto :goto_0

    :pswitch_6
    const/16 v2, 0x30

    const/16 v8, 0x39

    invoke-virtual {p0, v2, v8}, Lorg/antlr/stringtemplate/language/GroupLexer;->matchRange(CC)V

    goto :goto_0

    :cond_1
    invoke-virtual {p0, v7}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(C)V

    goto :goto_0

    :cond_2
    invoke-virtual {p0, v8}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(C)V

    goto :goto_0

    :pswitch_data_0
    .packed-switch 0x41
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_2
        :pswitch_0
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x30
        :pswitch_6
        :pswitch_6
        :pswitch_6
        :pswitch_6
        :pswitch_6
        :pswitch_6
        :pswitch_6
        :pswitch_6
        :pswitch_6
        :pswitch_6
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x41
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
    .end packed-switch

    :pswitch_data_3
    .packed-switch 0x61
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
    .end packed-switch
.end method

.method public final mLBRACK(Z)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/CharStreamException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/16 v1, 0x5b

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(C)V

    if-eqz p1, :cond_0

    const/16 p1, 0x13

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/GroupLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v2

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-direct {v1, v2, v0, v3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {p1, v1}, Lantlr/Token;->setText(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->_returnToken:Lantlr/Token;

    return-void
.end method

.method public final mLPAREN(Z)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/CharStreamException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/16 v1, 0x28

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(C)V

    if-eqz p1, :cond_0

    const/16 p1, 0xc

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/GroupLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v2

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-direct {v1, v2, v0, v3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {p1, v1}, Lantlr/Token;->setText(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->_returnToken:Lantlr/Token;

    return-void
.end method

.method public final mML_COMMENT(Z)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/CharStreamException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    iget-object p1, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {p1}, Lantlr/ANTLRStringBuffer;->length()I

    const-string p1, "/*"

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(Ljava/lang/String;)V

    :goto_0
    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v0

    const/16 v1, 0x2a

    const/4 v2, 0x2

    if-ne v0, v1, :cond_0

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v0

    const/16 v1, 0x2f

    if-eq v0, v1, :cond_5

    :cond_0
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v0

    const v1, 0xfffe

    const/16 v3, 0xd

    const/16 v4, 0xa

    if-eq v0, v4, :cond_1

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v0

    if-ne v0, v3, :cond_4

    :cond_1
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v0

    if-ltz v0, :cond_4

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v0

    if-gt v0, v1, :cond_4

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v0

    if-eq v0, v4, :cond_3

    if-ne v0, v3, :cond_2

    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(C)V

    goto :goto_1

    :cond_2
    new-instance v0, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result p1

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/GroupLexer;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/GroupLexer;->getLine()I

    move-result v2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/GroupLexer;->getColumn()I

    move-result p0

    invoke-direct {v0, p1, v1, v2, p0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw v0

    :cond_3
    :goto_1
    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(C)V

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/GroupLexer;->newline()V

    goto :goto_0

    :cond_4
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v0

    if-ltz v0, :cond_5

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result p1

    if-gt p1, v1, :cond_5

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result p1

    if-ltz p1, :cond_5

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result p1

    if-gt p1, v1, :cond_5

    const p1, 0xffff

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/GroupLexer;->matchNot(C)V

    goto :goto_0

    :cond_5
    const-string p1, "*/"

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(Ljava/lang/String;)V

    const/4 p1, 0x0

    iput-object p1, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->_returnToken:Lantlr/Token;

    return-void
.end method

.method public final mOPTIONAL(Z)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/CharStreamException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/16 v1, 0x3f

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(C)V

    if-eqz p1, :cond_0

    const/16 p1, 0x18

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/GroupLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v2

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-direct {v1, v2, v0, v3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {p1, v1}, Lantlr/Token;->setText(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->_returnToken:Lantlr/Token;

    return-void
.end method

.method public final mPLUS(Z)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/CharStreamException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/16 v1, 0x2b

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(C)V

    if-eqz p1, :cond_0

    const/16 p1, 0x17

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/GroupLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v2

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-direct {v1, v2, v0, v3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {p1, v1}, Lantlr/Token;->setText(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->_returnToken:Lantlr/Token;

    return-void
.end method

.method public final mRBRACK(Z)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/CharStreamException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/16 v1, 0x5d

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(C)V

    if-eqz p1, :cond_0

    const/16 p1, 0x14

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/GroupLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v2

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-direct {v1, v2, v0, v3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {p1, v1}, Lantlr/Token;->setText(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->_returnToken:Lantlr/Token;

    return-void
.end method

.method public final mRPAREN(Z)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/CharStreamException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/16 v1, 0x29

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(C)V

    if-eqz p1, :cond_0

    const/16 p1, 0xd

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/GroupLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v2

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-direct {v1, v2, v0, v3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {p1, v1}, Lantlr/Token;->setText(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->_returnToken:Lantlr/Token;

    return-void
.end method

.method public final mSEMI(Z)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/CharStreamException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/16 v1, 0x3b

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(C)V

    if-eqz p1, :cond_0

    const/16 p1, 0x9

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/GroupLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v2

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-direct {v1, v2, v0, v3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {p1, v1}, Lantlr/Token;->setText(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->_returnToken:Lantlr/Token;

    return-void
.end method

.method public final mSL_COMMENT(Z)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/CharStreamException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    iget-object p1, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {p1}, Lantlr/ANTLRStringBuffer;->length()I

    const-string p1, "//"

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(Ljava/lang/String;)V

    :goto_0
    sget-object p1, Lorg/antlr/stringtemplate/language/GroupLexer;->_tokenSet_2:Lantlr/collections/impl/BitSet;

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v1

    invoke-virtual {p1, v1}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(Lantlr/collections/impl/BitSet;)V

    goto :goto_0

    :cond_0
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result p1

    const/16 v1, 0xd

    const/16 v2, 0xa

    if-eq p1, v2, :cond_1

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result p1

    if-ne p1, v1, :cond_4

    :cond_1
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result p1

    if-eq p1, v2, :cond_3

    if-ne p1, v1, :cond_2

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(C)V

    goto :goto_1

    :cond_2
    new-instance p1, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v0

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/GroupLexer;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/GroupLexer;->getLine()I

    move-result v2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/GroupLexer;->getColumn()I

    move-result p0

    invoke-direct {p1, v0, v1, v2, p0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw p1

    :cond_3
    :goto_1
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(C)V

    :cond_4
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/GroupLexer;->newline()V

    const/4 p1, 0x0

    iput-object p1, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->_returnToken:Lantlr/Token;

    return-void
.end method

.method public final mSTAR(Z)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/CharStreamException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/16 v1, 0x2a

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(C)V

    if-eqz p1, :cond_0

    const/16 p1, 0x16

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/GroupLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v2

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-direct {v1, v2, v0, v3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {p1, v1}, Lantlr/Token;->setText(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->_returnToken:Lantlr/Token;

    return-void
.end method

.method public final mSTRING(Z)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/CharStreamException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    iget-object v1, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v1}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v1

    const/16 v2, 0x22

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(C)V

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3, v1}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    :goto_0
    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v3

    const/4 v4, 0x2

    const/16 v5, 0x5c

    if-ne v3, v5, :cond_0

    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v3

    if-ne v3, v2, :cond_0

    iget-object v1, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v1}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v1

    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(C)V

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3, v1}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(C)V

    goto :goto_0

    :cond_0
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v3

    if-ne v3, v5, :cond_1

    sget-object v3, Lorg/antlr/stringtemplate/language/GroupLexer;->_tokenSet_0:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v4

    invoke-virtual {v3, v4}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(C)V

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/GroupLexer;->matchNot(C)V

    goto :goto_0

    :cond_1
    sget-object v3, Lorg/antlr/stringtemplate/language/GroupLexer;->_tokenSet_1:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v1

    invoke-virtual {v3, v1}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/GroupLexer;->matchNot(C)V

    goto :goto_0

    :cond_2
    iget-object v1, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v1}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v1

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(C)V

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2, v1}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    if-eqz p1, :cond_3

    const/16 p1, 0xf

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/GroupLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v2

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-direct {v1, v2, v0, v3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {p1, v1}, Lantlr/Token;->setText(Ljava/lang/String;)V

    goto :goto_1

    :cond_3
    const/4 p1, 0x0

    :goto_1
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->_returnToken:Lantlr/Token;

    return-void
.end method

.method public final mWS(Z)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/CharStreamException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    iget-object p1, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {p1}, Lantlr/ANTLRStringBuffer;->length()I

    const/4 p1, 0x0

    :goto_0
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v1

    const/16 v2, 0x9

    if-eq v1, v2, :cond_6

    const/16 v2, 0xd

    const/16 v3, 0xa

    if-eq v1, v3, :cond_3

    const/16 v4, 0xc

    if-eq v1, v4, :cond_2

    if-eq v1, v2, :cond_3

    const/16 v2, 0x20

    if-eq v1, v2, :cond_1

    if-lt p1, v0, :cond_0

    const/4 p1, 0x0

    iput-object p1, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->_returnToken:Lantlr/Token;

    return-void

    :cond_0
    new-instance p1, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v0

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/GroupLexer;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/GroupLexer;->getLine()I

    move-result v2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/GroupLexer;->getColumn()I

    move-result p0

    invoke-direct {p1, v0, v1, v2, p0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw p1

    :cond_1
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(C)V

    goto :goto_2

    :cond_2
    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(C)V

    goto :goto_2

    :cond_3
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v1

    if-eq v1, v3, :cond_5

    if-ne v1, v2, :cond_4

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(C)V

    goto :goto_1

    :cond_4
    new-instance p1, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v0

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/GroupLexer;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/GroupLexer;->getLine()I

    move-result v2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/GroupLexer;->getColumn()I

    move-result p0

    invoke-direct {p1, v0, v1, v2, p0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw p1

    :cond_5
    :goto_1
    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(C)V

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/GroupLexer;->newline()V

    goto :goto_2

    :cond_6
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(C)V

    :goto_2
    add-int/lit8 p1, p1, 0x1

    goto :goto_0
.end method

.method public nextToken()Lantlr/Token;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/TokenStreamException;
        }
    .end annotation

    :cond_0
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/GroupLexer;->resetText()V

    const/4 v0, 0x1

    :try_start_0
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v1

    const/16 v2, 0x9

    if-eq v1, v2, :cond_a

    const/16 v2, 0xa

    if-eq v1, v2, :cond_a

    const/16 v2, 0xc

    if-eq v1, v2, :cond_a

    const/16 v2, 0xd

    if-eq v1, v2, :cond_a

    const/16 v2, 0x20

    if-eq v1, v2, :cond_a

    const/16 v2, 0x22

    if-eq v1, v2, :cond_9

    const/16 v2, 0x2e

    if-eq v1, v2, :cond_8

    const/16 v2, 0x5d

    if-eq v1, v2, :cond_7

    const/16 v2, 0x5f

    if-eq v1, v2, :cond_6

    packed-switch v1, :pswitch_data_0

    packed-switch v1, :pswitch_data_1

    packed-switch v1, :pswitch_data_2

    packed-switch v1, :pswitch_data_3

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v1

    const/4 v2, 0x2

    const/16 v3, 0x3a

    if-ne v1, v3, :cond_1

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v1

    if-ne v1, v3, :cond_1

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/GroupLexer;->mDEFINED_TO_BE(Z)V

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->_returnToken:Lantlr/Token;

    goto/16 :goto_0

    :cond_1
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v1

    const/16 v4, 0x2f

    if-ne v1, v4, :cond_2

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v1

    if-ne v1, v4, :cond_2

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/GroupLexer;->mSL_COMMENT(Z)V

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->_returnToken:Lantlr/Token;

    goto/16 :goto_0

    :cond_2
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v1

    if-ne v1, v4, :cond_3

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v1

    const/16 v2, 0x2a

    if-ne v1, v2, :cond_3

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/GroupLexer;->mML_COMMENT(Z)V

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->_returnToken:Lantlr/Token;

    goto/16 :goto_0

    :cond_3
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v1

    if-ne v1, v3, :cond_4

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/GroupLexer;->mCOLON(Z)V

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->_returnToken:Lantlr/Token;

    goto/16 :goto_0

    :cond_4
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v1

    const v2, 0xffff

    if-ne v1, v2, :cond_5

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/GroupLexer;->uponEOF()V

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/GroupLexer;->makeToken(I)Lantlr/Token;

    move-result-object v0

    iput-object v0, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->_returnToken:Lantlr/Token;

    goto/16 :goto_0

    :cond_5
    new-instance v1, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v0

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/GroupLexer;->getFilename()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/GroupLexer;->getLine()I

    move-result v3

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/GroupLexer;->getColumn()I

    move-result p0

    invoke-direct {v1, v0, v2, v3, p0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw v1

    :pswitch_0
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/GroupLexer;->mANONYMOUS_TEMPLATE(Z)V

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->_returnToken:Lantlr/Token;

    goto/16 :goto_0

    :pswitch_1
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/GroupLexer;->mLBRACK(Z)V

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->_returnToken:Lantlr/Token;

    goto :goto_0

    :pswitch_2
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/GroupLexer;->mAT(Z)V

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->_returnToken:Lantlr/Token;

    goto :goto_0

    :pswitch_3
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/GroupLexer;->mOPTIONAL(Z)V

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->_returnToken:Lantlr/Token;

    goto :goto_0

    :pswitch_4
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/GroupLexer;->mASSIGN(Z)V

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->_returnToken:Lantlr/Token;

    goto :goto_0

    :pswitch_5
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/GroupLexer;->mBIGSTRING(Z)V

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->_returnToken:Lantlr/Token;

    goto :goto_0

    :pswitch_6
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/GroupLexer;->mSEMI(Z)V

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->_returnToken:Lantlr/Token;

    goto :goto_0

    :pswitch_7
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/GroupLexer;->mCOMMA(Z)V

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->_returnToken:Lantlr/Token;

    goto :goto_0

    :pswitch_8
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/GroupLexer;->mPLUS(Z)V

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->_returnToken:Lantlr/Token;

    goto :goto_0

    :pswitch_9
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/GroupLexer;->mSTAR(Z)V

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->_returnToken:Lantlr/Token;

    goto :goto_0

    :pswitch_a
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/GroupLexer;->mRPAREN(Z)V

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->_returnToken:Lantlr/Token;

    goto :goto_0

    :pswitch_b
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/GroupLexer;->mLPAREN(Z)V

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->_returnToken:Lantlr/Token;

    goto :goto_0

    :cond_6
    :pswitch_c
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/GroupLexer;->mID(Z)V

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->_returnToken:Lantlr/Token;

    goto :goto_0

    :cond_7
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/GroupLexer;->mRBRACK(Z)V

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->_returnToken:Lantlr/Token;

    goto :goto_0

    :cond_8
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/GroupLexer;->mDOT(Z)V

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->_returnToken:Lantlr/Token;

    goto :goto_0

    :cond_9
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/GroupLexer;->mSTRING(Z)V

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->_returnToken:Lantlr/Token;

    goto :goto_0

    :cond_a
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/GroupLexer;->mWS(Z)V

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->_returnToken:Lantlr/Token;

    :goto_0
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->_returnToken:Lantlr/Token;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->_returnToken:Lantlr/Token;

    invoke-virtual {v0}, Lantlr/Token;->getType()I

    move-result v0

    iget-object v1, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->_returnToken:Lantlr/Token;

    invoke-virtual {v1, v0}, Lantlr/Token;->setType(I)V

    iget-object p0, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->_returnToken:Lantlr/Token;
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Lantlr/CharStreamException; {:try_start_0 .. :try_end_0} :catch_1

    return-object p0

    :catch_0
    move-exception p0

    :try_start_1
    new-instance v0, Lantlr/TokenStreamRecognitionException;

    invoke-direct {v0, p0}, Lantlr/TokenStreamRecognitionException;-><init>(Lantlr/RecognitionException;)V

    throw v0
    :try_end_1
    .catch Lantlr/CharStreamException; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    move-exception p0

    instance-of v0, p0, Lantlr/CharStreamIOException;

    if-eqz v0, :cond_b

    new-instance v0, Lantlr/TokenStreamIOException;

    check-cast p0, Lantlr/CharStreamIOException;

    iget-object p0, p0, Lantlr/CharStreamIOException;->io:Ljava/io/IOException;

    invoke-direct {v0, p0}, Lantlr/TokenStreamIOException;-><init>(Ljava/io/IOException;)V

    throw v0

    :cond_b
    new-instance v0, Lantlr/TokenStreamException;

    invoke-virtual {p0}, Lantlr/CharStreamException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lantlr/TokenStreamException;-><init>(Ljava/lang/String;)V

    throw v0

    nop

    :pswitch_data_0
    .packed-switch 0x28
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x3b
        :pswitch_6
        :pswitch_5
        :pswitch_4
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x3f
        :pswitch_3
        :pswitch_2
        :pswitch_c
        :pswitch_c
        :pswitch_c
        :pswitch_c
        :pswitch_c
        :pswitch_c
        :pswitch_c
        :pswitch_c
        :pswitch_c
        :pswitch_c
        :pswitch_c
        :pswitch_c
        :pswitch_c
        :pswitch_c
        :pswitch_c
        :pswitch_c
        :pswitch_c
        :pswitch_c
        :pswitch_c
        :pswitch_c
        :pswitch_c
        :pswitch_c
        :pswitch_c
        :pswitch_c
        :pswitch_c
        :pswitch_c
        :pswitch_1
    .end packed-switch

    :pswitch_data_3
    .packed-switch 0x61
        :pswitch_c
        :pswitch_c
        :pswitch_c
        :pswitch_c
        :pswitch_c
        :pswitch_c
        :pswitch_c
        :pswitch_c
        :pswitch_c
        :pswitch_c
        :pswitch_c
        :pswitch_c
        :pswitch_c
        :pswitch_c
        :pswitch_c
        :pswitch_c
        :pswitch_c
        :pswitch_c
        :pswitch_c
        :pswitch_c
        :pswitch_c
        :pswitch_c
        :pswitch_c
        :pswitch_c
        :pswitch_c
        :pswitch_c
        :pswitch_0
    .end packed-switch
.end method
