.class public Lorg/antlr/stringtemplate/language/ActionLexer;
.super Lantlr/CharScanner;
.source "ActionLexer.java"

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

    .line 1009
    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lorg/antlr/stringtemplate/language/ActionLexer;->mk_tokenSet_0()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lorg/antlr/stringtemplate/language/ActionLexer;->_tokenSet_0:Lantlr/collections/impl/BitSet;

    .line 1016
    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lorg/antlr/stringtemplate/language/ActionLexer;->mk_tokenSet_1()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lorg/antlr/stringtemplate/language/ActionLexer;->_tokenSet_1:Lantlr/collections/impl/BitSet;

    .line 1023
    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lorg/antlr/stringtemplate/language/ActionLexer;->mk_tokenSet_2()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lorg/antlr/stringtemplate/language/ActionLexer;->_tokenSet_2:Lantlr/collections/impl/BitSet;

    .line 1029
    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lorg/antlr/stringtemplate/language/ActionLexer;->mk_tokenSet_3()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lorg/antlr/stringtemplate/language/ActionLexer;->_tokenSet_3:Lantlr/collections/impl/BitSet;

    .line 1038
    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lorg/antlr/stringtemplate/language/ActionLexer;->mk_tokenSet_4()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lorg/antlr/stringtemplate/language/ActionLexer;->_tokenSet_4:Lantlr/collections/impl/BitSet;

    .line 1044
    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lorg/antlr/stringtemplate/language/ActionLexer;->mk_tokenSet_5()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lorg/antlr/stringtemplate/language/ActionLexer;->_tokenSet_5:Lantlr/collections/impl/BitSet;

    .line 1051
    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lorg/antlr/stringtemplate/language/ActionLexer;->mk_tokenSet_6()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lorg/antlr/stringtemplate/language/ActionLexer;->_tokenSet_6:Lantlr/collections/impl/BitSet;

    return-void
.end method

.method public constructor <init>(Lantlr/InputBuffer;)V
    .locals 1

    .line 67
    new-instance v0, Lantlr/LexerSharedInputState;

    invoke-direct {v0, p1}, Lantlr/LexerSharedInputState;-><init>(Lantlr/InputBuffer;)V

    invoke-direct {p0, v0}, Lorg/antlr/stringtemplate/language/ActionLexer;-><init>(Lantlr/LexerSharedInputState;)V

    return-void
.end method

.method public constructor <init>(Lantlr/LexerSharedInputState;)V
    .locals 3

    .line 70
    invoke-direct {p0, p1}, Lantlr/CharScanner;-><init>(Lantlr/LexerSharedInputState;)V

    const/4 p1, 0x1

    .line 71
    iput-boolean p1, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->caseSensitiveLiterals:Z

    .line 72
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/ActionLexer;->setCaseSensitive(Z)V

    .line 73
    new-instance p1, Ljava/util/Hashtable;

    invoke-direct {p1}, Ljava/util/Hashtable;-><init>()V

    iput-object p1, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->literals:Ljava/util/Hashtable;

    .line 74
    iget-object p1, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->literals:Ljava/util/Hashtable;

    new-instance v0, Lantlr/ANTLRHashString;

    const-string v1, "super"

    invoke-direct {v0, v1, p0}, Lantlr/ANTLRHashString;-><init>(Ljava/lang/String;Lantlr/CharScanner;)V

    new-instance v1, Ljava/lang/Integer;

    const/16 v2, 0x20

    invoke-direct {v1, v2}, Ljava/lang/Integer;-><init>(I)V

    invoke-virtual {p1, v0, v1}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 75
    iget-object p1, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->literals:Ljava/util/Hashtable;

    new-instance v0, Lantlr/ANTLRHashString;

    const-string v1, "if"

    invoke-direct {v0, v1, p0}, Lantlr/ANTLRHashString;-><init>(Ljava/lang/String;Lantlr/CharScanner;)V

    new-instance v1, Ljava/lang/Integer;

    const/16 v2, 0x8

    invoke-direct {v1, v2}, Ljava/lang/Integer;-><init>(I)V

    invoke-virtual {p1, v0, v1}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 76
    iget-object p1, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->literals:Ljava/util/Hashtable;

    new-instance v0, Lantlr/ANTLRHashString;

    const-string v1, "first"

    invoke-direct {v0, v1, p0}, Lantlr/ANTLRHashString;-><init>(Ljava/lang/String;Lantlr/CharScanner;)V

    new-instance v1, Ljava/lang/Integer;

    const/16 v2, 0x1a

    invoke-direct {v1, v2}, Ljava/lang/Integer;-><init>(I)V

    invoke-virtual {p1, v0, v1}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 77
    iget-object p1, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->literals:Ljava/util/Hashtable;

    new-instance v0, Lantlr/ANTLRHashString;

    const-string v1, "last"

    invoke-direct {v0, v1, p0}, Lantlr/ANTLRHashString;-><init>(Ljava/lang/String;Lantlr/CharScanner;)V

    new-instance v1, Ljava/lang/Integer;

    const/16 v2, 0x1c

    invoke-direct {v1, v2}, Ljava/lang/Integer;-><init>(I)V

    invoke-virtual {p1, v0, v1}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 78
    iget-object p1, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->literals:Ljava/util/Hashtable;

    new-instance v0, Lantlr/ANTLRHashString;

    const-string v1, "rest"

    invoke-direct {v0, v1, p0}, Lantlr/ANTLRHashString;-><init>(Ljava/lang/String;Lantlr/CharScanner;)V

    new-instance v1, Ljava/lang/Integer;

    const/16 v2, 0x1b

    invoke-direct {v1, v2}, Ljava/lang/Integer;-><init>(I)V

    invoke-virtual {p1, v0, v1}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 79
    iget-object p1, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->literals:Ljava/util/Hashtable;

    new-instance v0, Lantlr/ANTLRHashString;

    const-string v1, "trunc"

    invoke-direct {v0, v1, p0}, Lantlr/ANTLRHashString;-><init>(Ljava/lang/String;Lantlr/CharScanner;)V

    new-instance v1, Ljava/lang/Integer;

    const/16 v2, 0x1f

    invoke-direct {v1, v2}, Ljava/lang/Integer;-><init>(I)V

    invoke-virtual {p1, v0, v1}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 80
    iget-object p1, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->literals:Ljava/util/Hashtable;

    new-instance v0, Lantlr/ANTLRHashString;

    const-string v1, "strip"

    invoke-direct {v0, v1, p0}, Lantlr/ANTLRHashString;-><init>(Ljava/lang/String;Lantlr/CharScanner;)V

    new-instance v1, Ljava/lang/Integer;

    const/16 v2, 0x1e

    invoke-direct {v1, v2}, Ljava/lang/Integer;-><init>(I)V

    invoke-virtual {p1, v0, v1}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 81
    iget-object p1, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->literals:Ljava/util/Hashtable;

    new-instance v0, Lantlr/ANTLRHashString;

    const-string v1, "length"

    invoke-direct {v0, v1, p0}, Lantlr/ANTLRHashString;-><init>(Ljava/lang/String;Lantlr/CharScanner;)V

    new-instance v1, Ljava/lang/Integer;

    const/16 v2, 0x1d

    invoke-direct {v1, v2}, Ljava/lang/Integer;-><init>(I)V

    invoke-virtual {p1, v0, v1}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 82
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

    .line 61
    new-instance v0, Lantlr/ByteBuffer;

    invoke-direct {v0, p1}, Lantlr/ByteBuffer;-><init>(Ljava/io/InputStream;)V

    invoke-direct {p0, v0}, Lorg/antlr/stringtemplate/language/ActionLexer;-><init>(Lantlr/InputBuffer;)V

    return-void
.end method

.method public constructor <init>(Ljava/io/Reader;)V
    .locals 1

    .line 64
    new-instance v0, Lantlr/CharBuffer;

    invoke-direct {v0, p1}, Lantlr/CharBuffer;-><init>(Ljava/io/Reader;)V

    invoke-direct {p0, v0}, Lorg/antlr/stringtemplate/language/ActionLexer;-><init>(Lantlr/InputBuffer;)V

    return-void
.end method

.method private static final mk_tokenSet_0()[J
    .locals 4

    const/16 v0, 0x800

    .line 1002
    new-array v0, v0, [J

    const/4 v1, 0x0

    const-wide v2, -0x400000008L

    .line 1003
    aput-wide v2, v0, v1

    const/4 v1, 0x1

    const-wide/32 v2, -0x10000001

    .line 1004
    aput-wide v2, v0, v1

    const/4 v1, 0x2

    :goto_0
    const/16 v2, 0x3fe

    if-gt v1, v2, :cond_0

    const-wide/16 v2, -0x1

    .line 1005
    aput-wide v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    const/16 v1, 0x3ff

    const-wide v2, 0x7fffffffffffffffL

    .line 1006
    aput-wide v2, v0, v1

    return-object v0
.end method

.method private static final mk_tokenSet_1()[J
    .locals 4

    const/16 v0, 0x401

    .line 1011
    new-array v0, v0, [J

    const/4 v1, 0x0

    const-wide v2, 0x100002600L    # 2.122000597E-314

    .line 1012
    aput-wide v2, v0, v1

    const/4 v1, 0x1

    const-wide v2, 0x7fffffe87fffffeL

    .line 1013
    aput-wide v2, v0, v1

    return-object v0
.end method

.method private static final mk_tokenSet_2()[J
    .locals 4

    const/16 v0, 0x401

    .line 1018
    new-array v0, v0, [J

    const/4 v1, 0x0

    const-wide v2, 0x3ff900100002600L

    .line 1019
    aput-wide v2, v0, v1

    const/4 v1, 0x1

    const-wide v2, 0x17fffffe87fffffeL    # 4.38361562792939E-193

    .line 1020
    aput-wide v2, v0, v1

    return-object v0
.end method

.method private static final mk_tokenSet_3()[J
    .locals 4

    const/16 v0, 0x401

    .line 1025
    new-array v0, v0, [J

    const/4 v1, 0x0

    const-wide v2, 0x100002600L    # 2.122000597E-314

    .line 1026
    aput-wide v2, v0, v1

    return-object v0
.end method

.method private static final mk_tokenSet_4()[J
    .locals 4

    const/16 v0, 0x800

    .line 1031
    new-array v0, v0, [J

    const/4 v1, 0x0

    const-wide/16 v2, -0x8

    .line 1032
    aput-wide v2, v0, v1

    const/4 v1, 0x1

    const-wide v2, -0x2800000010000001L    # -7.880401004424637E115

    .line 1033
    aput-wide v2, v0, v1

    const/4 v1, 0x2

    :goto_0
    const/16 v2, 0x3fe

    if-gt v1, v2, :cond_0

    const-wide/16 v2, -0x1

    .line 1034
    aput-wide v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    const/16 v1, 0x3ff

    const-wide v2, 0x7fffffffffffffffL

    .line 1035
    aput-wide v2, v0, v1

    return-object v0
.end method

.method private static final mk_tokenSet_5()[J
    .locals 4

    const/16 v0, 0x401

    .line 1040
    new-array v0, v0, [J

    const/4 v1, 0x0

    const-wide v2, 0x100100002600L

    .line 1041
    aput-wide v2, v0, v1

    return-object v0
.end method

.method private static final mk_tokenSet_6()[J
    .locals 4

    const/16 v0, 0x401

    .line 1046
    new-array v0, v0, [J

    const/4 v1, 0x0

    const-wide v2, 0x100100002600L

    .line 1047
    aput-wide v2, v0, v1

    const/4 v1, 0x1

    const-wide v2, 0x7fffffe87fffffeL

    .line 1048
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

    .line 454
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    .line 462
    iget-object v1, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v1}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v1

    const/16 v2, 0x7b

    .line 463
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionLexer;->match(C)V

    .line 464
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3, v1}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    .line 467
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

    .line 468
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionLexer;->mark()I

    move-result v1

    .line 470
    iget-object v6, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->inputState:Lantlr/LexerSharedInputState;

    iget v7, v6, Lantlr/LexerSharedInputState;->guessing:I

    add-int/2addr v7, v3

    iput v7, v6, Lantlr/LexerSharedInputState;->guessing:I

    .line 473
    :try_start_0
    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/ActionLexer;->mTEMPLATE_ARGS(Z)Ljava/util/List;
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0

    move v6, v3

    goto :goto_0

    :catch_0
    move v6, v5

    .line 479
    :goto_0
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionLexer;->rewind(I)V

    .line 480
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

    .line 483
    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/ActionLexer;->mTEMPLATE_ARGS(Z)Ljava/util/List;

    move-result-object v6

    .line 485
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

    .line 486
    iget-object v9, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v9}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v9

    .line 487
    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/ActionLexer;->mWS_CHAR(Z)V

    .line 488
    iget-object v10, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v10, v9}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    goto :goto_2

    .line 490
    :cond_1
    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v9

    if-lt v9, v7, :cond_2

    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v9

    if-gt v9, v1, :cond_2

    .line 497
    :goto_2
    iget-object v9, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->inputState:Lantlr/LexerSharedInputState;

    iget v9, v9, Lantlr/LexerSharedInputState;->guessing:I

    if-nez v9, :cond_4

    .line 500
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

    .line 493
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

    .line 505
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

    .line 515
    :goto_4
    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v10

    const/16 v11, 0x5c

    if-ne v10, v11, :cond_5

    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v10

    if-ne v10, v2, :cond_5

    .line 516
    iget-object v10, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v10}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v10

    .line 517
    invoke-virtual {p0, v11}, Lorg/antlr/stringtemplate/language/ActionLexer;->match(C)V

    .line 518
    iget-object v11, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v11, v10}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    .line 519
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionLexer;->match(C)V

    goto :goto_4

    .line 521
    :cond_5
    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v10

    const/16 v12, 0x7d

    if-ne v10, v11, :cond_6

    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v10

    if-ne v10, v12, :cond_6

    .line 522
    iget-object v10, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v10}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v10

    .line 523
    invoke-virtual {p0, v11}, Lorg/antlr/stringtemplate/language/ActionLexer;->match(C)V

    .line 524
    iget-object v11, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v11, v10}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    .line 525
    invoke-virtual {p0, v12}, Lorg/antlr/stringtemplate/language/ActionLexer;->match(C)V

    goto :goto_4

    .line 527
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

    .line 528
    invoke-virtual {p0, v5, v5}, Lorg/antlr/stringtemplate/language/ActionLexer;->mESC_CHAR(ZZ)V

    goto :goto_4

    .line 530
    :cond_7
    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v10

    if-ne v10, v2, :cond_8

    .line 531
    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/ActionLexer;->mNESTED_ANONYMOUS_TEMPLATE(Z)V

    goto :goto_4

    .line 533
    :cond_8
    sget-object v10, Lorg/antlr/stringtemplate/language/ActionLexer;->_tokenSet_4:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v11

    invoke-virtual {v10, v11}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v10

    if-eqz v10, :cond_9

    .line 534
    invoke-virtual {p0, v12}, Lorg/antlr/stringtemplate/language/ActionLexer;->matchNot(C)V

    goto :goto_4

    .line 542
    :cond_9
    iget-object v1, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->inputState:Lantlr/LexerSharedInputState;

    iget v1, v1, Lantlr/LexerSharedInputState;->guessing:I

    if-nez v1, :cond_a

    if-eqz v9, :cond_a

    .line 545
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

    .line 549
    :cond_a
    iget-object v1, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v1}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v1

    .line 550
    invoke-virtual {p0, v12}, Lorg/antlr/stringtemplate/language/ActionLexer;->match(C)V

    .line 551
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2, v1}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    if-eqz p1, :cond_b

    if-nez v6, :cond_b

    .line 553
    invoke-virtual {p0, v8}, Lorg/antlr/stringtemplate/language/ActionLexer;->makeToken(I)Lantlr/Token;

    move-result-object v6

    .line 554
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

    .line 556
    :cond_b
    iput-object v6, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->_returnToken:Lantlr/Token;

    return-void

    .line 508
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

    .line 872
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/16 v1, 0x3d

    .line 876
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionLexer;->match(C)V

    if-eqz p1, :cond_0

    const/16 p1, 0x15

    .line 878
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/ActionLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    .line 879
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

    .line 881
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

    .line 885
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/16 v1, 0x3a

    .line 889
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionLexer;->match(C)V

    if-eqz p1, :cond_0

    const/16 p1, 0x16

    .line 891
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/ActionLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    .line 892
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

    .line 894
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

    .line 846
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/16 v1, 0x2c

    .line 850
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionLexer;->match(C)V

    if-eqz p1, :cond_0

    const/16 p1, 0x13

    .line 852
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/ActionLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    .line 853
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

    .line 855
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

    .line 859
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/16 v1, 0x2e

    .line 863
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionLexer;->match(C)V

    if-eqz p1, :cond_0

    const/16 p1, 0x19

    .line 865
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/ActionLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    .line 866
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

    .line 868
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

    .line 937
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    .line 941
    const-string v1, "..."

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionLexer;->match(Ljava/lang/String;)V

    if-eqz p1, :cond_0

    const/16 p1, 0x26

    .line 943
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/ActionLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    .line 944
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

    .line 946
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

    .line 397
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/16 v1, 0x5c

    .line 402
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionLexer;->match(C)V

    const/4 v1, 0x1

    .line 404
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

    .line 405
    invoke-virtual {p0, v6}, Lorg/antlr/stringtemplate/language/ActionLexer;->match(C)V

    .line 406
    iget-object v1, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->inputState:Lantlr/LexerSharedInputState;

    iget v1, v1, Lantlr/LexerSharedInputState;->guessing:I

    if-nez v1, :cond_5

    if-eqz p2, :cond_5

    .line 407
    iget-object p2, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {p2, v0}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    iget-object p2, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    const-string v1, "\n"

    invoke-virtual {p2, v1}, Lantlr/ANTLRStringBuffer;->append(Ljava/lang/String;)V

    goto/16 :goto_0

    .line 410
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

    .line 411
    invoke-virtual {p0, v6}, Lorg/antlr/stringtemplate/language/ActionLexer;->match(C)V

    .line 412
    iget-object v1, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->inputState:Lantlr/LexerSharedInputState;

    iget v1, v1, Lantlr/LexerSharedInputState;->guessing:I

    if-nez v1, :cond_5

    if-eqz p2, :cond_5

    .line 413
    iget-object p2, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {p2, v0}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    iget-object p2, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    const-string v1, "\r"

    invoke-virtual {p2, v1}, Lantlr/ANTLRStringBuffer;->append(Ljava/lang/String;)V

    goto/16 :goto_0

    .line 416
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

    .line 417
    invoke-virtual {p0, v6}, Lorg/antlr/stringtemplate/language/ActionLexer;->match(C)V

    .line 418
    iget-object v1, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->inputState:Lantlr/LexerSharedInputState;

    iget v1, v1, Lantlr/LexerSharedInputState;->guessing:I

    if-nez v1, :cond_5

    if-eqz p2, :cond_5

    .line 419
    iget-object p2, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {p2, v0}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    iget-object p2, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    const-string v1, "\t"

    invoke-virtual {p2, v1}, Lantlr/ANTLRStringBuffer;->append(Ljava/lang/String;)V

    goto/16 :goto_0

    .line 422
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

    .line 423
    invoke-virtual {p0, v6}, Lorg/antlr/stringtemplate/language/ActionLexer;->match(C)V

    .line 424
    iget-object v1, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->inputState:Lantlr/LexerSharedInputState;

    iget v1, v1, Lantlr/LexerSharedInputState;->guessing:I

    if-nez v1, :cond_5

    if-eqz p2, :cond_5

    .line 425
    iget-object p2, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {p2, v0}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    iget-object p2, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    const-string v1, "\u0008"

    invoke-virtual {p2, v1}, Lantlr/ANTLRStringBuffer;->append(Ljava/lang/String;)V

    goto :goto_0

    .line 428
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

    .line 429
    invoke-virtual {p0, v6}, Lorg/antlr/stringtemplate/language/ActionLexer;->match(C)V

    .line 430
    iget-object v1, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->inputState:Lantlr/LexerSharedInputState;

    iget v1, v1, Lantlr/LexerSharedInputState;->guessing:I

    if-nez v1, :cond_5

    if-eqz p2, :cond_5

    .line 431
    iget-object p2, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {p2, v0}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    iget-object p2, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    const-string v1, "\u000c"

    invoke-virtual {p2, v1}, Lantlr/ANTLRStringBuffer;->append(Ljava/lang/String;)V

    goto :goto_0

    .line 434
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

    .line 435
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v1

    const v2, 0xffff

    .line 436
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionLexer;->matchNot(C)V

    .line 437
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->inputState:Lantlr/LexerSharedInputState;

    iget v2, v2, Lantlr/LexerSharedInputState;->guessing:I

    if-nez v2, :cond_5

    if-eqz p2, :cond_5

    .line 438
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

    .line 447
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/ActionLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    .line 448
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

    .line 450
    :goto_1
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->_returnToken:Lantlr/Token;

    return-void

    .line 442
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

    .line 235
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/4 v1, 0x1

    .line 240
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v2

    const/16 v3, 0x7a

    const/16 v4, 0x61

    const/16 v5, 0x5a

    const/16 v6, 0x41

    const/16 v7, 0x5f

    packed-switch v2, :pswitch_data_0

    .line 270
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

    .line 249
    :pswitch_1
    invoke-virtual {p0, v4, v3}, Lorg/antlr/stringtemplate/language/ActionLexer;->matchRange(CC)V

    goto :goto_0

    .line 265
    :pswitch_2
    invoke-virtual {p0, v7}, Lorg/antlr/stringtemplate/language/ActionLexer;->match(C)V

    goto :goto_0

    .line 260
    :pswitch_3
    invoke-virtual {p0, v6, v5}, Lorg/antlr/stringtemplate/language/ActionLexer;->matchRange(CC)V

    .line 277
    :goto_0
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v2

    if-eq v2, v7, :cond_1

    packed-switch v2, :pswitch_data_1

    packed-switch v2, :pswitch_data_2

    packed-switch v2, :pswitch_data_3

    const/16 v1, 0x14

    .line 324
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionLexer;->testLiteralsTable(I)I

    move-result v1

    if-eqz p1, :cond_0

    const/4 p1, -0x1

    if-eq v1, p1, :cond_0

    .line 326
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    .line 327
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

    .line 329
    :goto_1
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->_returnToken:Lantlr/Token;

    return-void

    .line 286
    :pswitch_4
    invoke-virtual {p0, v4, v3}, Lorg/antlr/stringtemplate/language/ActionLexer;->matchRange(CC)V

    goto :goto_0

    .line 297
    :pswitch_5
    invoke-virtual {p0, v6, v5}, Lorg/antlr/stringtemplate/language/ActionLexer;->matchRange(CC)V

    goto :goto_0

    :pswitch_6
    const/16 v2, 0x30

    const/16 v8, 0x39

    .line 304
    invoke-virtual {p0, v2, v8}, Lorg/antlr/stringtemplate/language/ActionLexer;->matchRange(CC)V

    goto :goto_0

    :pswitch_7
    const/16 v2, 0x2f

    .line 314
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionLexer;->match(C)V

    goto :goto_0

    .line 309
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

    .line 333
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x1

    .line 341
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v3

    const/16 v4, 0x30

    if-lt v3, v4, :cond_0

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v3

    const/16 v5, 0x39

    if-gt v3, v5, :cond_0

    .line 342
    invoke-virtual {p0, v4, v5}, Lorg/antlr/stringtemplate/language/ActionLexer;->matchRange(CC)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    if-lt v1, v2, :cond_2

    if-eqz p1, :cond_1

    const/16 p1, 0x23

    .line 352
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/ActionLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    .line 353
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

    .line 355
    :goto_1
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->_returnToken:Lantlr/Token;

    return-void

    .line 345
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

    .line 794
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/16 v1, 0x5b

    .line 798
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionLexer;->match(C)V

    if-eqz p1, :cond_0

    const/16 p1, 0x24

    .line 800
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/ActionLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    .line 801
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

    .line 803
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

    .line 820
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/16 v1, 0x28

    .line 824
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionLexer;->match(C)V

    if-eqz p1, :cond_0

    const/16 p1, 0x10

    .line 826
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/ActionLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    .line 827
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

    .line 829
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

    .line 750
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/16 v1, 0x7b

    .line 754
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionLexer;->match(C)V

    :goto_0
    const/4 v2, 0x1

    .line 758
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v3

    const/4 v4, 0x2

    const/16 v5, 0x5c

    if-ne v3, v5, :cond_0

    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v3

    if-ne v3, v1, :cond_0

    .line 759
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    .line 760
    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/ActionLexer;->match(C)V

    .line 761
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3, v2}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    .line 762
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionLexer;->match(C)V

    goto :goto_0

    .line 764
    :cond_0
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v3

    const/16 v6, 0x7d

    if-ne v3, v5, :cond_1

    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v3

    if-ne v3, v6, :cond_1

    .line 765
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    .line 766
    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/ActionLexer;->match(C)V

    .line 767
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3, v2}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    .line 768
    invoke-virtual {p0, v6}, Lorg/antlr/stringtemplate/language/ActionLexer;->match(C)V

    goto :goto_0

    .line 770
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

    .line 771
    invoke-virtual {p0, v7, v7}, Lorg/antlr/stringtemplate/language/ActionLexer;->mESC_CHAR(ZZ)V

    goto :goto_0

    .line 773
    :cond_2
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v3

    if-ne v3, v1, :cond_3

    .line 774
    invoke-virtual {p0, v7}, Lorg/antlr/stringtemplate/language/ActionLexer;->mNESTED_ANONYMOUS_TEMPLATE(Z)V

    goto :goto_0

    .line 776
    :cond_3
    sget-object v3, Lorg/antlr/stringtemplate/language/ActionLexer;->_tokenSet_4:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v2

    invoke-virtual {v3, v2}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 777
    invoke-virtual {p0, v6}, Lorg/antlr/stringtemplate/language/ActionLexer;->matchNot(C)V

    goto :goto_0

    .line 785
    :cond_4
    invoke-virtual {p0, v6}, Lorg/antlr/stringtemplate/language/ActionLexer;->match(C)V

    if-eqz p1, :cond_5

    const/16 p1, 0x28

    .line 787
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/ActionLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    .line 788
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

    .line 790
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

    .line 924
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/16 v1, 0x21

    .line 928
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionLexer;->match(C)V

    if-eqz p1, :cond_0

    const/16 p1, 0x17

    .line 930
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/ActionLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    .line 931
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

    .line 933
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

    .line 898
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/16 v1, 0x2b

    .line 902
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionLexer;->match(C)V

    if-eqz p1, :cond_0

    const/16 p1, 0x18

    .line 904
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/ActionLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    .line 905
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

    .line 907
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

    .line 807
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/16 v1, 0x5d

    .line 811
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionLexer;->match(C)V

    if-eqz p1, :cond_0

    const/16 p1, 0x25

    .line 813
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/ActionLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    .line 814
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

    .line 816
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

    .line 833
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/16 v1, 0x29

    .line 837
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionLexer;->match(C)V

    if-eqz p1, :cond_0

    const/16 p1, 0x11

    .line 839
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/ActionLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    .line 840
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

    .line 842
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

    .line 911
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/16 v1, 0x3b

    .line 915
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionLexer;->match(C)V

    if-eqz p1, :cond_0

    const/16 p1, 0xf

    .line 917
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/ActionLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    .line 918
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

    .line 920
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

    .line 359
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    .line 363
    iget-object v1, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v1}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v1

    const/16 v2, 0x22

    .line 364
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionLexer;->match(C)V

    .line 365
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3, v1}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    :goto_0
    const/4 v1, 0x1

    .line 369
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v3

    const/16 v4, 0x5c

    if-ne v3, v4, :cond_0

    const/4 v3, 0x0

    .line 370
    invoke-virtual {p0, v3, v1}, Lorg/antlr/stringtemplate/language/ActionLexer;->mESC_CHAR(ZZ)V

    goto :goto_0

    .line 372
    :cond_0
    sget-object v3, Lorg/antlr/stringtemplate/language/ActionLexer;->_tokenSet_0:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v1

    invoke-virtual {v3, v1}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 373
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionLexer;->matchNot(C)V

    goto :goto_0

    .line 381
    :cond_1
    iget-object v1, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v1}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v1

    .line 382
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionLexer;->match(C)V

    .line 383
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3, v1}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    if-eqz p1, :cond_2

    .line 385
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    .line 386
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

    .line 388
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

    .line 560
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 561
    iget-object v1, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v1}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v1

    const/4 v2, 0x1

    .line 568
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

    .line 595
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

    .line 571
    :cond_0
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    .line 572
    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/ActionLexer;->mWS_CHAR(Z)V

    .line 573
    iget-object v10, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v10, v3}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    .line 599
    :cond_1
    :pswitch_0
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    .line 600
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionLexer;->mID(Z)V

    .line 601
    iget-object v10, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v10, v3}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    .line 602
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->_returnToken:Lantlr/Token;

    .line 603
    iget-object v10, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->inputState:Lantlr/LexerSharedInputState;

    iget v10, v10, Lantlr/LexerSharedInputState;->guessing:I

    if-nez v10, :cond_2

    .line 604
    invoke-virtual {v3}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 609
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

    .line 611
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v3

    const/16 v10, 0x2c

    if-eq v3, v9, :cond_3

    if-eq v3, v8, :cond_3

    if-eq v3, v7, :cond_3

    if-eq v3, v6, :cond_3

    if-eq v3, v10, :cond_4

    .line 625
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

    .line 614
    :cond_3
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    .line 615
    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/ActionLexer;->mWS_CHAR(Z)V

    .line 616
    iget-object v11, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v11, v3}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    .line 629
    :cond_4
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    .line 630
    invoke-virtual {p0, v10}, Lorg/antlr/stringtemplate/language/ActionLexer;->match(C)V

    .line 631
    iget-object v10, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v10, v3}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    .line 633
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v3

    if-eq v3, v9, :cond_5

    if-eq v3, v8, :cond_5

    if-eq v3, v7, :cond_5

    if-eq v3, v6, :cond_5

    if-eq v3, v4, :cond_6

    packed-switch v3, :pswitch_data_2

    packed-switch v3, :pswitch_data_3

    .line 660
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

    .line 636
    :cond_5
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    .line 637
    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/ActionLexer;->mWS_CHAR(Z)V

    .line 638
    iget-object v10, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v10, v3}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    .line 664
    :cond_6
    :pswitch_1
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    .line 665
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionLexer;->mID(Z)V

    .line 666
    iget-object v10, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v10, v3}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    .line 667
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->_returnToken:Lantlr/Token;

    .line 668
    iget-object v10, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->inputState:Lantlr/LexerSharedInputState;

    iget v10, v10, Lantlr/LexerSharedInputState;->guessing:I

    if-nez v10, :cond_2

    .line 669
    invoke-virtual {v3}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    .line 679
    :cond_7
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v3

    const/16 v4, 0x7c

    if-eq v3, v9, :cond_8

    if-eq v3, v8, :cond_8

    if-eq v3, v7, :cond_8

    if-eq v3, v6, :cond_8

    if-eq v3, v4, :cond_9

    .line 693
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

    .line 682
    :cond_8
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    .line 683
    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/ActionLexer;->mWS_CHAR(Z)V

    .line 684
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3, v2}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    .line 697
    :cond_9
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    .line 698
    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/ActionLexer;->match(C)V

    .line 699
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3, v2}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    if-eqz p1, :cond_a

    const/16 p1, 0x27

    .line 701
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/ActionLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    .line 702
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

    .line 704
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

    .line 950
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x1

    .line 958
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

    .line 990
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

    .line 994
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    .line 995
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

    .line 997
    :goto_2
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->_returnToken:Lantlr/Token;

    return-void

    .line 984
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

    .line 961
    :cond_3
    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/ActionLexer;->match(C)V

    goto :goto_3

    .line 971
    :cond_4
    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/ActionLexer;->match(C)V

    goto :goto_3

    .line 976
    :cond_5
    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/ActionLexer;->match(C)V

    .line 977
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->inputState:Lantlr/LexerSharedInputState;

    iget v2, v2, Lantlr/LexerSharedInputState;->guessing:I

    if-nez v2, :cond_7

    .line 978
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionLexer;->newline()V

    goto :goto_3

    .line 966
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

    .line 709
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/4 v1, 0x1

    .line 713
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

    .line 716
    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/ActionLexer;->match(C)V

    goto :goto_0

    .line 739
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

    .line 726
    :cond_1
    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/ActionLexer;->match(C)V

    goto :goto_0

    .line 731
    :cond_2
    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/ActionLexer;->match(C)V

    .line 732
    iget-object v1, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->inputState:Lantlr/LexerSharedInputState;

    iget v1, v1, Lantlr/LexerSharedInputState;->guessing:I

    if-nez v1, :cond_4

    .line 733
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionLexer;->newline()V

    goto :goto_0

    .line 721
    :cond_3
    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/ActionLexer;->match(C)V

    :cond_4
    :goto_0
    if-eqz p1, :cond_5

    const/16 p1, 0x2b

    .line 743
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/ActionLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    .line 744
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

    .line 746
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

    .line 91
    :cond_0
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionLexer;->resetText()V

    const/4 v0, 0x1

    .line 94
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

    .line 201
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v1

    const/16 v2, 0x2e

    if-ne v1, v2, :cond_1

    const/4 v1, 0x2

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v1

    if-ne v1, v2, :cond_1

    .line 202
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/ActionLexer;->mDOTDOTDOT(Z)V

    .line 203
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->_returnToken:Lantlr/Token;

    goto/16 :goto_0

    .line 205
    :cond_1
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/ActionLexer;->LA(I)C

    move-result v1

    if-ne v1, v2, :cond_2

    .line 206
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/ActionLexer;->mDOT(Z)V

    .line 207
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->_returnToken:Lantlr/Token;

    goto/16 :goto_0

    .line 210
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

    .line 211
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

    .line 130
    :pswitch_0
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/ActionLexer;->mANONYMOUS_TEMPLATE(Z)V

    .line 131
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->_returnToken:Lantlr/Token;

    goto :goto_0

    .line 136
    :pswitch_1
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/ActionLexer;->mLBRACK(Z)V

    .line 137
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->_returnToken:Lantlr/Token;

    goto :goto_0

    .line 184
    :pswitch_2
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/ActionLexer;->mSEMI(Z)V

    .line 185
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->_returnToken:Lantlr/Token;

    goto :goto_0

    .line 172
    :pswitch_3
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/ActionLexer;->mCOLON(Z)V

    .line 173
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->_returnToken:Lantlr/Token;

    goto :goto_0

    .line 118
    :pswitch_4
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/ActionLexer;->mINT(Z)V

    .line 119
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->_returnToken:Lantlr/Token;

    goto :goto_0

    .line 124
    :pswitch_5
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/ActionLexer;->mSTRING(Z)V

    .line 125
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->_returnToken:Lantlr/Token;

    goto :goto_0

    .line 190
    :pswitch_6
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/ActionLexer;->mNOT(Z)V

    .line 191
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->_returnToken:Lantlr/Token;

    goto :goto_0

    .line 160
    :cond_4
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/ActionLexer;->mCOMMA(Z)V

    .line 161
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->_returnToken:Lantlr/Token;

    goto :goto_0

    .line 178
    :cond_5
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/ActionLexer;->mPLUS(Z)V

    .line 179
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->_returnToken:Lantlr/Token;

    goto :goto_0

    .line 154
    :cond_6
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/ActionLexer;->mRPAREN(Z)V

    .line 155
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->_returnToken:Lantlr/Token;

    goto :goto_0

    .line 148
    :cond_7
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/ActionLexer;->mLPAREN(Z)V

    .line 149
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->_returnToken:Lantlr/Token;

    goto :goto_0

    .line 110
    :cond_8
    :pswitch_7
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/ActionLexer;->mID(Z)V

    .line 111
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->_returnToken:Lantlr/Token;

    goto :goto_0

    .line 142
    :cond_9
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/ActionLexer;->mRBRACK(Z)V

    .line 143
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->_returnToken:Lantlr/Token;

    goto :goto_0

    .line 166
    :cond_a
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/ActionLexer;->mASSIGN(Z)V

    .line 167
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->_returnToken:Lantlr/Token;

    goto :goto_0

    .line 196
    :cond_b
    :pswitch_8
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/ActionLexer;->mWS(Z)V

    .line 197
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->_returnToken:Lantlr/Token;

    .line 214
    :goto_0
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->_returnToken:Lantlr/Token;

    if-eqz v0, :cond_0

    .line 215
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->_returnToken:Lantlr/Token;

    invoke-virtual {v0}, Lantlr/Token;->getType()I

    move-result v0

    .line 216
    iget-object v1, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->_returnToken:Lantlr/Token;

    invoke-virtual {v1, v0}, Lantlr/Token;->setType(I)V

    .line 217
    iget-object p0, p0, Lorg/antlr/stringtemplate/language/ActionLexer;->_returnToken:Lantlr/Token;
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Lantlr/CharStreamException; {:try_start_0 .. :try_end_0} :catch_1

    return-object p0

    :catch_0
    move-exception p0

    .line 220
    :try_start_1
    new-instance v0, Lantlr/TokenStreamRecognitionException;

    invoke-direct {v0, p0}, Lantlr/TokenStreamRecognitionException;-><init>(Lantlr/RecognitionException;)V

    throw v0
    :try_end_1
    .catch Lantlr/CharStreamException; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    move-exception p0

    .line 224
    instance-of v0, p0, Lantlr/CharStreamIOException;

    if-eqz v0, :cond_c

    .line 225
    new-instance v0, Lantlr/TokenStreamIOException;

    check-cast p0, Lantlr/CharStreamIOException;

    iget-object p0, p0, Lantlr/CharStreamIOException;->io:Ljava/io/IOException;

    invoke-direct {v0, p0}, Lantlr/TokenStreamIOException;-><init>(Ljava/io/IOException;)V

    throw v0

    .line 228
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
