.class public Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;
.super Lantlr/CharScanner;

# interfaces
.implements Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexerTokenTypes;
.implements Lantlr/TokenStream;


# static fields
.field public static final _tokenSet_0:Lantlr/collections/impl/BitSet;

.field public static final _tokenSet_1:Lantlr/collections/impl/BitSet;

.field public static final _tokenSet_10:Lantlr/collections/impl/BitSet;

.field public static final _tokenSet_11:Lantlr/collections/impl/BitSet;

.field public static final _tokenSet_12:Lantlr/collections/impl/BitSet;

.field public static final _tokenSet_13:Lantlr/collections/impl/BitSet;

.field public static final _tokenSet_2:Lantlr/collections/impl/BitSet;

.field public static final _tokenSet_3:Lantlr/collections/impl/BitSet;

.field public static final _tokenSet_4:Lantlr/collections/impl/BitSet;

.field public static final _tokenSet_5:Lantlr/collections/impl/BitSet;

.field public static final _tokenSet_6:Lantlr/collections/impl/BitSet;

.field public static final _tokenSet_7:Lantlr/collections/impl/BitSet;

.field public static final _tokenSet_8:Lantlr/collections/impl/BitSet;

.field public static final _tokenSet_9:Lantlr/collections/impl/BitSet;


# instance fields
.field protected currentIndent:Ljava/lang/String;

.field protected self:Lorg/antlr/stringtemplate/StringTemplate;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->mk_tokenSet_0()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->_tokenSet_0:Lantlr/collections/impl/BitSet;

    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->mk_tokenSet_1()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->_tokenSet_1:Lantlr/collections/impl/BitSet;

    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->mk_tokenSet_2()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->_tokenSet_2:Lantlr/collections/impl/BitSet;

    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->mk_tokenSet_3()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->_tokenSet_3:Lantlr/collections/impl/BitSet;

    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->mk_tokenSet_4()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->_tokenSet_4:Lantlr/collections/impl/BitSet;

    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->mk_tokenSet_5()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->_tokenSet_5:Lantlr/collections/impl/BitSet;

    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->mk_tokenSet_6()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->_tokenSet_6:Lantlr/collections/impl/BitSet;

    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->mk_tokenSet_7()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->_tokenSet_7:Lantlr/collections/impl/BitSet;

    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->mk_tokenSet_8()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->_tokenSet_8:Lantlr/collections/impl/BitSet;

    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->mk_tokenSet_9()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->_tokenSet_9:Lantlr/collections/impl/BitSet;

    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->mk_tokenSet_10()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->_tokenSet_10:Lantlr/collections/impl/BitSet;

    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->mk_tokenSet_11()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->_tokenSet_11:Lantlr/collections/impl/BitSet;

    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->mk_tokenSet_12()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->_tokenSet_12:Lantlr/collections/impl/BitSet;

    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->mk_tokenSet_13()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->_tokenSet_13:Lantlr/collections/impl/BitSet;

    return-void
.end method

.method public constructor <init>(Lantlr/InputBuffer;)V
    .locals 1

    new-instance v0, Lantlr/LexerSharedInputState;

    invoke-direct {v0, p1}, Lantlr/LexerSharedInputState;-><init>(Lantlr/InputBuffer;)V

    invoke-direct {p0, v0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;-><init>(Lantlr/LexerSharedInputState;)V

    return-void
.end method

.method public constructor <init>(Lantlr/LexerSharedInputState;)V
    .locals 0

    invoke-direct {p0, p1}, Lantlr/CharScanner;-><init>(Lantlr/LexerSharedInputState;)V

    const/4 p1, 0x0

    iput-object p1, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->currentIndent:Ljava/lang/String;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->caseSensitiveLiterals:Z

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->setCaseSensitive(Z)V

    new-instance p1, Ljava/util/Hashtable;

    invoke-direct {p1}, Ljava/util/Hashtable;-><init>()V

    iput-object p1, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->literals:Ljava/util/Hashtable;

    return-void
.end method

.method public constructor <init>(Ljava/io/InputStream;)V
    .locals 1

    new-instance v0, Lantlr/ByteBuffer;

    invoke-direct {v0, p1}, Lantlr/ByteBuffer;-><init>(Ljava/io/InputStream;)V

    invoke-direct {p0, v0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;-><init>(Lantlr/InputBuffer;)V

    return-void
.end method

.method public constructor <init>(Ljava/io/Reader;)V
    .locals 1

    new-instance v0, Lantlr/CharBuffer;

    invoke-direct {v0, p1}, Lantlr/CharBuffer;-><init>(Ljava/io/Reader;)V

    invoke-direct {p0, v0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;-><init>(Lantlr/InputBuffer;)V

    return-void
.end method

.method public constructor <init>(Lorg/antlr/stringtemplate/StringTemplate;Ljava/io/Reader;)V
    .locals 0

    invoke-direct {p0, p2}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;-><init>(Ljava/io/Reader;)V

    iput-object p1, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->self:Lorg/antlr/stringtemplate/StringTemplate;

    return-void
.end method

.method private static final mk_tokenSet_0()[J
    .locals 4

    const/16 v0, 0x800

    new-array v0, v0, [J

    const/4 v1, 0x0

    const-wide v2, -0x1000000000002402L    # -3.10503618459824E231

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

    const-wide v2, -0x5000000000000002L    # -1.7272337110188885E-77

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

.method private static final mk_tokenSet_10()[J
    .locals 4

    const/16 v0, 0x800

    new-array v0, v0, [J

    const/4 v1, 0x0

    const-wide v2, -0x6000080000002402L

    aput-wide v2, v0, v1

    const/4 v1, 0x1

    const-wide v2, -0x800000010000001L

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

.method private static final mk_tokenSet_11()[J
    .locals 4

    const/16 v0, 0x800

    new-array v0, v0, [J

    const/4 v1, 0x0

    const-wide/16 v2, -0x2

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

.method private static final mk_tokenSet_12()[J
    .locals 4

    const/16 v0, 0x800

    new-array v0, v0, [J

    const/4 v1, 0x0

    const-wide v2, -0x400000002L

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

.method private static final mk_tokenSet_13()[J
    .locals 4

    const/16 v0, 0x800

    new-array v0, v0, [J

    const/4 v1, 0x0

    const-wide v2, -0x30000000002L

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

    const/16 v0, 0x401

    new-array v0, v0, [J

    const/4 v1, 0x0

    const-wide v2, 0x100002600L    # 2.122000597E-314

    aput-wide v2, v0, v1

    return-object v0
.end method

.method private static final mk_tokenSet_3()[J
    .locals 4

    const/16 v0, 0x401

    new-array v0, v0, [J

    const/4 v1, 0x0

    const-wide v2, 0x100000000L

    aput-wide v2, v0, v1

    const/4 v1, 0x1

    const-wide v2, 0x34400000000000L

    aput-wide v2, v0, v1

    return-object v0
.end method

.method private static final mk_tokenSet_4()[J
    .locals 4

    const/16 v0, 0x401

    new-array v0, v0, [J

    const/4 v1, 0x0

    const-wide/high16 v2, 0x43ff000000000000L    # 3.5740566642812256E19

    aput-wide v2, v0, v1

    const/4 v1, 0x1

    const-wide v2, 0x7e1000007eL

    aput-wide v2, v0, v1

    return-object v0
.end method

.method private static final mk_tokenSet_5()[J
    .locals 4

    const/16 v0, 0x800

    new-array v0, v0, [J

    const/4 v1, 0x0

    const-wide v2, -0x4000000000000002L    # -1.9999999999999996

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

.method private static final mk_tokenSet_6()[J
    .locals 4

    const/16 v0, 0x800

    new-array v0, v0, [J

    const/4 v1, 0x0

    const-wide v2, -0x20000000002L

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

.method private static final mk_tokenSet_7()[J
    .locals 4

    const/16 v0, 0x800

    new-array v0, v0, [J

    const/4 v1, 0x0

    const-wide v2, -0x4000010000000002L    # -1.9997558593749996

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

.method private static final mk_tokenSet_8()[J
    .locals 4

    const/16 v0, 0x800

    new-array v0, v0, [J

    const/4 v1, 0x0

    const-wide v2, -0x30000002402L

    aput-wide v2, v0, v1

    const/4 v1, 0x1

    const-wide v2, -0x800000010000001L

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

.method private static final mk_tokenSet_9()[J
    .locals 4

    const/16 v0, 0x800

    new-array v0, v0, [J

    const/4 v1, 0x0

    const-wide v2, -0x1000000400000002L    # -3.1050302622148956E231

    aput-wide v2, v0, v1

    const/4 v1, 0x1

    const-wide v2, -0x800000000000001L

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


# virtual methods
.method public final mACTION(Z)V
    .locals 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/CharStreamException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    move-object/from16 v0, p0

    iget-object v1, v0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v1}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v1

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getColumn()I

    move-result v2

    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v4

    const/16 v6, 0x5c

    const/4 v7, 0x5

    const/4 v8, 0x0

    const/16 v9, 0x3e

    const/4 v10, 0x4

    const/4 v11, 0x3

    const/4 v12, 0x2

    const/4 v13, 0x0

    const/16 v14, 0x3c

    if-ne v4, v14, :cond_0

    invoke-virtual {v0, v12}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v4

    if-ne v4, v6, :cond_0

    invoke-virtual {v0, v11}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v4

    if-ne v4, v6, :cond_0

    invoke-virtual {v0, v10}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v4

    if-ne v4, v9, :cond_0

    sget-object v4, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->_tokenSet_2:Lantlr/collections/impl/BitSet;

    invoke-virtual {v0, v7}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v15

    invoke-virtual {v4, v15}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-virtual {v0, v8}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->mLINE_BREAK(Z)V

    :goto_0
    const/4 v10, -0x1

    goto/16 :goto_1b

    :cond_0
    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v4

    if-ne v4, v14, :cond_3

    invoke-virtual {v0, v12}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v4

    if-ne v4, v6, :cond_3

    sget-object v4, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->_tokenSet_3:Lantlr/collections/impl/BitSet;

    invoke-virtual {v0, v11}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v15

    invoke-virtual {v4, v15}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v4

    if-eqz v4, :cond_3

    sget-object v4, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->_tokenSet_4:Lantlr/collections/impl/BitSet;

    invoke-virtual {v0, v10}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v15

    invoke-virtual {v4, v15}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v4

    if-eqz v4, :cond_3

    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    iget-object v4, v0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v4}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v4

    invoke-virtual {v0, v14}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->match(C)V

    iget-object v7, v0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v7, v4}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    move v4, v8

    :goto_1
    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v7

    if-ne v7, v6, :cond_1

    invoke-virtual {v0, v8}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->mESC_CHAR(Z)C

    move-result v7

    invoke-virtual {v2, v7}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_1
    if-lt v4, v3, :cond_2

    iget-object v3, v0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    invoke-virtual {v0, v9}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->match(C)V

    iget-object v4, v0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v4, v3}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    iget-object v3, v0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3, v1}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    iget-object v3, v0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Lantlr/ANTLRStringBuffer;->append(Ljava/lang/String;)V

    goto/16 :goto_1b

    :cond_2
    new-instance v1, Lantlr/NoViableAltForCharException;

    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getLine()I

    move-result v4

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getColumn()I

    move-result v0

    invoke-direct {v1, v2, v3, v4, v0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw v1

    :cond_3
    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v4

    const v6, 0xfffe

    if-ne v4, v14, :cond_4

    invoke-virtual {v0, v12}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v4

    const/16 v15, 0x21

    if-ne v4, v15, :cond_4

    invoke-virtual {v0, v11}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v4

    if-lt v4, v3, :cond_4

    invoke-virtual {v0, v11}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v4

    if-gt v4, v6, :cond_4

    invoke-virtual {v0, v10}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v4

    if-lt v4, v3, :cond_4

    invoke-virtual {v0, v10}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v4

    if-gt v4, v6, :cond_4

    invoke-virtual {v0, v8}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->mCOMMENT(Z)V

    goto/16 :goto_0

    :cond_4
    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v4

    if-ne v4, v14, :cond_3b

    sget-object v4, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->_tokenSet_5:Lantlr/collections/impl/BitSet;

    invoke-virtual {v0, v12}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v13

    invoke-virtual {v4, v13}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v13

    if-eqz v13, :cond_3b

    invoke-virtual {v0, v11}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v13

    if-lt v13, v3, :cond_3b

    invoke-virtual {v0, v11}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v13

    if-gt v13, v6, :cond_3b

    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v13

    const/16 v15, 0x66

    const/16 v5, 0x69

    const/16 v8, 0x20

    const/4 v9, 0x6

    if-ne v13, v14, :cond_b

    invoke-virtual {v0, v12}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v13

    if-ne v13, v5, :cond_b

    invoke-virtual {v0, v11}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v13

    if-ne v13, v15, :cond_b

    invoke-virtual {v0, v10}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v13

    if-eq v13, v8, :cond_5

    invoke-virtual {v0, v10}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v13

    const/16 v15, 0x28

    if-ne v13, v15, :cond_b

    :cond_5
    sget-object v13, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->_tokenSet_6:Lantlr/collections/impl/BitSet;

    invoke-virtual {v0, v7}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v15

    invoke-virtual {v13, v15}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v13

    if-eqz v13, :cond_b

    invoke-virtual {v0, v9}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v13

    if-lt v13, v3, :cond_b

    invoke-virtual {v0, v9}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v13

    if-gt v13, v6, :cond_b

    const/4 v13, 0x7

    invoke-virtual {v0, v13}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v15

    if-lt v15, v3, :cond_b

    invoke-virtual {v0, v13}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v15

    if-gt v15, v6, :cond_b

    iget-object v2, v0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    invoke-virtual {v0, v14}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->match(C)V

    iget-object v4, v0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v4, v2}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    const-string v2, "if"

    invoke-virtual {v0, v2}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->match(Ljava/lang/String;)V

    :goto_2
    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    if-ne v2, v8, :cond_6

    iget-object v2, v0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    invoke-virtual {v0, v8}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->match(C)V

    iget-object v4, v0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v4, v2}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    goto :goto_2

    :cond_6
    const-string v2, "("

    invoke-virtual {v0, v2}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->match(Ljava/lang/String;)V

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->mIF_EXPR(Z)V

    const-string v2, ")"

    invoke-virtual {v0, v2}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->match(Ljava/lang/String;)V

    iget-object v2, v0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    const/16 v4, 0x3e

    invoke-virtual {v0, v4}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->match(C)V

    iget-object v4, v0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v4, v2}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    const/16 v4, 0xa

    if-eq v2, v4, :cond_7

    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    const/16 v5, 0xd

    if-ne v2, v5, :cond_a

    goto :goto_3

    :cond_7
    const/16 v5, 0xd

    :goto_3
    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    if-eq v2, v4, :cond_9

    if-ne v2, v5, :cond_8

    iget-object v2, v0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    invoke-virtual {v0, v5}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->match(C)V

    iget-object v3, v0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3, v2}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    goto :goto_4

    :cond_8
    new-instance v1, Lantlr/NoViableAltForCharException;

    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getLine()I

    move-result v4

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getColumn()I

    move-result v0

    invoke-direct {v1, v2, v3, v4, v0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw v1

    :cond_9
    :goto_4
    iget-object v2, v0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    const/16 v4, 0xa

    invoke-virtual {v0, v4}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->match(C)V

    iget-object v3, v0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3, v2}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->newline()V

    :cond_a
    const/4 v10, 0x7

    goto/16 :goto_1a

    :cond_b
    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v13

    const/16 v15, 0x73

    const/16 v6, 0x6c

    const/16 v8, 0x65

    if-ne v13, v14, :cond_11

    invoke-virtual {v0, v12}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v13

    if-ne v13, v8, :cond_11

    invoke-virtual {v0, v11}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v13

    if-ne v13, v6, :cond_11

    invoke-virtual {v0, v10}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v13

    if-ne v13, v15, :cond_11

    invoke-virtual {v0, v7}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v13

    if-ne v13, v8, :cond_11

    invoke-virtual {v0, v9}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v13

    if-ne v13, v5, :cond_11

    const/4 v13, 0x7

    invoke-virtual {v0, v13}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v15

    const/16 v13, 0x66

    if-ne v15, v13, :cond_11

    iget-object v2, v0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    invoke-virtual {v0, v14}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->match(C)V

    iget-object v4, v0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v4, v2}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    const-string v2, "elseif"

    invoke-virtual {v0, v2}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->match(Ljava/lang/String;)V

    :goto_5
    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    const/16 v4, 0x20

    if-ne v2, v4, :cond_c

    iget-object v2, v0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    invoke-virtual {v0, v4}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->match(C)V

    iget-object v5, v0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v5, v2}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    goto :goto_5

    :cond_c
    const-string v2, "("

    invoke-virtual {v0, v2}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->match(Ljava/lang/String;)V

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->mIF_EXPR(Z)V

    const-string v2, ")"

    invoke-virtual {v0, v2}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->match(Ljava/lang/String;)V

    iget-object v2, v0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    const/16 v4, 0x3e

    invoke-virtual {v0, v4}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->match(C)V

    iget-object v4, v0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v4, v2}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    const/16 v4, 0xa

    if-eq v2, v4, :cond_d

    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    const/16 v5, 0xd

    if-ne v2, v5, :cond_10

    goto :goto_6

    :cond_d
    const/16 v5, 0xd

    :goto_6
    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    if-eq v2, v4, :cond_f

    if-ne v2, v5, :cond_e

    iget-object v2, v0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    invoke-virtual {v0, v5}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->match(C)V

    iget-object v3, v0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3, v2}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    goto :goto_7

    :cond_e
    new-instance v1, Lantlr/NoViableAltForCharException;

    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getLine()I

    move-result v4

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getColumn()I

    move-result v0

    invoke-direct {v1, v2, v3, v4, v0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw v1

    :cond_f
    :goto_7
    iget-object v2, v0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    const/16 v4, 0xa

    invoke-virtual {v0, v4}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->match(C)V

    iget-object v3, v0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3, v2}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->newline()V

    :cond_10
    const/16 v2, 0x8

    goto/16 :goto_c

    :cond_11
    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v13

    if-ne v13, v14, :cond_16

    invoke-virtual {v0, v12}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v13

    if-ne v13, v8, :cond_16

    invoke-virtual {v0, v11}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v13

    const/16 v15, 0x6e

    if-ne v13, v15, :cond_16

    invoke-virtual {v0, v10}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v13

    const/16 v15, 0x64

    if-ne v13, v15, :cond_16

    invoke-virtual {v0, v7}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v13

    if-ne v13, v5, :cond_16

    invoke-virtual {v0, v9}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v5

    const/16 v13, 0x66

    if-ne v5, v13, :cond_16

    const/4 v13, 0x7

    invoke-virtual {v0, v13}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v5

    const/16 v13, 0x3e

    if-ne v5, v13, :cond_16

    iget-object v4, v0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v4}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v4

    invoke-virtual {v0, v14}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->match(C)V

    iget-object v5, v0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v5, v4}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    const-string v4, "endif"

    invoke-virtual {v0, v4}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->match(Ljava/lang/String;)V

    iget-object v4, v0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v4}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v4

    invoke-virtual {v0, v13}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->match(C)V

    iget-object v5, v0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v5, v4}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v4

    const/16 v5, 0xa

    if-eq v4, v5, :cond_12

    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v4

    const/16 v6, 0xd

    if-ne v4, v6, :cond_15

    goto :goto_8

    :cond_12
    const/16 v6, 0xd

    :goto_8
    if-ne v2, v3, :cond_15

    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    if-eq v2, v5, :cond_14

    if-ne v2, v6, :cond_13

    iget-object v2, v0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    invoke-virtual {v0, v6}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->match(C)V

    iget-object v3, v0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3, v2}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    goto :goto_9

    :cond_13
    new-instance v1, Lantlr/NoViableAltForCharException;

    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getLine()I

    move-result v4

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getColumn()I

    move-result v0

    invoke-direct {v1, v2, v3, v4, v0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw v1

    :cond_14
    :goto_9
    iget-object v2, v0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    const/16 v4, 0xa

    invoke-virtual {v0, v4}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->match(C)V

    iget-object v3, v0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3, v2}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->newline()V

    :cond_15
    const/16 v10, 0xa

    goto/16 :goto_1a

    :cond_16
    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    if-ne v2, v14, :cond_1b

    invoke-virtual {v0, v12}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    if-ne v2, v8, :cond_1b

    invoke-virtual {v0, v11}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    if-ne v2, v6, :cond_1b

    invoke-virtual {v0, v10}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    const/16 v5, 0x73

    if-ne v2, v5, :cond_1b

    invoke-virtual {v0, v7}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    if-ne v2, v8, :cond_1b

    invoke-virtual {v0, v9}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    const/16 v13, 0x3e

    if-ne v2, v13, :cond_1b

    iget-object v2, v0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    invoke-virtual {v0, v14}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->match(C)V

    iget-object v4, v0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v4, v2}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    const-string v2, "else"

    invoke-virtual {v0, v2}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->match(Ljava/lang/String;)V

    iget-object v2, v0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    invoke-virtual {v0, v13}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->match(C)V

    iget-object v4, v0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v4, v2}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    const/16 v4, 0xa

    if-eq v2, v4, :cond_17

    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    const/16 v5, 0xd

    if-ne v2, v5, :cond_1a

    goto :goto_a

    :cond_17
    const/16 v5, 0xd

    :goto_a
    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    if-eq v2, v4, :cond_19

    if-ne v2, v5, :cond_18

    iget-object v2, v0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    invoke-virtual {v0, v5}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->match(C)V

    iget-object v3, v0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3, v2}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    goto :goto_b

    :cond_18
    new-instance v1, Lantlr/NoViableAltForCharException;

    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getLine()I

    move-result v4

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getColumn()I

    move-result v0

    invoke-direct {v1, v2, v3, v4, v0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw v1

    :cond_19
    :goto_b
    iget-object v2, v0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    const/16 v4, 0xa

    invoke-virtual {v0, v4}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->match(C)V

    iget-object v3, v0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3, v2}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->newline()V

    :cond_1a
    const/16 v2, 0x9

    :goto_c
    move v10, v2

    goto/16 :goto_1a

    :cond_1b
    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    if-ne v2, v14, :cond_38

    invoke-virtual {v0, v12}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    const/16 v5, 0x40

    if-ne v2, v5, :cond_38

    sget-object v2, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->_tokenSet_7:Lantlr/collections/impl/BitSet;

    invoke-virtual {v0, v11}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v6

    invoke-virtual {v2, v6}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v2

    if-eqz v2, :cond_38

    invoke-virtual {v0, v10}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    if-lt v2, v3, :cond_38

    invoke-virtual {v0, v10}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    const v6, 0xfffe

    if-gt v2, v6, :cond_38

    invoke-virtual {v0, v7}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    if-lt v2, v3, :cond_38

    invoke-virtual {v0, v7}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    if-gt v2, v6, :cond_38

    invoke-virtual {v0, v9}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    if-lt v2, v3, :cond_38

    invoke-virtual {v0, v9}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    if-gt v2, v6, :cond_38

    iget-object v2, v0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    invoke-virtual {v0, v14}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->match(C)V

    iget-object v4, v0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v4, v2}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    iget-object v2, v0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    invoke-virtual {v0, v5}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->match(C)V

    iget-object v4, v0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v4, v2}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    const/4 v2, 0x0

    :goto_d
    sget-object v4, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->_tokenSet_7:Lantlr/collections/impl/BitSet;

    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v6

    invoke-virtual {v4, v6}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v6

    if-eqz v6, :cond_1c

    invoke-virtual {v0, v4}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->match(Lantlr/collections/impl/BitSet;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_d

    :cond_1c
    if-lt v2, v3, :cond_37

    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    const/16 v4, 0x28

    if-eq v2, v4, :cond_36

    const/16 v4, 0x3e

    if-ne v2, v4, :cond_35

    iget-object v2, v0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    invoke-virtual {v0, v4}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->match(C)V

    iget-object v4, v0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v4, v2}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    new-instance v2, Ljava/lang/String;

    iget-object v4, v0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v4}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v4

    iget-object v6, v0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v6}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v6

    sub-int/2addr v6, v1

    invoke-direct {v2, v4, v1, v6}, Ljava/lang/String;-><init>([CII)V

    iget-object v4, v0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v4, v1}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    iget-object v4, v0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    const-string v6, "::="

    invoke-virtual {v2, v6}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Lantlr/ANTLRStringBuffer;->append(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v4

    const/16 v6, 0xa

    if-eq v4, v6, :cond_1d

    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v4

    const/16 v6, 0xd

    if-ne v4, v6, :cond_20

    :cond_1d
    invoke-virtual {v0, v12}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v4

    if-lt v4, v3, :cond_20

    invoke-virtual {v0, v12}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v4

    const v6, 0xfffe

    if-gt v4, v6, :cond_20

    invoke-virtual {v0, v11}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v4

    if-lt v4, v3, :cond_20

    invoke-virtual {v0, v11}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v4

    if-gt v4, v6, :cond_20

    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v4

    const/16 v6, 0xa

    if-eq v4, v6, :cond_1f

    const/16 v6, 0xd

    if-ne v4, v6, :cond_1e

    iget-object v4, v0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v4}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v4

    invoke-virtual {v0, v6}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->match(C)V

    iget-object v6, v0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v6, v4}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    goto :goto_e

    :cond_1e
    new-instance v1, Lantlr/NoViableAltForCharException;

    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getLine()I

    move-result v4

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getColumn()I

    move-result v0

    invoke-direct {v1, v2, v3, v4, v0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw v1

    :cond_1f
    :goto_e
    iget-object v4, v0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v4}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v4

    const/16 v6, 0xa

    invoke-virtual {v0, v6}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->match(C)V

    iget-object v6, v0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v6, v4}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->newline()V

    const v6, 0xfffe

    goto :goto_f

    :cond_20
    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v4

    if-lt v4, v3, :cond_34

    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v4

    const v6, 0xfffe

    if-gt v4, v6, :cond_34

    invoke-virtual {v0, v12}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v4

    if-lt v4, v3, :cond_34

    invoke-virtual {v0, v12}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v4

    if-gt v4, v6, :cond_34

    :goto_f
    const/4 v4, 0x0

    const/4 v7, 0x0

    :goto_10
    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v8

    if-lt v8, v3, :cond_27

    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v8

    if-gt v8, v6, :cond_27

    invoke-virtual {v0, v12}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v8

    if-lt v8, v3, :cond_27

    invoke-virtual {v0, v12}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v8

    if-gt v8, v6, :cond_27

    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->upcomingAtEND(I)Z

    move-result v6

    if-nez v6, :cond_27

    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->upcomingNewline(I)Z

    move-result v6

    if-eqz v6, :cond_21

    invoke-virtual {v0, v12}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->upcomingAtEND(I)Z

    move-result v6

    if-nez v6, :cond_27

    :cond_21
    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v6

    const/16 v7, 0xa

    if-eq v6, v7, :cond_22

    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v6

    const/16 v8, 0xd

    if-ne v6, v8, :cond_25

    goto :goto_11

    :cond_22
    const/16 v8, 0xd

    :goto_11
    invoke-virtual {v0, v12}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v6

    if-lt v6, v3, :cond_25

    invoke-virtual {v0, v12}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v6

    const v9, 0xfffe

    if-gt v6, v9, :cond_25

    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v6

    if-eq v6, v7, :cond_24

    if-ne v6, v8, :cond_23

    invoke-virtual {v0, v8}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->match(C)V

    const/16 v6, 0xa

    goto :goto_12

    :cond_23
    new-instance v1, Lantlr/NoViableAltForCharException;

    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getLine()I

    move-result v4

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getColumn()I

    move-result v0

    invoke-direct {v1, v2, v3, v4, v0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw v1

    :cond_24
    move v6, v7

    :goto_12
    invoke-virtual {v0, v6}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->match(C)V

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->newline()V

    move v7, v3

    goto :goto_13

    :cond_25
    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v6

    if-lt v6, v3, :cond_26

    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v6

    const v9, 0xfffe

    if-gt v6, v9, :cond_26

    invoke-virtual {v0, v12}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v6

    if-lt v6, v3, :cond_26

    invoke-virtual {v0, v12}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v6

    if-gt v6, v9, :cond_26

    const v6, 0xffff

    invoke-virtual {v0, v6}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->matchNot(C)V

    const/4 v7, 0x0

    :goto_13
    add-int/lit8 v4, v4, 0x1

    const v6, 0xfffe

    goto/16 :goto_10

    :cond_26
    new-instance v1, Lantlr/NoViableAltForCharException;

    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getLine()I

    move-result v4

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getColumn()I

    move-result v0

    invoke-direct {v1, v2, v3, v4, v0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw v1

    :cond_27
    if-lt v4, v3, :cond_33

    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v4

    const/16 v6, 0xa

    if-eq v4, v6, :cond_28

    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v4

    const/16 v8, 0xd

    if-ne v4, v8, :cond_2b

    goto :goto_14

    :cond_28
    const/16 v8, 0xd

    :goto_14
    invoke-virtual {v0, v12}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v4

    if-lt v4, v3, :cond_2b

    invoke-virtual {v0, v12}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v4

    const v9, 0xfffe

    if-gt v4, v9, :cond_2b

    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v4

    if-eq v4, v6, :cond_2a

    if-ne v4, v8, :cond_29

    iget-object v4, v0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v4}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v4

    invoke-virtual {v0, v8}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->match(C)V

    iget-object v6, v0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v6, v4}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    goto :goto_15

    :cond_29
    new-instance v1, Lantlr/NoViableAltForCharException;

    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getLine()I

    move-result v4

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getColumn()I

    move-result v0

    invoke-direct {v1, v2, v3, v4, v0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw v1

    :cond_2a
    :goto_15
    iget-object v4, v0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v4}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v4

    const/16 v6, 0xa

    invoke-virtual {v0, v6}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->match(C)V

    iget-object v6, v0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v6, v4}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->newline()V

    move v7, v3

    goto :goto_16

    :cond_2b
    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v4

    if-lt v4, v3, :cond_32

    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v4

    const v6, 0xfffe

    if-gt v4, v6, :cond_32

    :goto_16
    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v4

    if-ne v4, v14, :cond_2c

    invoke-virtual {v0, v12}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v4

    if-ne v4, v5, :cond_2c

    iget-object v2, v0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    const-string v4, "<@end>"

    invoke-virtual {v0, v4}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->match(Ljava/lang/String;)V

    iget-object v4, v0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v4, v2}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    goto :goto_17

    :cond_2c
    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v4

    if-lt v4, v3, :cond_31

    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v4

    const v6, 0xfffe

    if-gt v4, v6, :cond_31

    const v4, 0xffff

    invoke-virtual {v0, v4}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->matchNot(C)V

    iget-object v4, v0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->self:Lorg/antlr/stringtemplate/StringTemplate;

    new-instance v5, Ljava/lang/StringBuffer;

    const-string v6, "missing region "

    invoke-direct {v5, v6}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    const-string v5, " <@end> tag"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Lorg/antlr/stringtemplate/StringTemplate;->error(Ljava/lang/String;)V

    :goto_17
    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    const/16 v4, 0xa

    if-eq v2, v4, :cond_2d

    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    const/16 v5, 0xd

    if-ne v2, v5, :cond_30

    goto :goto_18

    :cond_2d
    const/16 v5, 0xd

    :goto_18
    if-eqz v7, :cond_30

    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    if-eq v2, v4, :cond_2f

    if-ne v2, v5, :cond_2e

    iget-object v2, v0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    invoke-virtual {v0, v5}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->match(C)V

    iget-object v3, v0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3, v2}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    goto :goto_19

    :cond_2e
    new-instance v1, Lantlr/NoViableAltForCharException;

    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getLine()I

    move-result v4

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getColumn()I

    move-result v0

    invoke-direct {v1, v2, v3, v4, v0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw v1

    :cond_2f
    :goto_19
    iget-object v2, v0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    const/16 v4, 0xa

    invoke-virtual {v0, v4}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->match(C)V

    iget-object v3, v0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3, v2}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->newline()V

    :cond_30
    const/16 v2, 0xc

    goto/16 :goto_c

    :cond_31
    new-instance v1, Lantlr/NoViableAltForCharException;

    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getLine()I

    move-result v4

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getColumn()I

    move-result v0

    invoke-direct {v1, v2, v3, v4, v0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw v1

    :cond_32
    new-instance v1, Lantlr/NoViableAltForCharException;

    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getLine()I

    move-result v4

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getColumn()I

    move-result v0

    invoke-direct {v1, v2, v3, v4, v0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw v1

    :cond_33
    new-instance v1, Lantlr/NoViableAltForCharException;

    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getLine()I

    move-result v4

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getColumn()I

    move-result v0

    invoke-direct {v1, v2, v3, v4, v0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw v1

    :cond_34
    new-instance v1, Lantlr/NoViableAltForCharException;

    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getLine()I

    move-result v4

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getColumn()I

    move-result v0

    invoke-direct {v1, v2, v3, v4, v0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw v1

    :cond_35
    new-instance v1, Lantlr/NoViableAltForCharException;

    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getLine()I

    move-result v4

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getColumn()I

    move-result v0

    invoke-direct {v1, v2, v3, v4, v0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw v1

    :cond_36
    iget-object v2, v0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    const-string v3, "()"

    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->match(Ljava/lang/String;)V

    iget-object v3, v0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3, v2}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    iget-object v2, v0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    const/16 v4, 0x3e

    invoke-virtual {v0, v4}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->match(C)V

    iget-object v3, v0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3, v2}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    const/16 v2, 0xb

    goto/16 :goto_c

    :cond_37
    new-instance v1, Lantlr/NoViableAltForCharException;

    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getLine()I

    move-result v4

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getColumn()I

    move-result v0

    invoke-direct {v1, v2, v3, v4, v0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw v1

    :cond_38
    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    if-ne v2, v14, :cond_3a

    invoke-virtual {v0, v12}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    invoke-virtual {v4, v2}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v2

    if-eqz v2, :cond_3a

    invoke-virtual {v0, v11}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    if-lt v2, v3, :cond_3a

    invoke-virtual {v0, v11}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    const v6, 0xfffe

    if-gt v2, v6, :cond_3a

    iget-object v2, v0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    invoke-virtual {v0, v14}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->match(C)V

    iget-object v3, v0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3, v2}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->mEXPR(Z)V

    iget-object v2, v0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    const/16 v4, 0x3e

    invoke-virtual {v0, v4}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->match(C)V

    iget-object v3, v0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3, v2}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    move v10, v9

    :goto_1a
    new-instance v13, Lorg/antlr/stringtemplate/language/ChunkToken;

    new-instance v2, Ljava/lang/String;

    iget-object v3, v0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v3

    iget-object v4, v0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v4}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v4

    sub-int/2addr v4, v1

    invoke-direct {v2, v3, v1, v4}, Ljava/lang/String;-><init>([CII)V

    iget-object v3, v0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->currentIndent:Ljava/lang/String;

    invoke-direct {v13, v10, v2, v3}, Lorg/antlr/stringtemplate/language/ChunkToken;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    :goto_1b
    if-eqz p1, :cond_39

    if-nez v13, :cond_39

    const/4 v2, -0x1

    if-eq v10, v2, :cond_39

    invoke-virtual {v0, v10}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->makeToken(I)Lantlr/Token;

    move-result-object v13

    new-instance v2, Ljava/lang/String;

    iget-object v3, v0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v3

    iget-object v4, v0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v4}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v4

    sub-int/2addr v4, v1

    invoke-direct {v2, v3, v1, v4}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {v13, v2}, Lantlr/Token;->setText(Ljava/lang/String;)V

    :cond_39
    iput-object v13, v0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->_returnToken:Lantlr/Token;

    return-void

    :cond_3a
    new-instance v1, Lantlr/NoViableAltForCharException;

    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getLine()I

    move-result v4

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getColumn()I

    move-result v0

    invoke-direct {v1, v2, v3, v4, v0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw v1

    :cond_3b
    new-instance v1, Lantlr/NoViableAltForCharException;

    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getLine()I

    move-result v4

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getColumn()I

    move-result v0

    invoke-direct {v1, v2, v3, v4, v0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw v1
.end method

.method protected final mCOMMENT(Z)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/CharStreamException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getColumn()I

    move-result v1

    const-string v2, "<!"

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->match(Ljava/lang/String;)V

    :goto_0
    const/4 v2, 0x1

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v3

    const/16 v4, 0x21

    const/4 v5, 0x2

    const/16 v6, 0xd

    const/16 v7, 0xa

    if-ne v3, v4, :cond_0

    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v3

    const/16 v4, 0x3e

    if-eq v3, v4, :cond_5

    :cond_0
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v3

    const/4 v4, 0x3

    const v8, 0xfffe

    if-eq v3, v7, :cond_1

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v3

    if-ne v3, v6, :cond_4

    :cond_1
    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v3

    if-lt v3, v2, :cond_4

    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v3

    if-gt v3, v8, :cond_4

    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v3

    if-lt v3, v2, :cond_4

    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v3

    if-gt v3, v8, :cond_4

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v3

    if-eq v3, v7, :cond_3

    if-ne v3, v6, :cond_2

    invoke-virtual {p0, v6}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->match(C)V

    goto :goto_1

    :cond_2
    new-instance p1, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v0

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getLine()I

    move-result v2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getColumn()I

    move-result p0

    invoke-direct {p1, v0, v1, v2, p0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw p1

    :cond_3
    :goto_1
    invoke-virtual {p0, v7}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->match(C)V

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->newline()V

    goto :goto_0

    :cond_4
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v3

    if-lt v3, v2, :cond_5

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v3

    if-gt v3, v8, :cond_5

    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v3

    if-lt v3, v2, :cond_5

    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v3

    if-gt v3, v8, :cond_5

    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v3

    if-lt v3, v2, :cond_5

    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v3

    if-gt v3, v8, :cond_5

    const v2, 0xffff

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->matchNot(C)V

    goto/16 :goto_0

    :cond_5
    const-string v3, "!>"

    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->match(Ljava/lang/String;)V

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v3

    if-eq v3, v7, :cond_6

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v3

    if-ne v3, v6, :cond_9

    :cond_6
    if-ne v1, v2, :cond_9

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v1

    if-eq v1, v7, :cond_8

    if-ne v1, v6, :cond_7

    invoke-virtual {p0, v6}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->match(C)V

    goto :goto_2

    :cond_7
    new-instance p1, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v0

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getLine()I

    move-result v2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getColumn()I

    move-result p0

    invoke-direct {p1, v0, v1, v2, p0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw p1

    :cond_8
    :goto_2
    invoke-virtual {p0, v7}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->match(C)V

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->newline()V

    :cond_9
    if-eqz p1, :cond_a

    const/16 p1, 0x16

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v2

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-direct {v1, v2, v0, v3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {p1, v1}, Lantlr/Token;->setText(Ljava/lang/String;)V

    goto :goto_3

    :cond_a
    const/4 p1, 0x0

    :goto_3
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->_returnToken:Lantlr/Token;

    return-void
.end method

.method protected final mESC(Z)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/CharStreamException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/16 v1, 0x5c

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->match(C)V

    const v1, 0xffff

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->matchNot(C)V

    if-eqz p1, :cond_0

    const/16 p1, 0x11

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v2

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-direct {v1, v2, v0, v3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {p1, v1}, Lantlr/Token;->setText(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->_returnToken:Lantlr/Token;

    return-void
.end method

.method protected final mESC_CHAR(Z)C
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/CharStreamException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    const/4 v3, 0x2

    const/16 v4, 0x10

    const/16 v5, 0x5c

    if-ne v2, v5, :cond_0

    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    const/16 v6, 0x6e

    if-ne v2, v6, :cond_0

    iget-object v1, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v1}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v1

    const-string v2, "\\n"

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->match(Ljava/lang/String;)V

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2, v1}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    const/16 v1, 0xa

    goto/16 :goto_0

    :cond_0
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    if-ne v2, v5, :cond_1

    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    const/16 v6, 0x72

    if-ne v2, v6, :cond_1

    iget-object v1, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v1}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v1

    const-string v2, "\\r"

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->match(Ljava/lang/String;)V

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2, v1}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    const/16 v1, 0xd

    goto/16 :goto_0

    :cond_1
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    if-ne v2, v5, :cond_2

    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    const/16 v6, 0x74

    if-ne v2, v6, :cond_2

    iget-object v1, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v1}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v1

    const-string v2, "\\t"

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->match(Ljava/lang/String;)V

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2, v1}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    const/16 v1, 0x9

    goto/16 :goto_0

    :cond_2
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    if-ne v2, v5, :cond_3

    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    const/16 v6, 0x20

    if-ne v2, v6, :cond_3

    iget-object v1, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v1}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v1

    const-string v2, "\\ "

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->match(Ljava/lang/String;)V

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2, v1}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    move v1, v6

    goto/16 :goto_0

    :cond_3
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    if-ne v2, v5, :cond_5

    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    const/16 v3, 0x75

    if-ne v2, v3, :cond_5

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    const-string v3, "\\u"

    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->match(Ljava/lang/String;)V

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3, v2}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->mHEX(Z)V

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3, v2}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->_returnToken:Lantlr/Token;

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->mHEX(Z)V

    iget-object v5, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v5, v3}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->_returnToken:Lantlr/Token;

    iget-object v5, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v5}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v5

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->mHEX(Z)V

    iget-object v6, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v6, v5}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    iget-object v5, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->_returnToken:Lantlr/Token;

    iget-object v6, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v6}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v6

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->mHEX(Z)V

    iget-object v1, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v1, v6}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    iget-object v1, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->_returnToken:Lantlr/Token;

    new-instance v6, Ljava/lang/StringBuffer;

    invoke-direct {v6}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v2}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v6, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v3}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v5}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v1}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v1

    int-to-char v1, v1

    :goto_0
    if-eqz p1, :cond_4

    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    new-instance v2, Ljava/lang/String;

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v3

    iget-object v4, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v4}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v4

    sub-int/2addr v4, v0

    invoke-direct {v2, v3, v0, v4}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {p1, v2}, Lantlr/Token;->setText(Ljava/lang/String;)V

    goto :goto_1

    :cond_4
    const/4 p1, 0x0

    :goto_1
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->_returnToken:Lantlr/Token;

    return v1

    :cond_5
    new-instance p1, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v0

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getLine()I

    move-result v2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getColumn()I

    move-result p0

    invoke-direct {p1, v0, v1, v2, p0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw p1
.end method

.method protected final mEXPR(Z)V
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/CharStreamException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/4 v3, 0x1

    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v4

    const/16 v5, 0xa

    const/16 v6, 0xd

    if-eq v4, v5, :cond_12

    if-eq v4, v6, :cond_12

    const/16 v5, 0x5c

    if-eq v4, v5, :cond_11

    const/16 v5, 0x7b

    if-eq v4, v5, :cond_10

    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v4

    const/4 v7, 0x2

    const/16 v8, 0x3d

    const/16 v9, 0x2b

    if-eq v4, v9, :cond_0

    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v4

    if-ne v4, v8, :cond_1

    :cond_0
    invoke-virtual {p0, v7}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v4

    const/16 v10, 0x22

    if-eq v4, v10, :cond_d

    invoke-virtual {p0, v7}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v4

    const/16 v10, 0x3c

    if-eq v4, v10, :cond_d

    :cond_1
    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v4

    if-eq v4, v9, :cond_2

    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v4

    if-ne v4, v8, :cond_5

    :cond_2
    invoke-virtual {p0, v7}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v4

    if-ne v4, v5, :cond_5

    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v4

    if-eq v4, v9, :cond_4

    if-ne v4, v8, :cond_3

    invoke-virtual {p0, v8}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->match(C)V

    goto :goto_1

    :cond_3
    new-instance p1, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v0

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getLine()I

    move-result v2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getColumn()I

    move-result p0

    invoke-direct {p1, v0, v1, v2, p0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw p1

    :cond_4
    invoke-virtual {p0, v9}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->match(C)V

    :goto_1
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->mSUBTEMPLATE(Z)V

    goto/16 :goto_6

    :cond_5
    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v4

    if-eq v4, v9, :cond_6

    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v4

    if-ne v4, v8, :cond_9

    :cond_6
    sget-object v4, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->_tokenSet_9:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v7}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v5

    invoke-virtual {v4, v5}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v5

    if-eqz v5, :cond_9

    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v5

    if-eq v5, v9, :cond_8

    if-ne v5, v8, :cond_7

    invoke-virtual {p0, v8}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->match(C)V

    goto :goto_2

    :cond_7
    new-instance p1, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v0

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getLine()I

    move-result v2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getColumn()I

    move-result p0

    invoke-direct {p1, v0, v1, v2, p0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw p1

    :cond_8
    invoke-virtual {p0, v9}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->match(C)V

    :goto_2
    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->match(Lantlr/collections/impl/BitSet;)V

    goto/16 :goto_6

    :cond_9
    sget-object v4, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->_tokenSet_10:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v5

    invoke-virtual {v4, v5}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v4

    if-eqz v4, :cond_a

    const/16 v3, 0x3e

    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->matchNot(C)V

    goto/16 :goto_6

    :cond_a
    if-lt v2, v3, :cond_c

    if-eqz p1, :cond_b

    invoke-virtual {p0, v6}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v2

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-direct {v1, v2, v0, v3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {p1, v1}, Lantlr/Token;->setText(Ljava/lang/String;)V

    goto :goto_3

    :cond_b
    const/4 p1, 0x0

    :goto_3
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->_returnToken:Lantlr/Token;

    return-void

    :cond_c
    new-instance p1, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v0

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getLine()I

    move-result v2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getColumn()I

    move-result p0

    invoke-direct {p1, v0, v1, v2, p0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw p1

    :cond_d
    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v4

    if-eq v4, v9, :cond_f

    if-ne v4, v8, :cond_e

    invoke-virtual {p0, v8}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->match(C)V

    goto :goto_4

    :cond_e
    new-instance p1, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v0

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getLine()I

    move-result v2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getColumn()I

    move-result p0

    invoke-direct {p1, v0, v1, v2, p0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw p1

    :cond_f
    invoke-virtual {p0, v9}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->match(C)V

    :goto_4
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->mTEMPLATE(Z)V

    goto :goto_6

    :cond_10
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->mSUBTEMPLATE(Z)V

    goto :goto_6

    :cond_11
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->mESC(Z)V

    goto :goto_6

    :cond_12
    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v4

    if-eq v4, v5, :cond_14

    if-ne v4, v6, :cond_13

    invoke-virtual {p0, v6}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->match(C)V

    goto :goto_5

    :cond_13
    new-instance p1, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v0

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getLine()I

    move-result v2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getColumn()I

    move-result p0

    invoke-direct {p1, v0, v1, v2, p0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw p1

    :cond_14
    :goto_5
    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->match(C)V

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->newline()V

    :goto_6
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0
.end method

.method protected final mHEX(Z)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/CharStreamException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    packed-switch v2, :pswitch_data_0

    packed-switch v2, :pswitch_data_1

    packed-switch v2, :pswitch_data_2

    new-instance p1, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v0

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getLine()I

    move-result v2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getColumn()I

    move-result p0

    invoke-direct {p1, v0, v1, v2, p0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw p1

    :pswitch_0
    const/16 v1, 0x61

    const/16 v2, 0x66

    invoke-virtual {p0, v1, v2}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->matchRange(CC)V

    goto :goto_0

    :pswitch_1
    const/16 v1, 0x41

    const/16 v2, 0x46

    invoke-virtual {p0, v1, v2}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->matchRange(CC)V

    goto :goto_0

    :pswitch_2
    const/16 v1, 0x30

    const/16 v2, 0x39

    invoke-virtual {p0, v1, v2}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->matchRange(CC)V

    :goto_0
    if-eqz p1, :cond_0

    const/16 p1, 0x12

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v2

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-direct {v1, v2, v0, v3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {p1, v1}, Lantlr/Token;->setText(Ljava/lang/String;)V

    goto :goto_1

    :cond_0
    const/4 p1, 0x0

    :goto_1
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->_returnToken:Lantlr/Token;

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x30
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x41
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x61
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method protected final mIF_EXPR(Z)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/CharStreamException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/4 v3, 0x1

    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v4

    const/16 v5, 0xd

    const/16 v6, 0xa

    if-eq v4, v6, :cond_6

    if-eq v4, v5, :cond_6

    const/16 v5, 0x28

    if-eq v4, v5, :cond_5

    const/16 v5, 0x5c

    if-eq v4, v5, :cond_4

    const/16 v5, 0x7b

    if-eq v4, v5, :cond_3

    sget-object v4, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->_tokenSet_8:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v5

    invoke-virtual {v4, v5}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v4

    if-eqz v4, :cond_0

    const/16 v3, 0x29

    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->matchNot(C)V

    goto :goto_3

    :cond_0
    if-lt v2, v3, :cond_2

    if-eqz p1, :cond_1

    const/16 p1, 0xf

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v2

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-direct {v1, v2, v0, v3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {p1, v1}, Lantlr/Token;->setText(Ljava/lang/String;)V

    goto :goto_1

    :cond_1
    const/4 p1, 0x0

    :goto_1
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->_returnToken:Lantlr/Token;

    return-void

    :cond_2
    new-instance p1, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v0

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getLine()I

    move-result v2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getColumn()I

    move-result p0

    invoke-direct {p1, v0, v1, v2, p0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw p1

    :cond_3
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->mSUBTEMPLATE(Z)V

    goto :goto_3

    :cond_4
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->mESC(Z)V

    goto :goto_3

    :cond_5
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->mNESTED_PARENS(Z)V

    goto :goto_3

    :cond_6
    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v4

    if-eq v4, v6, :cond_8

    if-ne v4, v5, :cond_7

    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->match(C)V

    goto :goto_2

    :cond_7
    new-instance p1, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v0

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getLine()I

    move-result v2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getColumn()I

    move-result p0

    invoke-direct {p1, v0, v1, v2, p0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw p1

    :cond_8
    :goto_2
    invoke-virtual {p0, v6}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->match(C)V

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->newline()V

    :goto_3
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0
.end method

.method protected final mINDENT(Z)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/CharStreamException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x1

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v3

    const/16 v4, 0x20

    if-ne v3, v4, :cond_0

    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->match(C)V

    goto :goto_1

    :cond_0
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v3

    const/16 v4, 0x9

    if-ne v3, v4, :cond_1

    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->match(C)V

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    if-lt v1, v2, :cond_3

    if-eqz p1, :cond_2

    const/16 p1, 0x15

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v2

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-direct {v1, v2, v0, v3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {p1, v1}, Lantlr/Token;->setText(Ljava/lang/String;)V

    goto :goto_2

    :cond_2
    const/4 p1, 0x0

    :goto_2
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->_returnToken:Lantlr/Token;

    return-void

    :cond_3
    new-instance p1, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v0

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getLine()I

    move-result v2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getColumn()I

    move-result p0

    invoke-direct {p1, v0, v1, v2, p0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw p1
.end method

.method protected final mLINE_BREAK(Z)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/CharStreamException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const-string v1, "<\\\\>"

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->match(Ljava/lang/String;)V

    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    const/4 v3, 0x0

    const/16 v4, 0x20

    const/16 v5, 0xd

    const/16 v6, 0xa

    const/16 v7, 0x9

    if-eq v2, v7, :cond_0

    if-eq v2, v6, :cond_1

    if-eq v2, v5, :cond_1

    if-eq v2, v4, :cond_0

    new-instance p1, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v0

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getLine()I

    move-result v2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getColumn()I

    move-result p0

    invoke-direct {p1, v0, v1, v2, p0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw p1

    :cond_0
    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->mINDENT(Z)V

    :cond_1
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    if-eq v2, v6, :cond_3

    if-ne v2, v5, :cond_2

    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->match(C)V

    goto :goto_0

    :cond_2
    new-instance p1, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v0

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getLine()I

    move-result v2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getColumn()I

    move-result p0

    invoke-direct {p1, v0, v1, v2, p0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw p1

    :cond_3
    :goto_0
    invoke-virtual {p0, v6}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->match(C)V

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->newline()V

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    if-eq v2, v7, :cond_4

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v1

    if-ne v1, v4, :cond_5

    :cond_4
    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->mINDENT(Z)V

    :cond_5
    if-eqz p1, :cond_6

    const/16 p1, 0x17

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v2

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-direct {v1, v2, v0, v3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {p1, v1}, Lantlr/Token;->setText(Ljava/lang/String;)V

    goto :goto_1

    :cond_6
    const/4 p1, 0x0

    :goto_1
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->_returnToken:Lantlr/Token;

    return-void
.end method

.method public final mLITERAL(Z)V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/CharStreamException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    const/16 v3, 0xd

    if-eq v2, v3, :cond_a

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    const/16 v3, 0xa

    if-eq v2, v3, :cond_a

    const/4 v2, 0x0

    :goto_0
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getColumn()I

    move-result v4

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v5

    const/16 v6, 0x3c

    const/4 v7, 0x2

    const/16 v8, 0x5c

    if-ne v5, v8, :cond_0

    invoke-virtual {p0, v7}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v5

    if-ne v5, v6, :cond_0

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    invoke-virtual {p0, v8}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->match(C)V

    iget-object v4, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v4, v3}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    invoke-virtual {p0, v6}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->match(C)V

    goto/16 :goto_2

    :cond_0
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v5

    if-ne v5, v8, :cond_1

    invoke-virtual {p0, v7}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v5

    const/16 v9, 0x3e

    if-ne v5, v9, :cond_1

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    invoke-virtual {p0, v8}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->match(C)V

    iget-object v4, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v4, v3}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    invoke-virtual {p0, v9}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->match(C)V

    goto/16 :goto_2

    :cond_1
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v5

    if-ne v5, v8, :cond_2

    invoke-virtual {p0, v7}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v5

    if-ne v5, v8, :cond_2

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    invoke-virtual {p0, v8}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->match(C)V

    iget-object v4, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v4, v3}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    invoke-virtual {p0, v8}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->match(C)V

    goto/16 :goto_2

    :cond_2
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v5

    if-ne v5, v8, :cond_3

    sget-object v5, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->_tokenSet_1:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v7}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v7

    invoke-virtual {v5, v7}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v7

    if-eqz v7, :cond_3

    invoke-virtual {p0, v8}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->match(C)V

    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->match(Lantlr/collections/impl/BitSet;)V

    goto/16 :goto_2

    :cond_3
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v5

    const/16 v7, 0x9

    const/4 v8, 0x0

    if-eq v5, v7, :cond_8

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v5

    const/16 v7, 0x20

    if-eq v5, v7, :cond_8

    sget-object v3, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->_tokenSet_0:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v4

    invoke-virtual {v3, v4}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->match(Lantlr/collections/impl/BitSet;)V

    goto :goto_2

    :cond_4
    if-lt v2, v1, :cond_7

    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v2

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-direct {v1, v2, v0, v3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, -0x1

    if-nez v1, :cond_5

    move v1, v2

    goto :goto_1

    :cond_5
    const/4 v1, 0x4

    :goto_1
    if-eqz p1, :cond_6

    if-eq v1, v2, :cond_6

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->makeToken(I)Lantlr/Token;

    move-result-object v8

    new-instance p1, Ljava/lang/String;

    iget-object v1, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v1}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v1

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    sub-int/2addr v2, v0

    invoke-direct {p1, v1, v0, v2}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {v8, p1}, Lantlr/Token;->setText(Ljava/lang/String;)V

    :cond_6
    iput-object v8, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->_returnToken:Lantlr/Token;

    return-void

    :cond_7
    new-instance p1, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v0

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getLine()I

    move-result v2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getColumn()I

    move-result p0

    invoke-direct {p1, v0, v1, v2, p0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw p1

    :cond_8
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->mINDENT(Z)V

    iget-object v5, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->_returnToken:Lantlr/Token;

    if-ne v4, v1, :cond_9

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v4

    if-ne v4, v6, :cond_9

    invoke-virtual {v5}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v4

    iput-object v4, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->currentIndent:Ljava/lang/String;

    iget-object v4, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v4, v3}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    goto :goto_2

    :cond_9
    iput-object v8, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->currentIndent:Ljava/lang/String;

    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    :cond_a
    new-instance p0, Lantlr/SemanticException;

    const-string p1, "LA(1)!=\'\\r\'&&LA(1)!=\'\\n\'"

    invoke-direct {p0, p1}, Lantlr/SemanticException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method protected final mNESTED_PARENS(Z)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/CharStreamException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/16 v1, 0x28

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->match(C)V

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    const/4 v4, 0x1

    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v5

    if-eq v5, v1, :cond_4

    const/16 v6, 0x5c

    if-eq v5, v6, :cond_3

    sget-object v5, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->_tokenSet_13:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v6

    invoke-virtual {v5, v6}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v5

    const/16 v6, 0x29

    if-eqz v5, :cond_0

    invoke-virtual {p0, v6}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->matchNot(C)V

    goto :goto_2

    :cond_0
    if-lt v3, v4, :cond_2

    invoke-virtual {p0, v6}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->match(C)V

    if-eqz p1, :cond_1

    const/16 p1, 0x14

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v2

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-direct {v1, v2, v0, v3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {p1, v1}, Lantlr/Token;->setText(Ljava/lang/String;)V

    goto :goto_1

    :cond_1
    const/4 p1, 0x0

    :goto_1
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->_returnToken:Lantlr/Token;

    return-void

    :cond_2
    new-instance p1, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v0

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getLine()I

    move-result v2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getColumn()I

    move-result p0

    invoke-direct {p1, v0, v1, v2, p0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw p1

    :cond_3
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->mESC(Z)V

    goto :goto_2

    :cond_4
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->mNESTED_PARENS(Z)V

    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0
.end method

.method public final mNEWLINE(Z)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/CharStreamException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    const/16 v3, 0xa

    if-eq v2, v3, :cond_1

    const/16 v4, 0xd

    if-ne v2, v4, :cond_0

    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->match(C)V

    goto :goto_0

    :cond_0
    new-instance p1, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v0

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getLine()I

    move-result v2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getColumn()I

    move-result p0

    invoke-direct {p1, v0, v1, v2, p0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw p1

    :cond_1
    :goto_0
    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->match(C)V

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->newline()V

    const/4 v1, 0x0

    iput-object v1, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->currentIndent:Ljava/lang/String;

    if-eqz p1, :cond_2

    const/4 p1, 0x5

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->makeToken(I)Lantlr/Token;

    move-result-object v1

    new-instance p1, Ljava/lang/String;

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v2

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-direct {p1, v2, v0, v3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {v1, p1}, Lantlr/Token;->setText(Ljava/lang/String;)V

    :cond_2
    iput-object v1, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->_returnToken:Lantlr/Token;

    return-void
.end method

.method protected final mSUBTEMPLATE(Z)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/CharStreamException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/16 v1, 0x7b

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->match(C)V

    :goto_0
    const/4 v2, 0x1

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v3

    const/16 v4, 0x5c

    const/4 v5, 0x0

    if-eq v3, v4, :cond_3

    if-eq v3, v1, :cond_2

    sget-object v3, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->_tokenSet_11:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    invoke-virtual {v3, v2}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v2

    const/16 v3, 0x7d

    if-eqz v2, :cond_0

    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->matchNot(C)V

    goto :goto_0

    :cond_0
    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->match(C)V

    if-eqz p1, :cond_1

    const/16 p1, 0x13

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v2

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-direct {v1, v2, v0, v3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {p1, v1}, Lantlr/Token;->setText(Ljava/lang/String;)V

    goto :goto_1

    :cond_1
    const/4 p1, 0x0

    :goto_1
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->_returnToken:Lantlr/Token;

    return-void

    :cond_2
    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->mSUBTEMPLATE(Z)V

    goto :goto_0

    :cond_3
    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->mESC(Z)V

    goto :goto_0
.end method

.method protected final mTEMPLATE(Z)V
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/CharStreamException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    const/16 v3, 0x22

    if-eq v2, v3, :cond_e

    const/16 v3, 0x3c

    if-ne v2, v3, :cond_d

    const-string v2, "<<"

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->match(Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    const/16 v3, 0xd

    const/16 v4, 0xa

    const/4 v5, 0x4

    const/4 v6, 0x2

    const/4 v7, 0x3

    const v8, 0xfffe

    if-eq v2, v4, :cond_0

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    if-ne v2, v3, :cond_3

    :cond_0
    invoke-virtual {p0, v6}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    if-lt v2, v1, :cond_3

    invoke-virtual {p0, v6}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    if-gt v2, v8, :cond_3

    invoke-virtual {p0, v7}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    if-lt v2, v1, :cond_3

    invoke-virtual {p0, v7}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    if-gt v2, v8, :cond_3

    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    if-lt v2, v1, :cond_3

    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    if-gt v2, v8, :cond_3

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    if-eq v2, v4, :cond_2

    if-ne v2, v3, :cond_1

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->match(C)V

    iget-object v9, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v9, v2}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    goto :goto_0

    :cond_1
    new-instance p1, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v0

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getLine()I

    move-result v2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getColumn()I

    move-result p0

    invoke-direct {p1, v0, v1, v2, p0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw p1

    :cond_2
    :goto_0
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->match(C)V

    iget-object v9, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v9, v2}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->newline()V

    goto :goto_1

    :cond_3
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    if-lt v2, v1, :cond_c

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    if-gt v2, v8, :cond_c

    invoke-virtual {p0, v6}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    if-lt v2, v1, :cond_c

    invoke-virtual {p0, v6}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    if-gt v2, v8, :cond_c

    invoke-virtual {p0, v7}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    if-lt v2, v1, :cond_c

    invoke-virtual {p0, v7}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    if-gt v2, v8, :cond_c

    :goto_1
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    const/16 v9, 0x3e

    if-ne v2, v9, :cond_4

    invoke-virtual {p0, v6}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    if-ne v2, v9, :cond_4

    invoke-virtual {p0, v7}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    if-lt v2, v1, :cond_4

    invoke-virtual {p0, v7}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    if-le v2, v8, :cond_b

    :cond_4
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    if-ne v2, v3, :cond_5

    invoke-virtual {p0, v6}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    if-ne v2, v4, :cond_5

    invoke-virtual {p0, v7}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    if-lt v2, v1, :cond_5

    invoke-virtual {p0, v7}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    if-gt v2, v8, :cond_5

    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    if-lt v2, v1, :cond_5

    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    if-gt v2, v8, :cond_5

    const/4 v2, 0x5

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v10

    if-lt v10, v1, :cond_5

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    if-gt v2, v8, :cond_5

    invoke-virtual {p0, v7}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    if-ne v2, v9, :cond_5

    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    if-ne v2, v9, :cond_5

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->match(C)V

    iget-object v9, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v9, v2}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->match(C)V

    iget-object v9, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v9, v2}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->newline()V

    goto :goto_1

    :cond_5
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    if-ne v2, v4, :cond_6

    invoke-virtual {p0, v6}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    if-lt v2, v1, :cond_6

    invoke-virtual {p0, v6}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    if-gt v2, v8, :cond_6

    invoke-virtual {p0, v7}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    if-lt v2, v1, :cond_6

    invoke-virtual {p0, v7}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    if-gt v2, v8, :cond_6

    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    if-lt v2, v1, :cond_6

    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    if-gt v2, v8, :cond_6

    invoke-virtual {p0, v6}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    if-ne v2, v9, :cond_6

    invoke-virtual {p0, v7}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    if-ne v2, v9, :cond_6

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->match(C)V

    iget-object v9, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v9, v2}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->newline()V

    goto/16 :goto_1

    :cond_6
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    if-eq v2, v4, :cond_7

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    if-ne v2, v3, :cond_a

    :cond_7
    invoke-virtual {p0, v6}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    if-lt v2, v1, :cond_a

    invoke-virtual {p0, v6}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    if-gt v2, v8, :cond_a

    invoke-virtual {p0, v7}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    if-lt v2, v1, :cond_a

    invoke-virtual {p0, v7}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    if-gt v2, v8, :cond_a

    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    if-lt v2, v1, :cond_a

    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    if-gt v2, v8, :cond_a

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    if-eq v2, v4, :cond_9

    if-ne v2, v3, :cond_8

    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->match(C)V

    goto :goto_2

    :cond_8
    new-instance p1, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v0

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getLine()I

    move-result v2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getColumn()I

    move-result p0

    invoke-direct {p1, v0, v1, v2, p0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw p1

    :cond_9
    :goto_2
    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->match(C)V

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->newline()V

    goto/16 :goto_1

    :cond_a
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    if-lt v2, v1, :cond_b

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    if-gt v2, v8, :cond_b

    invoke-virtual {p0, v6}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    if-lt v2, v1, :cond_b

    invoke-virtual {p0, v6}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    if-gt v2, v8, :cond_b

    invoke-virtual {p0, v7}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    if-lt v2, v1, :cond_b

    invoke-virtual {p0, v7}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    if-gt v2, v8, :cond_b

    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    if-lt v2, v1, :cond_b

    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    if-gt v2, v8, :cond_b

    const v2, 0xffff

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->matchNot(C)V

    goto/16 :goto_1

    :cond_b
    const-string v1, ">>"

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->match(Ljava/lang/String;)V

    goto :goto_4

    :cond_c
    new-instance p1, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v0

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getLine()I

    move-result v2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getColumn()I

    move-result p0

    invoke-direct {p1, v0, v1, v2, p0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw p1

    :cond_d
    new-instance p1, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v0

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getLine()I

    move-result v2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getColumn()I

    move-result p0

    invoke-direct {p1, v0, v1, v2, p0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw p1

    :cond_e
    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->match(C)V

    :goto_3
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v2

    const/16 v4, 0x5c

    if-ne v2, v4, :cond_f

    const/4 v2, 0x0

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->mESC(Z)V

    goto :goto_3

    :cond_f
    sget-object v2, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->_tokenSet_12:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v4

    invoke-virtual {v2, v4}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v2

    if-eqz v2, :cond_10

    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->matchNot(C)V

    goto :goto_3

    :cond_10
    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->match(C)V

    :goto_4
    if-eqz p1, :cond_11

    const/16 p1, 0xe

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v2

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-direct {v1, v2, v0, v3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {p1, v1}, Lantlr/Token;->setText(Ljava/lang/String;)V

    goto :goto_5

    :cond_11
    const/4 p1, 0x0

    :goto_5
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->_returnToken:Lantlr/Token;

    return-void
.end method

.method public nextToken()Lantlr/Token;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/TokenStreamException;
        }
    .end annotation

    :cond_0
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->resetText()V

    const/4 v0, 0x1

    :try_start_0
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v1

    const/16 v2, 0xa

    if-eq v1, v2, :cond_4

    const/16 v3, 0xd

    if-eq v1, v3, :cond_4

    const/16 v4, 0x3c

    if-eq v1, v4, :cond_3

    sget-object v1, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->_tokenSet_0:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v4

    invoke-virtual {v1, v4}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v1

    if-eq v1, v3, :cond_1

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v1

    if-eq v1, v2, :cond_1

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->mLITERAL(Z)V

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->_returnToken:Lantlr/Token;

    goto :goto_0

    :cond_1
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v1

    const v2, 0xffff

    if-ne v1, v2, :cond_2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->uponEOF()V

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->makeToken(I)Lantlr/Token;

    move-result-object v0

    iput-object v0, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->_returnToken:Lantlr/Token;

    goto :goto_0

    :cond_2
    new-instance v1, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v0

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getFilename()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getLine()I

    move-result v3

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->getColumn()I

    move-result p0

    invoke-direct {v1, v0, v2, v3, p0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw v1

    :cond_3
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->mACTION(Z)V

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->_returnToken:Lantlr/Token;

    goto :goto_0

    :cond_4
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->mNEWLINE(Z)V

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->_returnToken:Lantlr/Token;

    :goto_0
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->_returnToken:Lantlr/Token;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->_returnToken:Lantlr/Token;

    invoke-virtual {v0}, Lantlr/Token;->getType()I

    move-result v0

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->testLiteralsTable(I)I

    move-result v0

    iget-object v1, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->_returnToken:Lantlr/Token;

    invoke-virtual {v1, v0}, Lantlr/Token;->setType(I)V

    iget-object p0, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->_returnToken:Lantlr/Token;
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

    if-eqz v0, :cond_5

    new-instance v0, Lantlr/TokenStreamIOException;

    check-cast p0, Lantlr/CharStreamIOException;

    iget-object p0, p0, Lantlr/CharStreamIOException;->io:Ljava/io/IOException;

    invoke-direct {v0, p0}, Lantlr/TokenStreamIOException;-><init>(Ljava/io/IOException;)V

    throw v0

    :cond_5
    new-instance v0, Lantlr/TokenStreamException;

    invoke-virtual {p0}, Lantlr/CharStreamException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lantlr/TokenStreamException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public reportError(Lantlr/RecognitionException;)V
    .locals 1

    iget-object p0, p0, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->self:Lorg/antlr/stringtemplate/StringTemplate;

    const-string v0, "<...> chunk lexer error"

    invoke-virtual {p0, v0, p1}, Lorg/antlr/stringtemplate/StringTemplate;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method protected upcomingAtEND(I)Z
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/CharStreamException;
        }
    .end annotation

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v0

    const/16 v1, 0x3c

    if-ne v0, v1, :cond_0

    add-int/lit8 v0, p1, 0x1

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v0

    const/16 v1, 0x40

    if-ne v0, v1, :cond_0

    add-int/lit8 v0, p1, 0x2

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v0

    const/16 v1, 0x65

    if-ne v0, v1, :cond_0

    add-int/lit8 v0, p1, 0x3

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v0

    const/16 v1, 0x6e

    if-ne v0, v1, :cond_0

    add-int/lit8 v0, p1, 0x4

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v0

    const/16 v1, 0x64

    if-ne v0, v1, :cond_0

    add-int/lit8 p1, p1, 0x5

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result p0

    const/16 p1, 0x3e

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method protected upcomingELSE(I)Z
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/CharStreamException;
        }
    .end annotation

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v0

    const/16 v1, 0x3c

    if-ne v0, v1, :cond_0

    add-int/lit8 v0, p1, 0x1

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v0

    const/16 v1, 0x65

    if-ne v0, v1, :cond_0

    add-int/lit8 v0, p1, 0x2

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v0

    const/16 v2, 0x6c

    if-ne v0, v2, :cond_0

    add-int/lit8 v0, p1, 0x3

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v0

    const/16 v2, 0x73

    if-ne v0, v2, :cond_0

    add-int/lit8 v0, p1, 0x4

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v0

    if-ne v0, v1, :cond_0

    add-int/lit8 p1, p1, 0x5

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result p0

    const/16 p1, 0x3e

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method protected upcomingENDIF(I)Z
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/CharStreamException;
        }
    .end annotation

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v0

    const/16 v1, 0x3c

    if-ne v0, v1, :cond_0

    add-int/lit8 v0, p1, 0x1

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v0

    const/16 v1, 0x65

    if-ne v0, v1, :cond_0

    add-int/lit8 v0, p1, 0x2

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v0

    const/16 v1, 0x6e

    if-ne v0, v1, :cond_0

    add-int/lit8 v0, p1, 0x3

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v0

    const/16 v1, 0x64

    if-ne v0, v1, :cond_0

    add-int/lit8 v0, p1, 0x4

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v0

    const/16 v1, 0x69

    if-ne v0, v1, :cond_0

    add-int/lit8 v0, p1, 0x5

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v0

    const/16 v1, 0x66

    if-ne v0, v1, :cond_0

    add-int/lit8 p1, p1, 0x6

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result p0

    const/16 p1, 0x3e

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method protected upcomingNewline(I)Z
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/CharStreamException;
        }
    .end annotation

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v0

    const/16 v1, 0xd

    const/16 v2, 0xa

    if-ne v0, v1, :cond_0

    add-int/lit8 v0, p1, 0x1

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result v0

    if-eq v0, v2, :cond_1

    :cond_0
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/AngleBracketTemplateLexer;->LA(I)C

    move-result p0

    if-ne p0, v2, :cond_2

    :cond_1
    const/4 p0, 0x1

    return p0

    :cond_2
    const/4 p0, 0x0

    return p0
.end method
