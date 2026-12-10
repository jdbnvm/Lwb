.class public Lorg/antlr/stringtemplate/language/ActionLexer;
.super Lantlr/CharScanner;

# interfaces
.implements Lorg/antlr/stringtemplate/language/ActionParserTokenTypes;
.implements Lantlr/TokenStream;


# static fields
.field public static final _tokenSet_0:Lantlr/collections/impl/BitSet;

.field public static final _tokenSet_1:Lantlr/collections/impl/BitSet;

.field public static final _tokenSet_2:Lantlr/collections/impl/BitSet;

.field public static final _tokenSet_3:Lantlr/collections/impl/BitSet;

.field public static final _tokenSet_4:Lantlr/collections/impl/BitSet;

.field public static final _tokenSet_5:Lantlr/collections/impl/BitSet;

.field public static final _tokenSet_6:Lantlr/collections/impl/BitSet;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lorg/antlr/stringtemplate/language/ActionLexer;->mk_tokenSet_0()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lorg/antlr/stringtemplate/language/ActionLexer;->_tokenSet_0:Lantlr/collections/impl/BitSet;

    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lorg/antlr/stringtemplate/language/ActionLexer;->mk_tokenSet_1()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lorg/antlr/stringtemplate/language/ActionLexer;->_tokenSet_1:Lantlr/collections/impl/BitSet;

    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lorg/antlr/stringtemplate/language/ActionLexer;->mk_tokenSet_2()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lorg/antlr/stringtemplate/language/ActionLexer;->_tokenSet_2:Lantlr/collections/impl/BitSet;

    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lorg/antlr/stringtemplate/language/ActionLexer;->mk_tokenSet_3()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lorg/antlr/stringtemplate/language/ActionLexer;->_tokenSet_3:Lantlr/collections/impl/BitSet;

    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lorg/antlr/stringtemplate/language/ActionLexer;->mk_tokenSet_4()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lorg/antlr/stringtemplate/language/ActionLexer;->_tokenSet_4:Lantlr/collections/impl/BitSet;

    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lorg/antlr/stringtemplate/language/ActionLexer;->mk_tokenSet_5()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lorg/antlr/stringtemplate/language/ActionLexer;->_tokenSet_5:Lantlr/collections/impl/BitSet;

    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lorg/antlr/stringtemplate/language/ActionLexer;->mk_tokenSet_6()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lorg/antlr/stringtemplate/language/ActionLexer;->_tokenSet_6:Lantlr/collections/impl/BitSet;

    return-void
.end method

.method public constructor <init>(Lantlr/InputBuffer;)V
    .locals 1

    new-instance v0, Lantlr/LexerSharedInputState;

    invoke-direct {v0, p1}, Lantlr/LexerSharedInputState;-><init>(Lantlr/InputBuffer;)V

    invoke-direct {p0, v0}, Lorg/antlr/stringtemplate/language/ActionLexer;-><init>(Lantlr/LexerSharedInputState;)V

    return-void
.end method

.method public constructor <init>(Lantlr/LexerSharedInputState;)V
    .locals 3

    invoke-direct {p0, p1}, Lantlr/CharScanner;-><init>(Lantlr/LexerSharedInputState;)V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->caseSensitiveLiterals:Z

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/ActionLexer;->setCaseSensitive(Z)V

    new-instance p1, Ljava/util/Hashtable;

    invoke-direct {p1}, Ljava/util/Hashtable;-><init>()V

    iput-object p1, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->literals:Ljava/util/Hashtable;

    iget-object p1, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->literals:Ljava/util/Hashtable;

    new-instance v0, Lantlr/ANTLRHashString;

    const-string v1, "super"

    invoke-direct {v0, v1, p0}, Lantlr/ANTLRHashString;-><init>(Ljava/lang/String;Lantlr/CharScanner;)V

    new-instance v1, Ljava/lang/Integer;

    const/16 v2, 0x20

    invoke-direct {v1, v2}, Ljava/lang/Integer;-><init>(I)V

    invoke-virtual {p1, v0, v1}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p1, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->literals:Ljava/util/Hashtable;

    new-instance v0, Lantlr/ANTLRHashString;

    const-string v1, "if"

    invoke-direct {v0, v1, p0}, Lantlr/ANTLRHashString;-><init>(Ljava/lang/String;Lantlr/CharScanner;)V

    new-instance v1, Ljava/lang/Integer;

    const/16 v2, 0x8

    invoke-direct {v1, v2}, Ljava/lang/Integer;-><init>(I)V

    invoke-virtual {p1, v0, v1}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p1, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->literals:Ljava/util/Hashtable;

    new-instance v0, Lantlr/ANTLRHashString;

    const-string v1, "first"

    invoke-direct {v0, v1, p0}, Lantlr/ANTLRHashString;-><init>(Ljava/lang/String;Lantlr/CharScanner;)V

    new-instance v1, Ljava/lang/Integer;

    const/16 v2, 0x1a

    invoke-direct {v1, v2}, Ljava/lang/Integer;-><init>(I)V

    invoke-virtual {p1, v0, v1}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p1, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->literals:Ljava/util/Hashtable;

    new-instance v0, Lantlr/ANTLRHashString;

    const-string v1, "last"

    invoke-direct {v0, v1, p0}, Lantlr/ANTLRHashString;-><init>(Ljava/lang/String;Lantlr/CharScanner;)V

    new-instance v1, Ljava/lang/Integer;

    const/16 v2, 0x1c

    invoke-direct {v1, v2}, Ljava/lang/Integer;-><init>(I)V

    invoke-virtual {p1, v0, v1}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p1, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->literals:Ljava/util/Hashtable;

    new-instance v0, Lantlr/ANTLRHashString;

    const-string v1, "rest"

    invoke-direct {v0, v1, p0}, Lantlr/ANTLRHashString;-><init>(Ljava/lang/String;Lantlr/CharScanner;)V

    new-instance v1, Ljava/lang/Integer;

    const/16 v2, 0x1b

    invoke-direct {v1, v2}, Ljava/lang/Integer;-><init>(I)V

    invoke-virtual {p1, v0, v1}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p1, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->literals:Ljava/util/Hashtable;

    new-instance v0, Lantlr/ANTLRHashString;

    const-string v1, "trunc"

    invoke-direct {v0, v1, p0}, Lantlr/ANTLRHashString;-><init>(Ljava/lang/String;Lantlr/CharScanner;)V

    new-instance v1, Ljava/lang/Integer;

    const/16 v2, 0x1f

    invoke-direct {v1, v2}, Ljava/lang/Integer;-><init>(I)V

    invoke-virtual {p1, v0, v1}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p1, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->literals:Ljava/util/Hashtable;

    new-instance v0, Lantlr/ANTLRHashString;

    const-string v1, "strip"

    invoke-direct {v0, v1, p0}, Lantlr/ANTLRHashString;-><init>(Ljava/lang/String;Lantlr/CharScanner;)V

    new-instance v1, Ljava/lang/Integer;

    const/16 v2, 0x1e

    invoke-direct {v1, v2}, Ljava/lang/Integer;-><init>(I)V

    invoke-virtual {p1, v0, v1}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p1, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->literals:Ljava/util/Hashtable;

    new-instance v0, Lantlr/ANTLRHashString;

    const-string v1, "length"

    invoke-direct {v0, v1, p0}, Lantlr/ANTLRHashString;-><init>(Ljava/lang/String;Lantlr/CharScanner;)V

    new-instance v1, Ljava/lang/Integer;

    const/16 v2, 0x1d

    invoke-direct {v1, v2}, Ljava/lang/Integer;-><init>(I)V

    invoke-virtual {p1, v0, v1}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p1, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->literals:Ljava/util/Hashtable;

    new-instance v0, Lantlr/ANTLRHashString;

    const-string v1, "elseif"

    invoke-direct {v0, v1, p0}, Lantlr/ANTLRHashString;-><init>(Ljava/lang/String;Lantlr/CharScanner;)V

    new-instance p0, Ljava/lang/Integer;

    const/16 v1, 0x12

    invoke-direct {p0, v1}, Ljava/lang/Integer;-><init>(I)V

    invoke-virtual {p1, v0, p0}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Ljava/io/InputStream;)V
    .locals 1

    new-instance v0, Lantlr/ByteBuffer;

    invoke-direct {v0, p1}, Lantlr/ByteBuffer;-><init>(Ljava/io/InputStream;)V

    invoke-direct {p0, v0}, Lorg/antlr/stringtemplate/language/ActionLexer;-><init>(Lantlr/InputBuffer;)V

    return-void
.end method

.method public constructor <init>(Ljava/io/Reader;)V
    .locals 1

    new-instance v0, Lantlr/CharBuffer;

    invoke-direct {v0, p1}, Lantlr/CharBuffer;-><init>(Ljava/io/Reader;)V

    invoke-direct {p0, v0}, Lorg/antlr/stringtemplate/language/ActionLexer;-><init>(Lantlr/InputBuffer;)V

    return-void
.end method

.method private static final mk_tokenSet_0()[J
    .locals 4

    const/16 v0, 0x800

    new-array v0, v0, [J

    const/4 v1, 0x0

    const-wide v2, -0x400000008L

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

.method private static final mk_tokenSet_1()[J
    .locals 4

    const/16 v0, 0x401

    new-array v0, v0, [J

    const/4 v1, 0x0

    const-wide v2, 0x100002600L    # 2.122000597E-314

    aput-wide v2, v0, v1

    const/4 v1, 0x1

    const-wide v2, 0x7fffffe87fffffeL

    aput-wide v2, v0, v1

    return-object v0
.end method

.method private static final mk_tokenSet_2()[J
    .locals 4

    const/16 v0, 0x401

    new-array v0, v0, [J

    const/4 v1, 0x0

    const-wide v2, 0x3ff900100002600L

    aput-wide v2, v0, v1

    const/4 v1, 0x1

    const-wide v2, 0x17fffffe87fffffeL    # 4.38361562792939E-193

    aput-wide v2, v0, v1

    return-object v0
.end method

.method private static final mk_tokenSet_3()[J
    .locals 4

    const/16 v0, 0x401

    new-array v0, v0, [J

    const/4 v1, 0x0

    const-wide v2, 0x100002600L    # 2.122000597E-314

    aput-wide v2, v0, v1

    return-object v0
.end method

.method private static final mk_tokenSet_4()[J
    .locals 4

    const/16 v0, 0x800

    new-array v0, v0, [J

    const/4 v1, 0x0

    const-wide/16 v2, -0x8

    aput-wide v2, v0, v1

    const/4 v1, 0x1

    const-wide v2, -0x2800000010000001L    # -7.880401004424637E115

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

.method private static final mk_tokenSet_5()[J
    .locals 4

    const/16 v0, 0x401

    new-array v0, v0, [J

    const/4 v1, 0x0

    const-wide v2, 0x100100002600L

    aput-wide v2, v0, v1

    return-object v0
.end method

.method private static final mk_tokenSet_6()[J
    .locals 4

    const/16 v0, 0x401

    new-array v0, v0, [J

    const/4 v1, 0x0

    const-wide v2, 0x100100002600L

    aput-wide v2, v0, v1

    const/4 v1, 0x1

    const-wide v2, 0x7fffffe87fffffeL

    aput-wide v2, v0, v1

    return-object v0
.end method


# virtual methods
.method public final mANONYMOUS_TEMPLATE(Z)V
    .locals 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/CharStreamException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    iget-object v1, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v1}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v1

    const/16 v2, 0x7b

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionLexer;->match(C)V

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3, v1}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    sget-object v1, Lorg/antlr/stringtemplate/language/ActionLexer;->_tokenSet_1:Lantlr/collections/impl/BitSet;

    const/4 v3, 0x1

    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v4

    invoke-virtual {v1, v4}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v1

    const/4 v4, 0x2

    const/4 v5, 0x0

    if-eqz v1, :cond_0

    sget-object v1, Lorg/antlr/stringtemplate/language/ActionLexer;->_tokenSet_2:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v6

    invoke-virtual {v1, v6}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionLexer;->mark()I

    move-result v1

    iget-object v6, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->inputState:Lantlr/LexerSharedInputState;

    iget v7, v6, Lantlr/LexerSharedInputState;->guessing:I

    add-int/2addr v7, v3

    iput v7, v6, Lantlr/LexerSharedInputState;->guessing:I

    :try_start_0
    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/ActionLexer;->mTEMPLATE_ARGS(Z)Ljava/util/List;
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0

    move v6, v3

    goto :goto_0

    :catch_0
    move v6, v5

    :goto_0
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionLexer;->rewind(I)V

    iget-object v1, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->inputState:Lantlr/LexerSharedInputState;

    iget v7, v1, Lantlr/LexerSharedInputState;->guessing:I

    sub-int/2addr v7, v3

    iput v7, v1, Lantlr/LexerSharedInputState;->guessing:I

    goto :goto_1

    :cond_0
    move v6, v5

    :goto_1
    const v1, 0xfffe

    const/4 v7, 0x3

    const/16 v8, 0x21

    if-eqz v6, :cond_3

    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/ActionLexer;->mTEMPLATE_ARGS(Z)Ljava/util/List;

    move-result-object v6

    sget-object v9, Lorg/antlr/stringtemplate/language/ActionLexer;->_tokenSet_3:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v10

    invoke-virtual {v9, v10}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v9

    if-eqz v9, :cond_1

    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v9

    if-lt v9, v7, :cond_1

    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v9

    if-gt v9, v1, :cond_1

    iget-object v9, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v9}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v9

    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/ActionLexer;->mWS_CHAR(Z)V

    iget-object v10, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v10, v9}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    goto :goto_2

    :cond_1
    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v9

    if-lt v9, v7, :cond_2

    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v9

    if-gt v9, v1, :cond_2

    :goto_2
    iget-object v9, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->inputState:Lantlr/LexerSharedInputState;

    iget v9, v9, Lantlr/LexerSharedInputState;->guessing:I

    if-nez v9, :cond_4

    new-instance v9, Lorg/antlr/stringtemplate/language/StringTemplateToken;

    new-instance v10, Ljava/lang/String;

    iget-object v11, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v11}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v11

    iget-object v12, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v12}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v12

    sub-int/2addr v12, v0

    invoke-direct {v10, v11, v0, v12}, Ljava/lang/String;-><init>([CII)V

    invoke-direct {v9, v8, v10, v6}, Lorg/antlr/stringtemplate/language/StringTemplateToken;-><init>(ILjava/lang/String;Ljava/util/List;)V

    goto :goto_3

    :cond_2
    new-instance p1, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v0

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionLexer;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionLexer;->getLine()I

    move-result v2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionLexer;->getColumn()I

    move-result p0

    invoke-direct {p1, v0, v1, v2, p0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw p1

    :cond_3
    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v6

    if-lt v6, v7, :cond_c

    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v6

    if-gt v6, v1, :cond_c

    :cond_4
    const/4 v9, 0x0

    :goto_3
    move-object v6, v9

    :goto_4
    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v10

    const/16 v11, 0x5c

    if-ne v10, v11, :cond_5

    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v10

    if-ne v10, v2, :cond_5

    iget-object v10, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v10}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v10

    invoke-virtual {p0, v11}, Lorg/antlr/stringtemplate/language/ActionLexer;->match(C)V

    iget-object v11, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v11, v10}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionLexer;->match(C)V

    goto :goto_4

    :cond_5
    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v10

    const/16 v12, 0x7d

    if-ne v10, v11, :cond_6

    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v10

    if-ne v10, v12, :cond_6

    iget-object v10, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v10}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v10

    invoke-virtual {p0, v11}, Lorg/antlr/stringtemplate/language/ActionLexer;->match(C)V

    iget-object v11, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v11, v10}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    invoke-virtual {p0, v12}, Lorg/antlr/stringtemplate/language/ActionLexer;->match(C)V

    goto :goto_4

    :cond_6
    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v10

    if-ne v10, v11, :cond_7

    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v10

    if-lt v10, v7, :cond_7

    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v10

    if-gt v10, v1, :cond_7

    invoke-virtual {p0, v5, v5}, Lorg/antlr/stringtemplate/language/ActionLexer;->mESC_CHAR(ZZ)V

    goto :goto_4

    :cond_7
    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v10

    if-ne v10, v2, :cond_8

    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/ActionLexer;->mNESTED_ANONYMOUS_TEMPLATE(Z)V

    goto :goto_4

    :cond_8
    sget-object v10, Lorg/antlr/stringtemplate/language/ActionLexer;->_tokenSet_4:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v11

    invoke-virtual {v10, v11}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v10

    if-eqz v10, :cond_9

    invoke-virtual {p0, v12}, Lorg/antlr/stringtemplate/language/ActionLexer;->matchNot(C)V

    goto :goto_4

    :cond_9
    iget-object v1, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->inputState:Lantlr/LexerSharedInputState;

    iget v1, v1, Lantlr/LexerSharedInputState;->guessing:I

    if-nez v1, :cond_a

    if-eqz v9, :cond_a

    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v2

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-direct {v1, v2, v0, v3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {v9, v1}, Lorg/antlr/stringtemplate/language/StringTemplateToken;->setText(Ljava/lang/String;)V

    :cond_a
    iget-object v1, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v1}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v1

    invoke-virtual {p0, v12}, Lorg/antlr/stringtemplate/language/ActionLexer;->match(C)V

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2, v1}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    if-eqz p1, :cond_b

    if-nez v6, :cond_b

    invoke-virtual {p0, v8}, Lorg/antlr/stringtemplate/language/ActionLexer;->makeToken(I)Lantlr/Token;

    move-result-object v6

    new-instance p1, Ljava/lang/String;

    iget-object v1, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v1}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v1

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    sub-int/2addr v2, v0

    invoke-direct {p1, v1, v0, v2}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {v6, p1}, Lantlr/Token;->setText(Ljava/lang/String;)V

    :cond_b
    iput-object v6, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->_returnToken:Lantlr/Token;

    return-void

    :cond_c
    new-instance p1, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v0

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionLexer;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionLexer;->getLine()I

    move-result v2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionLexer;->getColumn()I

    move-result p0

    invoke-direct {p1, v0, v1, v2, p0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw p1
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

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/16 v1, 0x3d

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionLexer;->match(C)V

    if-eqz p1, :cond_0

    const/16 p1, 0x15

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/ActionLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v2

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-direct {v1, v2, v0, v3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {p1, v1}, Lantlr/Token;->setText(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->_returnToken:Lantlr/Token;

    return-void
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

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/16 v1, 0x3a

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionLexer;->match(C)V

    if-eqz p1, :cond_0

    const/16 p1, 0x16

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/ActionLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v2

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-direct {v1, v2, v0, v3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {p1, v1}, Lantlr/Token;->setText(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->_returnToken:Lantlr/Token;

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

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/16 v1, 0x2c

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionLexer;->match(C)V

    if-eqz p1, :cond_0

    const/16 p1, 0x13

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/ActionLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v2

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-direct {v1, v2, v0, v3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {p1, v1}, Lantlr/Token;->setText(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->_returnToken:Lantlr/Token;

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

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/16 v1, 0x2e

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionLexer;->match(C)V

    if-eqz p1, :cond_0

    const/16 p1, 0x19

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/ActionLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v2

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-direct {v1, v2, v0, v3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {p1, v1}, Lantlr/Token;->setText(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->_returnToken:Lantlr/Token;

    return-void
.end method

.method public final mDOTDOTDOT(Z)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/CharStreamException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const-string v1, "..."

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionLexer;->match(Ljava/lang/String;)V

    if-eqz p1, :cond_0

    const/16 p1, 0x26

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/ActionLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v2

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-direct {v1, v2, v0, v3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {p1, v1}, Lantlr/Token;->setText(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->_returnToken:Lantlr/Token;

    return-void
.end method

.method protected final mESC_CHAR(ZZ)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/CharStreamException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/16 v1, 0x5c

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionLexer;->match(C)V

    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v2

    const v3, 0xfffe

    const/4 v4, 0x3

    const/4 v5, 0x2

    const/16 v6, 0x6e

    if-ne v2, v6, :cond_0

    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v2

    if-lt v2, v4, :cond_0

    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v2

    if-gt v2, v3, :cond_0

    invoke-virtual {p0, v6}, Lorg/antlr/stringtemplate/language/ActionLexer;->match(C)V

    iget-object v1, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->inputState:Lantlr/LexerSharedInputState;

    iget v1, v1, Lantlr/LexerSharedInputState;->guessing:I

    if-nez v1, :cond_5

    if-eqz p2, :cond_5

    iget-object p2, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {p2, v0}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    iget-object p2, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    const-string v1, "\n"

    invoke-virtual {p2, v1}, Lantlr/ANTLRStringBuffer;->append(Ljava/lang/String;)V

    goto/16 :goto_0

    :cond_0
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v2

    const/16 v6, 0x72

    if-ne v2, v6, :cond_1

    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v2

    if-lt v2, v4, :cond_1

    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v2

    if-gt v2, v3, :cond_1

    invoke-virtual {p0, v6}, Lorg/antlr/stringtemplate/language/ActionLexer;->match(C)V

    iget-object v1, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->inputState:Lantlr/LexerSharedInputState;

    iget v1, v1, Lantlr/LexerSharedInputState;->guessing:I

    if-nez v1, :cond_5

    if-eqz p2, :cond_5

    iget-object p2, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {p2, v0}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    iget-object p2, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    const-string v1, "\r"

    invoke-virtual {p2, v1}, Lantlr/ANTLRStringBuffer;->append(Ljava/lang/String;)V

    goto/16 :goto_0

    :cond_1
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v2

    const/16 v6, 0x74

    if-ne v2, v6, :cond_2

    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v2

    if-lt v2, v4, :cond_2

    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v2

    if-gt v2, v3, :cond_2

    invoke-virtual {p0, v6}, Lorg/antlr/stringtemplate/language/ActionLexer;->match(C)V

    iget-object v1, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->inputState:Lantlr/LexerSharedInputState;

    iget v1, v1, Lantlr/LexerSharedInputState;->guessing:I

    if-nez v1, :cond_5

    if-eqz p2, :cond_5

    iget-object p2, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {p2, v0}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    iget-object p2, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    const-string v1, "\t"

    invoke-virtual {p2, v1}, Lantlr/ANTLRStringBuffer;->append(Ljava/lang/String;)V

    goto/16 :goto_0

    :cond_2
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v2

    const/16 v6, 0x62

    if-ne v2, v6, :cond_3

    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v2

    if-lt v2, v4, :cond_3

    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v2

    if-gt v2, v3, :cond_3

    invoke-virtual {p0, v6}, Lorg/antlr/stringtemplate/language/ActionLexer;->match(C)V

    iget-object v1, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->inputState:Lantlr/LexerSharedInputState;

    iget v1, v1, Lantlr/LexerSharedInputState;->guessing:I

    if-nez v1, :cond_5

    if-eqz p2, :cond_5

    iget-object p2, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {p2, v0}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    iget-object p2, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    const-string v1, "\u0008"

    invoke-virtual {p2, v1}, Lantlr/ANTLRStringBuffer;->append(Ljava/lang/String;)V

    goto :goto_0

    :cond_3
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v2

    const/16 v6, 0x66

    if-ne v2, v6, :cond_4

    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v2

    if-lt v2, v4, :cond_4

    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v2

    if-gt v2, v3, :cond_4

    invoke-virtual {p0, v6}, Lorg/antlr/stringtemplate/language/ActionLexer;->match(C)V

    iget-object v1, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->inputState:Lantlr/LexerSharedInputState;

    iget v1, v1, Lantlr/LexerSharedInputState;->guessing:I

    if-nez v1, :cond_5

    if-eqz p2, :cond_5

    iget-object p2, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {p2, v0}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    iget-object p2, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    const-string v1, "\u000c"

    invoke-virtual {p2, v1}, Lantlr/ANTLRStringBuffer;->append(Ljava/lang/String;)V

    goto :goto_0

    :cond_4
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v2

    if-lt v2, v4, :cond_7

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v2

    if-gt v2, v3, :cond_7

    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v2

    if-lt v2, v4, :cond_7

    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v2

    if-gt v2, v3, :cond_7

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v1

    const v2, 0xffff

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionLexer;->matchNot(C)V

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->inputState:Lantlr/LexerSharedInputState;

    iget v2, v2, Lantlr/LexerSharedInputState;->guessing:I

    if-nez v2, :cond_5

    if-eqz p2, :cond_5

    iget-object p2, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {p2, v0}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    iget-object p2, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-static {v1}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Lantlr/ANTLRStringBuffer;->append(Ljava/lang/String;)V

    :cond_5
    :goto_0
    if-eqz p1, :cond_6

    const/16 p1, 0x29

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/ActionLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    new-instance p2, Ljava/lang/String;

    iget-object v1, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v1}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v1

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    sub-int/2addr v2, v0

    invoke-direct {p2, v1, v0, v2}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {p1, p2}, Lantlr/Token;->setText(Ljava/lang/String;)V

    goto :goto_1

    :cond_6
    const/4 p1, 0x0

    :goto_1
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->_returnToken:Lantlr/Token;

    return-void

    :cond_7
    new-instance p1, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result p2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionLexer;->getFilename()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionLexer;->getLine()I

    move-result v1

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionLexer;->getColumn()I

    move-result p0

    invoke-direct {p1, p2, v0, v1, p0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw p1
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

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v2

    const/16 v3, 0x7a

    const/16 v4, 0x61

    const/16 v5, 0x5a

    const/16 v6, 0x41

    const/16 v7, 0x5f

    packed-switch v2, :pswitch_data_0

    :pswitch_0
    new-instance p1, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v0

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionLexer;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionLexer;->getLine()I

    move-result v2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionLexer;->getColumn()I

    move-result p0

    invoke-direct {p1, v0, v1, v2, p0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw p1

    :pswitch_1
    invoke-virtual {p0, v4, v3}, Lorg/antlr/stringtemplate/language/ActionLexer;->matchRange(CC)V

    goto :goto_0

    :pswitch_2
    invoke-virtual {p0, v7}, Lorg/antlr/stringtemplate/language/ActionLexer;->match(C)V

    goto :goto_0

    :pswitch_3
    invoke-virtual {p0, v6, v5}, Lorg/antlr/stringtemplate/language/ActionLexer;->matchRange(CC)V

    :goto_0
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v2

    if-eq v2, v7, :cond_1

    packed-switch v2, :pswitch_data_1

    packed-switch v2, :pswitch_data_2

    packed-switch v2, :pswitch_data_3

    const/16 v1, 0x14

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionLexer;->testLiteralsTable(I)I

    move-result v1

    if-eqz p1, :cond_0

    const/4 p1, -0x1

    if-eq v1, p1, :cond_0

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v2

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-direct {v1, v2, v0, v3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {p1, v1}, Lantlr/Token;->setText(Ljava/lang/String;)V

    goto :goto_1

    :cond_0
    const/4 p1, 0x0

    :goto_1
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->_returnToken:Lantlr/Token;

    return-void

    :pswitch_4
    invoke-virtual {p0, v4, v3}, Lorg/antlr/stringtemplate/language/ActionLexer;->matchRange(CC)V

    goto :goto_0

    :pswitch_5
    invoke-virtual {p0, v6, v5}, Lorg/antlr/stringtemplate/language/ActionLexer;->matchRange(CC)V

    goto :goto_0

    :pswitch_6
    const/16 v2, 0x30

    const/16 v8, 0x39

    invoke-virtual {p0, v2, v8}, Lorg/antlr/stringtemplate/language/ActionLexer;->matchRange(CC)V

    goto :goto_0

    :pswitch_7
    const/16 v2, 0x2f

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionLexer;->match(C)V

    goto :goto_0

    :cond_1
    invoke-virtual {p0, v7}, Lorg/antlr/stringtemplate/language/ActionLexer;->match(C)V

    goto :goto_0

    nop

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
    .packed-switch 0x2f
        :pswitch_7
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

.method public final mINT(Z)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/CharStreamException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x1

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v3

    const/16 v4, 0x30

    if-lt v3, v4, :cond_0

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v3

    const/16 v5, 0x39

    if-gt v3, v5, :cond_0

    invoke-virtual {p0, v4, v5}, Lorg/antlr/stringtemplate/language/ActionLexer;->matchRange(CC)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    if-lt v1, v2, :cond_2

    if-eqz p1, :cond_1

    const/16 p1, 0x23

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/ActionLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v2

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-direct {v1, v2, v0, v3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {p1, v1}, Lantlr/Token;->setText(Ljava/lang/String;)V

    goto :goto_1

    :cond_1
    const/4 p1, 0x0

    :goto_1
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->_returnToken:Lantlr/Token;

    return-void

    :cond_2
    new-instance p1, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v0

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionLexer;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionLexer;->getLine()I

    move-result v2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionLexer;->getColumn()I

    move-result p0

    invoke-direct {p1, v0, v1, v2, p0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw p1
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

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/16 v1, 0x5b

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionLexer;->match(C)V

    if-eqz p1, :cond_0

    const/16 p1, 0x24

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/ActionLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v2

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-direct {v1, v2, v0, v3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {p1, v1}, Lantlr/Token;->setText(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->_returnToken:Lantlr/Token;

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

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/16 v1, 0x28

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionLexer;->match(C)V

    if-eqz p1, :cond_0

    const/16 p1, 0x10

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/ActionLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v2

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-direct {v1, v2, v0, v3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {p1, v1}, Lantlr/Token;->setText(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->_returnToken:Lantlr/Token;

    return-void
.end method

.method protected final mNESTED_ANONYMOUS_TEMPLATE(Z)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/CharStreamException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/16 v1, 0x7b

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionLexer;->match(C)V

    :goto_0
    const/4 v2, 0x1

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v3

    const/4 v4, 0x2

    const/16 v5, 0x5c

    if-ne v3, v5, :cond_0

    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v3

    if-ne v3, v1, :cond_0

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/ActionLexer;->match(C)V

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3, v2}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionLexer;->match(C)V

    goto :goto_0

    :cond_0
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v3

    const/16 v6, 0x7d

    if-ne v3, v5, :cond_1

    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v3

    if-ne v3, v6, :cond_1

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/ActionLexer;->match(C)V

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3, v2}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    invoke-virtual {p0, v6}, Lorg/antlr/stringtemplate/language/ActionLexer;->match(C)V

    goto :goto_0

    :cond_1
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v3

    const/4 v7, 0x0

    if-ne v3, v5, :cond_2

    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v3

    const/4 v5, 0x3

    if-lt v3, v5, :cond_2

    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v3

    const v4, 0xfffe

    if-gt v3, v4, :cond_2

    invoke-virtual {p0, v7, v7}, Lorg/antlr/stringtemplate/language/ActionLexer;->mESC_CHAR(ZZ)V

    goto :goto_0

    :cond_2
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v3

    if-ne v3, v1, :cond_3

    invoke-virtual {p0, v7}, Lorg/antlr/stringtemplate/language/ActionLexer;->mNESTED_ANONYMOUS_TEMPLATE(Z)V

    goto :goto_0

    :cond_3
    sget-object v3, Lorg/antlr/stringtemplate/language/ActionLexer;->_tokenSet_4:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v2

    invoke-virtual {v3, v2}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-virtual {p0, v6}, Lorg/antlr/stringtemplate/language/ActionLexer;->matchNot(C)V

    goto :goto_0

    :cond_4
    invoke-virtual {p0, v6}, Lorg/antlr/stringtemplate/language/ActionLexer;->match(C)V

    if-eqz p1, :cond_5

    const/16 p1, 0x28

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/ActionLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v2

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-direct {v1, v2, v0, v3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {p1, v1}, Lantlr/Token;->setText(Ljava/lang/String;)V

    goto :goto_1

    :cond_5
    const/4 p1, 0x0

    :goto_1
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->_returnToken:Lantlr/Token;

    return-void
.end method

.method public final mNOT(Z)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/CharStreamException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/16 v1, 0x21

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionLexer;->match(C)V

    if-eqz p1, :cond_0

    const/16 p1, 0x17

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/ActionLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v2

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-direct {v1, v2, v0, v3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {p1, v1}, Lantlr/Token;->setText(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->_returnToken:Lantlr/Token;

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

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/16 v1, 0x2b

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionLexer;->match(C)V

    if-eqz p1, :cond_0

    const/16 p1, 0x18

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/ActionLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v2

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-direct {v1, v2, v0, v3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {p1, v1}, Lantlr/Token;->setText(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->_returnToken:Lantlr/Token;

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

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/16 v1, 0x5d

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionLexer;->match(C)V

    if-eqz p1, :cond_0

    const/16 p1, 0x25

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/ActionLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v2

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-direct {v1, v2, v0, v3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {p1, v1}, Lantlr/Token;->setText(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->_returnToken:Lantlr/Token;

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

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/16 v1, 0x29

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionLexer;->match(C)V

    if-eqz p1, :cond_0

    const/16 p1, 0x11

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/ActionLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v2

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-direct {v1, v2, v0, v3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {p1, v1}, Lantlr/Token;->setText(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->_returnToken:Lantlr/Token;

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

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/16 v1, 0x3b

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionLexer;->match(C)V

    if-eqz p1, :cond_0

    const/16 p1, 0xf

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/ActionLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v2

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-direct {v1, v2, v0, v3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {p1, v1}, Lantlr/Token;->setText(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->_returnToken:Lantlr/Token;

    return-void
.end method

.method public final mSTRING(Z)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/CharStreamException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    iget-object v1, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v1}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v1

    const/16 v2, 0x22

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionLexer;->match(C)V

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3, v1}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    :goto_0
    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v3

    const/16 v4, 0x5c

    if-ne v3, v4, :cond_0

    const/4 v3, 0x0

    invoke-virtual {p0, v3, v1}, Lorg/antlr/stringtemplate/language/ActionLexer;->mESC_CHAR(ZZ)V

    goto :goto_0

    :cond_0
    sget-object v3, Lorg/antlr/stringtemplate/language/ActionLexer;->_tokenSet_0:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v1

    invoke-virtual {v3, v1}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionLexer;->matchNot(C)V

    goto :goto_0

    :cond_1
    iget-object v1, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v1}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v1

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionLexer;->match(C)V

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3, v1}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    if-eqz p1, :cond_2

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v2

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-direct {v1, v2, v0, v3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {p1, v1}, Lantlr/Token;->setText(Ljava/lang/String;)V

    goto :goto_1

    :cond_2
    const/4 p1, 0x0

    :goto_1
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->_returnToken:Lantlr/Token;

    return-void
.end method

.method protected final mTEMPLATE_ARGS(Z)Ljava/util/List;
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/CharStreamException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v1, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v1}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v1

    const/4 v2, 0x1

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v3

    const/16 v4, 0x5f

    const/4 v5, 0x0

    const/16 v6, 0x20

    const/16 v7, 0xd

    const/16 v8, 0xa

    const/16 v9, 0x9

    if-eq v3, v9, :cond_0

    if-eq v3, v8, :cond_0

    if-eq v3, v7, :cond_0

    if-eq v3, v6, :cond_0

    if-eq v3, v4, :cond_1

    packed-switch v3, :pswitch_data_0

    packed-switch v3, :pswitch_data_1

    new-instance p1, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v0

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionLexer;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionLexer;->getLine()I

    move-result v2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionLexer;->getColumn()I

    move-result p0

    invoke-direct {p1, v0, v1, v2, p0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw p1

    :cond_0
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/ActionLexer;->mWS_CHAR(Z)V

    iget-object v10, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v10, v3}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    :cond_1
    :pswitch_0
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionLexer;->mID(Z)V

    iget-object v10, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v10, v3}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->_returnToken:Lantlr/Token;

    iget-object v10, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->inputState:Lantlr/LexerSharedInputState;

    iget v10, v10, Lantlr/LexerSharedInputState;->guessing:I

    if-nez v10, :cond_2

    invoke-virtual {v3}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2
    :goto_0
    sget-object v3, Lorg/antlr/stringtemplate/language/ActionLexer;->_tokenSet_5:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v10

    invoke-virtual {v3, v10}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v3

    if-eqz v3, :cond_7

    sget-object v3, Lorg/antlr/stringtemplate/language/ActionLexer;->_tokenSet_6:Lantlr/collections/impl/BitSet;

    const/4 v10, 0x2

    invoke-virtual {p0, v10}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v10

    invoke-virtual {v3, v10}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v3

    if-eqz v3, :cond_7

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v3

    const/16 v10, 0x2c

    if-eq v3, v9, :cond_3

    if-eq v3, v8, :cond_3

    if-eq v3, v7, :cond_3

    if-eq v3, v6, :cond_3

    if-eq v3, v10, :cond_4

    new-instance p1, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v0

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionLexer;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionLexer;->getLine()I

    move-result v2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionLexer;->getColumn()I

    move-result p0

    invoke-direct {p1, v0, v1, v2, p0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw p1

    :cond_3
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/ActionLexer;->mWS_CHAR(Z)V

    iget-object v11, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v11, v3}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    :cond_4
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    invoke-virtual {p0, v10}, Lorg/antlr/stringtemplate/language/ActionLexer;->match(C)V

    iget-object v10, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v10, v3}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v3

    if-eq v3, v9, :cond_5

    if-eq v3, v8, :cond_5

    if-eq v3, v7, :cond_5

    if-eq v3, v6, :cond_5

    if-eq v3, v4, :cond_6

    packed-switch v3, :pswitch_data_2

    packed-switch v3, :pswitch_data_3

    new-instance p1, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v0

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionLexer;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionLexer;->getLine()I

    move-result v2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionLexer;->getColumn()I

    move-result p0

    invoke-direct {p1, v0, v1, v2, p0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw p1

    :cond_5
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/ActionLexer;->mWS_CHAR(Z)V

    iget-object v10, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v10, v3}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    :cond_6
    :pswitch_1
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionLexer;->mID(Z)V

    iget-object v10, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v10, v3}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->_returnToken:Lantlr/Token;

    iget-object v10, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->inputState:Lantlr/LexerSharedInputState;

    iget v10, v10, Lantlr/LexerSharedInputState;->guessing:I

    if-nez v10, :cond_2

    invoke-virtual {v3}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    :cond_7
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v3

    const/16 v4, 0x7c

    if-eq v3, v9, :cond_8

    if-eq v3, v8, :cond_8

    if-eq v3, v7, :cond_8

    if-eq v3, v6, :cond_8

    if-eq v3, v4, :cond_9

    new-instance p1, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v0

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionLexer;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionLexer;->getLine()I

    move-result v2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionLexer;->getColumn()I

    move-result p0

    invoke-direct {p1, v0, v1, v2, p0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw p1

    :cond_8
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/ActionLexer;->mWS_CHAR(Z)V

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3, v2}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    :cond_9
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/ActionLexer;->match(C)V

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3, v2}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    if-eqz p1, :cond_a

    const/16 p1, 0x27

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/ActionLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    new-instance v2, Ljava/lang/String;

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v3

    iget-object v4, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v4}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v4

    sub-int/2addr v4, v1

    invoke-direct {v2, v3, v1, v4}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {p1, v2}, Lantlr/Token;->setText(Ljava/lang/String;)V

    goto :goto_1

    :cond_a
    const/4 p1, 0x0

    :goto_1
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->_returnToken:Lantlr/Token;

    return-object v0

    :pswitch_data_0
    .packed-switch 0x41
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x61
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x41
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

    :pswitch_data_3
    .packed-switch 0x61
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

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x1

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v3

    const/16 v4, 0x9

    if-eq v3, v4, :cond_6

    const/16 v4, 0xa

    if-eq v3, v4, :cond_5

    const/16 v4, 0xd

    if-eq v3, v4, :cond_4

    const/16 v4, 0x20

    if-eq v3, v4, :cond_3

    if-lt v1, v2, :cond_2

    iget-object v1, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->inputState:Lantlr/LexerSharedInputState;

    iget v1, v1, Lantlr/LexerSharedInputState;->guessing:I

    const/4 v2, -0x1

    if-nez v1, :cond_0

    move v1, v2

    goto :goto_1

    :cond_0
    const/16 v1, 0x2a

    :goto_1
    if-eqz p1, :cond_1

    if-eq v1, v2, :cond_1

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v2

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-direct {v1, v2, v0, v3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {p1, v1}, Lantlr/Token;->setText(Ljava/lang/String;)V

    goto :goto_2

    :cond_1
    const/4 p1, 0x0

    :goto_2
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->_returnToken:Lantlr/Token;

    return-void

    :cond_2
    new-instance p1, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v0

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionLexer;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionLexer;->getLine()I

    move-result v2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionLexer;->getColumn()I

    move-result p0

    invoke-direct {p1, v0, v1, v2, p0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw p1

    :cond_3
    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/ActionLexer;->match(C)V

    goto :goto_3

    :cond_4
    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/ActionLexer;->match(C)V

    goto :goto_3

    :cond_5
    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/ActionLexer;->match(C)V

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->inputState:Lantlr/LexerSharedInputState;

    iget v2, v2, Lantlr/LexerSharedInputState;->guessing:I

    if-nez v2, :cond_7

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionLexer;->newline()V

    goto :goto_3

    :cond_6
    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/ActionLexer;->match(C)V

    :cond_7
    :goto_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method protected final mWS_CHAR(Z)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/CharStreamException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v2

    const/16 v3, 0x9

    if-eq v2, v3, :cond_3

    const/16 v3, 0xa

    if-eq v2, v3, :cond_2

    const/16 v3, 0xd

    if-eq v2, v3, :cond_1

    const/16 v3, 0x20

    if-ne v2, v3, :cond_0

    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/ActionLexer;->match(C)V

    goto :goto_0

    :cond_0
    new-instance p1, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v0

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionLexer;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionLexer;->getLine()I

    move-result v2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionLexer;->getColumn()I

    move-result p0

    invoke-direct {p1, v0, v1, v2, p0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw p1

    :cond_1
    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/ActionLexer;->match(C)V

    goto :goto_0

    :cond_2
    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/ActionLexer;->match(C)V

    iget-object v1, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->inputState:Lantlr/LexerSharedInputState;

    iget v1, v1, Lantlr/LexerSharedInputState;->guessing:I

    if-nez v1, :cond_4

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionLexer;->newline()V

    goto :goto_0

    :cond_3
    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/ActionLexer;->match(C)V

    :cond_4
    :goto_0
    if-eqz p1, :cond_5

    const/16 p1, 0x2b

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/ActionLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v2

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-direct {v1, v2, v0, v3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {p1, v1}, Lantlr/Token;->setText(Ljava/lang/String;)V

    goto :goto_1

    :cond_5
    const/4 p1, 0x0

    :goto_1
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->_returnToken:Lantlr/Token;

    return-void
.end method

.method public nextToken()Lantlr/Token;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/TokenStreamException;
        }
    .end annotation

    :cond_0
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionLexer;->resetText()V

    const/4 v0, 0x1

    :try_start_0
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v1

    const/16 v2, 0x9

    if-eq v1, v2, :cond_b

    const/16 v2, 0xa

    if-eq v1, v2, :cond_b

    const/16 v2, 0xd

    if-eq v1, v2, :cond_b

    const/16 v2, 0x3d

    if-eq v1, v2, :cond_a

    const/16 v2, 0x5d

    if-eq v1, v2, :cond_9

    const/16 v2, 0x5f

    if-eq v1, v2, :cond_8

    const/16 v2, 0x28

    if-eq v1, v2, :cond_7

    const/16 v2, 0x29

    if-eq v1, v2, :cond_6

    const/16 v2, 0x2b

    if-eq v1, v2, :cond_5

    const/16 v2, 0x2c

    if-eq v1, v2, :cond_4

    packed-switch v1, :pswitch_data_0

    packed-switch v1, :pswitch_data_1

    packed-switch v1, :pswitch_data_2

    packed-switch v1, :pswitch_data_3

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v1

    const/16 v2, 0x2e

    if-ne v1, v2, :cond_1

    const/4 v1, 0x2

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v1

    if-ne v1, v2, :cond_1

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/ActionLexer;->mDOTDOTDOT(Z)V

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->_returnToken:Lantlr/Token;

    goto/16 :goto_0

    :cond_1
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v1

    if-ne v1, v2, :cond_2

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/ActionLexer;->mDOT(Z)V

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->_returnToken:Lantlr/Token;

    goto/16 :goto_0

    :cond_2
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v1

    const v2, 0xffff

    if-ne v1, v2, :cond_3

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionLexer;->uponEOF()V

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/ActionLexer;->makeToken(I)Lantlr/Token;

    move-result-object v0

    iput-object v0, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->_returnToken:Lantlr/Token;

    goto/16 :goto_0

    :cond_3
    new-instance v1, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v0

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionLexer;->getFilename()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionLexer;->getLine()I

    move-result v3

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionLexer;->getColumn()I

    move-result p0

    invoke-direct {v1, v0, v2, v3, p0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw v1

    :pswitch_0
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/ActionLexer;->mANONYMOUS_TEMPLATE(Z)V

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->_returnToken:Lantlr/Token;

    goto :goto_0

    :pswitch_1
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/ActionLexer;->mLBRACK(Z)V

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->_returnToken:Lantlr/Token;

    goto :goto_0

    :pswitch_2
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/ActionLexer;->mSEMI(Z)V

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->_returnToken:Lantlr/Token;

    goto :goto_0

    :pswitch_3
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/ActionLexer;->mCOLON(Z)V

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->_returnToken:Lantlr/Token;

    goto :goto_0

    :pswitch_4
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/ActionLexer;->mINT(Z)V

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->_returnToken:Lantlr/Token;

    goto :goto_0

    :pswitch_5
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/ActionLexer;->mSTRING(Z)V

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->_returnToken:Lantlr/Token;

    goto :goto_0

    :pswitch_6
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/ActionLexer;->mNOT(Z)V

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->_returnToken:Lantlr/Token;

    goto :goto_0

    :cond_4
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/ActionLexer;->mCOMMA(Z)V

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->_returnToken:Lantlr/Token;

    goto :goto_0

    :cond_5
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/ActionLexer;->mPLUS(Z)V

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->_returnToken:Lantlr/Token;

    goto :goto_0

    :cond_6
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/ActionLexer;->mRPAREN(Z)V

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->_returnToken:Lantlr/Token;

    goto :goto_0

    :cond_7
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/ActionLexer;->mLPAREN(Z)V

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->_returnToken:Lantlr/Token;

    goto :goto_0

    :cond_8
    :pswitch_7
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/ActionLexer;->mID(Z)V

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->_returnToken:Lantlr/Token;

    goto :goto_0

    :cond_9
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/ActionLexer;->mRBRACK(Z)V

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->_returnToken:Lantlr/Token;

    goto :goto_0

    :cond_a
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/ActionLexer;->mASSIGN(Z)V

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->_returnToken:Lantlr/Token;

    goto :goto_0

    :cond_b
    :pswitch_8
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/ActionLexer;->mWS(Z)V

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->_returnToken:Lantlr/Token;

    :goto_0
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->_returnToken:Lantlr/Token;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->_returnToken:Lantlr/Token;

    invoke-virtual {v0}, Lantlr/Token;->getType()I

    move-result v0

    iget-object v1, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->_returnToken:Lantlr/Token;

    invoke-virtual {v1, v0}, Lantlr/Token;->setType(I)V

    iget-object p0, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->_returnToken:Lantlr/Token;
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

    if-eqz v0, :cond_c

    new-instance v0, Lantlr/TokenStreamIOException;

    check-cast p0, Lantlr/CharStreamIOException;

    iget-object p0, p0, Lantlr/CharStreamIOException;->io:Ljava/io/IOException;

    invoke-direct {v0, p0}, Lantlr/TokenStreamIOException;-><init>(Ljava/io/IOException;)V

    throw v0

    :cond_c
    new-instance v0, Lantlr/TokenStreamException;

    invoke-virtual {p0}, Lantlr/CharStreamException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lantlr/TokenStreamException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_data_0
    .packed-switch 0x20
        :pswitch_8
        :pswitch_6
        :pswitch_5
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x30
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
        :pswitch_3
        :pswitch_2
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x41
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_1
    .end packed-switch

    :pswitch_data_3
    .packed-switch 0x61
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_0
    .end packed-switch
.end method
