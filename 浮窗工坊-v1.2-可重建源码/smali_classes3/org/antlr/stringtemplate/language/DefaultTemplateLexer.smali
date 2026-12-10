.class public Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;
.super Lantlr/CharScanner;
.source "DefaultTemplateLexer.java"

# interfaces
.implements Lorg/antlr/stringtemplate/language/TemplateParserTokenTypes;
.implements Lantlr/TokenStream;


# static fields
.field public static final _tokenSet_0:Lantlr/collections/impl/BitSet;

.field public static final _tokenSet_1:Lantlr/collections/impl/BitSet;

.field public static final _tokenSet_10:Lantlr/collections/impl/BitSet;

.field public static final _tokenSet_11:Lantlr/collections/impl/BitSet;

.field public static final _tokenSet_12:Lantlr/collections/impl/BitSet;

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

    .line 1424
    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->mk_tokenSet_0()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->_tokenSet_0:Lantlr/collections/impl/BitSet;

    .line 1432
    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->mk_tokenSet_1()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->_tokenSet_1:Lantlr/collections/impl/BitSet;

    .line 1438
    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->mk_tokenSet_2()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->_tokenSet_2:Lantlr/collections/impl/BitSet;

    .line 1445
    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->mk_tokenSet_3()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->_tokenSet_3:Lantlr/collections/impl/BitSet;

    .line 1452
    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->mk_tokenSet_4()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->_tokenSet_4:Lantlr/collections/impl/BitSet;

    .line 1460
    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->mk_tokenSet_5()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->_tokenSet_5:Lantlr/collections/impl/BitSet;

    .line 1468
    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->mk_tokenSet_6()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->_tokenSet_6:Lantlr/collections/impl/BitSet;

    .line 1477
    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->mk_tokenSet_7()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->_tokenSet_7:Lantlr/collections/impl/BitSet;

    .line 1486
    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->mk_tokenSet_8()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->_tokenSet_8:Lantlr/collections/impl/BitSet;

    .line 1495
    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->mk_tokenSet_9()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->_tokenSet_9:Lantlr/collections/impl/BitSet;

    .line 1504
    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->mk_tokenSet_10()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->_tokenSet_10:Lantlr/collections/impl/BitSet;

    .line 1513
    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->mk_tokenSet_11()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->_tokenSet_11:Lantlr/collections/impl/BitSet;

    .line 1522
    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->mk_tokenSet_12()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->_tokenSet_12:Lantlr/collections/impl/BitSet;

    return-void
.end method

.method public constructor <init>(Lantlr/InputBuffer;)V
    .locals 1

    .line 101
    new-instance v0, Lantlr/LexerSharedInputState;

    invoke-direct {v0, p1}, Lantlr/LexerSharedInputState;-><init>(Lantlr/InputBuffer;)V

    invoke-direct {p0, v0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;-><init>(Lantlr/LexerSharedInputState;)V

    return-void
.end method

.method public constructor <init>(Lantlr/LexerSharedInputState;)V
    .locals 0

    .line 104
    invoke-direct {p0, p1}, Lantlr/CharScanner;-><init>(Lantlr/LexerSharedInputState;)V

    const/4 p1, 0x0

    .line 65
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->currentIndent:Ljava/lang/String;

    const/4 p1, 0x1

    .line 105
    iput-boolean p1, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->caseSensitiveLiterals:Z

    .line 106
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->setCaseSensitive(Z)V

    .line 107
    new-instance p1, Ljava/util/Hashtable;

    invoke-direct {p1}, Ljava/util/Hashtable;-><init>()V

    iput-object p1, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->literals:Ljava/util/Hashtable;

    return-void
.end method

.method public constructor <init>(Ljava/io/InputStream;)V
    .locals 1

    .line 95
    new-instance v0, Lantlr/ByteBuffer;

    invoke-direct {v0, p1}, Lantlr/ByteBuffer;-><init>(Ljava/io/InputStream;)V

    invoke-direct {p0, v0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;-><init>(Lantlr/InputBuffer;)V

    return-void
.end method

.method public constructor <init>(Ljava/io/Reader;)V
    .locals 1

    .line 98
    new-instance v0, Lantlr/CharBuffer;

    invoke-direct {v0, p1}, Lantlr/CharBuffer;-><init>(Ljava/io/Reader;)V

    invoke-direct {p0, v0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;-><init>(Lantlr/InputBuffer;)V

    return-void
.end method

.method public constructor <init>(Lorg/antlr/stringtemplate/StringTemplate;Ljava/io/Reader;)V
    .locals 0

    .line 69
    invoke-direct {p0, p2}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;-><init>(Ljava/io/Reader;)V

    .line 70
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->self:Lorg/antlr/stringtemplate/StringTemplate;

    return-void
.end method

.method private static final mk_tokenSet_0()[J
    .locals 4

    const/16 v0, 0x800

    .line 1418
    new-array v0, v0, [J

    const/4 v1, 0x0

    const-wide v2, -0x1000002402L

    .line 1419
    aput-wide v2, v0, v1

    const/4 v1, 0x1

    :goto_0
    const/16 v2, 0x3fe

    if-gt v1, v2, :cond_0

    const-wide/16 v2, -0x1

    .line 1420
    aput-wide v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    const/16 v1, 0x3ff

    const-wide v2, 0x7fffffffffffffffL

    .line 1421
    aput-wide v2, v0, v1

    return-object v0
.end method

.method private static final mk_tokenSet_1()[J
    .locals 4

    const/16 v0, 0x800

    .line 1426
    new-array v0, v0, [J

    const/4 v1, 0x0

    const-wide v2, -0x1000000002L

    .line 1427
    aput-wide v2, v0, v1

    const/4 v1, 0x1

    :goto_0
    const/16 v2, 0x3fe

    if-gt v1, v2, :cond_0

    const-wide/16 v2, -0x1

    .line 1428
    aput-wide v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    const/16 v1, 0x3ff

    const-wide v2, 0x7fffffffffffffffL

    .line 1429
    aput-wide v2, v0, v1

    return-object v0
.end method

.method private static final mk_tokenSet_10()[J
    .locals 4

    const/16 v0, 0x800

    .line 1497
    new-array v0, v0, [J

    const/4 v1, 0x0

    const-wide/16 v2, -0x2

    .line 1498
    aput-wide v2, v0, v1

    const/4 v1, 0x1

    const-wide v2, -0x2800000010000001L    # -7.880401004424637E115

    .line 1499
    aput-wide v2, v0, v1

    const/4 v1, 0x2

    :goto_0
    const/16 v2, 0x3fe

    if-gt v1, v2, :cond_0

    const-wide/16 v2, -0x1

    .line 1500
    aput-wide v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    const/16 v1, 0x3ff

    const-wide v2, 0x7fffffffffffffffL

    .line 1501
    aput-wide v2, v0, v1

    return-object v0
.end method

.method private static final mk_tokenSet_11()[J
    .locals 4

    const/16 v0, 0x800

    .line 1506
    new-array v0, v0, [J

    const/4 v1, 0x0

    const-wide v2, -0x400000002L

    .line 1507
    aput-wide v2, v0, v1

    const/4 v1, 0x1

    const-wide/32 v2, -0x10000001

    .line 1508
    aput-wide v2, v0, v1

    const/4 v1, 0x2

    :goto_0
    const/16 v2, 0x3fe

    if-gt v1, v2, :cond_0

    const-wide/16 v2, -0x1

    .line 1509
    aput-wide v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    const/16 v1, 0x3ff

    const-wide v2, 0x7fffffffffffffffL

    .line 1510
    aput-wide v2, v0, v1

    return-object v0
.end method

.method private static final mk_tokenSet_12()[J
    .locals 4

    const/16 v0, 0x800

    .line 1515
    new-array v0, v0, [J

    const/4 v1, 0x0

    const-wide v2, -0x30000000002L

    .line 1516
    aput-wide v2, v0, v1

    const/4 v1, 0x1

    const-wide/32 v2, -0x10000001

    .line 1517
    aput-wide v2, v0, v1

    const/4 v1, 0x2

    :goto_0
    const/16 v2, 0x3fe

    if-gt v1, v2, :cond_0

    const-wide/16 v2, -0x1

    .line 1518
    aput-wide v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    const/16 v1, 0x3ff

    const-wide v2, 0x7fffffffffffffffL

    .line 1519
    aput-wide v2, v0, v1

    return-object v0
.end method

.method private static final mk_tokenSet_2()[J
    .locals 4

    const/16 v0, 0x401

    .line 1434
    new-array v0, v0, [J

    const/4 v1, 0x0

    const-wide v2, 0x100002600L    # 2.122000597E-314

    .line 1435
    aput-wide v2, v0, v1

    return-object v0
.end method

.method private static final mk_tokenSet_3()[J
    .locals 4

    const/16 v0, 0x401

    .line 1440
    new-array v0, v0, [J

    const/4 v1, 0x0

    const-wide v2, 0x100000000L

    .line 1441
    aput-wide v2, v0, v1

    const/4 v1, 0x1

    const-wide v2, 0x34400000000000L

    .line 1442
    aput-wide v2, v0, v1

    return-object v0
.end method

.method private static final mk_tokenSet_4()[J
    .locals 4

    const/16 v0, 0x401

    .line 1447
    new-array v0, v0, [J

    const/4 v1, 0x0

    const-wide v2, 0x3ff001000000000L

    .line 1448
    aput-wide v2, v0, v1

    const/4 v1, 0x1

    const-wide v2, 0x7e1000007eL

    .line 1449
    aput-wide v2, v0, v1

    return-object v0
.end method

.method private static final mk_tokenSet_5()[J
    .locals 4

    const/16 v0, 0x800

    .line 1454
    new-array v0, v0, [J

    const/4 v1, 0x0

    const-wide v2, -0x20000000002L

    .line 1455
    aput-wide v2, v0, v1

    const/4 v1, 0x1

    :goto_0
    const/16 v2, 0x3fe

    if-gt v1, v2, :cond_0

    const-wide/16 v2, -0x1

    .line 1456
    aput-wide v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    const/16 v1, 0x3ff

    const-wide v2, 0x7fffffffffffffffL

    .line 1457
    aput-wide v2, v0, v1

    return-object v0
.end method

.method private static final mk_tokenSet_6()[J
    .locals 4

    const/16 v0, 0x800

    .line 1462
    new-array v0, v0, [J

    const/4 v1, 0x0

    const-wide v2, -0x11000000002L

    .line 1463
    aput-wide v2, v0, v1

    const/4 v1, 0x1

    :goto_0
    const/16 v2, 0x3fe

    if-gt v1, v2, :cond_0

    const-wide/16 v2, -0x1

    .line 1464
    aput-wide v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    const/16 v1, 0x3ff

    const-wide v2, 0x7fffffffffffffffL

    .line 1465
    aput-wide v2, v0, v1

    return-object v0
.end method

.method private static final mk_tokenSet_7()[J
    .locals 4

    const/16 v0, 0x800

    .line 1470
    new-array v0, v0, [J

    const/4 v1, 0x0

    const-wide v2, -0x30000002402L

    .line 1471
    aput-wide v2, v0, v1

    const/4 v1, 0x1

    const-wide v2, -0x800000010000001L

    .line 1472
    aput-wide v2, v0, v1

    const/4 v1, 0x2

    :goto_0
    const/16 v2, 0x3fe

    if-gt v1, v2, :cond_0

    const-wide/16 v2, -0x1

    .line 1473
    aput-wide v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    const/16 v1, 0x3ff

    const-wide v2, 0x7fffffffffffffffL

    .line 1474
    aput-wide v2, v0, v1

    return-object v0
.end method

.method private static final mk_tokenSet_8()[J
    .locals 4

    const/16 v0, 0x800

    .line 1479
    new-array v0, v0, [J

    const/4 v1, 0x0

    const-wide v2, -0x1000000400000002L    # -3.1050302622148956E231

    .line 1480
    aput-wide v2, v0, v1

    const/4 v1, 0x1

    const-wide v2, -0x800000000000001L

    .line 1481
    aput-wide v2, v0, v1

    const/4 v1, 0x2

    :goto_0
    const/16 v2, 0x3fe

    if-gt v1, v2, :cond_0

    const-wide/16 v2, -0x1

    .line 1482
    aput-wide v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    const/16 v1, 0x3ff

    const-wide v2, 0x7fffffffffffffffL

    .line 1483
    aput-wide v2, v0, v1

    return-object v0
.end method

.method private static final mk_tokenSet_9()[J
    .locals 4

    const/16 v0, 0x800

    .line 1488
    new-array v0, v0, [J

    const/4 v1, 0x0

    const-wide v2, -0x2000081000002402L    # -2.6789224148081588E154

    .line 1489
    aput-wide v2, v0, v1

    const/4 v1, 0x1

    const-wide v2, -0x800000010000001L

    .line 1490
    aput-wide v2, v0, v1

    const/4 v1, 0x2

    :goto_0
    const/16 v2, 0x3fe

    if-gt v1, v2, :cond_0

    const-wide/16 v2, -0x1

    .line 1491
    aput-wide v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    const/16 v1, 0x3ff

    const-wide v2, 0x7fffffffffffffffL

    .line 1492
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

    .line 288
    iget-object v1, v0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v1}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v1

    .line 292
    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getColumn()I

    move-result v2

    const/4 v3, 0x1

    .line 295
    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v4

    const/16 v6, 0x5c

    const/4 v7, 0x5

    const/4 v8, 0x0

    const/4 v9, 0x4

    const/4 v10, 0x3

    const/4 v11, 0x2

    const/4 v12, 0x0

    const/16 v13, 0x24

    if-ne v4, v13, :cond_0

    invoke-virtual {v0, v11}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v4

    if-ne v4, v6, :cond_0

    invoke-virtual {v0, v10}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v4

    if-ne v4, v6, :cond_0

    invoke-virtual {v0, v9}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v4

    if-ne v4, v13, :cond_0

    sget-object v4, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->_tokenSet_2:Lantlr/collections/impl/BitSet;

    invoke-virtual {v0, v7}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v14

    invoke-virtual {v4, v14}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 296
    invoke-virtual {v0, v8}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->mLINE_BREAK(Z)V

    :goto_0
    const/4 v9, -0x1

    goto/16 :goto_1b

    .line 299
    :cond_0
    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v4

    if-ne v4, v13, :cond_3

    invoke-virtual {v0, v11}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v4

    if-ne v4, v6, :cond_3

    sget-object v4, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->_tokenSet_3:Lantlr/collections/impl/BitSet;

    invoke-virtual {v0, v10}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v14

    invoke-virtual {v4, v14}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v4

    if-eqz v4, :cond_3

    sget-object v4, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->_tokenSet_4:Lantlr/collections/impl/BitSet;

    invoke-virtual {v0, v9}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v14

    invoke-virtual {v4, v14}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 300
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    .line 301
    iget-object v4, v0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v4}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v4

    .line 302
    invoke-virtual {v0, v13}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->match(C)V

    .line 303
    iget-object v7, v0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v7, v4}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    move v4, v8

    .line 308
    :goto_1
    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v7

    if-ne v7, v6, :cond_1

    .line 309
    invoke-virtual {v0, v8}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->mESC_CHAR(Z)C

    move-result v7

    .line 310
    invoke-virtual {v2, v7}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_1
    if-lt v4, v3, :cond_2

    .line 319
    iget-object v3, v0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    .line 320
    invoke-virtual {v0, v13}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->match(C)V

    .line 321
    iget-object v4, v0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v4, v3}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    .line 322
    iget-object v3, v0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3, v1}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    iget-object v3, v0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Lantlr/ANTLRStringBuffer;->append(Ljava/lang/String;)V

    goto/16 :goto_1b

    .line 313
    :cond_2
    new-instance v1, Lantlr/NoViableAltForCharException;

    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getLine()I

    move-result v4

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getColumn()I

    move-result v0

    invoke-direct {v1, v2, v3, v4, v0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw v1

    .line 324
    :cond_3
    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v4

    const v6, 0xfffe

    if-ne v4, v13, :cond_4

    invoke-virtual {v0, v11}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v4

    const/16 v14, 0x21

    if-ne v4, v14, :cond_4

    invoke-virtual {v0, v10}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v4

    if-lt v4, v3, :cond_4

    invoke-virtual {v0, v10}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v4

    if-gt v4, v6, :cond_4

    invoke-virtual {v0, v9}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v4

    if-lt v4, v3, :cond_4

    invoke-virtual {v0, v9}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v4

    if-gt v4, v6, :cond_4

    .line 325
    invoke-virtual {v0, v8}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->mCOMMENT(Z)V

    goto/16 :goto_0

    .line 328
    :cond_4
    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v4

    if-ne v4, v13, :cond_3b

    sget-object v4, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->_tokenSet_1:Lantlr/collections/impl/BitSet;

    invoke-virtual {v0, v11}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v12

    invoke-virtual {v4, v12}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v12

    if-eqz v12, :cond_3b

    invoke-virtual {v0, v10}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v12

    if-lt v12, v3, :cond_3b

    invoke-virtual {v0, v10}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v12

    if-gt v12, v6, :cond_3b

    .line 330
    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v12

    const/16 v14, 0x28

    const/16 v15, 0x66

    const/16 v5, 0x69

    const/16 v8, 0x20

    const/4 v6, 0x6

    if-ne v12, v13, :cond_b

    invoke-virtual {v0, v11}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v12

    if-ne v12, v5, :cond_b

    invoke-virtual {v0, v10}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v12

    if-ne v12, v15, :cond_b

    invoke-virtual {v0, v9}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v12

    if-eq v12, v8, :cond_5

    invoke-virtual {v0, v9}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v12

    if-ne v12, v14, :cond_b

    :cond_5
    sget-object v12, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->_tokenSet_5:Lantlr/collections/impl/BitSet;

    invoke-virtual {v0, v7}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v14

    invoke-virtual {v12, v14}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v12

    if-eqz v12, :cond_b

    invoke-virtual {v0, v6}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v12

    if-lt v12, v3, :cond_b

    invoke-virtual {v0, v6}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v12

    const v14, 0xfffe

    if-gt v12, v14, :cond_b

    const/4 v12, 0x7

    invoke-virtual {v0, v12}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v15

    if-lt v15, v3, :cond_b

    invoke-virtual {v0, v12}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v15

    if-gt v15, v14, :cond_b

    .line 331
    iget-object v2, v0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    .line 332
    invoke-virtual {v0, v13}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->match(C)V

    .line 333
    iget-object v4, v0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v4, v2}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    .line 334
    const-string v2, "if"

    invoke-virtual {v0, v2}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->match(Ljava/lang/String;)V

    .line 338
    :goto_2
    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    if-ne v2, v8, :cond_6

    .line 339
    iget-object v2, v0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    .line 340
    invoke-virtual {v0, v8}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->match(C)V

    .line 341
    iget-object v4, v0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v4, v2}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    goto :goto_2

    .line 349
    :cond_6
    const-string v2, "("

    invoke-virtual {v0, v2}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->match(Ljava/lang/String;)V

    const/4 v2, 0x0

    .line 350
    invoke-virtual {v0, v2}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->mIF_EXPR(Z)V

    .line 351
    const-string v2, ")"

    invoke-virtual {v0, v2}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->match(Ljava/lang/String;)V

    .line 352
    iget-object v2, v0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    .line 353
    invoke-virtual {v0, v13}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->match(C)V

    .line 354
    iget-object v4, v0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v4, v2}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    .line 357
    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    const/16 v4, 0xa

    if-eq v2, v4, :cond_7

    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    const/16 v5, 0xd

    if-ne v2, v5, :cond_a

    goto :goto_3

    :cond_7
    const/16 v5, 0xd

    .line 359
    :goto_3
    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    if-eq v2, v4, :cond_9

    if-ne v2, v5, :cond_8

    .line 362
    iget-object v2, v0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    .line 363
    invoke-virtual {v0, v5}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->match(C)V

    .line 364
    iget-object v3, v0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3, v2}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    goto :goto_4

    .line 373
    :cond_8
    new-instance v1, Lantlr/NoViableAltForCharException;

    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getLine()I

    move-result v4

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getColumn()I

    move-result v0

    invoke-direct {v1, v2, v3, v4, v0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw v1

    .line 377
    :cond_9
    :goto_4
    iget-object v2, v0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    const/16 v4, 0xa

    .line 378
    invoke-virtual {v0, v4}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->match(C)V

    .line 379
    iget-object v3, v0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3, v2}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    .line 380
    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->newline()V

    :cond_a
    const/4 v9, 0x7

    goto/16 :goto_1a

    .line 387
    :cond_b
    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v12

    const/16 v14, 0x73

    const/16 v15, 0x6c

    const/16 v8, 0x65

    if-ne v12, v13, :cond_11

    invoke-virtual {v0, v11}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v12

    if-ne v12, v8, :cond_11

    invoke-virtual {v0, v10}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v12

    if-ne v12, v15, :cond_11

    invoke-virtual {v0, v9}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v12

    if-ne v12, v14, :cond_11

    invoke-virtual {v0, v7}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v12

    if-ne v12, v8, :cond_11

    invoke-virtual {v0, v6}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v12

    if-ne v12, v5, :cond_11

    const/4 v12, 0x7

    invoke-virtual {v0, v12}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v14

    const/16 v12, 0x66

    if-ne v14, v12, :cond_11

    .line 388
    iget-object v2, v0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    .line 389
    invoke-virtual {v0, v13}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->match(C)V

    .line 390
    iget-object v4, v0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v4, v2}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    .line 391
    const-string v2, "elseif"

    invoke-virtual {v0, v2}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->match(Ljava/lang/String;)V

    .line 395
    :goto_5
    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    const/16 v4, 0x20

    if-ne v2, v4, :cond_c

    .line 396
    iget-object v2, v0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    .line 397
    invoke-virtual {v0, v4}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->match(C)V

    .line 398
    iget-object v5, v0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v5, v2}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    goto :goto_5

    .line 406
    :cond_c
    const-string v2, "("

    invoke-virtual {v0, v2}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->match(Ljava/lang/String;)V

    const/4 v2, 0x0

    .line 407
    invoke-virtual {v0, v2}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->mIF_EXPR(Z)V

    .line 408
    const-string v2, ")"

    invoke-virtual {v0, v2}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->match(Ljava/lang/String;)V

    .line 409
    iget-object v2, v0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    .line 410
    invoke-virtual {v0, v13}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->match(C)V

    .line 411
    iget-object v4, v0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v4, v2}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    .line 414
    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    const/16 v4, 0xa

    if-eq v2, v4, :cond_d

    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    const/16 v5, 0xd

    if-ne v2, v5, :cond_10

    goto :goto_6

    :cond_d
    const/16 v5, 0xd

    .line 416
    :goto_6
    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    if-eq v2, v4, :cond_f

    if-ne v2, v5, :cond_e

    .line 419
    iget-object v2, v0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    .line 420
    invoke-virtual {v0, v5}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->match(C)V

    .line 421
    iget-object v3, v0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3, v2}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    goto :goto_7

    .line 430
    :cond_e
    new-instance v1, Lantlr/NoViableAltForCharException;

    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getLine()I

    move-result v4

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getColumn()I

    move-result v0

    invoke-direct {v1, v2, v3, v4, v0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw v1

    .line 434
    :cond_f
    :goto_7
    iget-object v2, v0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    const/16 v4, 0xa

    .line 435
    invoke-virtual {v0, v4}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->match(C)V

    .line 436
    iget-object v3, v0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3, v2}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    .line 437
    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->newline()V

    :cond_10
    const/16 v2, 0x8

    goto/16 :goto_c

    .line 444
    :cond_11
    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v12

    if-ne v12, v13, :cond_16

    invoke-virtual {v0, v11}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v12

    if-ne v12, v8, :cond_16

    invoke-virtual {v0, v10}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v12

    const/16 v14, 0x6e

    if-ne v12, v14, :cond_16

    invoke-virtual {v0, v9}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v12

    const/16 v14, 0x64

    if-ne v12, v14, :cond_16

    invoke-virtual {v0, v7}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v12

    if-ne v12, v5, :cond_16

    invoke-virtual {v0, v6}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v5

    const/16 v12, 0x66

    if-ne v5, v12, :cond_16

    const/4 v12, 0x7

    invoke-virtual {v0, v12}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v5

    if-ne v5, v13, :cond_16

    .line 445
    iget-object v4, v0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v4}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v4

    .line 446
    invoke-virtual {v0, v13}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->match(C)V

    .line 447
    iget-object v5, v0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v5, v4}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    .line 448
    const-string v4, "endif"

    invoke-virtual {v0, v4}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->match(Ljava/lang/String;)V

    .line 449
    iget-object v4, v0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v4}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v4

    .line 450
    invoke-virtual {v0, v13}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->match(C)V

    .line 451
    iget-object v5, v0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v5, v4}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    .line 454
    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v4

    const/16 v5, 0xa

    if-eq v4, v5, :cond_12

    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v4

    const/16 v6, 0xd

    if-ne v4, v6, :cond_15

    goto :goto_8

    :cond_12
    const/16 v6, 0xd

    :goto_8
    if-ne v2, v3, :cond_15

    .line 456
    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    if-eq v2, v5, :cond_14

    if-ne v2, v6, :cond_13

    .line 459
    iget-object v2, v0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    .line 460
    invoke-virtual {v0, v6}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->match(C)V

    .line 461
    iget-object v3, v0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3, v2}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    goto :goto_9

    .line 470
    :cond_13
    new-instance v1, Lantlr/NoViableAltForCharException;

    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getLine()I

    move-result v4

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getColumn()I

    move-result v0

    invoke-direct {v1, v2, v3, v4, v0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw v1

    .line 474
    :cond_14
    :goto_9
    iget-object v2, v0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    const/16 v4, 0xa

    .line 475
    invoke-virtual {v0, v4}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->match(C)V

    .line 476
    iget-object v3, v0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3, v2}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    .line 477
    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->newline()V

    :cond_15
    const/16 v9, 0xa

    goto/16 :goto_1a

    .line 484
    :cond_16
    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    if-ne v2, v13, :cond_1b

    invoke-virtual {v0, v11}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    if-ne v2, v8, :cond_1b

    invoke-virtual {v0, v10}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    if-ne v2, v15, :cond_1b

    invoke-virtual {v0, v9}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    const/16 v5, 0x73

    if-ne v2, v5, :cond_1b

    invoke-virtual {v0, v7}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    if-ne v2, v8, :cond_1b

    invoke-virtual {v0, v6}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    if-ne v2, v13, :cond_1b

    .line 485
    iget-object v2, v0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    .line 486
    invoke-virtual {v0, v13}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->match(C)V

    .line 487
    iget-object v4, v0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v4, v2}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    .line 488
    const-string v2, "else"

    invoke-virtual {v0, v2}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->match(Ljava/lang/String;)V

    .line 489
    iget-object v2, v0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    .line 490
    invoke-virtual {v0, v13}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->match(C)V

    .line 491
    iget-object v4, v0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v4, v2}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    .line 494
    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    const/16 v4, 0xa

    if-eq v2, v4, :cond_17

    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    const/16 v5, 0xd

    if-ne v2, v5, :cond_1a

    goto :goto_a

    :cond_17
    const/16 v5, 0xd

    .line 496
    :goto_a
    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    if-eq v2, v4, :cond_19

    if-ne v2, v5, :cond_18

    .line 499
    iget-object v2, v0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    .line 500
    invoke-virtual {v0, v5}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->match(C)V

    .line 501
    iget-object v3, v0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3, v2}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    goto :goto_b

    .line 510
    :cond_18
    new-instance v1, Lantlr/NoViableAltForCharException;

    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getLine()I

    move-result v4

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getColumn()I

    move-result v0

    invoke-direct {v1, v2, v3, v4, v0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw v1

    .line 514
    :cond_19
    :goto_b
    iget-object v2, v0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    const/16 v4, 0xa

    .line 515
    invoke-virtual {v0, v4}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->match(C)V

    .line 516
    iget-object v3, v0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3, v2}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    .line 517
    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->newline()V

    :cond_1a
    const/16 v2, 0x9

    :goto_c
    move v9, v2

    goto/16 :goto_1a

    .line 524
    :cond_1b
    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    if-ne v2, v13, :cond_38

    invoke-virtual {v0, v11}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    const/16 v5, 0x40

    if-ne v2, v5, :cond_38

    sget-object v2, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->_tokenSet_6:Lantlr/collections/impl/BitSet;

    invoke-virtual {v0, v10}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v8

    invoke-virtual {v2, v8}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v2

    if-eqz v2, :cond_38

    invoke-virtual {v0, v9}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    if-lt v2, v3, :cond_38

    invoke-virtual {v0, v9}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    const v14, 0xfffe

    if-gt v2, v14, :cond_38

    invoke-virtual {v0, v7}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    if-lt v2, v3, :cond_38

    invoke-virtual {v0, v7}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    if-gt v2, v14, :cond_38

    invoke-virtual {v0, v6}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    if-lt v2, v3, :cond_38

    invoke-virtual {v0, v6}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    if-gt v2, v14, :cond_38

    .line 525
    iget-object v2, v0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    .line 526
    invoke-virtual {v0, v13}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->match(C)V

    .line 527
    iget-object v4, v0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v4, v2}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    .line 528
    iget-object v2, v0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    .line 529
    invoke-virtual {v0, v5}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->match(C)V

    .line 530
    iget-object v4, v0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v4, v2}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    const/4 v2, 0x0

    .line 535
    :goto_d
    sget-object v4, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->_tokenSet_6:Lantlr/collections/impl/BitSet;

    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v6

    invoke-virtual {v4, v6}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v6

    if-eqz v6, :cond_1c

    .line 537
    invoke-virtual {v0, v4}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->match(Lantlr/collections/impl/BitSet;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_d

    :cond_1c
    if-lt v2, v3, :cond_37

    .line 548
    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    if-eq v2, v13, :cond_1e

    const/16 v4, 0x28

    if-ne v2, v4, :cond_1d

    .line 551
    iget-object v2, v0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    .line 552
    const-string v3, "()"

    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->match(Ljava/lang/String;)V

    .line 553
    iget-object v3, v0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3, v2}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    .line 554
    iget-object v2, v0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    .line 555
    invoke-virtual {v0, v13}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->match(C)V

    .line 556
    iget-object v3, v0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3, v2}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    const/16 v2, 0xb

    goto/16 :goto_c

    .line 729
    :cond_1d
    new-instance v1, Lantlr/NoViableAltForCharException;

    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getLine()I

    move-result v4

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getColumn()I

    move-result v0

    invoke-direct {v1, v2, v3, v4, v0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw v1

    .line 562
    :cond_1e
    iget-object v2, v0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    .line 563
    invoke-virtual {v0, v13}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->match(C)V

    .line 564
    iget-object v4, v0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v4, v2}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    .line 566
    new-instance v2, Ljava/lang/String;

    iget-object v4, v0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v4}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v4

    iget-object v6, v0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v6}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v6

    sub-int/2addr v6, v1

    invoke-direct {v2, v4, v1, v6}, Ljava/lang/String;-><init>([CII)V

    .line 567
    iget-object v4, v0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v4, v1}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    iget-object v4, v0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    const-string v6, "::="

    invoke-virtual {v2, v6}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Lantlr/ANTLRStringBuffer;->append(Ljava/lang/String;)V

    .line 570
    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v4

    const/16 v6, 0xa

    if-eq v4, v6, :cond_1f

    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v4

    const/16 v6, 0xd

    if-ne v4, v6, :cond_22

    :cond_1f
    invoke-virtual {v0, v11}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v4

    if-lt v4, v3, :cond_22

    invoke-virtual {v0, v11}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v4

    const v14, 0xfffe

    if-gt v4, v14, :cond_22

    invoke-virtual {v0, v10}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v4

    if-lt v4, v3, :cond_22

    invoke-virtual {v0, v10}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v4

    if-gt v4, v14, :cond_22

    .line 572
    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v4

    const/16 v6, 0xa

    if-eq v4, v6, :cond_21

    const/16 v6, 0xd

    if-ne v4, v6, :cond_20

    .line 575
    iget-object v4, v0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v4}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v4

    .line 576
    invoke-virtual {v0, v6}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->match(C)V

    .line 577
    iget-object v6, v0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v6, v4}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    goto :goto_e

    .line 586
    :cond_20
    new-instance v1, Lantlr/NoViableAltForCharException;

    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getLine()I

    move-result v4

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getColumn()I

    move-result v0

    invoke-direct {v1, v2, v3, v4, v0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw v1

    .line 590
    :cond_21
    :goto_e
    iget-object v4, v0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v4}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v4

    const/16 v6, 0xa

    .line 591
    invoke-virtual {v0, v6}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->match(C)V

    .line 592
    iget-object v6, v0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v6, v4}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    .line 593
    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->newline()V

    const v14, 0xfffe

    goto :goto_f

    .line 595
    :cond_22
    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v4

    if-lt v4, v3, :cond_36

    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v4

    const v14, 0xfffe

    if-gt v4, v14, :cond_36

    invoke-virtual {v0, v11}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v4

    if-lt v4, v3, :cond_36

    invoke-virtual {v0, v11}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v4

    if-gt v4, v14, :cond_36

    :goto_f
    const/4 v4, 0x0

    const/4 v6, 0x0

    .line 607
    :goto_10
    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v7

    if-lt v7, v3, :cond_29

    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v7

    if-gt v7, v14, :cond_29

    invoke-virtual {v0, v11}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v7

    if-lt v7, v3, :cond_29

    invoke-virtual {v0, v11}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v7

    if-gt v7, v14, :cond_29

    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->upcomingAtEND(I)Z

    move-result v7

    if-nez v7, :cond_29

    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->upcomingNewline(I)Z

    move-result v7

    if-eqz v7, :cond_23

    invoke-virtual {v0, v11}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->upcomingAtEND(I)Z

    move-result v7

    if-nez v7, :cond_29

    .line 609
    :cond_23
    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v6

    const/16 v7, 0xa

    if-eq v6, v7, :cond_24

    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v6

    const/16 v8, 0xd

    if-ne v6, v8, :cond_27

    goto :goto_11

    :cond_24
    const/16 v8, 0xd

    :goto_11
    invoke-virtual {v0, v11}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v6

    if-lt v6, v3, :cond_27

    invoke-virtual {v0, v11}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v6

    const v14, 0xfffe

    if-gt v6, v14, :cond_27

    .line 611
    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v6

    if-eq v6, v7, :cond_26

    if-ne v6, v8, :cond_25

    .line 614
    invoke-virtual {v0, v8}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->match(C)V

    const/16 v6, 0xa

    goto :goto_12

    .line 623
    :cond_25
    new-instance v1, Lantlr/NoViableAltForCharException;

    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getLine()I

    move-result v4

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getColumn()I

    move-result v0

    invoke-direct {v1, v2, v3, v4, v0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw v1

    :cond_26
    move v6, v7

    .line 627
    :goto_12
    invoke-virtual {v0, v6}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->match(C)V

    .line 628
    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->newline()V

    move v6, v3

    goto :goto_13

    .line 630
    :cond_27
    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v6

    if-lt v6, v3, :cond_28

    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v6

    const v14, 0xfffe

    if-gt v6, v14, :cond_28

    invoke-virtual {v0, v11}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v6

    if-lt v6, v3, :cond_28

    invoke-virtual {v0, v11}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v6

    if-gt v6, v14, :cond_28

    const v6, 0xffff

    .line 631
    invoke-virtual {v0, v6}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->matchNot(C)V

    const/4 v6, 0x0

    :goto_13
    add-int/lit8 v4, v4, 0x1

    const v14, 0xfffe

    goto/16 :goto_10

    .line 635
    :cond_28
    new-instance v1, Lantlr/NoViableAltForCharException;

    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getLine()I

    move-result v4

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getColumn()I

    move-result v0

    invoke-direct {v1, v2, v3, v4, v0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw v1

    :cond_29
    if-lt v4, v3, :cond_35

    .line 648
    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v4

    const/16 v7, 0xa

    if-eq v4, v7, :cond_2a

    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v4

    const/16 v8, 0xd

    if-ne v4, v8, :cond_2d

    goto :goto_14

    :cond_2a
    const/16 v8, 0xd

    :goto_14
    invoke-virtual {v0, v11}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v4

    if-lt v4, v3, :cond_2d

    invoke-virtual {v0, v11}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v4

    const v14, 0xfffe

    if-gt v4, v14, :cond_2d

    .line 650
    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v4

    if-eq v4, v7, :cond_2c

    if-ne v4, v8, :cond_2b

    .line 653
    iget-object v4, v0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v4}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v4

    .line 654
    invoke-virtual {v0, v8}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->match(C)V

    .line 655
    iget-object v6, v0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v6, v4}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    goto :goto_15

    .line 664
    :cond_2b
    new-instance v1, Lantlr/NoViableAltForCharException;

    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getLine()I

    move-result v4

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getColumn()I

    move-result v0

    invoke-direct {v1, v2, v3, v4, v0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw v1

    .line 668
    :cond_2c
    :goto_15
    iget-object v4, v0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v4}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v4

    const/16 v6, 0xa

    .line 669
    invoke-virtual {v0, v6}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->match(C)V

    .line 670
    iget-object v6, v0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v6, v4}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    .line 671
    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->newline()V

    move v6, v3

    goto :goto_16

    .line 673
    :cond_2d
    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v4

    if-lt v4, v3, :cond_34

    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v4

    const v14, 0xfffe

    if-gt v4, v14, :cond_34

    .line 681
    :goto_16
    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v4

    if-ne v4, v13, :cond_2e

    invoke-virtual {v0, v11}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v4

    if-ne v4, v5, :cond_2e

    .line 682
    iget-object v2, v0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    .line 683
    const-string v4, "$@end$"

    invoke-virtual {v0, v4}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->match(Ljava/lang/String;)V

    .line 684
    iget-object v4, v0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v4, v2}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    goto :goto_17

    .line 686
    :cond_2e
    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v4

    if-lt v4, v3, :cond_33

    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v4

    const v14, 0xfffe

    if-gt v4, v14, :cond_33

    const v4, 0xffff

    .line 687
    invoke-virtual {v0, v4}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->matchNot(C)V

    .line 688
    iget-object v4, v0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->self:Lorg/antlr/stringtemplate/StringTemplate;

    new-instance v5, Ljava/lang/StringBuffer;

    const-string v7, "missing region "

    invoke-direct {v5, v7}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    const-string v5, " $@end$ tag"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Lorg/antlr/stringtemplate/StringTemplate;->error(Ljava/lang/String;)V

    .line 696
    :goto_17
    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    const/16 v4, 0xa

    if-eq v2, v4, :cond_2f

    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    const/16 v5, 0xd

    if-ne v2, v5, :cond_32

    goto :goto_18

    :cond_2f
    const/16 v5, 0xd

    :goto_18
    if-eqz v6, :cond_32

    .line 698
    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    if-eq v2, v4, :cond_31

    if-ne v2, v5, :cond_30

    .line 701
    iget-object v2, v0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    .line 702
    invoke-virtual {v0, v5}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->match(C)V

    .line 703
    iget-object v3, v0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3, v2}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    goto :goto_19

    .line 712
    :cond_30
    new-instance v1, Lantlr/NoViableAltForCharException;

    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getLine()I

    move-result v4

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getColumn()I

    move-result v0

    invoke-direct {v1, v2, v3, v4, v0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw v1

    .line 716
    :cond_31
    :goto_19
    iget-object v2, v0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    const/16 v4, 0xa

    .line 717
    invoke-virtual {v0, v4}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->match(C)V

    .line 718
    iget-object v3, v0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3, v2}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    .line 719
    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->newline()V

    :cond_32
    const/16 v2, 0xc

    goto/16 :goto_c

    .line 691
    :cond_33
    new-instance v1, Lantlr/NoViableAltForCharException;

    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getLine()I

    move-result v4

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getColumn()I

    move-result v0

    invoke-direct {v1, v2, v3, v4, v0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw v1

    .line 676
    :cond_34
    new-instance v1, Lantlr/NoViableAltForCharException;

    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getLine()I

    move-result v4

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getColumn()I

    move-result v0

    invoke-direct {v1, v2, v3, v4, v0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw v1

    .line 641
    :cond_35
    new-instance v1, Lantlr/NoViableAltForCharException;

    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getLine()I

    move-result v4

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getColumn()I

    move-result v0

    invoke-direct {v1, v2, v3, v4, v0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw v1

    .line 598
    :cond_36
    new-instance v1, Lantlr/NoViableAltForCharException;

    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getLine()I

    move-result v4

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getColumn()I

    move-result v0

    invoke-direct {v1, v2, v3, v4, v0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw v1

    .line 541
    :cond_37
    new-instance v1, Lantlr/NoViableAltForCharException;

    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getLine()I

    move-result v4

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getColumn()I

    move-result v0

    invoke-direct {v1, v2, v3, v4, v0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw v1

    .line 734
    :cond_38
    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    if-ne v2, v13, :cond_3a

    invoke-virtual {v0, v11}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    invoke-virtual {v4, v2}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v2

    if-eqz v2, :cond_3a

    invoke-virtual {v0, v10}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    if-lt v2, v3, :cond_3a

    invoke-virtual {v0, v10}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    const v14, 0xfffe

    if-gt v2, v14, :cond_3a

    .line 735
    iget-object v2, v0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    .line 736
    invoke-virtual {v0, v13}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->match(C)V

    .line 737
    iget-object v3, v0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3, v2}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    const/4 v2, 0x0

    .line 738
    invoke-virtual {v0, v2}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->mEXPR(Z)V

    .line 739
    iget-object v2, v0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    .line 740
    invoke-virtual {v0, v13}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->match(C)V

    .line 741
    iget-object v3, v0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3, v2}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    move v9, v6

    .line 749
    :goto_1a
    new-instance v12, Lorg/antlr/stringtemplate/language/ChunkToken;

    new-instance v2, Ljava/lang/String;

    iget-object v3, v0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v3

    iget-object v4, v0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v4}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v4

    sub-int/2addr v4, v1

    invoke-direct {v2, v3, v1, v4}, Ljava/lang/String;-><init>([CII)V

    iget-object v3, v0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->currentIndent:Ljava/lang/String;

    invoke-direct {v12, v9, v2, v3}, Lorg/antlr/stringtemplate/language/ChunkToken;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    :goto_1b
    if-eqz p1, :cond_39

    if-nez v12, :cond_39

    const/4 v2, -0x1

    if-eq v9, v2, :cond_39

    .line 758
    invoke-virtual {v0, v9}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->makeToken(I)Lantlr/Token;

    move-result-object v12

    .line 759
    new-instance v2, Ljava/lang/String;

    iget-object v3, v0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v3

    iget-object v4, v0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v4}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v4

    sub-int/2addr v4, v1

    invoke-direct {v2, v3, v1, v4}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {v12, v2}, Lantlr/Token;->setText(Ljava/lang/String;)V

    .line 761
    :cond_39
    iput-object v12, v0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->_returnToken:Lantlr/Token;

    return-void

    .line 744
    :cond_3a
    new-instance v1, Lantlr/NoViableAltForCharException;

    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getLine()I

    move-result v4

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getColumn()I

    move-result v0

    invoke-direct {v1, v2, v3, v4, v0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw v1

    .line 754
    :cond_3b
    new-instance v1, Lantlr/NoViableAltForCharException;

    invoke-virtual {v0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getLine()I

    move-result v4

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getColumn()I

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

    .line 890
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    .line 894
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getColumn()I

    move-result v1

    .line 897
    const-string v2, "$!"

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->match(Ljava/lang/String;)V

    :goto_0
    const/4 v2, 0x1

    .line 902
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v3

    const/16 v4, 0x21

    const/4 v5, 0x2

    const/16 v6, 0xd

    const/16 v7, 0xa

    if-ne v3, v4, :cond_0

    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v3

    const/16 v4, 0x24

    if-eq v3, v4, :cond_5

    .line 903
    :cond_0
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v3

    const/4 v4, 0x3

    const v8, 0xfffe

    if-eq v3, v7, :cond_1

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v3

    if-ne v3, v6, :cond_4

    :cond_1
    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v3

    if-lt v3, v2, :cond_4

    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v3

    if-gt v3, v8, :cond_4

    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v3

    if-lt v3, v2, :cond_4

    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v3

    if-gt v3, v8, :cond_4

    .line 905
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v3

    if-eq v3, v7, :cond_3

    if-ne v3, v6, :cond_2

    .line 908
    invoke-virtual {p0, v6}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->match(C)V

    goto :goto_1

    .line 917
    :cond_2
    new-instance p1, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v0

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getLine()I

    move-result v2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getColumn()I

    move-result p0

    invoke-direct {p1, v0, v1, v2, p0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw p1

    .line 921
    :cond_3
    :goto_1
    invoke-virtual {p0, v7}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->match(C)V

    .line 922
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->newline()V

    goto :goto_0

    .line 924
    :cond_4
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v3

    if-lt v3, v2, :cond_5

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v3

    if-gt v3, v8, :cond_5

    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v3

    if-lt v3, v2, :cond_5

    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v3

    if-gt v3, v8, :cond_5

    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v3

    if-lt v3, v2, :cond_5

    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v3

    if-gt v3, v8, :cond_5

    const v2, 0xffff

    .line 925
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->matchNot(C)V

    goto/16 :goto_0

    .line 933
    :cond_5
    const-string v3, "!$"

    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->match(Ljava/lang/String;)V

    .line 935
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v3

    if-eq v3, v7, :cond_6

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v3

    if-ne v3, v6, :cond_9

    :cond_6
    if-ne v1, v2, :cond_9

    .line 937
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v1

    if-eq v1, v7, :cond_8

    if-ne v1, v6, :cond_7

    .line 940
    invoke-virtual {p0, v6}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->match(C)V

    goto :goto_2

    .line 949
    :cond_7
    new-instance p1, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v0

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getLine()I

    move-result v2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getColumn()I

    move-result p0

    invoke-direct {p1, v0, v1, v2, p0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw p1

    .line 953
    :cond_8
    :goto_2
    invoke-virtual {p0, v7}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->match(C)V

    .line 954
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->newline()V

    :cond_9
    if-eqz p1, :cond_a

    const/16 p1, 0x16

    .line 961
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    .line 962
    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v2

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-direct {v1, v2, v0, v3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {p1, v1}, Lantlr/Token;->setText(Ljava/lang/String;)V

    goto :goto_3

    :cond_a
    const/4 p1, 0x0

    .line 964
    :goto_3
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->_returnToken:Lantlr/Token;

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

    .line 1160
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/16 v1, 0x5c

    .line 1164
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->match(C)V

    const v1, 0xffff

    .line 1165
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->matchNot(C)V

    if-eqz p1, :cond_0

    const/16 p1, 0x11

    .line 1167
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    .line 1168
    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v2

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-direct {v1, v2, v0, v3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {p1, v1}, Lantlr/Token;->setText(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 1170
    :goto_0
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->_returnToken:Lantlr/Token;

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

    .line 823
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/4 v1, 0x1

    .line 831
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    const/4 v3, 0x2

    const/16 v4, 0x10

    const/16 v5, 0x5c

    if-ne v2, v5, :cond_0

    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    const/16 v6, 0x6e

    if-ne v2, v6, :cond_0

    .line 832
    iget-object v1, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v1}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v1

    .line 833
    const-string v2, "\\n"

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->match(Ljava/lang/String;)V

    .line 834
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2, v1}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    const/16 v1, 0xa

    goto/16 :goto_0

    .line 837
    :cond_0
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    if-ne v2, v5, :cond_1

    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    const/16 v6, 0x72

    if-ne v2, v6, :cond_1

    .line 838
    iget-object v1, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v1}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v1

    .line 839
    const-string v2, "\\r"

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->match(Ljava/lang/String;)V

    .line 840
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2, v1}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    const/16 v1, 0xd

    goto/16 :goto_0

    .line 843
    :cond_1
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    if-ne v2, v5, :cond_2

    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    const/16 v6, 0x74

    if-ne v2, v6, :cond_2

    .line 844
    iget-object v1, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v1}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v1

    .line 845
    const-string v2, "\\t"

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->match(Ljava/lang/String;)V

    .line 846
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2, v1}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    const/16 v1, 0x9

    goto/16 :goto_0

    .line 849
    :cond_2
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    if-ne v2, v5, :cond_3

    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    const/16 v6, 0x20

    if-ne v2, v6, :cond_3

    .line 850
    iget-object v1, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v1}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v1

    .line 851
    const-string v2, "\\ "

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->match(Ljava/lang/String;)V

    .line 852
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2, v1}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    move v1, v6

    goto/16 :goto_0

    .line 855
    :cond_3
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    if-ne v2, v5, :cond_5

    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    const/16 v3, 0x75

    if-ne v2, v3, :cond_5

    .line 856
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    .line 857
    const-string v3, "\\u"

    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->match(Ljava/lang/String;)V

    .line 858
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3, v2}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    .line 859
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    .line 860
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->mHEX(Z)V

    .line 861
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3, v2}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    .line 862
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->_returnToken:Lantlr/Token;

    .line 863
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    .line 864
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->mHEX(Z)V

    .line 865
    iget-object v5, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v5, v3}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    .line 866
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->_returnToken:Lantlr/Token;

    .line 867
    iget-object v5, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v5}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v5

    .line 868
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->mHEX(Z)V

    .line 869
    iget-object v6, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v6, v5}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    .line 870
    iget-object v5, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->_returnToken:Lantlr/Token;

    .line 871
    iget-object v6, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v6}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v6

    .line 872
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->mHEX(Z)V

    .line 873
    iget-object v1, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v1, v6}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    .line 874
    iget-object v1, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->_returnToken:Lantlr/Token;

    .line 875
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

    .line 882
    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    .line 883
    new-instance v2, Ljava/lang/String;

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v3

    iget-object v4, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v4}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v4

    sub-int/2addr v4, v0

    invoke-direct {v2, v3, v0, v4}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {p1, v2}, Lantlr/Token;->setText(Ljava/lang/String;)V

    goto :goto_1

    :cond_4
    const/4 p1, 0x0

    .line 885
    :goto_1
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->_returnToken:Lantlr/Token;

    return v1

    .line 878
    :cond_5
    new-instance p1, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v0

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getLine()I

    move-result v2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getColumn()I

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

    .line 1034
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/4 v3, 0x1

    .line 1042
    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v4

    const/16 v5, 0xa

    const/16 v6, 0xd

    if-eq v4, v5, :cond_12

    if-eq v4, v6, :cond_12

    const/16 v5, 0x5c

    if-eq v4, v5, :cond_11

    const/16 v5, 0x7b

    if-eq v4, v5, :cond_10

    .line 1077
    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v4

    const/4 v7, 0x2

    const/16 v8, 0x3d

    const/16 v9, 0x2b

    if-eq v4, v9, :cond_0

    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v4

    if-ne v4, v8, :cond_1

    :cond_0
    invoke-virtual {p0, v7}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v4

    const/16 v10, 0x22

    if-eq v4, v10, :cond_d

    invoke-virtual {p0, v7}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v4

    const/16 v10, 0x3c

    if-eq v4, v10, :cond_d

    .line 1098
    :cond_1
    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v4

    if-eq v4, v9, :cond_2

    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v4

    if-ne v4, v8, :cond_5

    :cond_2
    invoke-virtual {p0, v7}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v4

    if-ne v4, v5, :cond_5

    .line 1100
    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v4

    if-eq v4, v9, :cond_4

    if-ne v4, v8, :cond_3

    .line 1103
    invoke-virtual {p0, v8}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->match(C)V

    goto :goto_1

    .line 1113
    :cond_3
    new-instance p1, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v0

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getLine()I

    move-result v2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getColumn()I

    move-result p0

    invoke-direct {p1, v0, v1, v2, p0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw p1

    .line 1108
    :cond_4
    invoke-virtual {p0, v9}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->match(C)V

    .line 1117
    :goto_1
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->mSUBTEMPLATE(Z)V

    goto/16 :goto_6

    .line 1119
    :cond_5
    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v4

    if-eq v4, v9, :cond_6

    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v4

    if-ne v4, v8, :cond_9

    :cond_6
    sget-object v4, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->_tokenSet_8:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v7}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v5

    invoke-virtual {v4, v5}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v5

    if-eqz v5, :cond_9

    .line 1121
    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v5

    if-eq v5, v9, :cond_8

    if-ne v5, v8, :cond_7

    .line 1124
    invoke-virtual {p0, v8}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->match(C)V

    goto :goto_2

    .line 1134
    :cond_7
    new-instance p1, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v0

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getLine()I

    move-result v2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getColumn()I

    move-result p0

    invoke-direct {p1, v0, v1, v2, p0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw p1

    .line 1129
    :cond_8
    invoke-virtual {p0, v9}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->match(C)V

    .line 1139
    :goto_2
    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->match(Lantlr/collections/impl/BitSet;)V

    goto/16 :goto_6

    .line 1142
    :cond_9
    sget-object v4, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->_tokenSet_9:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v5

    invoke-virtual {v4, v5}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v4

    if-eqz v4, :cond_a

    const/16 v3, 0x24

    .line 1143
    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->matchNot(C)V

    goto/16 :goto_6

    :cond_a
    if-lt v2, v3, :cond_c

    if-eqz p1, :cond_b

    .line 1153
    invoke-virtual {p0, v6}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    .line 1154
    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v2

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-direct {v1, v2, v0, v3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {p1, v1}, Lantlr/Token;->setText(Ljava/lang/String;)V

    goto :goto_3

    :cond_b
    const/4 p1, 0x0

    .line 1156
    :goto_3
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->_returnToken:Lantlr/Token;

    return-void

    .line 1146
    :cond_c
    new-instance p1, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v0

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getLine()I

    move-result v2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getColumn()I

    move-result p0

    invoke-direct {p1, v0, v1, v2, p0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw p1

    .line 1079
    :cond_d
    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v4

    if-eq v4, v9, :cond_f

    if-ne v4, v8, :cond_e

    .line 1082
    invoke-virtual {p0, v8}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->match(C)V

    goto :goto_4

    .line 1092
    :cond_e
    new-instance p1, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v0

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getLine()I

    move-result v2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getColumn()I

    move-result p0

    invoke-direct {p1, v0, v1, v2, p0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw p1

    .line 1087
    :cond_f
    invoke-virtual {p0, v9}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->match(C)V

    .line 1096
    :goto_4
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->mTEMPLATE(Z)V

    goto :goto_6

    .line 1073
    :cond_10
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->mSUBTEMPLATE(Z)V

    goto :goto_6

    .line 1045
    :cond_11
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->mESC(Z)V

    goto :goto_6

    .line 1051
    :cond_12
    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v4

    if-eq v4, v5, :cond_14

    if-ne v4, v6, :cond_13

    .line 1054
    invoke-virtual {p0, v6}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->match(C)V

    goto :goto_5

    .line 1063
    :cond_13
    new-instance p1, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v0

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getLine()I

    move-result v2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getColumn()I

    move-result p0

    invoke-direct {p1, v0, v1, v2, p0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw p1

    .line 1067
    :cond_14
    :goto_5
    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->match(C)V

    .line 1068
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->newline()V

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

    .line 1380
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/4 v1, 0x1

    .line 1384
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    packed-switch v2, :pswitch_data_0

    packed-switch v2, :pswitch_data_1

    packed-switch v2, :pswitch_data_2

    .line 1406
    new-instance p1, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v0

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getLine()I

    move-result v2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getColumn()I

    move-result p0

    invoke-direct {p1, v0, v1, v2, p0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw p1

    :pswitch_0
    const/16 v1, 0x61

    const/16 v2, 0x66

    .line 1401
    invoke-virtual {p0, v1, v2}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->matchRange(CC)V

    goto :goto_0

    :pswitch_1
    const/16 v1, 0x41

    const/16 v2, 0x46

    .line 1395
    invoke-virtual {p0, v1, v2}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->matchRange(CC)V

    goto :goto_0

    :pswitch_2
    const/16 v1, 0x30

    const/16 v2, 0x39

    .line 1389
    invoke-virtual {p0, v1, v2}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->matchRange(CC)V

    :goto_0
    if-eqz p1, :cond_0

    const/16 p1, 0x12

    .line 1410
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    .line 1411
    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v2

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-direct {v1, v2, v0, v3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {p1, v1}, Lantlr/Token;->setText(Ljava/lang/String;)V

    goto :goto_1

    :cond_0
    const/4 p1, 0x0

    .line 1413
    :goto_1
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->_returnToken:Lantlr/Token;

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

    .line 968
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/4 v3, 0x1

    .line 976
    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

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

    .line 1016
    sget-object v4, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->_tokenSet_7:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v5

    invoke-virtual {v4, v5}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v4

    if-eqz v4, :cond_0

    const/16 v3, 0x29

    .line 1017
    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->matchNot(C)V

    goto :goto_3

    :cond_0
    if-lt v2, v3, :cond_2

    if-eqz p1, :cond_1

    const/16 p1, 0xf

    .line 1027
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    .line 1028
    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v2

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-direct {v1, v2, v0, v3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {p1, v1}, Lantlr/Token;->setText(Ljava/lang/String;)V

    goto :goto_1

    :cond_1
    const/4 p1, 0x0

    .line 1030
    :goto_1
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->_returnToken:Lantlr/Token;

    return-void

    .line 1020
    :cond_2
    new-instance p1, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v0

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getLine()I

    move-result v2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getColumn()I

    move-result p0

    invoke-direct {p1, v0, v1, v2, p0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw p1

    .line 1007
    :cond_3
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->mSUBTEMPLATE(Z)V

    goto :goto_3

    .line 979
    :cond_4
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->mESC(Z)V

    goto :goto_3

    .line 1012
    :cond_5
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->mNESTED_PARENS(Z)V

    goto :goto_3

    .line 985
    :cond_6
    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v4

    if-eq v4, v6, :cond_8

    if-ne v4, v5, :cond_7

    .line 988
    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->match(C)V

    goto :goto_2

    .line 997
    :cond_7
    new-instance p1, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v0

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getLine()I

    move-result v2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getColumn()I

    move-result p0

    invoke-direct {p1, v0, v1, v2, p0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw p1

    .line 1001
    :cond_8
    :goto_2
    invoke-virtual {p0, v6}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->match(C)V

    .line 1002
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->newline()V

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

    .line 228
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x1

    .line 236
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v3

    const/16 v4, 0x20

    if-ne v3, v4, :cond_0

    .line 237
    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->match(C)V

    goto :goto_1

    .line 239
    :cond_0
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v3

    const/16 v4, 0x9

    if-ne v3, v4, :cond_1

    .line 240
    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->match(C)V

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    if-lt v1, v2, :cond_3

    if-eqz p1, :cond_2

    const/16 p1, 0x15

    .line 250
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    .line 251
    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v2

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-direct {v1, v2, v0, v3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {p1, v1}, Lantlr/Token;->setText(Ljava/lang/String;)V

    goto :goto_2

    :cond_2
    const/4 p1, 0x0

    .line 253
    :goto_2
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->_returnToken:Lantlr/Token;

    return-void

    .line 243
    :cond_3
    new-instance p1, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v0

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getLine()I

    move-result v2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getColumn()I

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

    .line 765
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    .line 769
    const-string v1, "$\\\\$"

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->match(Ljava/lang/String;)V

    const/4 v1, 0x1

    .line 771
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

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

    .line 783
    new-instance p1, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v0

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getLine()I

    move-result v2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getColumn()I

    move-result p0

    invoke-direct {p1, v0, v1, v2, p0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw p1

    .line 774
    :cond_0
    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->mINDENT(Z)V

    .line 788
    :cond_1
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    if-eq v2, v6, :cond_3

    if-ne v2, v5, :cond_2

    .line 791
    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->match(C)V

    goto :goto_0

    .line 800
    :cond_2
    new-instance p1, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v0

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getLine()I

    move-result v2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getColumn()I

    move-result p0

    invoke-direct {p1, v0, v1, v2, p0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw p1

    .line 804
    :cond_3
    :goto_0
    invoke-virtual {p0, v6}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->match(C)V

    .line 805
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->newline()V

    .line 807
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    if-eq v2, v7, :cond_4

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v1

    if-ne v1, v4, :cond_5

    .line 808
    :cond_4
    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->mINDENT(Z)V

    :cond_5
    if-eqz p1, :cond_6

    const/16 p1, 0x17

    .line 815
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    .line 816
    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v2

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-direct {v1, v2, v0, v3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {p1, v1}, Lantlr/Token;->setText(Ljava/lang/String;)V

    goto :goto_1

    :cond_6
    const/4 p1, 0x0

    .line 818
    :goto_1
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->_returnToken:Lantlr/Token;

    return-void
.end method

.method public final mLITERAL(Z)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/CharStreamException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    .line 164
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/4 v1, 0x1

    .line 169
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    const/16 v3, 0xd

    if-eq v2, v3, :cond_9

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    const/16 v3, 0xa

    if-eq v2, v3, :cond_9

    const/4 v2, 0x0

    .line 176
    :goto_0
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    .line 177
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getColumn()I

    move-result v4

    .line 179
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v5

    const/4 v6, 0x2

    const/16 v7, 0x24

    const/16 v8, 0x5c

    if-ne v5, v8, :cond_0

    invoke-virtual {p0, v6}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v5

    if-ne v5, v7, :cond_0

    .line 180
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    .line 181
    invoke-virtual {p0, v8}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->match(C)V

    .line 182
    iget-object v4, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v4, v3}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    .line 183
    invoke-virtual {p0, v7}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->match(C)V

    goto/16 :goto_2

    .line 185
    :cond_0
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v5

    if-ne v5, v8, :cond_1

    invoke-virtual {p0, v6}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v5

    if-ne v5, v8, :cond_1

    .line 186
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    .line 187
    invoke-virtual {p0, v8}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->match(C)V

    .line 188
    iget-object v4, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v4, v3}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    .line 189
    invoke-virtual {p0, v8}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->match(C)V

    goto/16 :goto_2

    .line 191
    :cond_1
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v5

    if-ne v5, v8, :cond_2

    sget-object v5, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->_tokenSet_1:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v6}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v6

    invoke-virtual {v5, v6}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 192
    invoke-virtual {p0, v8}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->match(C)V

    .line 193
    invoke-virtual {p0, v7}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->matchNot(C)V

    goto/16 :goto_2

    .line 195
    :cond_2
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v5

    const/16 v6, 0x9

    const/4 v8, 0x0

    if-eq v5, v6, :cond_7

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v5

    const/16 v6, 0x20

    if-eq v5, v6, :cond_7

    .line 207
    sget-object v3, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->_tokenSet_0:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v4

    invoke-virtual {v3, v4}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 209
    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->match(Lantlr/collections/impl/BitSet;)V

    goto :goto_2

    :cond_3
    if-lt v2, v1, :cond_6

    .line 219
    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v2

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-direct {v1, v2, v0, v3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, -0x1

    if-nez v1, :cond_4

    move v1, v2

    goto :goto_1

    :cond_4
    const/4 v1, 0x4

    :goto_1
    if-eqz p1, :cond_5

    if-eq v1, v2, :cond_5

    .line 221
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->makeToken(I)Lantlr/Token;

    move-result-object v8

    .line 222
    new-instance p1, Ljava/lang/String;

    iget-object v1, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v1}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v1

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    sub-int/2addr v2, v0

    invoke-direct {p1, v1, v0, v2}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {v8, p1}, Lantlr/Token;->setText(Ljava/lang/String;)V

    .line 224
    :cond_5
    iput-object v8, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->_returnToken:Lantlr/Token;

    return-void

    .line 213
    :cond_6
    new-instance p1, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v0

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getLine()I

    move-result v2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getColumn()I

    move-result p0

    invoke-direct {p1, v0, v1, v2, p0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw p1

    .line 196
    :cond_7
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->mINDENT(Z)V

    .line 197
    iget-object v5, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->_returnToken:Lantlr/Token;

    if-ne v4, v1, :cond_8

    .line 199
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v4

    if-ne v4, v7, :cond_8

    .line 201
    invoke-virtual {v5}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v4

    iput-object v4, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->currentIndent:Ljava/lang/String;

    .line 202
    iget-object v4, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v4, v3}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    goto :goto_2

    .line 204
    :cond_8
    iput-object v8, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->currentIndent:Ljava/lang/String;

    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    .line 170
    :cond_9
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

    .line 1340
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/16 v1, 0x28

    .line 1344
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->match(C)V

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    const/4 v4, 0x1

    .line 1349
    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v5

    if-eq v5, v1, :cond_4

    const/16 v6, 0x5c

    if-eq v5, v6, :cond_3

    .line 1361
    sget-object v5, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->_tokenSet_12:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v6

    invoke-virtual {v5, v6}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v5

    const/16 v6, 0x29

    if-eqz v5, :cond_0

    .line 1362
    invoke-virtual {p0, v6}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->matchNot(C)V

    goto :goto_2

    :cond_0
    if-lt v3, v4, :cond_2

    .line 1371
    invoke-virtual {p0, v6}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->match(C)V

    if-eqz p1, :cond_1

    const/16 p1, 0x14

    .line 1373
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    .line 1374
    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v2

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-direct {v1, v2, v0, v3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {p1, v1}, Lantlr/Token;->setText(Ljava/lang/String;)V

    goto :goto_1

    :cond_1
    const/4 p1, 0x0

    .line 1376
    :goto_1
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->_returnToken:Lantlr/Token;

    return-void

    .line 1365
    :cond_2
    new-instance p1, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v0

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getLine()I

    move-result v2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getColumn()I

    move-result p0

    invoke-direct {p1, v0, v1, v2, p0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw p1

    .line 1357
    :cond_3
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->mESC(Z)V

    goto :goto_2

    .line 1352
    :cond_4
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->mNESTED_PARENS(Z)V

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

    .line 257
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/4 v1, 0x1

    .line 262
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    const/16 v3, 0xa

    if-eq v2, v3, :cond_1

    const/16 v4, 0xd

    if-ne v2, v4, :cond_0

    .line 265
    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->match(C)V

    goto :goto_0

    .line 274
    :cond_0
    new-instance p1, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v0

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getLine()I

    move-result v2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getColumn()I

    move-result p0

    invoke-direct {p1, v0, v1, v2, p0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw p1

    .line 278
    :cond_1
    :goto_0
    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->match(C)V

    .line 279
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->newline()V

    const/4 v1, 0x0

    iput-object v1, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->currentIndent:Ljava/lang/String;

    if-eqz p1, :cond_2

    const/4 p1, 0x5

    .line 281
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->makeToken(I)Lantlr/Token;

    move-result-object v1

    .line 282
    new-instance p1, Ljava/lang/String;

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v2

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-direct {p1, v2, v0, v3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {v1, p1}, Lantlr/Token;->setText(Ljava/lang/String;)V

    .line 284
    :cond_2
    iput-object v1, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->_returnToken:Lantlr/Token;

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

    .line 1174
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/16 v1, 0x7b

    .line 1178
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->match(C)V

    :goto_0
    const/4 v2, 0x1

    .line 1182
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v3

    const/16 v4, 0x5c

    const/4 v5, 0x0

    if-eq v3, v4, :cond_3

    if-eq v3, v1, :cond_2

    .line 1194
    sget-object v3, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->_tokenSet_10:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    invoke-virtual {v3, v2}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v2

    const/16 v3, 0x7d

    if-eqz v2, :cond_0

    .line 1195
    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->matchNot(C)V

    goto :goto_0

    .line 1203
    :cond_0
    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->match(C)V

    if-eqz p1, :cond_1

    const/16 p1, 0x13

    .line 1205
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    .line 1206
    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v2

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-direct {v1, v2, v0, v3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {p1, v1}, Lantlr/Token;->setText(Ljava/lang/String;)V

    goto :goto_1

    :cond_1
    const/4 p1, 0x0

    .line 1208
    :goto_1
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->_returnToken:Lantlr/Token;

    return-void

    .line 1185
    :cond_2
    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->mSUBTEMPLATE(Z)V

    goto :goto_0

    .line 1190
    :cond_3
    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->mESC(Z)V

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

    .line 1212
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/4 v1, 0x1

    .line 1216
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    const/16 v3, 0x22

    if-eq v2, v3, :cond_e

    const/16 v3, 0x3c

    if-ne v2, v3, :cond_d

    .line 1240
    const-string v2, "<<"

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->match(Ljava/lang/String;)V

    .line 1242
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    const/16 v3, 0xd

    const/16 v4, 0xa

    const/4 v5, 0x4

    const/4 v6, 0x2

    const/4 v7, 0x3

    const v8, 0xfffe

    if-eq v2, v4, :cond_0

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    if-ne v2, v3, :cond_3

    :cond_0
    invoke-virtual {p0, v6}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    if-lt v2, v1, :cond_3

    invoke-virtual {p0, v6}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    if-gt v2, v8, :cond_3

    invoke-virtual {p0, v7}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    if-lt v2, v1, :cond_3

    invoke-virtual {p0, v7}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    if-gt v2, v8, :cond_3

    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    if-lt v2, v1, :cond_3

    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    if-gt v2, v8, :cond_3

    .line 1244
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    if-eq v2, v4, :cond_2

    if-ne v2, v3, :cond_1

    .line 1247
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    .line 1248
    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->match(C)V

    .line 1249
    iget-object v9, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v9, v2}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    goto :goto_0

    .line 1258
    :cond_1
    new-instance p1, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v0

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getLine()I

    move-result v2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getColumn()I

    move-result p0

    invoke-direct {p1, v0, v1, v2, p0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw p1

    .line 1262
    :cond_2
    :goto_0
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    .line 1263
    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->match(C)V

    .line 1264
    iget-object v9, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v9, v2}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    .line 1265
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->newline()V

    goto :goto_1

    .line 1267
    :cond_3
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    if-lt v2, v1, :cond_c

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    if-gt v2, v8, :cond_c

    invoke-virtual {p0, v6}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    if-lt v2, v1, :cond_c

    invoke-virtual {p0, v6}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    if-gt v2, v8, :cond_c

    invoke-virtual {p0, v7}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    if-lt v2, v1, :cond_c

    invoke-virtual {p0, v7}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    if-gt v2, v8, :cond_c

    .line 1278
    :goto_1
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    const/16 v9, 0x3e

    if-ne v2, v9, :cond_4

    invoke-virtual {p0, v6}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    if-ne v2, v9, :cond_4

    invoke-virtual {p0, v7}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    if-lt v2, v1, :cond_4

    invoke-virtual {p0, v7}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    if-le v2, v8, :cond_b

    .line 1279
    :cond_4
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    if-ne v2, v3, :cond_5

    invoke-virtual {p0, v6}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    if-ne v2, v4, :cond_5

    invoke-virtual {p0, v7}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    if-lt v2, v1, :cond_5

    invoke-virtual {p0, v7}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    if-gt v2, v8, :cond_5

    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    if-lt v2, v1, :cond_5

    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    if-gt v2, v8, :cond_5

    const/4 v2, 0x5

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v10

    if-lt v10, v1, :cond_5

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    if-gt v2, v8, :cond_5

    invoke-virtual {p0, v7}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    if-ne v2, v9, :cond_5

    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    if-ne v2, v9, :cond_5

    .line 1280
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    .line 1281
    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->match(C)V

    .line 1282
    iget-object v9, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v9, v2}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    .line 1283
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    .line 1284
    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->match(C)V

    .line 1285
    iget-object v9, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v9, v2}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    .line 1286
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->newline()V

    goto :goto_1

    .line 1288
    :cond_5
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    if-ne v2, v4, :cond_6

    invoke-virtual {p0, v6}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    if-lt v2, v1, :cond_6

    invoke-virtual {p0, v6}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    if-gt v2, v8, :cond_6

    invoke-virtual {p0, v7}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    if-lt v2, v1, :cond_6

    invoke-virtual {p0, v7}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    if-gt v2, v8, :cond_6

    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    if-lt v2, v1, :cond_6

    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    if-gt v2, v8, :cond_6

    invoke-virtual {p0, v6}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    if-ne v2, v9, :cond_6

    invoke-virtual {p0, v7}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    if-ne v2, v9, :cond_6

    .line 1289
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    .line 1290
    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->match(C)V

    .line 1291
    iget-object v9, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v9, v2}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    .line 1292
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->newline()V

    goto/16 :goto_1

    .line 1294
    :cond_6
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    if-eq v2, v4, :cond_7

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    if-ne v2, v3, :cond_a

    :cond_7
    invoke-virtual {p0, v6}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    if-lt v2, v1, :cond_a

    invoke-virtual {p0, v6}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    if-gt v2, v8, :cond_a

    invoke-virtual {p0, v7}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    if-lt v2, v1, :cond_a

    invoke-virtual {p0, v7}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    if-gt v2, v8, :cond_a

    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    if-lt v2, v1, :cond_a

    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    if-gt v2, v8, :cond_a

    .line 1296
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    if-eq v2, v4, :cond_9

    if-ne v2, v3, :cond_8

    .line 1299
    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->match(C)V

    goto :goto_2

    .line 1308
    :cond_8
    new-instance p1, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v0

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getLine()I

    move-result v2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getColumn()I

    move-result p0

    invoke-direct {p1, v0, v1, v2, p0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw p1

    .line 1312
    :cond_9
    :goto_2
    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->match(C)V

    .line 1313
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->newline()V

    goto/16 :goto_1

    .line 1315
    :cond_a
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    if-lt v2, v1, :cond_b

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    if-gt v2, v8, :cond_b

    invoke-virtual {p0, v6}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    if-lt v2, v1, :cond_b

    invoke-virtual {p0, v6}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    if-gt v2, v8, :cond_b

    invoke-virtual {p0, v7}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    if-lt v2, v1, :cond_b

    invoke-virtual {p0, v7}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    if-gt v2, v8, :cond_b

    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    if-lt v2, v1, :cond_b

    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    if-gt v2, v8, :cond_b

    const v2, 0xffff

    .line 1316
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->matchNot(C)V

    goto/16 :goto_1

    .line 1324
    :cond_b
    const-string v1, ">>"

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->match(Ljava/lang/String;)V

    goto :goto_4

    .line 1270
    :cond_c
    new-instance p1, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v0

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getLine()I

    move-result v2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getColumn()I

    move-result p0

    invoke-direct {p1, v0, v1, v2, p0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw p1

    .line 1329
    :cond_d
    new-instance p1, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v0

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getLine()I

    move-result v2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getColumn()I

    move-result p0

    invoke-direct {p1, v0, v1, v2, p0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw p1

    .line 1219
    :cond_e
    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->match(C)V

    .line 1223
    :goto_3
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v2

    const/16 v4, 0x5c

    if-ne v2, v4, :cond_f

    const/4 v2, 0x0

    .line 1224
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->mESC(Z)V

    goto :goto_3

    .line 1226
    :cond_f
    sget-object v2, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->_tokenSet_11:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v4

    invoke-virtual {v2, v4}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v2

    if-eqz v2, :cond_10

    .line 1227
    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->matchNot(C)V

    goto :goto_3

    .line 1235
    :cond_10
    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->match(C)V

    :goto_4
    if-eqz p1, :cond_11

    const/16 p1, 0xe

    .line 1333
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    .line 1334
    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v2

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-direct {v1, v2, v0, v3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {p1, v1}, Lantlr/Token;->setText(Ljava/lang/String;)V

    goto :goto_5

    :cond_11
    const/4 p1, 0x0

    .line 1336
    :goto_5
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->_returnToken:Lantlr/Token;

    return-void
.end method

.method public nextToken()Lantlr/Token;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/TokenStreamException;
        }
    .end annotation

    .line 116
    :cond_0
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->resetText()V

    const/4 v0, 0x1

    .line 119
    :try_start_0
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v1

    const/16 v2, 0xa

    if-eq v1, v2, :cond_4

    const/16 v3, 0xd

    if-eq v1, v3, :cond_4

    const/16 v4, 0x24

    if-eq v1, v4, :cond_3

    .line 133
    sget-object v1, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->_tokenSet_0:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v4

    invoke-virtual {v1, v4}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v1

    if-eq v1, v3, :cond_1

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v1

    if-eq v1, v2, :cond_1

    .line 134
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->mLITERAL(Z)V

    .line 135
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->_returnToken:Lantlr/Token;

    goto :goto_0

    .line 138
    :cond_1
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v1

    const v2, 0xffff

    if-ne v1, v2, :cond_2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->uponEOF()V

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->makeToken(I)Lantlr/Token;

    move-result-object v0

    iput-object v0, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->_returnToken:Lantlr/Token;

    goto :goto_0

    .line 139
    :cond_2
    new-instance v1, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v0

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getFilename()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getLine()I

    move-result v3

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->getColumn()I

    move-result p0

    invoke-direct {v1, v0, v2, v3, p0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw v1

    .line 128
    :cond_3
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->mACTION(Z)V

    .line 129
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->_returnToken:Lantlr/Token;

    goto :goto_0

    .line 122
    :cond_4
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->mNEWLINE(Z)V

    .line 123
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->_returnToken:Lantlr/Token;

    .line 142
    :goto_0
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->_returnToken:Lantlr/Token;

    if-eqz v0, :cond_0

    .line 143
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->_returnToken:Lantlr/Token;

    invoke-virtual {v0}, Lantlr/Token;->getType()I

    move-result v0

    .line 144
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->testLiteralsTable(I)I

    move-result v0

    .line 145
    iget-object v1, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->_returnToken:Lantlr/Token;

    invoke-virtual {v1, v0}, Lantlr/Token;->setType(I)V

    .line 146
    iget-object p0, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->_returnToken:Lantlr/Token;
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Lantlr/CharStreamException; {:try_start_0 .. :try_end_0} :catch_1

    return-object p0

    :catch_0
    move-exception p0

    .line 149
    :try_start_1
    new-instance v0, Lantlr/TokenStreamRecognitionException;

    invoke-direct {v0, p0}, Lantlr/TokenStreamRecognitionException;-><init>(Lantlr/RecognitionException;)V

    throw v0
    :try_end_1
    .catch Lantlr/CharStreamException; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    move-exception p0

    .line 153
    instance-of v0, p0, Lantlr/CharStreamIOException;

    if-eqz v0, :cond_5

    .line 154
    new-instance v0, Lantlr/TokenStreamIOException;

    check-cast p0, Lantlr/CharStreamIOException;

    iget-object p0, p0, Lantlr/CharStreamIOException;->io:Ljava/io/IOException;

    invoke-direct {v0, p0}, Lantlr/TokenStreamIOException;-><init>(Ljava/io/IOException;)V

    throw v0

    .line 157
    :cond_5
    new-instance v0, Lantlr/TokenStreamException;

    invoke-virtual {p0}, Lantlr/CharStreamException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lantlr/TokenStreamException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public reportError(Lantlr/RecognitionException;)V
    .locals 1

    .line 74
    iget-object p0, p0, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->self:Lorg/antlr/stringtemplate/StringTemplate;

    const-string v0, "$...$ chunk lexer error"

    invoke-virtual {p0, v0, p1}, Lorg/antlr/stringtemplate/StringTemplate;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method protected upcomingAtEND(I)Z
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/CharStreamException;
        }
    .end annotation

    .line 88
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v0

    const/16 v1, 0x24

    if-ne v0, v1, :cond_0

    add-int/lit8 v0, p1, 0x1

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v0

    const/16 v2, 0x40

    if-ne v0, v2, :cond_0

    add-int/lit8 v0, p1, 0x2

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v0

    const/16 v2, 0x65

    if-ne v0, v2, :cond_0

    add-int/lit8 v0, p1, 0x3

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v0

    const/16 v2, 0x6e

    if-ne v0, v2, :cond_0

    add-int/lit8 v0, p1, 0x4

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v0

    const/16 v2, 0x64

    if-ne v0, v2, :cond_0

    add-int/lit8 p1, p1, 0x5

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result p0

    if-ne p0, v1, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method protected upcomingELSE(I)Z
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/CharStreamException;
        }
    .end annotation

    .line 78
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v0

    const/16 v1, 0x24

    if-ne v0, v1, :cond_0

    add-int/lit8 v0, p1, 0x1

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v0

    const/16 v2, 0x65

    if-ne v0, v2, :cond_0

    add-int/lit8 v0, p1, 0x2

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v0

    const/16 v3, 0x6c

    if-ne v0, v3, :cond_0

    add-int/lit8 v0, p1, 0x3

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v0

    const/16 v3, 0x73

    if-ne v0, v3, :cond_0

    add-int/lit8 v0, p1, 0x4

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v0

    if-ne v0, v2, :cond_0

    add-int/lit8 p1, p1, 0x5

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result p0

    if-ne p0, v1, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method protected upcomingENDIF(I)Z
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/CharStreamException;
        }
    .end annotation

    .line 83
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v0

    const/16 v1, 0x24

    if-ne v0, v1, :cond_0

    add-int/lit8 v0, p1, 0x1

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v0

    const/16 v2, 0x65

    if-ne v0, v2, :cond_0

    add-int/lit8 v0, p1, 0x2

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v0

    const/16 v2, 0x6e

    if-ne v0, v2, :cond_0

    add-int/lit8 v0, p1, 0x3

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v0

    const/16 v2, 0x64

    if-ne v0, v2, :cond_0

    add-int/lit8 v0, p1, 0x4

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v0

    const/16 v2, 0x69

    if-ne v0, v2, :cond_0

    add-int/lit8 v0, p1, 0x5

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v0

    const/16 v2, 0x66

    if-ne v0, v2, :cond_0

    add-int/lit8 p1, p1, 0x6

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result p0

    if-ne p0, v1, :cond_0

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

    .line 92
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v0

    const/16 v1, 0xd

    const/16 v2, 0xa

    if-ne v0, v1, :cond_0

    add-int/lit8 v0, p1, 0x1

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result v0

    if-eq v0, v2, :cond_1

    :cond_0
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/DefaultTemplateLexer;->LA(I)C

    move-result p0

    if-ne p0, v2, :cond_2

    :cond_1
    const/4 p0, 0x1

    return p0

    :cond_2
    const/4 p0, 0x0

    return p0
.end method
