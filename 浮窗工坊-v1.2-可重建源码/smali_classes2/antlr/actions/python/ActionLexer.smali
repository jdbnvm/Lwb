.class public Lantlr/actions/python/ActionLexer;
.super Lantlr/CharScanner;
.source "ActionLexer.java"

# interfaces
.implements Lantlr/actions/python/ActionLexerTokenTypes;
.implements Lantlr/TokenStream;


# static fields
.field public static final _tokenSet_0:Lantlr/collections/impl/BitSet;

.field public static final _tokenSet_1:Lantlr/collections/impl/BitSet;

.field public static final _tokenSet_10:Lantlr/collections/impl/BitSet;

.field public static final _tokenSet_11:Lantlr/collections/impl/BitSet;

.field public static final _tokenSet_12:Lantlr/collections/impl/BitSet;

.field public static final _tokenSet_13:Lantlr/collections/impl/BitSet;

.field public static final _tokenSet_14:Lantlr/collections/impl/BitSet;

.field public static final _tokenSet_15:Lantlr/collections/impl/BitSet;

.field public static final _tokenSet_16:Lantlr/collections/impl/BitSet;

.field public static final _tokenSet_17:Lantlr/collections/impl/BitSet;

.field public static final _tokenSet_18:Lantlr/collections/impl/BitSet;

.field public static final _tokenSet_19:Lantlr/collections/impl/BitSet;

.field public static final _tokenSet_2:Lantlr/collections/impl/BitSet;

.field public static final _tokenSet_20:Lantlr/collections/impl/BitSet;

.field public static final _tokenSet_21:Lantlr/collections/impl/BitSet;

.field public static final _tokenSet_22:Lantlr/collections/impl/BitSet;

.field public static final _tokenSet_23:Lantlr/collections/impl/BitSet;

.field public static final _tokenSet_24:Lantlr/collections/impl/BitSet;

.field public static final _tokenSet_25:Lantlr/collections/impl/BitSet;

.field public static final _tokenSet_3:Lantlr/collections/impl/BitSet;

.field public static final _tokenSet_4:Lantlr/collections/impl/BitSet;

.field public static final _tokenSet_5:Lantlr/collections/impl/BitSet;

.field public static final _tokenSet_6:Lantlr/collections/impl/BitSet;

.field public static final _tokenSet_7:Lantlr/collections/impl/BitSet;

.field public static final _tokenSet_8:Lantlr/collections/impl/BitSet;

.field public static final _tokenSet_9:Lantlr/collections/impl/BitSet;


# instance fields
.field private antlrTool:Lantlr/Tool;

.field protected currentRule:Lantlr/RuleBlock;

.field protected generator:Lantlr/CodeGenerator;

.field protected lineOffset:I

.field transInfo:Lantlr/ActionTransInfo;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 2431
    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lantlr/actions/python/ActionLexer;->mk_tokenSet_0()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lantlr/actions/python/ActionLexer;->_tokenSet_0:Lantlr/collections/impl/BitSet;

    .line 2438
    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lantlr/actions/python/ActionLexer;->mk_tokenSet_1()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lantlr/actions/python/ActionLexer;->_tokenSet_1:Lantlr/collections/impl/BitSet;

    .line 2445
    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lantlr/actions/python/ActionLexer;->mk_tokenSet_2()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lantlr/actions/python/ActionLexer;->_tokenSet_2:Lantlr/collections/impl/BitSet;

    .line 2450
    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lantlr/actions/python/ActionLexer;->mk_tokenSet_3()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lantlr/actions/python/ActionLexer;->_tokenSet_3:Lantlr/collections/impl/BitSet;

    .line 2455
    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lantlr/actions/python/ActionLexer;->mk_tokenSet_4()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lantlr/actions/python/ActionLexer;->_tokenSet_4:Lantlr/collections/impl/BitSet;

    .line 2460
    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lantlr/actions/python/ActionLexer;->mk_tokenSet_5()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lantlr/actions/python/ActionLexer;->_tokenSet_5:Lantlr/collections/impl/BitSet;

    .line 2465
    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lantlr/actions/python/ActionLexer;->mk_tokenSet_6()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lantlr/actions/python/ActionLexer;->_tokenSet_6:Lantlr/collections/impl/BitSet;

    .line 2473
    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lantlr/actions/python/ActionLexer;->mk_tokenSet_7()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lantlr/actions/python/ActionLexer;->_tokenSet_7:Lantlr/collections/impl/BitSet;

    .line 2481
    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lantlr/actions/python/ActionLexer;->mk_tokenSet_8()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lantlr/actions/python/ActionLexer;->_tokenSet_8:Lantlr/collections/impl/BitSet;

    .line 2486
    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lantlr/actions/python/ActionLexer;->mk_tokenSet_9()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lantlr/actions/python/ActionLexer;->_tokenSet_9:Lantlr/collections/impl/BitSet;

    .line 2491
    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lantlr/actions/python/ActionLexer;->mk_tokenSet_10()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lantlr/actions/python/ActionLexer;->_tokenSet_10:Lantlr/collections/impl/BitSet;

    .line 2496
    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lantlr/actions/python/ActionLexer;->mk_tokenSet_11()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lantlr/actions/python/ActionLexer;->_tokenSet_11:Lantlr/collections/impl/BitSet;

    .line 2501
    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lantlr/actions/python/ActionLexer;->mk_tokenSet_12()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lantlr/actions/python/ActionLexer;->_tokenSet_12:Lantlr/collections/impl/BitSet;

    .line 2506
    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lantlr/actions/python/ActionLexer;->mk_tokenSet_13()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lantlr/actions/python/ActionLexer;->_tokenSet_13:Lantlr/collections/impl/BitSet;

    .line 2511
    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lantlr/actions/python/ActionLexer;->mk_tokenSet_14()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lantlr/actions/python/ActionLexer;->_tokenSet_14:Lantlr/collections/impl/BitSet;

    .line 2516
    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lantlr/actions/python/ActionLexer;->mk_tokenSet_15()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lantlr/actions/python/ActionLexer;->_tokenSet_15:Lantlr/collections/impl/BitSet;

    .line 2521
    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lantlr/actions/python/ActionLexer;->mk_tokenSet_16()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lantlr/actions/python/ActionLexer;->_tokenSet_16:Lantlr/collections/impl/BitSet;

    .line 2526
    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lantlr/actions/python/ActionLexer;->mk_tokenSet_17()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lantlr/actions/python/ActionLexer;->_tokenSet_17:Lantlr/collections/impl/BitSet;

    .line 2531
    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lantlr/actions/python/ActionLexer;->mk_tokenSet_18()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lantlr/actions/python/ActionLexer;->_tokenSet_18:Lantlr/collections/impl/BitSet;

    .line 2536
    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lantlr/actions/python/ActionLexer;->mk_tokenSet_19()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lantlr/actions/python/ActionLexer;->_tokenSet_19:Lantlr/collections/impl/BitSet;

    .line 2541
    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lantlr/actions/python/ActionLexer;->mk_tokenSet_20()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lantlr/actions/python/ActionLexer;->_tokenSet_20:Lantlr/collections/impl/BitSet;

    .line 2546
    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lantlr/actions/python/ActionLexer;->mk_tokenSet_21()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lantlr/actions/python/ActionLexer;->_tokenSet_21:Lantlr/collections/impl/BitSet;

    .line 2551
    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lantlr/actions/python/ActionLexer;->mk_tokenSet_22()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lantlr/actions/python/ActionLexer;->_tokenSet_22:Lantlr/collections/impl/BitSet;

    .line 2556
    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lantlr/actions/python/ActionLexer;->mk_tokenSet_23()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lantlr/actions/python/ActionLexer;->_tokenSet_23:Lantlr/collections/impl/BitSet;

    .line 2561
    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lantlr/actions/python/ActionLexer;->mk_tokenSet_24()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lantlr/actions/python/ActionLexer;->_tokenSet_24:Lantlr/collections/impl/BitSet;

    .line 2566
    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lantlr/actions/python/ActionLexer;->mk_tokenSet_25()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lantlr/actions/python/ActionLexer;->_tokenSet_25:Lantlr/collections/impl/BitSet;

    return-void
.end method

.method public constructor <init>(Lantlr/InputBuffer;)V
    .locals 1

    .line 116
    new-instance v0, Lantlr/LexerSharedInputState;

    invoke-direct {v0, p1}, Lantlr/LexerSharedInputState;-><init>(Lantlr/InputBuffer;)V

    invoke-direct {p0, v0}, Lantlr/actions/python/ActionLexer;-><init>(Lantlr/LexerSharedInputState;)V

    return-void
.end method

.method public constructor <init>(Lantlr/LexerSharedInputState;)V
    .locals 0

    .line 119
    invoke-direct {p0, p1}, Lantlr/CharScanner;-><init>(Lantlr/LexerSharedInputState;)V

    const/4 p1, 0x0

    .line 63
    iput p1, p0, Lantlr/actions/python/ActionLexer;->lineOffset:I

    const/4 p1, 0x1

    .line 120
    iput-boolean p1, p0, Lantlr/actions/python/ActionLexer;->caseSensitiveLiterals:Z

    .line 121
    invoke-virtual {p0, p1}, Lantlr/actions/python/ActionLexer;->setCaseSensitive(Z)V

    .line 122
    new-instance p1, Ljava/util/Hashtable;

    invoke-direct {p1}, Ljava/util/Hashtable;-><init>()V

    iput-object p1, p0, Lantlr/actions/python/ActionLexer;->literals:Ljava/util/Hashtable;

    return-void
.end method

.method public constructor <init>(Ljava/io/InputStream;)V
    .locals 1

    .line 110
    new-instance v0, Lantlr/ByteBuffer;

    invoke-direct {v0, p1}, Lantlr/ByteBuffer;-><init>(Ljava/io/InputStream;)V

    invoke-direct {p0, v0}, Lantlr/actions/python/ActionLexer;-><init>(Lantlr/InputBuffer;)V

    return-void
.end method

.method public constructor <init>(Ljava/io/Reader;)V
    .locals 1

    .line 113
    new-instance v0, Lantlr/CharBuffer;

    invoke-direct {v0, p1}, Lantlr/CharBuffer;-><init>(Ljava/io/Reader;)V

    invoke-direct {p0, v0}, Lantlr/actions/python/ActionLexer;-><init>(Lantlr/InputBuffer;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Lantlr/RuleBlock;Lantlr/CodeGenerator;Lantlr/ActionTransInfo;)V
    .locals 1

    .line 73
    new-instance v0, Ljava/io/StringReader;

    invoke-direct {v0, p1}, Ljava/io/StringReader;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lantlr/actions/python/ActionLexer;-><init>(Ljava/io/Reader;)V

    .line 74
    iput-object p2, p0, Lantlr/actions/python/ActionLexer;->currentRule:Lantlr/RuleBlock;

    .line 75
    iput-object p3, p0, Lantlr/actions/python/ActionLexer;->generator:Lantlr/CodeGenerator;

    .line 76
    iput-object p4, p0, Lantlr/actions/python/ActionLexer;->transInfo:Lantlr/ActionTransInfo;

    return-void
.end method

.method private static final mk_tokenSet_0()[J
    .locals 4

    const/16 v0, 0x8

    .line 2426
    new-array v0, v0, [J

    const/4 v1, 0x0

    const-wide v2, -0x1800000008L

    .line 2427
    aput-wide v2, v0, v1

    const/4 v1, 0x1

    :goto_0
    const/4 v2, 0x3

    if-gt v1, v2, :cond_0

    const-wide/16 v2, -0x1

    .line 2428
    aput-wide v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method private static final mk_tokenSet_1()[J
    .locals 4

    const/16 v0, 0x8

    .line 2433
    new-array v0, v0, [J

    const/4 v1, 0x0

    const-wide v2, -0x840000000008L

    .line 2434
    aput-wide v2, v0, v1

    const/4 v1, 0x1

    :goto_0
    const/4 v2, 0x3

    if-gt v1, v2, :cond_0

    const-wide/16 v2, -0x1

    .line 2435
    aput-wide v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method private static final mk_tokenSet_10()[J
    .locals 1

    const/4 v0, 0x5

    .line 2488
    new-array v0, v0, [J

    fill-array-data v0, :array_0

    return-object v0

    nop

    :array_0
    .array-data 8
        0x3ff010d00002600L
        0x7fffffe8ffffffeL
        0x0
        0x0
        0x0
    .end array-data
.end method

.method private static final mk_tokenSet_11()[J
    .locals 1

    const/4 v0, 0x5

    .line 2493
    new-array v0, v0, [J

    fill-array-data v0, :array_0

    return-object v0

    nop

    :array_0
    .array-data 8
        0x3ff089400000000L
        0x7fffffe87fffffeL
        0x0
        0x0
        0x0
    .end array-data
.end method

.method private static final mk_tokenSet_12()[J
    .locals 1

    const/4 v0, 0x5

    .line 2498
    new-array v0, v0, [J

    fill-array-data v0, :array_0

    return-object v0

    nop

    :array_0
    .array-data 8
        0x3ff1a9500002600L    # 1.99479437137812E-289
        0x7fffffea7fffffeL    # 3.7857645700037357E-270
        0x0
        0x0
        0x0
    .end array-data
.end method

.method private static final mk_tokenSet_13()[J
    .locals 1

    const/4 v0, 0x5

    .line 2503
    new-array v0, v0, [J

    fill-array-data v0, :array_0

    return-object v0

    nop

    :array_0
    .array-data 8
        0x2000ff0100002600L    # 1.58453465115535E-154
        0x28000000
        0x0
        0x0
        0x0
    .end array-data
.end method

.method private static final mk_tokenSet_14()[J
    .locals 1

    const/4 v0, 0x5

    .line 2508
    new-array v0, v0, [J

    fill-array-data v0, :array_0

    return-object v0

    nop

    :array_0
    .array-data 8
        0x3ff038d00002600L
        0x7fffffe8ffffffeL
        0x0
        0x0
        0x0
    .end array-data
.end method

.method private static final mk_tokenSet_15()[J
    .locals 1

    const/4 v0, 0x5

    .line 2513
    new-array v0, v0, [J

    fill-array-data v0, :array_0

    return-object v0

    nop

    :array_0
    .array-data 8
        0x2000000100002600L    # 1.491669568808863E-154
        0x0
        0x0
        0x0
        0x0
    .end array-data
.end method

.method private static final mk_tokenSet_16()[J
    .locals 1

    const/4 v0, 0x5

    .line 2518
    new-array v0, v0, [J

    fill-array-data v0, :array_0

    return-object v0

    nop

    :array_0
    .array-data 8
        0x2000be0100002600L
        0x20000000
        0x0
        0x0
        0x0
    .end array-data
.end method

.method private static final mk_tokenSet_17()[J
    .locals 1

    const/4 v0, 0x5

    .line 2523
    new-array v0, v0, [J

    fill-array-data v0, :array_0

    return-object v0

    nop

    :array_0
    .array-data 8
        0xbe0100002600L
        0x20000000
        0x0
        0x0
        0x0
    .end array-data
.end method

.method private static final mk_tokenSet_18()[J
    .locals 1

    const/4 v0, 0x5

    .line 2528
    new-array v0, v0, [J

    fill-array-data v0, :array_0

    return-object v0

    nop

    :array_0
    .array-data 8
        0x10c00000000L
        0x7fffffe8ffffffeL
        0x0
        0x0
        0x0
    .end array-data
.end method

.method private static final mk_tokenSet_19()[J
    .locals 1

    const/4 v0, 0x5

    .line 2533
    new-array v0, v0, [J

    fill-array-data v0, :array_0

    return-object v0

    nop

    :array_0
    .array-data 8
        0xac0100002600L
        0x0
        0x0
        0x0
        0x0
    .end array-data
.end method

.method private static final mk_tokenSet_2()[J
    .locals 4

    const/16 v0, 0x8

    .line 2440
    new-array v0, v0, [J

    const/4 v1, 0x0

    const-wide v2, -0x809c00002408L

    .line 2441
    aput-wide v2, v0, v1

    const/4 v1, 0x1

    :goto_0
    const/4 v2, 0x3

    if-gt v1, v2, :cond_0

    const-wide/16 v2, -0x1

    .line 2442
    aput-wide v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method private static final mk_tokenSet_20()[J
    .locals 1

    const/4 v0, 0x5

    .line 2538
    new-array v0, v0, [J

    fill-array-data v0, :array_0

    return-object v0

    nop

    :array_0
    .array-data 8
        0x3ffad8d00002600L
        0x7fffffe8ffffffeL
        0x0
        0x0
        0x0
    .end array-data
.end method

.method private static final mk_tokenSet_21()[J
    .locals 1

    const/4 v0, 0x5

    .line 2543
    new-array v0, v0, [J

    fill-array-data v0, :array_0

    return-object v0

    nop

    :array_0
    .array-data 8
        0x3ff5b9500002600L
        0x7fffffeaffffffeL
        0x0
        0x0
        0x0
    .end array-data
.end method

.method private static final mk_tokenSet_22()[J
    .locals 1

    const/4 v0, 0x5

    .line 2548
    new-array v0, v0, [J

    fill-array-data v0, :array_0

    return-object v0

    nop

    :array_0
    .array-data 8
        0x3ff0a9500002600L
        0x7fffffe87fffffeL
        0x0
        0x0
        0x0
    .end array-data
.end method

.method private static final mk_tokenSet_23()[J
    .locals 1

    const/4 v0, 0x5

    .line 2553
    new-array v0, v0, [J

    fill-array-data v0, :array_0

    return-object v0

    nop

    :array_0
    .array-data 8
        0x3ff089500002600L
        0x7fffffe87fffffeL
        0x0
        0x0
        0x0
    .end array-data
.end method

.method private static final mk_tokenSet_24()[J
    .locals 1

    const/4 v0, 0x5

    .line 2558
    new-array v0, v0, [J

    fill-array-data v0, :array_0

    return-object v0

    nop

    :array_0
    .array-data 8
        0x3fffe9500002600L
        0x7fffffea7fffffeL    # 3.7857645700037357E-270
        0x0
        0x0
        0x0
    .end array-data
.end method

.method private static final mk_tokenSet_25()[J
    .locals 1

    const/4 v0, 0x5

    .line 2563
    new-array v0, v0, [J

    fill-array-data v0, :array_0

    return-object v0

    nop

    :array_0
    .array-data 8
        0x3ffbe9500002600L
        0x7fffffea7fffffeL    # 3.7857645700037357E-270
        0x0
        0x0
        0x0
    .end array-data
.end method

.method private static final mk_tokenSet_3()[J
    .locals 1

    const/4 v0, 0x5

    .line 2447
    new-array v0, v0, [J

    fill-array-data v0, :array_0

    return-object v0

    nop

    :array_0
    .array-data 8
        0x0
        0x7fffffe87fffffeL
        0x0
        0x0
        0x0
    .end array-data
.end method

.method private static final mk_tokenSet_4()[J
    .locals 1

    const/4 v0, 0x5

    .line 2452
    new-array v0, v0, [J

    fill-array-data v0, :array_0

    return-object v0

    nop

    :array_0
    .array-data 8
        0x100002600L    # 2.122000597E-314
        0x0
        0x0
        0x0
        0x0
    .end array-data
.end method

.method private static final mk_tokenSet_5()[J
    .locals 1

    const/4 v0, 0x5

    .line 2457
    new-array v0, v0, [J

    fill-array-data v0, :array_0

    return-object v0

    nop

    :array_0
    .array-data 8
        0x10100002600L
        0x0
        0x0
        0x0
        0x0
    .end array-data
.end method

.method private static final mk_tokenSet_6()[J
    .locals 1

    const/4 v0, 0x5

    .line 2462
    new-array v0, v0, [J

    fill-array-data v0, :array_0

    return-object v0

    nop

    :array_0
    .array-data 8
        0x3ff099500002600L
        0x7fffffe87fffffeL
        0x0
        0x0
        0x0
    .end array-data
.end method

.method private static final mk_tokenSet_7()[J
    .locals 4

    const/16 v0, 0x8

    .line 2467
    new-array v0, v0, [J

    const/4 v1, 0x0

    const-wide v2, -0x400000008L

    .line 2468
    aput-wide v2, v0, v1

    const/4 v1, 0x1

    const-wide/32 v2, -0x10000001

    .line 2469
    aput-wide v2, v0, v1

    const/4 v1, 0x2

    :goto_0
    const/4 v2, 0x3

    if-gt v1, v2, :cond_0

    const-wide/16 v2, -0x1

    .line 2470
    aput-wide v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method private static final mk_tokenSet_8()[J
    .locals 4

    const/16 v0, 0x8

    .line 2475
    new-array v0, v0, [J

    const/4 v1, 0x0

    const-wide v2, -0x8000000008L

    .line 2476
    aput-wide v2, v0, v1

    const/4 v1, 0x1

    const-wide/32 v2, -0x10000001

    .line 2477
    aput-wide v2, v0, v1

    const/4 v1, 0x2

    :goto_0
    const/4 v2, 0x3

    if-gt v1, v2, :cond_0

    const-wide/16 v2, -0x1

    .line 2478
    aput-wide v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method private static final mk_tokenSet_9()[J
    .locals 1

    const/4 v0, 0x5

    .line 2483
    new-array v0, v0, [J

    fill-array-data v0, :array_0

    return-object v0

    nop

    :array_0
    .array-data 8
        0x3ff000000000000L
        0x7fffffe87fffffeL
        0x0
        0x0
        0x0
    .end array-data
.end method


# virtual methods
.method public final mACTION(Z)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/CharStreamException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    .line 164
    iget-object v0, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/4 v3, 0x1

    .line 172
    invoke-virtual {p0, v3}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v4

    const/16 v5, 0x23

    if-eq v4, v5, :cond_4

    const/16 v5, 0x24

    if-eq v4, v5, :cond_3

    .line 184
    sget-object v4, Lantlr/actions/python/ActionLexer;->_tokenSet_0:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v3}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v5

    invoke-virtual {v4, v5}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 185
    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->mSTUFF(Z)V

    goto :goto_2

    :cond_0
    if-lt v2, v3, :cond_2

    if-eqz p1, :cond_1

    const/4 p1, 0x4

    .line 195
    invoke-virtual {p0, p1}, Lantlr/actions/python/ActionLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    .line 196
    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v2

    iget-object v3, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-direct {v1, v2, v0, v3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {p1, v1}, Lantlr/Token;->setText(Ljava/lang/String;)V

    goto :goto_1

    :cond_1
    const/4 p1, 0x0

    .line 198
    :goto_1
    iput-object p1, p0, Lantlr/actions/python/ActionLexer;->_returnToken:Lantlr/Token;

    return-void

    .line 188
    :cond_2
    new-instance p1, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, v3}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v0

    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->getLine()I

    move-result v2

    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->getColumn()I

    move-result p0

    invoke-direct {p1, v0, v1, v2, p0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw p1

    .line 180
    :cond_3
    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->mTEXT_ITEM(Z)V

    goto :goto_2

    .line 175
    :cond_4
    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->mAST_ITEM(Z)V

    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0
.end method

.method protected final mARG(Z)V
    .locals 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/CharStreamException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    move-object/from16 v0, p0

    .line 1730
    iget-object v1, v0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v1}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v1

    const/4 v2, 0x1

    .line 1735
    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    const/16 v4, 0x22

    const/16 v5, 0xff

    const/4 v6, 0x2

    const/4 v7, 0x0

    const/4 v8, 0x3

    const/16 v9, 0x27

    if-eq v3, v9, :cond_2

    packed-switch v3, :pswitch_data_0

    .line 1749
    sget-object v3, Lantlr/actions/python/ActionLexer;->_tokenSet_18:Lantlr/collections/impl/BitSet;

    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v10

    invoke-virtual {v3, v10}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-virtual {v0, v6}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    if-lt v3, v8, :cond_0

    invoke-virtual {v0, v6}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    if-gt v3, v5, :cond_0

    invoke-virtual {v0, v8}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    if-lt v3, v8, :cond_0

    invoke-virtual {v0, v8}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    if-gt v3, v5, :cond_0

    .line 1750
    invoke-virtual {v0, v7}, Lantlr/actions/python/ActionLexer;->mTREE_ELEMENT(Z)V

    goto :goto_0

    .line 1752
    :cond_0
    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    if-ne v3, v4, :cond_1

    invoke-virtual {v0, v6}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    if-lt v3, v8, :cond_1

    invoke-virtual {v0, v6}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    if-gt v3, v5, :cond_1

    invoke-virtual {v0, v8}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    if-lt v3, v8, :cond_1

    invoke-virtual {v0, v8}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    if-gt v3, v5, :cond_1

    .line 1753
    invoke-virtual {v0, v7}, Lantlr/actions/python/ActionLexer;->mSTRING(Z)V

    goto :goto_0

    .line 1756
    :cond_1
    new-instance v1, Lantlr/NoViableAltForCharException;

    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getLine()I

    move-result v4

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getColumn()I

    move-result v0

    invoke-direct {v1, v2, v3, v4, v0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw v1

    .line 1745
    :pswitch_0
    invoke-virtual {v0, v7}, Lantlr/actions/python/ActionLexer;->mINT_OR_FLOAT(Z)V

    goto :goto_0

    .line 1738
    :cond_2
    invoke-virtual {v0, v7}, Lantlr/actions/python/ActionLexer;->mCHAR(Z)V

    .line 1763
    :goto_0
    sget-object v3, Lantlr/actions/python/ActionLexer;->_tokenSet_19:Lantlr/collections/impl/BitSet;

    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v10

    invoke-virtual {v3, v10}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v3

    if-eqz v3, :cond_b

    sget-object v3, Lantlr/actions/python/ActionLexer;->_tokenSet_20:Lantlr/collections/impl/BitSet;

    invoke-virtual {v0, v6}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v10

    invoke-virtual {v3, v10}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v3

    if-eqz v3, :cond_b

    invoke-virtual {v0, v8}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    if-lt v3, v8, :cond_b

    invoke-virtual {v0, v8}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    if-gt v3, v5, :cond_b

    .line 1765
    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    const/16 v10, 0x20

    const/16 v11, 0xd

    const/16 v12, 0xa

    const/16 v13, 0x9

    const/16 v14, 0x2b

    const/16 v15, 0x2a

    const/16 v5, 0x2f

    const/16 v6, 0x2d

    if-eq v3, v13, :cond_3

    if-eq v3, v12, :cond_3

    if-eq v3, v11, :cond_3

    if-eq v3, v10, :cond_3

    if-eq v3, v6, :cond_4

    if-eq v3, v5, :cond_4

    if-eq v3, v15, :cond_4

    if-eq v3, v14, :cond_4

    .line 1777
    new-instance v1, Lantlr/NoViableAltForCharException;

    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getLine()I

    move-result v4

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getColumn()I

    move-result v0

    invoke-direct {v1, v2, v3, v4, v0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw v1

    .line 1768
    :cond_3
    invoke-virtual {v0, v7}, Lantlr/actions/python/ActionLexer;->mWS(Z)V

    .line 1782
    :cond_4
    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    if-eq v3, v15, :cond_8

    if-eq v3, v14, :cond_7

    if-eq v3, v6, :cond_6

    if-ne v3, v5, :cond_5

    .line 1800
    invoke-virtual {v0, v5}, Lantlr/actions/python/ActionLexer;->match(C)V

    goto :goto_1

    .line 1805
    :cond_5
    new-instance v1, Lantlr/NoViableAltForCharException;

    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getLine()I

    move-result v4

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getColumn()I

    move-result v0

    invoke-direct {v1, v2, v3, v4, v0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw v1

    .line 1790
    :cond_6
    invoke-virtual {v0, v6}, Lantlr/actions/python/ActionLexer;->match(C)V

    goto :goto_1

    .line 1785
    :cond_7
    invoke-virtual {v0, v14}, Lantlr/actions/python/ActionLexer;->match(C)V

    goto :goto_1

    .line 1795
    :cond_8
    invoke-virtual {v0, v15}, Lantlr/actions/python/ActionLexer;->match(C)V

    .line 1810
    :goto_1
    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    if-eq v3, v13, :cond_9

    if-eq v3, v12, :cond_9

    if-eq v3, v11, :cond_9

    if-eq v3, v10, :cond_9

    const/16 v5, 0x5f

    if-eq v3, v5, :cond_a

    if-eq v3, v4, :cond_a

    const/16 v5, 0x23

    if-eq v3, v5, :cond_a

    if-eq v3, v9, :cond_a

    const/16 v5, 0x28

    if-eq v3, v5, :cond_a

    packed-switch v3, :pswitch_data_1

    packed-switch v3, :pswitch_data_2

    packed-switch v3, :pswitch_data_3

    .line 1838
    new-instance v1, Lantlr/NoViableAltForCharException;

    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getLine()I

    move-result v4

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getColumn()I

    move-result v0

    invoke-direct {v1, v2, v3, v4, v0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw v1

    .line 1813
    :cond_9
    invoke-virtual {v0, v7}, Lantlr/actions/python/ActionLexer;->mWS(Z)V

    .line 1842
    :cond_a
    :pswitch_1
    invoke-virtual {v0, v7}, Lantlr/actions/python/ActionLexer;->mARG(Z)V

    const/16 v5, 0xff

    const/4 v6, 0x2

    goto/16 :goto_0

    :cond_b
    if-eqz p1, :cond_c

    const/16 v2, 0x10

    .line 1851
    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->makeToken(I)Lantlr/Token;

    move-result-object v2

    .line 1852
    new-instance v3, Ljava/lang/String;

    iget-object v4, v0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v4}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v4

    iget-object v5, v0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v5}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v5

    sub-int/2addr v5, v1

    invoke-direct {v3, v4, v1, v5}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {v2, v3}, Lantlr/Token;->setText(Ljava/lang/String;)V

    goto :goto_2

    :cond_c
    const/4 v2, 0x0

    .line 1854
    :goto_2
    iput-object v2, v0, Lantlr/actions/python/ActionLexer;->_returnToken:Lantlr/Token;

    return-void

    :pswitch_data_0
    .packed-switch 0x30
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
    .packed-switch 0x30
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

.method protected final mAST_CONSTRUCTOR(Z)V
    .locals 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/CharStreamException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    move-object/from16 v0, p0

    .line 1006
    iget-object v1, v0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v1}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v1

    .line 1013
    iget-object v2, v0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    const/16 v3, 0x5b

    .line 1014
    invoke-virtual {v0, v3}, Lantlr/actions/python/ActionLexer;->match(C)V

    .line 1015
    iget-object v3, v0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3, v2}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    const/4 v2, 0x1

    .line 1017
    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    const/16 v4, 0x23

    const/16 v5, 0x22

    const/16 v6, 0x5f

    const/16 v7, 0x28

    const/4 v8, 0x0

    const/16 v9, 0x20

    const/16 v10, 0xd

    const/16 v11, 0xa

    const/16 v12, 0x9

    if-eq v3, v12, :cond_0

    if-eq v3, v11, :cond_0

    if-eq v3, v10, :cond_0

    if-eq v3, v9, :cond_0

    if-eq v3, v7, :cond_1

    if-eq v3, v6, :cond_1

    if-eq v3, v5, :cond_1

    if-eq v3, v4, :cond_1

    packed-switch v3, :pswitch_data_0

    packed-switch v3, :pswitch_data_1

    packed-switch v3, :pswitch_data_2

    .line 1047
    new-instance v1, Lantlr/NoViableAltForCharException;

    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getLine()I

    move-result v4

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getColumn()I

    move-result v0

    invoke-direct {v1, v2, v3, v4, v0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw v1

    .line 1020
    :cond_0
    iget-object v3, v0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    .line 1021
    invoke-virtual {v0, v8}, Lantlr/actions/python/ActionLexer;->mWS(Z)V

    .line 1022
    iget-object v13, v0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v13, v3}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    .line 1051
    :cond_1
    :pswitch_0
    iget-object v3, v0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    .line 1052
    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->mAST_CTOR_ELEMENT(Z)V

    .line 1053
    iget-object v13, v0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v13, v3}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    .line 1054
    iget-object v3, v0, Lantlr/actions/python/ActionLexer;->_returnToken:Lantlr/Token;

    .line 1056
    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v13

    const/16 v14, 0x5d

    const/16 v15, 0x2c

    if-eq v13, v12, :cond_2

    if-eq v13, v11, :cond_2

    if-eq v13, v10, :cond_2

    if-eq v13, v9, :cond_2

    if-eq v13, v15, :cond_3

    if-eq v13, v14, :cond_3

    .line 1070
    new-instance v1, Lantlr/NoViableAltForCharException;

    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getLine()I

    move-result v4

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getColumn()I

    move-result v0

    invoke-direct {v1, v2, v3, v4, v0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw v1

    .line 1059
    :cond_2
    iget-object v13, v0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v13}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v13

    .line 1060
    invoke-virtual {v0, v8}, Lantlr/actions/python/ActionLexer;->mWS(Z)V

    .line 1061
    iget-object v14, v0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v14, v13}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    .line 1075
    :cond_3
    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v13

    if-ne v13, v15, :cond_7

    sget-object v13, Lantlr/actions/python/ActionLexer;->_tokenSet_10:Lantlr/collections/impl/BitSet;

    const/4 v14, 0x2

    invoke-virtual {v0, v14}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v14

    invoke-virtual {v13, v14}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v13

    if-eqz v13, :cond_7

    const/4 v13, 0x3

    invoke-virtual {v0, v13}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v14

    if-lt v14, v13, :cond_7

    invoke-virtual {v0, v13}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v13

    const/16 v14, 0xff

    if-gt v13, v14, :cond_7

    .line 1076
    iget-object v13, v0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v13}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v13

    .line 1077
    invoke-virtual {v0, v15}, Lantlr/actions/python/ActionLexer;->match(C)V

    .line 1078
    iget-object v14, v0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v14, v13}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    .line 1080
    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v13

    if-eq v13, v12, :cond_4

    if-eq v13, v11, :cond_4

    if-eq v13, v10, :cond_4

    if-eq v13, v9, :cond_4

    if-eq v13, v7, :cond_5

    if-eq v13, v6, :cond_5

    if-eq v13, v5, :cond_5

    if-eq v13, v4, :cond_5

    packed-switch v13, :pswitch_data_3

    packed-switch v13, :pswitch_data_4

    packed-switch v13, :pswitch_data_5

    .line 1110
    new-instance v1, Lantlr/NoViableAltForCharException;

    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getLine()I

    move-result v4

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getColumn()I

    move-result v0

    invoke-direct {v1, v2, v3, v4, v0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw v1

    .line 1083
    :cond_4
    iget-object v13, v0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v13}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v13

    .line 1084
    invoke-virtual {v0, v8}, Lantlr/actions/python/ActionLexer;->mWS(Z)V

    .line 1085
    iget-object v14, v0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v14, v13}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    .line 1114
    :cond_5
    :pswitch_1
    iget-object v13, v0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v13}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v13

    .line 1115
    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->mAST_CTOR_ELEMENT(Z)V

    .line 1116
    iget-object v14, v0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v14, v13}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    .line 1117
    iget-object v13, v0, Lantlr/actions/python/ActionLexer;->_returnToken:Lantlr/Token;

    .line 1119
    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v14

    if-eq v14, v12, :cond_6

    if-eq v14, v11, :cond_6

    if-eq v14, v10, :cond_6

    if-eq v14, v9, :cond_6

    if-eq v14, v15, :cond_9

    const/16 v4, 0x5d

    if-eq v14, v4, :cond_9

    .line 1133
    new-instance v1, Lantlr/NoViableAltForCharException;

    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getLine()I

    move-result v4

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getColumn()I

    move-result v0

    invoke-direct {v1, v2, v3, v4, v0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw v1

    .line 1122
    :cond_6
    iget-object v4, v0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v4}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v4

    .line 1123
    invoke-virtual {v0, v8}, Lantlr/actions/python/ActionLexer;->mWS(Z)V

    .line 1124
    iget-object v14, v0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v14, v4}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    goto :goto_0

    .line 1138
    :cond_7
    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v4

    if-eq v4, v15, :cond_8

    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v4

    const/16 v13, 0x5d

    if-eq v4, v13, :cond_8

    .line 1141
    new-instance v1, Lantlr/NoViableAltForCharException;

    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getLine()I

    move-result v4

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getColumn()I

    move-result v0

    invoke-direct {v1, v2, v3, v4, v0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw v1

    :cond_8
    const/4 v13, 0x0

    .line 1146
    :cond_9
    :goto_0
    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v4

    if-eq v4, v15, :cond_b

    const/16 v14, 0x5d

    if-ne v4, v14, :cond_a

    const/4 v4, 0x0

    goto/16 :goto_1

    .line 1218
    :cond_a
    new-instance v1, Lantlr/NoViableAltForCharException;

    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getLine()I

    move-result v4

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getColumn()I

    move-result v0

    invoke-direct {v1, v2, v3, v4, v0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw v1

    .line 1149
    :cond_b
    iget-object v4, v0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v4}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v4

    .line 1150
    invoke-virtual {v0, v15}, Lantlr/actions/python/ActionLexer;->match(C)V

    .line 1151
    iget-object v14, v0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v14, v4}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    .line 1153
    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v4

    if-eq v4, v12, :cond_c

    if-eq v4, v11, :cond_c

    if-eq v4, v10, :cond_c

    if-eq v4, v9, :cond_c

    if-eq v4, v7, :cond_d

    if-eq v4, v6, :cond_d

    if-eq v4, v5, :cond_d

    const/16 v5, 0x23

    if-eq v4, v5, :cond_d

    packed-switch v4, :pswitch_data_6

    packed-switch v4, :pswitch_data_7

    packed-switch v4, :pswitch_data_8

    .line 1183
    new-instance v1, Lantlr/NoViableAltForCharException;

    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getLine()I

    move-result v4

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getColumn()I

    move-result v0

    invoke-direct {v1, v2, v3, v4, v0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw v1

    .line 1156
    :cond_c
    iget-object v4, v0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v4}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v4

    .line 1157
    invoke-virtual {v0, v8}, Lantlr/actions/python/ActionLexer;->mWS(Z)V

    .line 1158
    iget-object v5, v0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v5, v4}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    .line 1187
    :cond_d
    :pswitch_2
    iget-object v4, v0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v4}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v4

    .line 1188
    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->mAST_CTOR_ELEMENT(Z)V

    .line 1189
    iget-object v5, v0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v5, v4}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    .line 1190
    iget-object v4, v0, Lantlr/actions/python/ActionLexer;->_returnToken:Lantlr/Token;

    .line 1192
    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v5

    if-eq v5, v12, :cond_e

    if-eq v5, v11, :cond_e

    if-eq v5, v10, :cond_e

    if-eq v5, v9, :cond_e

    const/16 v14, 0x5d

    if-eq v5, v14, :cond_f

    .line 1206
    new-instance v1, Lantlr/NoViableAltForCharException;

    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getLine()I

    move-result v4

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getColumn()I

    move-result v0

    invoke-direct {v1, v2, v3, v4, v0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw v1

    .line 1195
    :cond_e
    iget-object v2, v0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    .line 1196
    invoke-virtual {v0, v8}, Lantlr/actions/python/ActionLexer;->mWS(Z)V

    .line 1197
    iget-object v5, v0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v5, v2}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    .line 1222
    :cond_f
    :goto_1
    iget-object v2, v0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    const/16 v14, 0x5d

    .line 1223
    invoke-virtual {v0, v14}, Lantlr/actions/python/ActionLexer;->match(C)V

    .line 1224
    iget-object v5, v0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v5, v2}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    .line 1226
    invoke-virtual {v3}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v2

    .line 1227
    const-string v3, ","

    if-eqz v13, :cond_10

    .line 1228
    new-instance v5, Ljava/lang/StringBuffer;

    invoke-direct {v5}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v13}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    :cond_10
    if-eqz v4, :cond_11

    .line 1231
    new-instance v5, Ljava/lang/StringBuffer;

    invoke-direct {v5}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v4}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1233
    :cond_11
    iget-object v3, v0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3, v1}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    iget-object v3, v0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    iget-object v4, v0, Lantlr/actions/python/ActionLexer;->generator:Lantlr/CodeGenerator;

    const/4 v5, 0x0

    invoke-virtual {v4, v5, v2}, Lantlr/CodeGenerator;->getASTCreateString(Lantlr/GrammarAtom;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Lantlr/ANTLRStringBuffer;->append(Ljava/lang/String;)V

    if-eqz p1, :cond_12

    .line 1236
    invoke-virtual {v0, v11}, Lantlr/actions/python/ActionLexer;->makeToken(I)Lantlr/Token;

    move-result-object v14

    .line 1237
    new-instance v2, Ljava/lang/String;

    iget-object v3, v0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v3

    iget-object v4, v0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v4}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v4

    sub-int/2addr v4, v1

    invoke-direct {v2, v3, v1, v4}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {v14, v2}, Lantlr/Token;->setText(Ljava/lang/String;)V

    goto :goto_2

    :cond_12
    move-object v14, v5

    .line 1239
    :goto_2
    iput-object v14, v0, Lantlr/actions/python/ActionLexer;->_returnToken:Lantlr/Token;

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x30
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
        :pswitch_0
    .end packed-switch

    :pswitch_data_2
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

    :pswitch_data_3
    .packed-switch 0x30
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

    :pswitch_data_4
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
        :pswitch_1
    .end packed-switch

    :pswitch_data_5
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

    :pswitch_data_6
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

    :pswitch_data_7
    .packed-switch 0x41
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
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
    .end packed-switch

    :pswitch_data_8
    .packed-switch 0x61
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
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
    .end packed-switch
.end method

.method protected final mAST_CTOR_ELEMENT(Z)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/CharStreamException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    .line 1679
    iget-object v0, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/4 v1, 0x1

    .line 1683
    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    const/16 v3, 0x22

    const/4 v4, 0x0

    const/16 v5, 0xff

    const/4 v6, 0x2

    const/4 v7, 0x3

    if-ne v2, v3, :cond_0

    invoke-virtual {p0, v6}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    if-lt v2, v7, :cond_0

    invoke-virtual {p0, v6}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    if-gt v2, v5, :cond_0

    invoke-virtual {p0, v7}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    if-lt v2, v7, :cond_0

    invoke-virtual {p0, v7}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    if-gt v2, v5, :cond_0

    .line 1684
    invoke-virtual {p0, v4}, Lantlr/actions/python/ActionLexer;->mSTRING(Z)V

    goto :goto_0

    .line 1686
    :cond_0
    sget-object v2, Lantlr/actions/python/ActionLexer;->_tokenSet_18:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    invoke-virtual {v2, v3}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {p0, v6}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    if-lt v2, v7, :cond_1

    invoke-virtual {p0, v6}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    if-gt v2, v5, :cond_1

    .line 1687
    invoke-virtual {p0, v4}, Lantlr/actions/python/ActionLexer;->mTREE_ELEMENT(Z)V

    goto :goto_0

    .line 1689
    :cond_1
    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    const/16 v3, 0x30

    if-lt v2, v3, :cond_3

    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    const/16 v3, 0x39

    if-gt v2, v3, :cond_3

    .line 1690
    invoke-virtual {p0, v4}, Lantlr/actions/python/ActionLexer;->mINT(Z)V

    :goto_0
    if-eqz p1, :cond_2

    const/16 p1, 0xb

    .line 1697
    invoke-virtual {p0, p1}, Lantlr/actions/python/ActionLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    .line 1698
    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v2

    iget-object v3, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-direct {v1, v2, v0, v3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {p1, v1}, Lantlr/Token;->setText(Ljava/lang/String;)V

    goto :goto_1

    :cond_2
    const/4 p1, 0x0

    .line 1700
    :goto_1
    iput-object p1, p0, Lantlr/actions/python/ActionLexer;->_returnToken:Lantlr/Token;

    return-void

    .line 1693
    :cond_3
    new-instance p1, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v0

    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->getLine()I

    move-result v2

    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->getColumn()I

    move-result p0

    invoke-direct {p1, v0, v1, v2, p0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw p1
.end method

.method protected final mAST_ITEM(Z)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/CharStreamException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    .line 258
    iget-object v0, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/4 v1, 0x1

    .line 265
    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    const/4 v3, 0x2

    const/16 v4, 0x23

    if-ne v2, v4, :cond_0

    invoke-virtual {p0, v3}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    const/16 v5, 0x28

    if-ne v2, v5, :cond_0

    .line 266
    iget-object v2, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    .line 267
    invoke-virtual {p0, v4}, Lantlr/actions/python/ActionLexer;->match(C)V

    .line 268
    iget-object v3, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3, v2}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    .line 269
    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->mTREE(Z)V

    .line 270
    iget-object v1, p0, Lantlr/actions/python/ActionLexer;->_returnToken:Lantlr/Token;

    goto/16 :goto_0

    .line 272
    :cond_0
    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    const/16 v5, 0x3d

    const/4 v6, 0x0

    if-ne v2, v4, :cond_3

    sget-object v2, Lantlr/actions/python/ActionLexer;->_tokenSet_3:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v3}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v7

    invoke-virtual {v2, v7}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 273
    iget-object v2, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    .line 274
    invoke-virtual {p0, v4}, Lantlr/actions/python/ActionLexer;->match(C)V

    .line 275
    iget-object v3, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3, v2}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    .line 276
    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->mID(Z)V

    .line 277
    iget-object v2, p0, Lantlr/actions/python/ActionLexer;->_returnToken:Lantlr/Token;

    .line 279
    invoke-virtual {v2}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v2

    .line 280
    iget-object v3, p0, Lantlr/actions/python/ActionLexer;->generator:Lantlr/CodeGenerator;

    iget-object v4, p0, Lantlr/actions/python/ActionLexer;->transInfo:Lantlr/ActionTransInfo;

    invoke-virtual {v3, v2, v4}, Lantlr/CodeGenerator;->mapTreeId(Ljava/lang/String;Lantlr/ActionTransInfo;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 282
    iget-object v3, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3, v0}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    iget-object v3, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3, v2}, Lantlr/ANTLRStringBuffer;->append(Ljava/lang/String;)V

    .line 286
    :cond_1
    sget-object v2, Lantlr/actions/python/ActionLexer;->_tokenSet_4:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    invoke-virtual {v2, v3}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 287
    invoke-virtual {p0, v6}, Lantlr/actions/python/ActionLexer;->mWS(Z)V

    .line 294
    :cond_2
    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v1

    if-ne v1, v5, :cond_7

    .line 295
    invoke-virtual {p0, v6}, Lantlr/actions/python/ActionLexer;->mVAR_ASSIGN(Z)V

    goto/16 :goto_0

    .line 302
    :cond_3
    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    if-ne v2, v4, :cond_4

    invoke-virtual {p0, v3}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    const/16 v7, 0x5b

    if-ne v2, v7, :cond_4

    .line 303
    iget-object v2, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    .line 304
    invoke-virtual {p0, v4}, Lantlr/actions/python/ActionLexer;->match(C)V

    .line 305
    iget-object v3, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3, v2}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    .line 306
    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->mAST_CONSTRUCTOR(Z)V

    .line 307
    iget-object v1, p0, Lantlr/actions/python/ActionLexer;->_returnToken:Lantlr/Token;

    goto :goto_0

    .line 309
    :cond_4
    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    if-ne v2, v4, :cond_9

    invoke-virtual {p0, v3}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    if-ne v2, v4, :cond_9

    .line 310
    const-string v2, "##"

    invoke-virtual {p0, v2}, Lantlr/actions/python/ActionLexer;->match(Ljava/lang/String;)V

    .line 312
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    iget-object v3, p0, Lantlr/actions/python/ActionLexer;->currentRule:Lantlr/RuleBlock;

    invoke-virtual {v3}, Lantlr/RuleBlock;->getRuleName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    const-string v3, "_AST"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3, v0}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    iget-object v3, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3, v2}, Lantlr/ANTLRStringBuffer;->append(Ljava/lang/String;)V

    .line 313
    iget-object v3, p0, Lantlr/actions/python/ActionLexer;->transInfo:Lantlr/ActionTransInfo;

    if-eqz v3, :cond_5

    .line 314
    iput-object v2, v3, Lantlr/ActionTransInfo;->refRuleRoot:Ljava/lang/String;

    .line 318
    :cond_5
    sget-object v2, Lantlr/actions/python/ActionLexer;->_tokenSet_4:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    invoke-virtual {v2, v3}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 319
    invoke-virtual {p0, v6}, Lantlr/actions/python/ActionLexer;->mWS(Z)V

    .line 326
    :cond_6
    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v1

    if-ne v1, v5, :cond_7

    .line 327
    invoke-virtual {p0, v6}, Lantlr/actions/python/ActionLexer;->mVAR_ASSIGN(Z)V

    :cond_7
    :goto_0
    if-eqz p1, :cond_8

    const/4 p1, 0x6

    .line 339
    invoke-virtual {p0, p1}, Lantlr/actions/python/ActionLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    .line 340
    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v2

    iget-object v3, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-direct {v1, v2, v0, v3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {p1, v1}, Lantlr/Token;->setText(Ljava/lang/String;)V

    goto :goto_1

    :cond_8
    const/4 p1, 0x0

    .line 342
    :goto_1
    iput-object p1, p0, Lantlr/actions/python/ActionLexer;->_returnToken:Lantlr/Token;

    return-void

    .line 335
    :cond_9
    new-instance p1, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v0

    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->getLine()I

    move-result v2

    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->getColumn()I

    move-result p0

    invoke-direct {p1, v0, v1, v2, p0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw p1
.end method

.method protected final mCHAR(Z)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/CharStreamException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    .line 664
    iget-object v0, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/16 v1, 0x27

    .line 668
    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->match(C)V

    const/4 v2, 0x1

    .line 670
    invoke-virtual {p0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    const/16 v4, 0x5c

    if-ne v3, v4, :cond_0

    const/4 v2, 0x0

    .line 671
    invoke-virtual {p0, v2}, Lantlr/actions/python/ActionLexer;->mESC(Z)V

    goto :goto_0

    .line 673
    :cond_0
    sget-object v3, Lantlr/actions/python/ActionLexer;->_tokenSet_8:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v4

    invoke-virtual {v3, v4}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 674
    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->matchNot(C)V

    .line 681
    :goto_0
    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->match(C)V

    if-eqz p1, :cond_1

    const/16 p1, 0x17

    .line 683
    invoke-virtual {p0, p1}, Lantlr/actions/python/ActionLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    .line 684
    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v2

    iget-object v3, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-direct {v1, v2, v0, v3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {p1, v1}, Lantlr/Token;->setText(Ljava/lang/String;)V

    goto :goto_1

    :cond_1
    const/4 p1, 0x0

    .line 686
    :goto_1
    iput-object p1, p0, Lantlr/actions/python/ActionLexer;->_returnToken:Lantlr/Token;

    return-void

    .line 677
    :cond_2
    new-instance p1, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v0

    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->getLine()I

    move-result v2

    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->getColumn()I

    move-result p0

    invoke-direct {p1, v0, v1, v2, p0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw p1
.end method

.method protected final mCOMMENT(Z)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/CharStreamException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    .line 609
    iget-object v0, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/4 v1, 0x1

    .line 614
    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x2

    const/16 v5, 0x2f

    if-ne v2, v5, :cond_0

    invoke-virtual {p0, v4}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    if-ne v2, v5, :cond_0

    .line 615
    invoke-virtual {p0, v3}, Lantlr/actions/python/ActionLexer;->mSL_COMMENT(Z)V

    goto :goto_0

    .line 617
    :cond_0
    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    if-ne v2, v5, :cond_2

    invoke-virtual {p0, v4}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    const/16 v4, 0x2a

    if-ne v2, v4, :cond_2

    .line 618
    invoke-virtual {p0, v3}, Lantlr/actions/python/ActionLexer;->mML_COMMENT(Z)V

    :goto_0
    if-eqz p1, :cond_1

    const/16 p1, 0x13

    .line 628
    invoke-virtual {p0, p1}, Lantlr/actions/python/ActionLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    .line 629
    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v2

    iget-object v3, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-direct {v1, v2, v0, v3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {p1, v1}, Lantlr/Token;->setText(Ljava/lang/String;)V

    goto :goto_1

    :cond_1
    const/4 p1, 0x0

    .line 631
    :goto_1
    iput-object p1, p0, Lantlr/actions/python/ActionLexer;->_returnToken:Lantlr/Token;

    return-void

    .line 621
    :cond_2
    new-instance p1, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v0

    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->getLine()I

    move-result v2

    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->getColumn()I

    move-result p0

    invoke-direct {p1, v0, v1, v2, p0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw p1
.end method

.method protected final mDIGIT(Z)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/CharStreamException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    .line 2412
    iget-object v0, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/16 v1, 0x30

    const/16 v2, 0x39

    .line 2416
    invoke-virtual {p0, v1, v2}, Lantlr/actions/python/ActionLexer;->matchRange(CC)V

    if-eqz p1, :cond_0

    const/16 p1, 0x1a

    .line 2418
    invoke-virtual {p0, p1}, Lantlr/actions/python/ActionLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    .line 2419
    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v2

    iget-object v3, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-direct {v1, v2, v0, v3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {p1, v1}, Lantlr/Token;->setText(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 2421
    :goto_0
    iput-object p1, p0, Lantlr/actions/python/ActionLexer;->_returnToken:Lantlr/Token;

    return-void
.end method

.method protected final mESC(Z)V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/CharStreamException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    .line 2304
    iget-object v0, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/16 v1, 0x5c

    .line 2308
    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->match(C)V

    const/4 v2, 0x1

    .line 2310
    invoke-virtual {p0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    const/16 v4, 0x22

    if-eq v3, v4, :cond_d

    const/16 v4, 0x27

    if-eq v3, v4, :cond_c

    if-eq v3, v1, :cond_b

    const/16 v1, 0x62

    if-eq v3, v1, :cond_a

    const/16 v1, 0x66

    if-eq v3, v1, :cond_9

    const/16 v1, 0x6e

    if-eq v3, v1, :cond_8

    const/16 v1, 0x72

    if-eq v3, v1, :cond_7

    const/16 v1, 0x74

    if-eq v3, v1, :cond_6

    const/4 v1, 0x0

    const/16 v4, 0x39

    const/16 v5, 0x30

    const/4 v6, 0x2

    const/16 v7, 0xff

    const/4 v8, 0x3

    packed-switch v3, :pswitch_data_0

    .line 2400
    new-instance p1, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v0

    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->getLine()I

    move-result v2

    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->getColumn()I

    move-result p0

    invoke-direct {p1, v0, v1, v2, p0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw p1

    :pswitch_0
    const/16 v3, 0x34

    const/16 v9, 0x37

    .line 2383
    invoke-virtual {p0, v3, v9}, Lantlr/actions/python/ActionLexer;->matchRange(CC)V

    .line 2386
    invoke-virtual {p0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    if-lt v3, v5, :cond_0

    invoke-virtual {p0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    if-gt v3, v4, :cond_0

    invoke-virtual {p0, v6}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    if-lt v3, v8, :cond_0

    invoke-virtual {p0, v6}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    if-gt v3, v7, :cond_0

    .line 2387
    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->mDIGIT(Z)V

    goto/16 :goto_0

    .line 2389
    :cond_0
    invoke-virtual {p0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v1

    if-lt v1, v8, :cond_1

    invoke-virtual {p0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v1

    if-le v1, v7, :cond_e

    .line 2392
    :cond_1
    new-instance p1, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v0

    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->getLine()I

    move-result v2

    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->getColumn()I

    move-result p0

    invoke-direct {p1, v0, v1, v2, p0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw p1

    :pswitch_1
    const/16 v3, 0x33

    .line 2354
    invoke-virtual {p0, v5, v3}, Lantlr/actions/python/ActionLexer;->matchRange(CC)V

    .line 2357
    invoke-virtual {p0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    if-lt v3, v5, :cond_4

    invoke-virtual {p0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    if-gt v3, v4, :cond_4

    invoke-virtual {p0, v6}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    if-lt v3, v8, :cond_4

    invoke-virtual {p0, v6}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    if-gt v3, v7, :cond_4

    .line 2358
    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->mDIGIT(Z)V

    .line 2360
    invoke-virtual {p0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    if-lt v3, v5, :cond_2

    invoke-virtual {p0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    if-gt v3, v4, :cond_2

    invoke-virtual {p0, v6}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    if-lt v3, v8, :cond_2

    invoke-virtual {p0, v6}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    if-gt v3, v7, :cond_2

    .line 2361
    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->mDIGIT(Z)V

    goto :goto_0

    .line 2363
    :cond_2
    invoke-virtual {p0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v1

    if-lt v1, v8, :cond_3

    invoke-virtual {p0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v1

    if-le v1, v7, :cond_e

    .line 2366
    :cond_3
    new-instance p1, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v0

    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->getLine()I

    move-result v2

    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->getColumn()I

    move-result p0

    invoke-direct {p1, v0, v1, v2, p0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw p1

    .line 2371
    :cond_4
    invoke-virtual {p0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v1

    if-lt v1, v8, :cond_5

    invoke-virtual {p0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v1

    if-le v1, v7, :cond_e

    .line 2374
    :cond_5
    new-instance p1, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v0

    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->getLine()I

    move-result v2

    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->getColumn()I

    move-result p0

    invoke-direct {p1, v0, v1, v2, p0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw p1

    .line 2323
    :cond_6
    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->match(C)V

    goto :goto_0

    .line 2318
    :cond_7
    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->match(C)V

    goto :goto_0

    .line 2313
    :cond_8
    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->match(C)V

    goto :goto_0

    .line 2333
    :cond_9
    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->match(C)V

    goto :goto_0

    .line 2328
    :cond_a
    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->match(C)V

    goto :goto_0

    .line 2348
    :cond_b
    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->match(C)V

    goto :goto_0

    .line 2343
    :cond_c
    invoke-virtual {p0, v4}, Lantlr/actions/python/ActionLexer;->match(C)V

    goto :goto_0

    .line 2338
    :cond_d
    invoke-virtual {p0, v4}, Lantlr/actions/python/ActionLexer;->match(C)V

    :cond_e
    :goto_0
    if-eqz p1, :cond_f

    const/16 p1, 0x19

    .line 2405
    invoke-virtual {p0, p1}, Lantlr/actions/python/ActionLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    .line 2406
    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v2

    iget-object v3, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-direct {v1, v2, v0, v3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {p1, v1}, Lantlr/Token;->setText(Ljava/lang/String;)V

    goto :goto_1

    :cond_f
    const/4 p1, 0x0

    .line 2408
    :goto_1
    iput-object p1, p0, Lantlr/actions/python/ActionLexer;->_returnToken:Lantlr/Token;

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x30
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method protected final mID(Z)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/CharStreamException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    .line 844
    iget-object v0, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/4 v1, 0x1

    .line 849
    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    const/16 v3, 0x7a

    const/16 v4, 0x61

    const/16 v5, 0x5a

    const/16 v6, 0x41

    const/16 v7, 0x5f

    packed-switch v2, :pswitch_data_0

    .line 879
    :pswitch_0
    new-instance p1, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v0

    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->getLine()I

    move-result v2

    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->getColumn()I

    move-result p0

    invoke-direct {p1, v0, v1, v2, p0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw p1

    .line 858
    :pswitch_1
    invoke-virtual {p0, v4, v3}, Lantlr/actions/python/ActionLexer;->matchRange(CC)V

    goto :goto_0

    .line 874
    :pswitch_2
    invoke-virtual {p0, v7}, Lantlr/actions/python/ActionLexer;->match(C)V

    goto :goto_0

    .line 869
    :pswitch_3
    invoke-virtual {p0, v6, v5}, Lantlr/actions/python/ActionLexer;->matchRange(CC)V

    .line 886
    :goto_0
    sget-object v2, Lantlr/actions/python/ActionLexer;->_tokenSet_9:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v8

    invoke-virtual {v2, v8}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 888
    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    if-eq v2, v7, :cond_0

    packed-switch v2, :pswitch_data_1

    packed-switch v2, :pswitch_data_2

    packed-switch v2, :pswitch_data_3

    .line 925
    new-instance p1, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v0

    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->getLine()I

    move-result v2

    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->getColumn()I

    move-result p0

    invoke-direct {p1, v0, v1, v2, p0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw p1

    .line 897
    :pswitch_4
    invoke-virtual {p0, v4, v3}, Lantlr/actions/python/ActionLexer;->matchRange(CC)V

    goto :goto_0

    .line 908
    :pswitch_5
    invoke-virtual {p0, v6, v5}, Lantlr/actions/python/ActionLexer;->matchRange(CC)V

    goto :goto_0

    :pswitch_6
    const/16 v2, 0x30

    const/16 v8, 0x39

    .line 915
    invoke-virtual {p0, v2, v8}, Lantlr/actions/python/ActionLexer;->matchRange(CC)V

    goto :goto_0

    .line 920
    :cond_0
    invoke-virtual {p0, v7}, Lantlr/actions/python/ActionLexer;->match(C)V

    goto :goto_0

    :cond_1
    if-eqz p1, :cond_2

    const/16 p1, 0x11

    .line 937
    invoke-virtual {p0, p1}, Lantlr/actions/python/ActionLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    .line 938
    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v2

    iget-object v3, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-direct {v1, v2, v0, v3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {p1, v1}, Lantlr/Token;->setText(Ljava/lang/String;)V

    goto :goto_1

    :cond_2
    const/4 p1, 0x0

    .line 940
    :goto_1
    iput-object p1, p0, Lantlr/actions/python/ActionLexer;->_returnToken:Lantlr/Token;

    return-void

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

.method protected final mID_ELEMENT(Z)Z
    .locals 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/CharStreamException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    move-object/from16 v0, p0

    .line 1400
    iget-object v1, v0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v1}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v1

    const/4 v2, 0x1

    .line 1405
    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->mID(Z)V

    .line 1406
    iget-object v3, v0, Lantlr/actions/python/ActionLexer;->_returnToken:Lantlr/Token;

    .line 1408
    sget-object v4, Lantlr/actions/python/ActionLexer;->_tokenSet_4:Lantlr/collections/impl/BitSet;

    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v5

    invoke-virtual {v4, v5}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v5

    const/4 v6, 0x2

    const/4 v7, 0x0

    if-eqz v5, :cond_0

    sget-object v5, Lantlr/actions/python/ActionLexer;->_tokenSet_13:Lantlr/collections/impl/BitSet;

    invoke-virtual {v0, v6}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v8

    invoke-virtual {v5, v8}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 1409
    iget-object v5, v0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v5}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v5

    .line 1410
    invoke-virtual {v0, v7}, Lantlr/actions/python/ActionLexer;->mWS(Z)V

    .line 1411
    iget-object v8, v0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v8, v5}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    goto :goto_0

    .line 1413
    :cond_0
    sget-object v5, Lantlr/actions/python/ActionLexer;->_tokenSet_13:Lantlr/collections/impl/BitSet;

    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v8

    invoke-virtual {v5, v8}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v5

    if-eqz v5, :cond_16

    .line 1421
    :goto_0
    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v5

    const/16 v8, 0x3d

    const/16 v9, 0x20

    const/16 v10, 0xd

    const/16 v11, 0xa

    const/16 v12, 0x9

    if-eq v5, v12, :cond_10

    if-eq v5, v11, :cond_10

    if-eq v5, v10, :cond_10

    if-eq v5, v9, :cond_10

    if-eq v5, v8, :cond_10

    const/16 v8, 0x5f

    const/16 v13, 0x28

    const/16 v14, 0x5d

    const/16 v15, 0x5b

    if-eq v5, v15, :cond_9

    if-eq v5, v14, :cond_10

    packed-switch v5, :pswitch_data_0

    .line 1663
    new-instance v1, Lantlr/NoViableAltForCharException;

    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getLine()I

    move-result v4

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getColumn()I

    move-result v0

    invoke-direct {v1, v2, v3, v4, v0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw v1

    :pswitch_0
    const/16 v2, 0x2e

    .line 1618
    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->match(C)V

    .line 1619
    invoke-virtual {v0, v7}, Lantlr/actions/python/ActionLexer;->mID_ELEMENT(Z)Z

    goto/16 :goto_4

    .line 1424
    :pswitch_1
    invoke-virtual {v0, v13}, Lantlr/actions/python/ActionLexer;->match(C)V

    .line 1426
    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    invoke-virtual {v4, v3}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v3

    const/16 v4, 0xff

    const/4 v5, 0x3

    if-eqz v3, :cond_1

    sget-object v3, Lantlr/actions/python/ActionLexer;->_tokenSet_14:Lantlr/collections/impl/BitSet;

    invoke-virtual {v0, v6}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v14

    invoke-virtual {v3, v14}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-virtual {v0, v5}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    if-lt v3, v5, :cond_1

    invoke-virtual {v0, v5}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    if-gt v3, v4, :cond_1

    .line 1427
    iget-object v3, v0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    .line 1428
    invoke-virtual {v0, v7}, Lantlr/actions/python/ActionLexer;->mWS(Z)V

    .line 1429
    iget-object v4, v0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v4, v3}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    goto :goto_1

    .line 1431
    :cond_1
    sget-object v3, Lantlr/actions/python/ActionLexer;->_tokenSet_14:Lantlr/collections/impl/BitSet;

    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v14

    invoke-virtual {v3, v14}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v3

    if-eqz v3, :cond_8

    invoke-virtual {v0, v6}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    if-lt v3, v5, :cond_8

    invoke-virtual {v0, v6}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    if-gt v3, v4, :cond_8

    .line 1439
    :goto_1
    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    if-eq v3, v12, :cond_5

    if-eq v3, v11, :cond_5

    if-eq v3, v10, :cond_5

    if-eq v3, v9, :cond_5

    if-eq v3, v8, :cond_2

    const/16 v4, 0x22

    if-eq v3, v4, :cond_2

    const/16 v4, 0x23

    if-eq v3, v4, :cond_2

    packed-switch v3, :pswitch_data_1

    packed-switch v3, :pswitch_data_2

    packed-switch v3, :pswitch_data_3

    packed-switch v3, :pswitch_data_4

    .line 1516
    new-instance v1, Lantlr/NoViableAltForCharException;

    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getLine()I

    move-result v4

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getColumn()I

    move-result v0

    invoke-direct {v1, v2, v3, v4, v0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw v1

    .line 1458
    :cond_2
    :pswitch_2
    invoke-virtual {v0, v7}, Lantlr/actions/python/ActionLexer;->mARG(Z)V

    .line 1462
    :goto_2
    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    const/16 v4, 0x2c

    if-ne v3, v4, :cond_5

    .line 1463
    invoke-virtual {v0, v4}, Lantlr/actions/python/ActionLexer;->match(C)V

    .line 1465
    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    if-eq v3, v12, :cond_3

    if-eq v3, v11, :cond_3

    if-eq v3, v10, :cond_3

    if-eq v3, v9, :cond_3

    if-eq v3, v8, :cond_4

    const/16 v4, 0x22

    if-eq v3, v4, :cond_4

    const/16 v4, 0x23

    if-eq v3, v4, :cond_4

    const/16 v4, 0x27

    if-eq v3, v4, :cond_4

    if-eq v3, v13, :cond_4

    packed-switch v3, :pswitch_data_5

    packed-switch v3, :pswitch_data_6

    packed-switch v3, :pswitch_data_7

    .line 1495
    new-instance v1, Lantlr/NoViableAltForCharException;

    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getLine()I

    move-result v4

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getColumn()I

    move-result v0

    invoke-direct {v1, v2, v3, v4, v0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw v1

    .line 1468
    :cond_3
    iget-object v3, v0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    .line 1469
    invoke-virtual {v0, v7}, Lantlr/actions/python/ActionLexer;->mWS(Z)V

    .line 1470
    iget-object v4, v0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v4, v3}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    .line 1499
    :cond_4
    :pswitch_3
    invoke-virtual {v0, v7}, Lantlr/actions/python/ActionLexer;->mARG(Z)V

    goto :goto_2

    .line 1521
    :cond_5
    :pswitch_4
    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    const/16 v4, 0x29

    if-eq v3, v12, :cond_6

    if-eq v3, v11, :cond_6

    if-eq v3, v10, :cond_6

    if-eq v3, v9, :cond_6

    if-eq v3, v4, :cond_7

    .line 1535
    new-instance v1, Lantlr/NoViableAltForCharException;

    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getLine()I

    move-result v4

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getColumn()I

    move-result v0

    invoke-direct {v1, v2, v3, v4, v0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw v1

    .line 1524
    :cond_6
    iget-object v2, v0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    .line 1525
    invoke-virtual {v0, v7}, Lantlr/actions/python/ActionLexer;->mWS(Z)V

    .line 1526
    iget-object v3, v0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3, v2}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    .line 1539
    :cond_7
    invoke-virtual {v0, v4}, Lantlr/actions/python/ActionLexer;->match(C)V

    goto/16 :goto_4

    .line 1434
    :cond_8
    new-instance v1, Lantlr/NoViableAltForCharException;

    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getLine()I

    move-result v4

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getColumn()I

    move-result v0

    invoke-direct {v1, v2, v3, v4, v0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw v1

    :cond_9
    move v3, v7

    .line 1548
    :goto_3
    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v4

    if-ne v4, v15, :cond_e

    .line 1549
    invoke-virtual {v0, v15}, Lantlr/actions/python/ActionLexer;->match(C)V

    .line 1551
    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v4

    if-eq v4, v12, :cond_a

    if-eq v4, v11, :cond_a

    if-eq v4, v10, :cond_a

    if-eq v4, v9, :cond_a

    if-eq v4, v8, :cond_b

    const/16 v5, 0x22

    if-eq v4, v5, :cond_b

    const/16 v6, 0x23

    if-eq v4, v6, :cond_b

    const/16 v5, 0x27

    if-eq v4, v5, :cond_b

    if-eq v4, v13, :cond_b

    packed-switch v4, :pswitch_data_8

    packed-switch v4, :pswitch_data_9

    packed-switch v4, :pswitch_data_a

    .line 1581
    new-instance v1, Lantlr/NoViableAltForCharException;

    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getLine()I

    move-result v4

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getColumn()I

    move-result v0

    invoke-direct {v1, v2, v3, v4, v0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw v1

    .line 1554
    :cond_a
    iget-object v4, v0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v4}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v4

    .line 1555
    invoke-virtual {v0, v7}, Lantlr/actions/python/ActionLexer;->mWS(Z)V

    .line 1556
    iget-object v5, v0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v5, v4}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    .line 1585
    :cond_b
    :pswitch_5
    invoke-virtual {v0, v7}, Lantlr/actions/python/ActionLexer;->mARG(Z)V

    .line 1587
    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v4

    if-eq v4, v12, :cond_c

    if-eq v4, v11, :cond_c

    if-eq v4, v10, :cond_c

    if-eq v4, v9, :cond_c

    if-eq v4, v14, :cond_d

    .line 1601
    new-instance v1, Lantlr/NoViableAltForCharException;

    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getLine()I

    move-result v4

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getColumn()I

    move-result v0

    invoke-direct {v1, v2, v3, v4, v0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw v1

    .line 1590
    :cond_c
    iget-object v4, v0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v4}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v4

    .line 1591
    invoke-virtual {v0, v7}, Lantlr/actions/python/ActionLexer;->mWS(Z)V

    .line 1592
    iget-object v5, v0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v5, v4}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    .line 1605
    :cond_d
    invoke-virtual {v0, v14}, Lantlr/actions/python/ActionLexer;->match(C)V

    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_3

    :cond_e
    if-lt v3, v2, :cond_f

    :goto_4
    move v2, v7

    goto/16 :goto_5

    .line 1608
    :cond_f
    new-instance v1, Lantlr/NoViableAltForCharException;

    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getLine()I

    move-result v4

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getColumn()I

    move-result v0

    invoke-direct {v1, v2, v3, v4, v0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw v1

    .line 1628
    :cond_10
    :pswitch_6
    iget-object v4, v0, Lantlr/actions/python/ActionLexer;->generator:Lantlr/CodeGenerator;

    invoke-virtual {v3}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v3

    iget-object v5, v0, Lantlr/actions/python/ActionLexer;->transInfo:Lantlr/ActionTransInfo;

    invoke-virtual {v4, v3, v5}, Lantlr/CodeGenerator;->mapTreeId(Ljava/lang/String;Lantlr/ActionTransInfo;)Ljava/lang/String;

    move-result-object v3

    .line 1629
    iget-object v4, v0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v4, v1}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    iget-object v4, v0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v4, v3}, Lantlr/ANTLRStringBuffer;->append(Ljava/lang/String;)V

    .line 1632
    sget-object v3, Lantlr/actions/python/ActionLexer;->_tokenSet_15:Lantlr/collections/impl/BitSet;

    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v4

    invoke-virtual {v3, v4}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v3

    if-eqz v3, :cond_13

    sget-object v3, Lantlr/actions/python/ActionLexer;->_tokenSet_16:Lantlr/collections/impl/BitSet;

    invoke-virtual {v0, v6}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v4

    invoke-virtual {v3, v4}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v3

    if-eqz v3, :cond_13

    iget-object v3, v0, Lantlr/actions/python/ActionLexer;->transInfo:Lantlr/ActionTransInfo;

    if-eqz v3, :cond_13

    iget-object v3, v3, Lantlr/ActionTransInfo;->refRuleRoot:Ljava/lang/String;

    if-eqz v3, :cond_13

    .line 1634
    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    if-eq v3, v12, :cond_11

    if-eq v3, v11, :cond_11

    if-eq v3, v10, :cond_11

    if-eq v3, v9, :cond_11

    const/16 v4, 0x3d

    if-eq v3, v4, :cond_12

    .line 1646
    new-instance v1, Lantlr/NoViableAltForCharException;

    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getLine()I

    move-result v4

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getColumn()I

    move-result v0

    invoke-direct {v1, v2, v3, v4, v0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw v1

    .line 1637
    :cond_11
    invoke-virtual {v0, v7}, Lantlr/actions/python/ActionLexer;->mWS(Z)V

    .line 1650
    :cond_12
    invoke-virtual {v0, v7}, Lantlr/actions/python/ActionLexer;->mVAR_ASSIGN(Z)V

    goto :goto_5

    .line 1652
    :cond_13
    sget-object v3, Lantlr/actions/python/ActionLexer;->_tokenSet_17:Lantlr/collections/impl/BitSet;

    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v4

    invoke-virtual {v3, v4}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v3

    if-eqz v3, :cond_15

    :goto_5
    if-eqz p1, :cond_14

    const/16 v3, 0xc

    .line 1668
    invoke-virtual {v0, v3}, Lantlr/actions/python/ActionLexer;->makeToken(I)Lantlr/Token;

    move-result-object v3

    .line 1669
    new-instance v4, Ljava/lang/String;

    iget-object v5, v0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v5}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v5

    iget-object v6, v0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v6}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v6

    sub-int/2addr v6, v1

    invoke-direct {v4, v5, v1, v6}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {v3, v4}, Lantlr/Token;->setText(Ljava/lang/String;)V

    goto :goto_6

    :cond_14
    const/4 v3, 0x0

    .line 1671
    :goto_6
    iput-object v3, v0, Lantlr/actions/python/ActionLexer;->_returnToken:Lantlr/Token;

    return v2

    .line 1655
    :cond_15
    new-instance v1, Lantlr/NoViableAltForCharException;

    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getLine()I

    move-result v4

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getColumn()I

    move-result v0

    invoke-direct {v1, v2, v3, v4, v0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw v1

    .line 1416
    :cond_16
    new-instance v1, Lantlr/NoViableAltForCharException;

    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getLine()I

    move-result v4

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getColumn()I

    move-result v0

    invoke-direct {v1, v2, v3, v4, v0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw v1

    :pswitch_data_0
    .packed-switch 0x28
        :pswitch_1
        :pswitch_6
        :pswitch_6
        :pswitch_6
        :pswitch_6
        :pswitch_6
        :pswitch_0
        :pswitch_6
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x27
        :pswitch_2
        :pswitch_2
        :pswitch_4
    .end packed-switch

    :pswitch_data_2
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

    :pswitch_data_3
    .packed-switch 0x41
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
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
    .end packed-switch

    :pswitch_data_4
    .packed-switch 0x61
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
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
    .end packed-switch

    :pswitch_data_5
    .packed-switch 0x30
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
    .end packed-switch

    :pswitch_data_6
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
        :pswitch_3
    .end packed-switch

    :pswitch_data_7
    .packed-switch 0x61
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
    .end packed-switch

    :pswitch_data_8
    .packed-switch 0x30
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

    :pswitch_data_9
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
        :pswitch_5
    .end packed-switch

    :pswitch_data_a
    .packed-switch 0x61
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
.end method

.method protected final mIGNWS(Z)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/CharStreamException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    .line 2277
    iget-object v0, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    :goto_0
    const/4 v1, 0x1

    .line 2284
    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    const/16 v3, 0x20

    const/16 v4, 0xff

    const/4 v5, 0x2

    const/4 v6, 0x3

    if-ne v2, v3, :cond_0

    invoke-virtual {p0, v5}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    if-lt v2, v6, :cond_0

    invoke-virtual {p0, v5}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    if-gt v2, v4, :cond_0

    invoke-virtual {p0, v6}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    if-lt v2, v6, :cond_0

    invoke-virtual {p0, v6}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    if-gt v2, v4, :cond_0

    .line 2285
    invoke-virtual {p0, v3}, Lantlr/actions/python/ActionLexer;->match(C)V

    goto :goto_0

    .line 2287
    :cond_0
    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v1

    const/16 v2, 0x9

    if-ne v1, v2, :cond_1

    invoke-virtual {p0, v5}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v1

    if-lt v1, v6, :cond_1

    invoke-virtual {p0, v5}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v1

    if-gt v1, v4, :cond_1

    invoke-virtual {p0, v6}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v1

    if-lt v1, v6, :cond_1

    invoke-virtual {p0, v6}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v1

    if-gt v1, v4, :cond_1

    .line 2288
    invoke-virtual {p0, v2}, Lantlr/actions/python/ActionLexer;->match(C)V

    goto :goto_0

    :cond_1
    if-eqz p1, :cond_2

    const/16 p1, 0x15

    .line 2297
    invoke-virtual {p0, p1}, Lantlr/actions/python/ActionLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    .line 2298
    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v2

    iget-object v3, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-direct {v1, v2, v0, v3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {p1, v1}, Lantlr/Token;->setText(Ljava/lang/String;)V

    goto :goto_1

    :cond_2
    const/4 p1, 0x0

    .line 2300
    :goto_1
    iput-object p1, p0, Lantlr/actions/python/ActionLexer;->_returnToken:Lantlr/Token;

    return-void
.end method

.method protected final mINT(Z)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/CharStreamException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    .line 1704
    iget-object v0, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/4 v3, 0x1

    .line 1712
    invoke-virtual {p0, v3}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v4

    const/16 v5, 0x30

    if-lt v4, v5, :cond_0

    invoke-virtual {p0, v3}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v4

    const/16 v5, 0x39

    if-gt v4, v5, :cond_0

    .line 1713
    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->mDIGIT(Z)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    if-lt v2, v3, :cond_2

    if-eqz p1, :cond_1

    const/16 p1, 0x1b

    .line 1723
    invoke-virtual {p0, p1}, Lantlr/actions/python/ActionLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    .line 1724
    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v2

    iget-object v3, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-direct {v1, v2, v0, v3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {p1, v1}, Lantlr/Token;->setText(Ljava/lang/String;)V

    goto :goto_1

    :cond_1
    const/4 p1, 0x0

    .line 1726
    :goto_1
    iput-object p1, p0, Lantlr/actions/python/ActionLexer;->_returnToken:Lantlr/Token;

    return-void

    .line 1716
    :cond_2
    new-instance p1, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, v3}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v0

    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->getLine()I

    move-result v2

    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->getColumn()I

    move-result p0

    invoke-direct {p1, v0, v1, v2, p0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw p1
.end method

.method protected final mINT_OR_FLOAT(Z)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/CharStreamException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    .line 2100
    iget-object v0, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/4 v3, 0x1

    .line 2108
    invoke-virtual {p0, v3}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v4

    const/16 v5, 0x39

    const/16 v6, 0x30

    const/4 v7, 0x2

    if-lt v4, v6, :cond_0

    invoke-virtual {p0, v3}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v4

    if-gt v4, v5, :cond_0

    sget-object v4, Lantlr/actions/python/ActionLexer;->_tokenSet_24:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v7}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v8

    invoke-virtual {v4, v8}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 2109
    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->mDIGIT(Z)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    if-lt v2, v3, :cond_7

    .line 2119
    invoke-virtual {p0, v3}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    const/16 v4, 0x4c

    if-ne v2, v4, :cond_1

    sget-object v2, Lantlr/actions/python/ActionLexer;->_tokenSet_25:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v7}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v8

    invoke-virtual {v2, v8}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 2120
    invoke-virtual {p0, v4}, Lantlr/actions/python/ActionLexer;->match(C)V

    goto :goto_2

    .line 2122
    :cond_1
    invoke-virtual {p0, v3}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    const/16 v4, 0x6c

    if-ne v2, v4, :cond_2

    sget-object v2, Lantlr/actions/python/ActionLexer;->_tokenSet_25:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v7}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v8

    invoke-virtual {v2, v8}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 2123
    invoke-virtual {p0, v4}, Lantlr/actions/python/ActionLexer;->match(C)V

    goto :goto_2

    .line 2125
    :cond_2
    invoke-virtual {p0, v3}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    const/16 v4, 0x2e

    if-ne v2, v4, :cond_3

    .line 2126
    invoke-virtual {p0, v4}, Lantlr/actions/python/ActionLexer;->match(C)V

    .line 2130
    :goto_1
    invoke-virtual {p0, v3}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    if-lt v2, v6, :cond_4

    invoke-virtual {p0, v3}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    if-gt v2, v5, :cond_4

    sget-object v2, Lantlr/actions/python/ActionLexer;->_tokenSet_25:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v7}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v4

    invoke-virtual {v2, v4}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 2131
    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->mDIGIT(Z)V

    goto :goto_1

    .line 2140
    :cond_3
    sget-object v1, Lantlr/actions/python/ActionLexer;->_tokenSet_25:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v3}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    invoke-virtual {v1, v2}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v1

    if-eqz v1, :cond_6

    :cond_4
    :goto_2
    if-eqz p1, :cond_5

    const/16 p1, 0x1c

    .line 2148
    invoke-virtual {p0, p1}, Lantlr/actions/python/ActionLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    .line 2149
    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v2

    iget-object v3, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-direct {v1, v2, v0, v3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {p1, v1}, Lantlr/Token;->setText(Ljava/lang/String;)V

    goto :goto_3

    :cond_5
    const/4 p1, 0x0

    .line 2151
    :goto_3
    iput-object p1, p0, Lantlr/actions/python/ActionLexer;->_returnToken:Lantlr/Token;

    return-void

    .line 2143
    :cond_6
    new-instance p1, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, v3}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v0

    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->getLine()I

    move-result v2

    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->getColumn()I

    move-result p0

    invoke-direct {p1, v0, v1, v2, p0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw p1

    .line 2112
    :cond_7
    new-instance p1, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, v3}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v0

    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->getLine()I

    move-result v2

    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->getColumn()I

    move-result p0

    invoke-direct {p1, v0, v1, v2, p0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw p1
.end method

.method protected final mML_COMMENT(Z)V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/CharStreamException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    .line 2207
    iget-object v0, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    .line 2211
    const-string v1, "/*"

    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->match(Ljava/lang/String;)V

    .line 2214
    iget-object v1, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v1, v0}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    iget-object v1, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    const-string v2, "#"

    invoke-virtual {v1, v2}, Lantlr/ANTLRStringBuffer;->append(Ljava/lang/String;)V

    :goto_0
    const/4 v1, 0x1

    .line 2220
    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    const/16 v3, 0x2a

    const/4 v4, 0x2

    if-ne v2, v3, :cond_0

    invoke-virtual {p0, v4}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    const/16 v3, 0x2f

    if-eq v2, v3, :cond_4

    .line 2221
    :cond_0
    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    const-string v3, "# "

    const/4 v5, 0x0

    const/16 v6, 0xa

    const/16 v7, 0xd

    const/16 v8, 0xff

    const/4 v9, 0x3

    if-ne v2, v7, :cond_1

    invoke-virtual {p0, v4}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    if-ne v2, v6, :cond_1

    invoke-virtual {p0, v9}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    if-lt v2, v9, :cond_1

    invoke-virtual {p0, v9}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    if-gt v2, v8, :cond_1

    .line 2222
    invoke-virtual {p0, v7}, Lantlr/actions/python/ActionLexer;->match(C)V

    .line 2223
    invoke-virtual {p0, v6}, Lantlr/actions/python/ActionLexer;->match(C)V

    .line 2224
    iget-object v1, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v1}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v1

    .line 2225
    invoke-virtual {p0, v5}, Lantlr/actions/python/ActionLexer;->mIGNWS(Z)V

    .line 2226
    iget-object v2, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2, v1}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    .line 2228
    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->newline()V

    .line 2229
    iget-object v1, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v1, v3}, Lantlr/ANTLRStringBuffer;->append(Ljava/lang/String;)V

    goto :goto_0

    .line 2232
    :cond_1
    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    if-ne v2, v7, :cond_2

    invoke-virtual {p0, v4}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    if-lt v2, v9, :cond_2

    invoke-virtual {p0, v4}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    if-gt v2, v8, :cond_2

    invoke-virtual {p0, v9}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    if-lt v2, v9, :cond_2

    invoke-virtual {p0, v9}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    if-gt v2, v8, :cond_2

    .line 2233
    invoke-virtual {p0, v7}, Lantlr/actions/python/ActionLexer;->match(C)V

    .line 2234
    iget-object v1, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v1}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v1

    .line 2235
    invoke-virtual {p0, v5}, Lantlr/actions/python/ActionLexer;->mIGNWS(Z)V

    .line 2236
    iget-object v2, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2, v1}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    .line 2238
    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->newline()V

    .line 2239
    iget-object v1, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v1, v3}, Lantlr/ANTLRStringBuffer;->append(Ljava/lang/String;)V

    goto/16 :goto_0

    .line 2242
    :cond_2
    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    if-ne v2, v6, :cond_3

    invoke-virtual {p0, v4}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    if-lt v2, v9, :cond_3

    invoke-virtual {p0, v4}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    if-gt v2, v8, :cond_3

    invoke-virtual {p0, v9}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    if-lt v2, v9, :cond_3

    invoke-virtual {p0, v9}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    if-gt v2, v8, :cond_3

    .line 2243
    invoke-virtual {p0, v6}, Lantlr/actions/python/ActionLexer;->match(C)V

    .line 2244
    iget-object v1, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v1}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v1

    .line 2245
    invoke-virtual {p0, v5}, Lantlr/actions/python/ActionLexer;->mIGNWS(Z)V

    .line 2246
    iget-object v2, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2, v1}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    .line 2248
    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->newline()V

    .line 2249
    iget-object v1, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v1, v3}, Lantlr/ANTLRStringBuffer;->append(Ljava/lang/String;)V

    goto/16 :goto_0

    .line 2252
    :cond_3
    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    if-lt v2, v9, :cond_4

    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v1

    if-gt v1, v8, :cond_4

    invoke-virtual {p0, v4}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v1

    if-lt v1, v9, :cond_4

    invoke-virtual {p0, v4}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v1

    if-gt v1, v8, :cond_4

    invoke-virtual {p0, v9}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v1

    if-lt v1, v9, :cond_4

    invoke-virtual {p0, v9}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v1

    if-gt v1, v8, :cond_4

    const v1, 0xffff

    .line 2253
    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->matchNot(C)V

    goto/16 :goto_0

    .line 2264
    :cond_4
    iget-object v1, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    const-string v2, "\n"

    invoke-virtual {v1, v2}, Lantlr/ANTLRStringBuffer;->append(Ljava/lang/String;)V

    .line 2266
    iget-object v1, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v1}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v1

    .line 2267
    const-string v2, "*/"

    invoke-virtual {p0, v2}, Lantlr/actions/python/ActionLexer;->match(Ljava/lang/String;)V

    .line 2268
    iget-object v2, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2, v1}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    if-eqz p1, :cond_5

    const/16 p1, 0x16

    .line 2270
    invoke-virtual {p0, p1}, Lantlr/actions/python/ActionLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    .line 2271
    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v2

    iget-object v3, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-direct {v1, v2, v0, v3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {p1, v1}, Lantlr/Token;->setText(Ljava/lang/String;)V

    goto :goto_1

    :cond_5
    const/4 p1, 0x0

    .line 2273
    :goto_1
    iput-object p1, p0, Lantlr/actions/python/ActionLexer;->_returnToken:Lantlr/Token;

    return-void
.end method

.method protected final mSL_COMMENT(Z)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/CharStreamException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    .line 2155
    iget-object v0, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    .line 2159
    const-string v1, "//"

    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->match(Ljava/lang/String;)V

    .line 2162
    iget-object v1, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v1, v0}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    iget-object v1, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    const-string v2, "#"

    invoke-virtual {v1, v2}, Lantlr/ANTLRStringBuffer;->append(Ljava/lang/String;)V

    :goto_0
    const/4 v1, 0x1

    .line 2168
    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    const/4 v3, 0x2

    const/16 v4, 0xd

    const/16 v5, 0xa

    if-eq v2, v5, :cond_0

    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    if-eq v2, v4, :cond_0

    .line 2169
    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    const/4 v6, 0x3

    if-lt v2, v6, :cond_0

    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    const/16 v7, 0xff

    if-gt v2, v7, :cond_0

    invoke-virtual {p0, v3}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    if-lt v2, v6, :cond_0

    invoke-virtual {p0, v3}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    if-gt v2, v7, :cond_0

    const v1, 0xffff

    .line 2170
    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->matchNot(C)V

    goto :goto_0

    .line 2182
    :cond_0
    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    if-ne v2, v4, :cond_1

    invoke-virtual {p0, v3}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    if-ne v2, v5, :cond_1

    .line 2183
    const-string v1, "\r\n"

    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->match(Ljava/lang/String;)V

    goto :goto_1

    .line 2185
    :cond_1
    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    if-ne v2, v5, :cond_2

    .line 2186
    invoke-virtual {p0, v5}, Lantlr/actions/python/ActionLexer;->match(C)V

    goto :goto_1

    .line 2188
    :cond_2
    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    if-ne v2, v4, :cond_4

    .line 2189
    invoke-virtual {p0, v4}, Lantlr/actions/python/ActionLexer;->match(C)V

    .line 2197
    :goto_1
    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->newline()V

    if-eqz p1, :cond_3

    const/16 p1, 0x14

    .line 2200
    invoke-virtual {p0, p1}, Lantlr/actions/python/ActionLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    .line 2201
    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v2

    iget-object v3, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-direct {v1, v2, v0, v3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {p1, v1}, Lantlr/Token;->setText(Ljava/lang/String;)V

    goto :goto_2

    :cond_3
    const/4 p1, 0x0

    .line 2203
    :goto_2
    iput-object p1, p0, Lantlr/actions/python/ActionLexer;->_returnToken:Lantlr/Token;

    return-void

    .line 2192
    :cond_4
    new-instance p1, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v0

    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->getLine()I

    move-result v2

    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->getColumn()I

    move-result p0

    invoke-direct {p1, v0, v1, v2, p0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw p1
.end method

.method protected final mSTRING(Z)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/CharStreamException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    .line 635
    iget-object v0, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/16 v1, 0x22

    .line 639
    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->match(C)V

    :goto_0
    const/4 v2, 0x1

    .line 643
    invoke-virtual {p0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    const/16 v4, 0x5c

    if-ne v3, v4, :cond_0

    const/4 v2, 0x0

    .line 644
    invoke-virtual {p0, v2}, Lantlr/actions/python/ActionLexer;->mESC(Z)V

    goto :goto_0

    .line 646
    :cond_0
    sget-object v3, Lantlr/actions/python/ActionLexer;->_tokenSet_7:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    invoke-virtual {v3, v2}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 647
    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->matchNot(C)V

    goto :goto_0

    .line 655
    :cond_1
    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->match(C)V

    if-eqz p1, :cond_2

    const/16 p1, 0x18

    .line 657
    invoke-virtual {p0, p1}, Lantlr/actions/python/ActionLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    .line 658
    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v2

    iget-object v3, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-direct {v1, v2, v0, v3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {p1, v1}, Lantlr/Token;->setText(Ljava/lang/String;)V

    goto :goto_1

    :cond_2
    const/4 p1, 0x0

    .line 660
    :goto_1
    iput-object p1, p0, Lantlr/actions/python/ActionLexer;->_returnToken:Lantlr/Token;

    return-void
.end method

.method protected final mSTUFF(Z)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/CharStreamException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    .line 202
    iget-object v0, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/4 v1, 0x1

    .line 206
    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    const/16 v3, 0xa

    if-eq v2, v3, :cond_8

    const/16 v4, 0x22

    const/4 v5, 0x0

    if-eq v2, v4, :cond_7

    const/16 v4, 0x27

    if-eq v2, v4, :cond_6

    .line 224
    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    const/4 v4, 0x2

    const/16 v6, 0x2f

    if-ne v2, v6, :cond_1

    invoke-virtual {p0, v4}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    const/16 v7, 0x2a

    if-eq v2, v7, :cond_0

    invoke-virtual {p0, v4}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    if-ne v2, v6, :cond_1

    .line 225
    :cond_0
    invoke-virtual {p0, v5}, Lantlr/actions/python/ActionLexer;->mCOMMENT(Z)V

    goto/16 :goto_0

    .line 227
    :cond_1
    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    const/16 v5, 0xd

    if-ne v2, v5, :cond_2

    invoke-virtual {p0, v4}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    if-ne v2, v3, :cond_2

    .line 228
    const-string v1, "\r\n"

    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->match(Ljava/lang/String;)V

    .line 229
    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->newline()V

    goto :goto_0

    .line 231
    :cond_2
    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    if-ne v2, v6, :cond_3

    sget-object v2, Lantlr/actions/python/ActionLexer;->_tokenSet_1:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v4}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    invoke-virtual {v2, v3}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 232
    invoke-virtual {p0, v6}, Lantlr/actions/python/ActionLexer;->match(C)V

    .line 234
    invoke-virtual {p0, v2}, Lantlr/actions/python/ActionLexer;->match(Lantlr/collections/impl/BitSet;)V

    goto :goto_0

    .line 237
    :cond_3
    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    if-ne v2, v5, :cond_4

    .line 238
    invoke-virtual {p0, v5}, Lantlr/actions/python/ActionLexer;->match(C)V

    .line 239
    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->newline()V

    goto :goto_0

    .line 241
    :cond_4
    sget-object v2, Lantlr/actions/python/ActionLexer;->_tokenSet_2:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    invoke-virtual {v2, v3}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v3

    if-eqz v3, :cond_5

    .line 243
    invoke-virtual {p0, v2}, Lantlr/actions/python/ActionLexer;->match(Lantlr/collections/impl/BitSet;)V

    goto :goto_0

    .line 247
    :cond_5
    new-instance p1, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v0

    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->getLine()I

    move-result v2

    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->getColumn()I

    move-result p0

    invoke-direct {p1, v0, v1, v2, p0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw p1

    .line 214
    :cond_6
    invoke-virtual {p0, v5}, Lantlr/actions/python/ActionLexer;->mCHAR(Z)V

    goto :goto_0

    .line 209
    :cond_7
    invoke-virtual {p0, v5}, Lantlr/actions/python/ActionLexer;->mSTRING(Z)V

    goto :goto_0

    .line 219
    :cond_8
    invoke-virtual {p0, v3}, Lantlr/actions/python/ActionLexer;->match(C)V

    .line 220
    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->newline()V

    :goto_0
    if-eqz p1, :cond_9

    const/4 p1, 0x5

    .line 251
    invoke-virtual {p0, p1}, Lantlr/actions/python/ActionLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    .line 252
    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v2

    iget-object v3, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-direct {v1, v2, v0, v3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {p1, v1}, Lantlr/Token;->setText(Ljava/lang/String;)V

    goto :goto_1

    :cond_9
    const/4 p1, 0x0

    .line 254
    :goto_1
    iput-object p1, p0, Lantlr/actions/python/ActionLexer;->_returnToken:Lantlr/Token;

    return-void
.end method

.method protected final mTEXT_ARG(Z)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/CharStreamException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    .line 1243
    iget-object v0, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/4 v1, 0x1

    .line 1248
    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    const/16 v3, 0x9

    const/4 v4, 0x0

    const/16 v5, 0xd

    if-eq v2, v3, :cond_0

    const/16 v3, 0xa

    if-eq v2, v3, :cond_0

    if-eq v2, v5, :cond_0

    const/16 v3, 0x20

    if-eq v2, v3, :cond_0

    const/16 v3, 0x22

    if-eq v2, v3, :cond_1

    const/16 v3, 0x24

    if-eq v2, v3, :cond_1

    const/16 v3, 0x27

    if-eq v2, v3, :cond_1

    const/16 v3, 0x2b

    if-eq v2, v3, :cond_1

    const/16 v3, 0x5f

    if-eq v2, v3, :cond_1

    packed-switch v2, :pswitch_data_0

    packed-switch v2, :pswitch_data_1

    packed-switch v2, :pswitch_data_2

    .line 1276
    new-instance p1, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v0

    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->getLine()I

    move-result v2

    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->getColumn()I

    move-result p0

    invoke-direct {p1, v0, v1, v2, p0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw p1

    .line 1251
    :cond_0
    invoke-virtual {p0, v4}, Lantlr/actions/python/ActionLexer;->mWS(Z)V

    :cond_1
    :pswitch_0
    move v2, v4

    .line 1284
    :goto_0
    sget-object v3, Lantlr/actions/python/ActionLexer;->_tokenSet_11:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v6

    invoke-virtual {v3, v6}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v3

    if-eqz v3, :cond_4

    const/4 v3, 0x2

    invoke-virtual {p0, v3}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v6

    const/4 v7, 0x3

    if-lt v6, v7, :cond_4

    invoke-virtual {p0, v3}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v6

    const/16 v7, 0xff

    if-gt v6, v7, :cond_4

    .line 1285
    invoke-virtual {p0, v4}, Lantlr/actions/python/ActionLexer;->mTEXT_ARG_ELEMENT(Z)V

    .line 1287
    sget-object v6, Lantlr/actions/python/ActionLexer;->_tokenSet_4:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v7

    invoke-virtual {v6, v7}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v6

    if-eqz v6, :cond_2

    sget-object v6, Lantlr/actions/python/ActionLexer;->_tokenSet_12:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v3}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    invoke-virtual {v6, v3}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 1288
    invoke-virtual {p0, v4}, Lantlr/actions/python/ActionLexer;->mWS(Z)V

    goto :goto_1

    .line 1290
    :cond_2
    sget-object v3, Lantlr/actions/python/ActionLexer;->_tokenSet_12:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v6

    invoke-virtual {v3, v6}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v3

    if-eqz v3, :cond_3

    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1293
    :cond_3
    new-instance p1, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v0

    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->getLine()I

    move-result v2

    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->getColumn()I

    move-result p0

    invoke-direct {p1, v0, v1, v2, p0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw p1

    :cond_4
    if-lt v2, v1, :cond_6

    if-eqz p1, :cond_5

    .line 1306
    invoke-virtual {p0, v5}, Lantlr/actions/python/ActionLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    .line 1307
    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v2

    iget-object v3, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-direct {v1, v2, v0, v3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {p1, v1}, Lantlr/Token;->setText(Ljava/lang/String;)V

    goto :goto_2

    :cond_5
    const/4 p1, 0x0

    .line 1309
    :goto_2
    iput-object p1, p0, Lantlr/actions/python/ActionLexer;->_returnToken:Lantlr/Token;

    return-void

    .line 1299
    :cond_6
    new-instance p1, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v0

    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->getLine()I

    move-result v2

    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->getColumn()I

    move-result p0

    invoke-direct {p1, v0, v1, v2, p0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw p1

    nop

    :pswitch_data_0
    .packed-switch 0x30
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

    :pswitch_data_2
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
.end method

.method protected final mTEXT_ARG_ELEMENT(Z)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/CharStreamException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    .line 1858
    iget-object v0, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/4 v1, 0x1

    .line 1862
    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    const/16 v3, 0x22

    const/4 v4, 0x0

    if-eq v2, v3, :cond_4

    const/16 v3, 0x24

    if-eq v2, v3, :cond_3

    const/16 v3, 0x27

    if-eq v2, v3, :cond_2

    const/16 v3, 0x2b

    if-eq v2, v3, :cond_1

    const/16 v3, 0x5f

    if-eq v2, v3, :cond_0

    packed-switch v2, :pswitch_data_0

    packed-switch v2, :pswitch_data_1

    packed-switch v2, :pswitch_data_2

    .line 1910
    new-instance p1, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v0

    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->getLine()I

    move-result v2

    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->getColumn()I

    move-result p0

    invoke-direct {p1, v0, v1, v2, p0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw p1

    .line 1895
    :pswitch_0
    invoke-virtual {p0, v4}, Lantlr/actions/python/ActionLexer;->mINT_OR_FLOAT(Z)V

    goto :goto_0

    .line 1878
    :cond_0
    :pswitch_1
    invoke-virtual {p0, v4}, Lantlr/actions/python/ActionLexer;->mTEXT_ARG_ID_ELEMENT(Z)V

    goto :goto_0

    .line 1905
    :cond_1
    invoke-virtual {p0, v3}, Lantlr/actions/python/ActionLexer;->match(C)V

    goto :goto_0

    .line 1888
    :cond_2
    invoke-virtual {p0, v4}, Lantlr/actions/python/ActionLexer;->mCHAR(Z)V

    goto :goto_0

    .line 1900
    :cond_3
    invoke-virtual {p0, v4}, Lantlr/actions/python/ActionLexer;->mTEXT_ITEM(Z)V

    goto :goto_0

    .line 1883
    :cond_4
    invoke-virtual {p0, v4}, Lantlr/actions/python/ActionLexer;->mSTRING(Z)V

    :goto_0
    if-eqz p1, :cond_5

    const/16 p1, 0xe

    .line 1914
    invoke-virtual {p0, p1}, Lantlr/actions/python/ActionLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    .line 1915
    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v2

    iget-object v3, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-direct {v1, v2, v0, v3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {p1, v1}, Lantlr/Token;->setText(Ljava/lang/String;)V

    goto :goto_1

    :cond_5
    const/4 p1, 0x0

    .line 1917
    :goto_1
    iput-object p1, p0, Lantlr/actions/python/ActionLexer;->_returnToken:Lantlr/Token;

    return-void

    :pswitch_data_0
    .packed-switch 0x30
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

    :pswitch_data_2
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

.method protected final mTEXT_ARG_ID_ELEMENT(Z)V
    .locals 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/CharStreamException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    .line 1921
    iget-object v0, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/4 v1, 0x1

    .line 1926
    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->mID(Z)V

    .line 1927
    iget-object v2, p0, Lantlr/actions/python/ActionLexer;->_returnToken:Lantlr/Token;

    .line 1929
    sget-object v2, Lantlr/actions/python/ActionLexer;->_tokenSet_4:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    invoke-virtual {v2, v3}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v3

    const/4 v4, 0x2

    const/4 v5, 0x0

    if-eqz v3, :cond_0

    sget-object v3, Lantlr/actions/python/ActionLexer;->_tokenSet_21:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v4}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v6

    invoke-virtual {v3, v6}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 1930
    iget-object v3, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    .line 1931
    invoke-virtual {p0, v5}, Lantlr/actions/python/ActionLexer;->mWS(Z)V

    .line 1932
    iget-object v6, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v6, v3}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    goto :goto_0

    .line 1934
    :cond_0
    sget-object v3, Lantlr/actions/python/ActionLexer;->_tokenSet_21:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v6

    invoke-virtual {v3, v6}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v3

    if-eqz v3, :cond_f

    .line 1942
    :goto_0
    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    const/16 v6, 0x9

    if-eq v3, v6, :cond_d

    const/16 v7, 0xa

    if-eq v3, v7, :cond_d

    const/16 v8, 0xd

    if-eq v3, v8, :cond_d

    const/16 v9, 0x20

    if-eq v3, v9, :cond_d

    const/16 v10, 0x22

    if-eq v3, v10, :cond_d

    const/16 v10, 0x24

    if-eq v3, v10, :cond_d

    const/16 v10, 0x2e

    if-eq v3, v10, :cond_c

    const/16 v10, 0x5d

    if-eq v3, v10, :cond_d

    const/16 v11, 0x5f

    if-eq v3, v11, :cond_d

    const/16 v11, 0x2b

    if-eq v3, v11, :cond_d

    const/16 v11, 0x2c

    if-eq v3, v11, :cond_d

    const/16 v12, 0xff

    const/4 v13, 0x3

    packed-switch v3, :pswitch_data_0

    packed-switch v3, :pswitch_data_1

    packed-switch v3, :pswitch_data_2

    packed-switch v3, :pswitch_data_3

    .line 2088
    new-instance p1, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v0

    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->getLine()I

    move-result v2

    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->getColumn()I

    move-result p0

    invoke-direct {p1, v0, v1, v2, p0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw p1

    :pswitch_0
    move v2, v5

    .line 2012
    :goto_1
    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    const/16 v11, 0x5b

    if-ne v3, v11, :cond_5

    .line 2013
    invoke-virtual {p0, v11}, Lantlr/actions/python/ActionLexer;->match(C)V

    .line 2015
    sget-object v3, Lantlr/actions/python/ActionLexer;->_tokenSet_4:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v11

    invoke-virtual {v3, v11}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v3

    if-eqz v3, :cond_1

    sget-object v3, Lantlr/actions/python/ActionLexer;->_tokenSet_23:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v4}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v11

    invoke-virtual {v3, v11}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-virtual {p0, v13}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    if-lt v3, v13, :cond_1

    invoke-virtual {p0, v13}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    if-gt v3, v12, :cond_1

    .line 2016
    iget-object v3, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    .line 2017
    invoke-virtual {p0, v5}, Lantlr/actions/python/ActionLexer;->mWS(Z)V

    .line 2018
    iget-object v11, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v11, v3}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    goto :goto_2

    .line 2020
    :cond_1
    sget-object v3, Lantlr/actions/python/ActionLexer;->_tokenSet_23:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v11

    invoke-virtual {v3, v11}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-virtual {p0, v4}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    if-lt v3, v13, :cond_4

    invoke-virtual {p0, v4}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    if-gt v3, v12, :cond_4

    invoke-virtual {p0, v13}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    if-lt v3, v13, :cond_4

    invoke-virtual {p0, v13}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    if-gt v3, v12, :cond_4

    .line 2027
    :goto_2
    invoke-virtual {p0, v5}, Lantlr/actions/python/ActionLexer;->mTEXT_ARG(Z)V

    .line 2029
    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    if-eq v3, v6, :cond_2

    if-eq v3, v7, :cond_2

    if-eq v3, v8, :cond_2

    if-eq v3, v9, :cond_2

    if-eq v3, v10, :cond_3

    .line 2043
    new-instance p1, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v0

    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->getLine()I

    move-result v2

    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->getColumn()I

    move-result p0

    invoke-direct {p1, v0, v1, v2, p0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw p1

    .line 2032
    :cond_2
    iget-object v3, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    .line 2033
    invoke-virtual {p0, v5}, Lantlr/actions/python/ActionLexer;->mWS(Z)V

    .line 2034
    iget-object v11, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v11, v3}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    .line 2047
    :cond_3
    invoke-virtual {p0, v10}, Lantlr/actions/python/ActionLexer;->match(C)V

    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_1

    .line 2023
    :cond_4
    new-instance p1, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v0

    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->getLine()I

    move-result v2

    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->getColumn()I

    move-result p0

    invoke-direct {p1, v0, v1, v2, p0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw p1

    :cond_5
    if-ge v2, v1, :cond_d

    .line 2050
    new-instance p1, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v0

    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->getLine()I

    move-result v2

    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->getColumn()I

    move-result p0

    invoke-direct {p1, v0, v1, v2, p0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw p1

    :pswitch_1
    const/16 v3, 0x28

    .line 1945
    invoke-virtual {p0, v3}, Lantlr/actions/python/ActionLexer;->match(C)V

    .line 1947
    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    invoke-virtual {v2, v3}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v2

    if-eqz v2, :cond_6

    sget-object v2, Lantlr/actions/python/ActionLexer;->_tokenSet_22:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v4}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    invoke-virtual {v2, v3}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-virtual {p0, v13}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    if-lt v2, v13, :cond_6

    invoke-virtual {p0, v13}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    if-gt v2, v12, :cond_6

    .line 1948
    iget-object v2, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    .line 1949
    invoke-virtual {p0, v5}, Lantlr/actions/python/ActionLexer;->mWS(Z)V

    .line 1950
    iget-object v3, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3, v2}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    goto :goto_3

    .line 1952
    :cond_6
    sget-object v2, Lantlr/actions/python/ActionLexer;->_tokenSet_22:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    invoke-virtual {v2, v3}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v2

    if-eqz v2, :cond_b

    invoke-virtual {p0, v4}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    if-lt v2, v13, :cond_b

    invoke-virtual {p0, v4}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    if-gt v2, v12, :cond_b

    .line 1962
    :cond_7
    :goto_3
    sget-object v2, Lantlr/actions/python/ActionLexer;->_tokenSet_23:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    invoke-virtual {v2, v3}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v2

    if-eqz v2, :cond_8

    invoke-virtual {p0, v4}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    if-lt v2, v13, :cond_8

    invoke-virtual {p0, v4}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    if-gt v2, v12, :cond_8

    invoke-virtual {p0, v13}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    if-lt v2, v13, :cond_8

    invoke-virtual {p0, v13}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    if-gt v2, v12, :cond_8

    .line 1963
    invoke-virtual {p0, v5}, Lantlr/actions/python/ActionLexer;->mTEXT_ARG(Z)V

    .line 1967
    :goto_4
    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    if-ne v2, v11, :cond_7

    .line 1968
    invoke-virtual {p0, v11}, Lantlr/actions/python/ActionLexer;->match(C)V

    .line 1969
    invoke-virtual {p0, v5}, Lantlr/actions/python/ActionLexer;->mTEXT_ARG(Z)V

    goto :goto_4

    .line 1985
    :cond_8
    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    const/16 v3, 0x29

    if-eq v2, v6, :cond_9

    if-eq v2, v7, :cond_9

    if-eq v2, v8, :cond_9

    if-eq v2, v9, :cond_9

    if-eq v2, v3, :cond_a

    .line 1999
    new-instance p1, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v0

    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->getLine()I

    move-result v2

    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->getColumn()I

    move-result p0

    invoke-direct {p1, v0, v1, v2, p0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw p1

    .line 1988
    :cond_9
    iget-object v1, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v1}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v1

    .line 1989
    invoke-virtual {p0, v5}, Lantlr/actions/python/ActionLexer;->mWS(Z)V

    .line 1990
    iget-object v2, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2, v1}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    .line 2003
    :cond_a
    invoke-virtual {p0, v3}, Lantlr/actions/python/ActionLexer;->match(C)V

    goto :goto_5

    .line 1955
    :cond_b
    new-instance p1, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v0

    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->getLine()I

    move-result v2

    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->getColumn()I

    move-result p0

    invoke-direct {p1, v0, v1, v2, p0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw p1

    .line 2060
    :cond_c
    invoke-virtual {p0, v10}, Lantlr/actions/python/ActionLexer;->match(C)V

    .line 2061
    invoke-virtual {p0, v5}, Lantlr/actions/python/ActionLexer;->mTEXT_ARG_ID_ELEMENT(Z)V

    :cond_d
    :goto_5
    :pswitch_2
    if-eqz p1, :cond_e

    const/16 p1, 0xf

    .line 2093
    invoke-virtual {p0, p1}, Lantlr/actions/python/ActionLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    .line 2094
    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v2

    iget-object v3, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-direct {v1, v2, v0, v3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {p1, v1}, Lantlr/Token;->setText(Ljava/lang/String;)V

    goto :goto_6

    :cond_e
    const/4 p1, 0x0

    .line 2096
    :goto_6
    iput-object p1, p0, Lantlr/actions/python/ActionLexer;->_returnToken:Lantlr/Token;

    return-void

    .line 1937
    :cond_f
    new-instance p1, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v0

    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->getLine()I

    move-result v2

    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->getColumn()I

    move-result p0

    invoke-direct {p1, v0, v1, v2, p0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw p1

    nop

    :pswitch_data_0
    .packed-switch 0x27
        :pswitch_2
        :pswitch_1
        :pswitch_2
    .end packed-switch

    :pswitch_data_1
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

    :pswitch_data_2
    .packed-switch 0x41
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
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_0
    .end packed-switch

    :pswitch_data_3
    .packed-switch 0x61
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
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
    .end packed-switch
.end method

.method protected final mTEXT_ITEM(Z)V
    .locals 17
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/CharStreamException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    move-object/from16 v0, p0

    .line 346
    iget-object v1, v0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v1}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v1

    const/4 v2, 0x1

    .line 356
    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    const-string v4, ")"

    const/16 v5, 0x73

    const/16 v6, 0x65

    const/4 v8, 0x0

    const/16 v9, 0x20

    const/16 v10, 0xd

    const/16 v11, 0xa

    const/16 v12, 0x9

    const/16 v13, 0x28

    const/4 v14, 0x3

    const/4 v15, 0x2

    const/16 v16, 0x0

    const/16 v7, 0x24

    if-ne v3, v7, :cond_9

    invoke-virtual {v0, v15}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    if-ne v3, v5, :cond_9

    invoke-virtual {v0, v14}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    if-ne v3, v6, :cond_9

    .line 357
    const-string v3, "$set"

    invoke-virtual {v0, v3}, Lantlr/actions/python/ActionLexer;->match(Ljava/lang/String;)V

    .line 359
    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    const/16 v5, 0x54

    if-ne v3, v5, :cond_2

    invoke-virtual {v0, v15}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    if-ne v3, v6, :cond_2

    .line 360
    const-string v3, "Text"

    invoke-virtual {v0, v3}, Lantlr/actions/python/ActionLexer;->match(Ljava/lang/String;)V

    .line 362
    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    if-eq v3, v12, :cond_0

    if-eq v3, v11, :cond_0

    if-eq v3, v10, :cond_0

    if-eq v3, v9, :cond_0

    if-eq v3, v13, :cond_1

    .line 374
    new-instance v1, Lantlr/NoViableAltForCharException;

    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getLine()I

    move-result v4

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getColumn()I

    move-result v0

    invoke-direct {v1, v2, v3, v4, v0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw v1

    .line 365
    :cond_0
    invoke-virtual {v0, v8}, Lantlr/actions/python/ActionLexer;->mWS(Z)V

    .line 378
    :cond_1
    invoke-virtual {v0, v13}, Lantlr/actions/python/ActionLexer;->match(C)V

    .line 379
    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->mTEXT_ARG(Z)V

    .line 380
    iget-object v2, v0, Lantlr/actions/python/ActionLexer;->_returnToken:Lantlr/Token;

    const/16 v3, 0x29

    .line 381
    invoke-virtual {v0, v3}, Lantlr/actions/python/ActionLexer;->match(C)V

    .line 384
    new-instance v3, Ljava/lang/StringBuffer;

    const-string v5, "self.text.setLength(_begin) ; self.text.append("

    invoke-direct {v3, v5}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    .line 385
    iget-object v3, v0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3, v1}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    iget-object v3, v0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3, v2}, Lantlr/ANTLRStringBuffer;->append(Ljava/lang/String;)V

    goto/16 :goto_3

    .line 388
    :cond_2
    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    if-ne v3, v5, :cond_5

    invoke-virtual {v0, v15}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    const/16 v4, 0x6f

    if-ne v3, v4, :cond_5

    .line 389
    const-string v3, "Token"

    invoke-virtual {v0, v3}, Lantlr/actions/python/ActionLexer;->match(Ljava/lang/String;)V

    .line 391
    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    if-eq v3, v12, :cond_3

    if-eq v3, v11, :cond_3

    if-eq v3, v10, :cond_3

    if-eq v3, v9, :cond_3

    if-eq v3, v13, :cond_4

    .line 403
    new-instance v1, Lantlr/NoViableAltForCharException;

    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getLine()I

    move-result v4

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getColumn()I

    move-result v0

    invoke-direct {v1, v2, v3, v4, v0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw v1

    .line 394
    :cond_3
    invoke-virtual {v0, v8}, Lantlr/actions/python/ActionLexer;->mWS(Z)V

    .line 407
    :cond_4
    invoke-virtual {v0, v13}, Lantlr/actions/python/ActionLexer;->match(C)V

    .line 408
    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->mTEXT_ARG(Z)V

    .line 409
    iget-object v2, v0, Lantlr/actions/python/ActionLexer;->_returnToken:Lantlr/Token;

    const/16 v3, 0x29

    .line 410
    invoke-virtual {v0, v3}, Lantlr/actions/python/ActionLexer;->match(C)V

    .line 412
    new-instance v3, Ljava/lang/StringBuffer;

    const-string v4, "_token = "

    invoke-direct {v3, v4}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    .line 413
    iget-object v3, v0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3, v1}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    iget-object v3, v0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3, v2}, Lantlr/ANTLRStringBuffer;->append(Ljava/lang/String;)V

    goto/16 :goto_3

    .line 416
    :cond_5
    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    if-ne v3, v5, :cond_8

    invoke-virtual {v0, v15}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    const/16 v4, 0x79

    if-ne v3, v4, :cond_8

    .line 417
    const-string v3, "Type"

    invoke-virtual {v0, v3}, Lantlr/actions/python/ActionLexer;->match(Ljava/lang/String;)V

    .line 419
    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    if-eq v3, v12, :cond_6

    if-eq v3, v11, :cond_6

    if-eq v3, v10, :cond_6

    if-eq v3, v9, :cond_6

    if-eq v3, v13, :cond_7

    .line 431
    new-instance v1, Lantlr/NoViableAltForCharException;

    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getLine()I

    move-result v4

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getColumn()I

    move-result v0

    invoke-direct {v1, v2, v3, v4, v0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw v1

    .line 422
    :cond_6
    invoke-virtual {v0, v8}, Lantlr/actions/python/ActionLexer;->mWS(Z)V

    .line 435
    :cond_7
    invoke-virtual {v0, v13}, Lantlr/actions/python/ActionLexer;->match(C)V

    .line 436
    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->mTEXT_ARG(Z)V

    .line 437
    iget-object v2, v0, Lantlr/actions/python/ActionLexer;->_returnToken:Lantlr/Token;

    const/16 v3, 0x29

    .line 438
    invoke-virtual {v0, v3}, Lantlr/actions/python/ActionLexer;->match(C)V

    .line 440
    new-instance v3, Ljava/lang/StringBuffer;

    const-string v4, "_ttype = "

    invoke-direct {v3, v4}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    .line 441
    iget-object v3, v0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3, v1}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    iget-object v3, v0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3, v2}, Lantlr/ANTLRStringBuffer;->append(Ljava/lang/String;)V

    goto/16 :goto_3

    .line 445
    :cond_8
    new-instance v1, Lantlr/NoViableAltForCharException;

    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getLine()I

    move-result v4

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getColumn()I

    move-result v0

    invoke-direct {v1, v2, v3, v4, v0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw v1

    .line 450
    :cond_9
    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    const/16 v6, 0xff

    const-string v5, "): unknown rule or bad lookahead computation"

    const/16 v8, 0x46

    if-ne v3, v7, :cond_f

    invoke-virtual {v0, v15}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    if-ne v3, v8, :cond_f

    invoke-virtual {v0, v14}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    const/16 v8, 0x4f

    if-ne v3, v8, :cond_f

    .line 451
    const-string v3, "$FOLLOW"

    invoke-virtual {v0, v3}, Lantlr/actions/python/ActionLexer;->match(Ljava/lang/String;)V

    .line 453
    sget-object v3, Lantlr/actions/python/ActionLexer;->_tokenSet_5:Lantlr/collections/impl/BitSet;

    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v4

    invoke-virtual {v3, v4}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v3

    if-eqz v3, :cond_c

    sget-object v3, Lantlr/actions/python/ActionLexer;->_tokenSet_6:Lantlr/collections/impl/BitSet;

    invoke-virtual {v0, v15}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v4

    invoke-virtual {v3, v4}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v3

    if-eqz v3, :cond_c

    invoke-virtual {v0, v14}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    if-lt v3, v14, :cond_c

    invoke-virtual {v0, v14}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    if-gt v3, v6, :cond_c

    .line 455
    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    if-eq v3, v12, :cond_a

    if-eq v3, v11, :cond_a

    if-eq v3, v10, :cond_a

    if-eq v3, v9, :cond_a

    if-eq v3, v13, :cond_b

    .line 467
    new-instance v1, Lantlr/NoViableAltForCharException;

    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getLine()I

    move-result v4

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getColumn()I

    move-result v0

    invoke-direct {v1, v2, v3, v4, v0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw v1

    :cond_a
    const/4 v3, 0x0

    .line 458
    invoke-virtual {v0, v3}, Lantlr/actions/python/ActionLexer;->mWS(Z)V

    .line 471
    :cond_b
    invoke-virtual {v0, v13}, Lantlr/actions/python/ActionLexer;->match(C)V

    .line 472
    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->mTEXT_ARG(Z)V

    .line 473
    iget-object v3, v0, Lantlr/actions/python/ActionLexer;->_returnToken:Lantlr/Token;

    const/16 v4, 0x29

    .line 474
    invoke-virtual {v0, v4}, Lantlr/actions/python/ActionLexer;->match(C)V

    goto :goto_0

    :cond_c
    move-object/from16 v3, v16

    .line 481
    :goto_0
    iget-object v4, v0, Lantlr/actions/python/ActionLexer;->currentRule:Lantlr/RuleBlock;

    invoke-virtual {v4}, Lantlr/RuleBlock;->getRuleName()Ljava/lang/String;

    move-result-object v4

    if-eqz v3, :cond_d

    .line 483
    invoke-virtual {v3}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v4

    .line 485
    :cond_d
    iget-object v3, v0, Lantlr/actions/python/ActionLexer;->generator:Lantlr/CodeGenerator;

    invoke-virtual {v3, v4, v2}, Lantlr/CodeGenerator;->getFOLLOWBitSet(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_e

    .line 487
    new-instance v2, Ljava/lang/StringBuffer;

    const-string v3, "$FOLLOW("

    invoke-direct {v2, v3}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->reportError(Ljava/lang/String;)V

    goto/16 :goto_3

    .line 491
    :cond_e
    iget-object v3, v0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3, v1}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    iget-object v3, v0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3, v2}, Lantlr/ANTLRStringBuffer;->append(Ljava/lang/String;)V

    goto/16 :goto_3

    .line 495
    :cond_f
    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    if-ne v3, v7, :cond_15

    invoke-virtual {v0, v15}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    const/16 v8, 0x46

    if-ne v3, v8, :cond_15

    invoke-virtual {v0, v14}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    const/16 v8, 0x49

    if-ne v3, v8, :cond_15

    .line 496
    const-string v3, "$FIRST"

    invoke-virtual {v0, v3}, Lantlr/actions/python/ActionLexer;->match(Ljava/lang/String;)V

    .line 498
    sget-object v3, Lantlr/actions/python/ActionLexer;->_tokenSet_5:Lantlr/collections/impl/BitSet;

    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v4

    invoke-virtual {v3, v4}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v3

    if-eqz v3, :cond_12

    sget-object v3, Lantlr/actions/python/ActionLexer;->_tokenSet_6:Lantlr/collections/impl/BitSet;

    invoke-virtual {v0, v15}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v4

    invoke-virtual {v3, v4}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v3

    if-eqz v3, :cond_12

    invoke-virtual {v0, v14}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    if-lt v3, v14, :cond_12

    invoke-virtual {v0, v14}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    if-gt v3, v6, :cond_12

    .line 500
    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    if-eq v3, v12, :cond_10

    if-eq v3, v11, :cond_10

    if-eq v3, v10, :cond_10

    if-eq v3, v9, :cond_10

    if-eq v3, v13, :cond_11

    .line 512
    new-instance v1, Lantlr/NoViableAltForCharException;

    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getLine()I

    move-result v4

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getColumn()I

    move-result v0

    invoke-direct {v1, v2, v3, v4, v0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw v1

    :cond_10
    const/4 v3, 0x0

    .line 503
    invoke-virtual {v0, v3}, Lantlr/actions/python/ActionLexer;->mWS(Z)V

    .line 516
    :cond_11
    invoke-virtual {v0, v13}, Lantlr/actions/python/ActionLexer;->match(C)V

    .line 517
    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->mTEXT_ARG(Z)V

    .line 518
    iget-object v3, v0, Lantlr/actions/python/ActionLexer;->_returnToken:Lantlr/Token;

    const/16 v4, 0x29

    .line 519
    invoke-virtual {v0, v4}, Lantlr/actions/python/ActionLexer;->match(C)V

    goto :goto_1

    :cond_12
    move-object/from16 v3, v16

    .line 526
    :goto_1
    iget-object v4, v0, Lantlr/actions/python/ActionLexer;->currentRule:Lantlr/RuleBlock;

    invoke-virtual {v4}, Lantlr/RuleBlock;->getRuleName()Ljava/lang/String;

    move-result-object v4

    if-eqz v3, :cond_13

    .line 528
    invoke-virtual {v3}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v4

    .line 530
    :cond_13
    iget-object v3, v0, Lantlr/actions/python/ActionLexer;->generator:Lantlr/CodeGenerator;

    invoke-virtual {v3, v4, v2}, Lantlr/CodeGenerator;->getFIRSTBitSet(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_14

    .line 532
    new-instance v2, Ljava/lang/StringBuffer;

    const-string v3, "$FIRST("

    invoke-direct {v2, v3}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->reportError(Ljava/lang/String;)V

    goto/16 :goto_3

    .line 536
    :cond_14
    iget-object v3, v0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3, v1}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    iget-object v3, v0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3, v2}, Lantlr/ANTLRStringBuffer;->append(Ljava/lang/String;)V

    goto/16 :goto_3

    .line 540
    :cond_15
    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    if-ne v3, v7, :cond_16

    invoke-virtual {v0, v15}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    const/16 v5, 0x73

    if-ne v3, v5, :cond_16

    invoke-virtual {v0, v14}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    const/16 v5, 0x6b

    if-ne v3, v5, :cond_16

    .line 541
    const-string v2, "$skip"

    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->match(Ljava/lang/String;)V

    .line 543
    iget-object v2, v0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2, v1}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    iget-object v2, v0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    const-string v3, "_ttype = SKIP"

    invoke-virtual {v2, v3}, Lantlr/ANTLRStringBuffer;->append(Ljava/lang/String;)V

    goto/16 :goto_3

    .line 546
    :cond_16
    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    if-ne v3, v7, :cond_19

    invoke-virtual {v0, v15}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    const/16 v5, 0x61

    if-ne v3, v5, :cond_19

    .line 547
    const-string v3, "$append"

    invoke-virtual {v0, v3}, Lantlr/actions/python/ActionLexer;->match(Ljava/lang/String;)V

    .line 549
    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    if-eq v3, v12, :cond_17

    if-eq v3, v11, :cond_17

    if-eq v3, v10, :cond_17

    if-eq v3, v9, :cond_17

    if-eq v3, v13, :cond_18

    .line 561
    new-instance v1, Lantlr/NoViableAltForCharException;

    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getLine()I

    move-result v4

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getColumn()I

    move-result v0

    invoke-direct {v1, v2, v3, v4, v0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw v1

    :cond_17
    const/4 v3, 0x0

    .line 552
    invoke-virtual {v0, v3}, Lantlr/actions/python/ActionLexer;->mWS(Z)V

    .line 565
    :cond_18
    invoke-virtual {v0, v13}, Lantlr/actions/python/ActionLexer;->match(C)V

    .line 566
    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->mTEXT_ARG(Z)V

    .line 567
    iget-object v2, v0, Lantlr/actions/python/ActionLexer;->_returnToken:Lantlr/Token;

    const/16 v3, 0x29

    .line 568
    invoke-virtual {v0, v3}, Lantlr/actions/python/ActionLexer;->match(C)V

    .line 570
    new-instance v3, Ljava/lang/StringBuffer;

    const-string v5, "self.text.append("

    invoke-direct {v3, v5}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    .line 571
    iget-object v3, v0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3, v1}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    iget-object v3, v0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3, v2}, Lantlr/ANTLRStringBuffer;->append(Ljava/lang/String;)V

    goto :goto_3

    .line 574
    :cond_19
    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    if-ne v3, v7, :cond_1a

    invoke-virtual {v0, v15}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    const/16 v4, 0x67

    if-ne v3, v4, :cond_1a

    .line 575
    const-string v2, "$getText"

    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->match(Ljava/lang/String;)V

    .line 577
    iget-object v2, v0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2, v1}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    iget-object v2, v0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    const-string v3, "self.text.getString(_begin)"

    invoke-virtual {v2, v3}, Lantlr/ANTLRStringBuffer;->append(Ljava/lang/String;)V

    goto :goto_3

    .line 580
    :cond_1a
    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    if-ne v3, v7, :cond_1e

    invoke-virtual {v0, v15}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    const/16 v4, 0x6e

    if-ne v3, v4, :cond_1e

    .line 582
    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    if-ne v3, v7, :cond_1b

    invoke-virtual {v0, v15}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    if-ne v3, v4, :cond_1b

    invoke-virtual {v0, v14}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    const/16 v5, 0x6c

    if-ne v3, v5, :cond_1b

    .line 583
    const-string v2, "$nl"

    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->match(Ljava/lang/String;)V

    goto :goto_2

    .line 585
    :cond_1b
    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    if-ne v3, v7, :cond_1d

    invoke-virtual {v0, v15}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    if-ne v3, v4, :cond_1d

    invoke-virtual {v0, v14}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    const/16 v4, 0x65

    if-ne v3, v4, :cond_1d

    .line 586
    const-string v2, "$newline"

    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->match(Ljava/lang/String;)V

    .line 594
    :goto_2
    iget-object v2, v0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2, v1}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    iget-object v2, v0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    const-string v3, "self.newline()"

    invoke-virtual {v2, v3}, Lantlr/ANTLRStringBuffer;->append(Ljava/lang/String;)V

    :goto_3
    if-eqz p1, :cond_1c

    const/4 v2, 0x7

    .line 602
    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->makeToken(I)Lantlr/Token;

    move-result-object v2

    .line 603
    new-instance v3, Ljava/lang/String;

    iget-object v4, v0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v4}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v4

    iget-object v5, v0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v5}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v5

    sub-int/2addr v5, v1

    invoke-direct {v3, v4, v1, v5}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {v2, v3}, Lantlr/Token;->setText(Ljava/lang/String;)V

    goto :goto_4

    :cond_1c
    move-object/from16 v2, v16

    .line 605
    :goto_4
    iput-object v2, v0, Lantlr/actions/python/ActionLexer;->_returnToken:Lantlr/Token;

    return-void

    .line 589
    :cond_1d
    new-instance v1, Lantlr/NoViableAltForCharException;

    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getLine()I

    move-result v4

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getColumn()I

    move-result v0

    invoke-direct {v1, v2, v3, v4, v0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw v1

    .line 598
    :cond_1e
    new-instance v1, Lantlr/NoViableAltForCharException;

    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getLine()I

    move-result v4

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getColumn()I

    move-result v0

    invoke-direct {v1, v2, v3, v4, v0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw v1
.end method

.method protected final mTREE(Z)V
    .locals 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/CharStreamException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    move-object/from16 v0, p0

    .line 690
    iget-object v1, v0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v1}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v1

    .line 698
    new-instance v2, Lantlr/collections/impl/Vector;

    const/16 v3, 0xa

    invoke-direct {v2, v3}, Lantlr/collections/impl/Vector;-><init>(I)V

    .line 701
    iget-object v4, v0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v4}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v4

    const/16 v5, 0x28

    .line 702
    invoke-virtual {v0, v5}, Lantlr/actions/python/ActionLexer;->match(C)V

    .line 703
    iget-object v6, v0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v6, v4}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    const/4 v4, 0x1

    .line 705
    invoke-virtual {v0, v4}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v6

    const/16 v7, 0x23

    const/16 v8, 0x22

    const/16 v9, 0x5f

    const/4 v10, 0x0

    const/16 v11, 0x20

    const/16 v12, 0xd

    const/16 v13, 0x9

    if-eq v6, v13, :cond_0

    if-eq v6, v3, :cond_0

    if-eq v6, v12, :cond_0

    if-eq v6, v11, :cond_0

    if-eq v6, v5, :cond_1

    if-eq v6, v9, :cond_1

    if-eq v6, v8, :cond_1

    if-eq v6, v7, :cond_1

    packed-switch v6, :pswitch_data_0

    packed-switch v6, :pswitch_data_1

    .line 733
    new-instance v1, Lantlr/NoViableAltForCharException;

    invoke-virtual {v0, v4}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getLine()I

    move-result v4

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getColumn()I

    move-result v0

    invoke-direct {v1, v2, v3, v4, v0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw v1

    .line 708
    :cond_0
    iget-object v6, v0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v6}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v6

    .line 709
    invoke-virtual {v0, v10}, Lantlr/actions/python/ActionLexer;->mWS(Z)V

    .line 710
    iget-object v14, v0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v14, v6}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    .line 737
    :cond_1
    :pswitch_0
    iget-object v6, v0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v6}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v6

    .line 738
    invoke-virtual {v0, v4}, Lantlr/actions/python/ActionLexer;->mTREE_ELEMENT(Z)V

    .line 739
    iget-object v14, v0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v14, v6}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    .line 740
    iget-object v6, v0, Lantlr/actions/python/ActionLexer;->_returnToken:Lantlr/Token;

    .line 741
    invoke-virtual {v6}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Lantlr/collections/impl/Vector;->appendElement(Ljava/lang/Object;)V

    .line 743
    invoke-virtual {v0, v4}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v6

    const/16 v14, 0x29

    const/16 v15, 0x2c

    if-eq v6, v13, :cond_2

    if-eq v6, v3, :cond_2

    if-eq v6, v12, :cond_2

    if-eq v6, v11, :cond_2

    if-eq v6, v14, :cond_3

    if-eq v6, v15, :cond_3

    .line 757
    new-instance v1, Lantlr/NoViableAltForCharException;

    invoke-virtual {v0, v4}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getLine()I

    move-result v4

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getColumn()I

    move-result v0

    invoke-direct {v1, v2, v3, v4, v0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw v1

    .line 746
    :cond_2
    iget-object v6, v0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v6}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v6

    .line 747
    invoke-virtual {v0, v10}, Lantlr/actions/python/ActionLexer;->mWS(Z)V

    .line 748
    iget-object v14, v0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v14, v6}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    .line 764
    :cond_3
    :goto_0
    invoke-virtual {v0, v4}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v6

    .line 832
    iget-object v14, v0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    if-ne v6, v15, :cond_7

    .line 765
    invoke-virtual {v14}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v6

    .line 766
    invoke-virtual {v0, v15}, Lantlr/actions/python/ActionLexer;->match(C)V

    .line 767
    iget-object v14, v0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v14, v6}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    .line 769
    invoke-virtual {v0, v4}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v6

    if-eq v6, v13, :cond_4

    if-eq v6, v3, :cond_4

    if-eq v6, v12, :cond_4

    if-eq v6, v11, :cond_4

    if-eq v6, v5, :cond_5

    if-eq v6, v9, :cond_5

    if-eq v6, v8, :cond_5

    if-eq v6, v7, :cond_5

    packed-switch v6, :pswitch_data_2

    packed-switch v6, :pswitch_data_3

    .line 797
    new-instance v1, Lantlr/NoViableAltForCharException;

    invoke-virtual {v0, v4}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getLine()I

    move-result v4

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getColumn()I

    move-result v0

    invoke-direct {v1, v2, v3, v4, v0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw v1

    .line 772
    :cond_4
    iget-object v6, v0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v6}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v6

    .line 773
    invoke-virtual {v0, v10}, Lantlr/actions/python/ActionLexer;->mWS(Z)V

    .line 774
    iget-object v14, v0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v14, v6}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    .line 801
    :cond_5
    :pswitch_1
    iget-object v6, v0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v6}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v6

    .line 802
    invoke-virtual {v0, v4}, Lantlr/actions/python/ActionLexer;->mTREE_ELEMENT(Z)V

    .line 803
    iget-object v14, v0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v14, v6}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    .line 804
    iget-object v6, v0, Lantlr/actions/python/ActionLexer;->_returnToken:Lantlr/Token;

    .line 805
    invoke-virtual {v6}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Lantlr/collections/impl/Vector;->appendElement(Ljava/lang/Object;)V

    .line 807
    invoke-virtual {v0, v4}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v6

    if-eq v6, v13, :cond_6

    if-eq v6, v3, :cond_6

    if-eq v6, v12, :cond_6

    if-eq v6, v11, :cond_6

    const/16 v14, 0x29

    if-eq v6, v14, :cond_3

    if-eq v6, v15, :cond_3

    .line 821
    new-instance v1, Lantlr/NoViableAltForCharException;

    invoke-virtual {v0, v4}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getLine()I

    move-result v4

    invoke-virtual {v0}, Lantlr/actions/python/ActionLexer;->getColumn()I

    move-result v0

    invoke-direct {v1, v2, v3, v4, v0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw v1

    .line 810
    :cond_6
    iget-object v6, v0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v6}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v6

    .line 811
    invoke-virtual {v0, v10}, Lantlr/actions/python/ActionLexer;->mWS(Z)V

    .line 812
    iget-object v14, v0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v14, v6}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    goto/16 :goto_0

    .line 832
    :cond_7
    invoke-virtual {v14, v1}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    iget-object v3, v0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    iget-object v4, v0, Lantlr/actions/python/ActionLexer;->generator:Lantlr/CodeGenerator;

    invoke-virtual {v4, v2}, Lantlr/CodeGenerator;->getASTCreateString(Lantlr/collections/impl/Vector;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Lantlr/ANTLRStringBuffer;->append(Ljava/lang/String;)V

    .line 833
    iget-object v2, v0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    const/16 v14, 0x29

    .line 834
    invoke-virtual {v0, v14}, Lantlr/actions/python/ActionLexer;->match(C)V

    .line 835
    iget-object v3, v0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3, v2}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    if-eqz p1, :cond_8

    const/16 v2, 0x8

    .line 837
    invoke-virtual {v0, v2}, Lantlr/actions/python/ActionLexer;->makeToken(I)Lantlr/Token;

    move-result-object v2

    .line 838
    new-instance v3, Ljava/lang/String;

    iget-object v4, v0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v4}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v4

    iget-object v5, v0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v5}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v5

    sub-int/2addr v5, v1

    invoke-direct {v3, v4, v1, v5}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {v2, v3}, Lantlr/Token;->setText(Ljava/lang/String;)V

    goto :goto_1

    :cond_8
    const/4 v2, 0x0

    .line 840
    :goto_1
    iput-object v2, v0, Lantlr/actions/python/ActionLexer;->_returnToken:Lantlr/Token;

    return-void

    nop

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

.method protected final mTREE_ELEMENT(Z)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/CharStreamException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    .line 1313
    iget-object v0, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/4 v1, 0x1

    .line 1319
    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    const/16 v3, 0x22

    const/4 v4, 0x0

    const/4 v5, 0x0

    if-eq v2, v3, :cond_6

    const/16 v3, 0x28

    if-eq v2, v3, :cond_5

    const/16 v6, 0x5f

    if-eq v2, v6, :cond_4

    packed-switch v2, :pswitch_data_0

    packed-switch v2, :pswitch_data_1

    .line 1354
    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    const/4 v6, 0x2

    const/16 v7, 0x23

    if-ne v2, v7, :cond_0

    invoke-virtual {p0, v6}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    if-ne v2, v3, :cond_0

    .line 1355
    iget-object v1, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v1}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v1

    .line 1356
    invoke-virtual {p0, v7}, Lantlr/actions/python/ActionLexer;->match(C)V

    .line 1357
    iget-object v2, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2, v1}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    .line 1358
    invoke-virtual {p0, v4}, Lantlr/actions/python/ActionLexer;->mTREE(Z)V

    goto/16 :goto_0

    .line 1360
    :cond_0
    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    if-ne v2, v7, :cond_1

    invoke-virtual {p0, v6}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    const/16 v3, 0x5b

    if-ne v2, v3, :cond_1

    .line 1361
    iget-object v1, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v1}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v1

    .line 1362
    invoke-virtual {p0, v7}, Lantlr/actions/python/ActionLexer;->match(C)V

    .line 1363
    iget-object v2, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2, v1}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    .line 1364
    invoke-virtual {p0, v4}, Lantlr/actions/python/ActionLexer;->mAST_CONSTRUCTOR(Z)V

    goto/16 :goto_0

    .line 1366
    :cond_1
    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    if-ne v2, v7, :cond_2

    sget-object v2, Lantlr/actions/python/ActionLexer;->_tokenSet_3:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v6}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    invoke-virtual {v2, v3}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 1367
    iget-object v2, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    .line 1368
    invoke-virtual {p0, v7}, Lantlr/actions/python/ActionLexer;->match(C)V

    .line 1369
    iget-object v3, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3, v2}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    .line 1370
    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->mID_ELEMENT(Z)Z

    move-result v1

    .line 1371
    iget-object v2, p0, Lantlr/actions/python/ActionLexer;->_returnToken:Lantlr/Token;

    if-nez v1, :cond_7

    .line 1375
    iget-object v1, p0, Lantlr/actions/python/ActionLexer;->generator:Lantlr/CodeGenerator;

    invoke-virtual {v2}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2, v5}, Lantlr/CodeGenerator;->mapTreeId(Ljava/lang/String;Lantlr/ActionTransInfo;)Ljava/lang/String;

    move-result-object v1

    .line 1376
    iget-object v2, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2, v0}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    iget-object v2, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2, v1}, Lantlr/ANTLRStringBuffer;->append(Ljava/lang/String;)V

    goto :goto_0

    .line 1380
    :cond_2
    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    if-ne v2, v7, :cond_3

    invoke-virtual {p0, v6}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v2

    if-ne v2, v7, :cond_3

    .line 1381
    const-string v1, "##"

    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->match(Ljava/lang/String;)V

    .line 1382
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    iget-object v2, p0, Lantlr/actions/python/ActionLexer;->currentRule:Lantlr/RuleBlock;

    invoke-virtual {v2}, Lantlr/RuleBlock;->getRuleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    const-string v2, "_AST"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2, v0}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    iget-object v2, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2, v1}, Lantlr/ANTLRStringBuffer;->append(Ljava/lang/String;)V

    goto :goto_0

    .line 1385
    :cond_3
    new-instance p1, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v0

    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->getLine()I

    move-result v2

    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->getColumn()I

    move-result p0

    invoke-direct {p1, v0, v1, v2, p0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw p1

    .line 1327
    :pswitch_0
    invoke-virtual {p0, v4}, Lantlr/actions/python/ActionLexer;->mAST_CONSTRUCTOR(Z)V

    goto :goto_0

    .line 1345
    :cond_4
    :pswitch_1
    invoke-virtual {p0, v4}, Lantlr/actions/python/ActionLexer;->mID_ELEMENT(Z)Z

    goto :goto_0

    .line 1322
    :cond_5
    invoke-virtual {p0, v4}, Lantlr/actions/python/ActionLexer;->mTREE(Z)V

    goto :goto_0

    .line 1350
    :cond_6
    invoke-virtual {p0, v4}, Lantlr/actions/python/ActionLexer;->mSTRING(Z)V

    :cond_7
    :goto_0
    if-eqz p1, :cond_8

    const/16 p1, 0x9

    .line 1389
    invoke-virtual {p0, p1}, Lantlr/actions/python/ActionLexer;->makeToken(I)Lantlr/Token;

    move-result-object v5

    .line 1390
    new-instance p1, Ljava/lang/String;

    iget-object v1, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v1}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v1

    iget-object v2, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    sub-int/2addr v2, v0

    invoke-direct {p1, v1, v0, v2}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {v5, p1}, Lantlr/Token;->setText(Ljava/lang/String;)V

    .line 1392
    :cond_8
    iput-object v5, p0, Lantlr/actions/python/ActionLexer;->_returnToken:Lantlr/Token;

    return-void

    nop

    :pswitch_data_0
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
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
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

.method protected final mVAR_ASSIGN(Z)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/CharStreamException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    .line 986
    iget-object v0, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/16 v1, 0x3d

    .line 990
    invoke-virtual {p0, v1}, Lantlr/actions/python/ActionLexer;->match(C)V

    const/4 v2, 0x1

    .line 994
    invoke-virtual {p0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    if-eq v3, v1, :cond_0

    iget-object v1, p0, Lantlr/actions/python/ActionLexer;->transInfo:Lantlr/ActionTransInfo;

    if-eqz v1, :cond_0

    iget-object v1, v1, Lantlr/ActionTransInfo;->refRuleRoot:Ljava/lang/String;

    if-eqz v1, :cond_0

    .line 995
    iget-object v1, p0, Lantlr/actions/python/ActionLexer;->transInfo:Lantlr/ActionTransInfo;

    iput-boolean v2, v1, Lantlr/ActionTransInfo;->assignToRoot:Z

    :cond_0
    if-eqz p1, :cond_1

    const/16 p1, 0x12

    .line 999
    invoke-virtual {p0, p1}, Lantlr/actions/python/ActionLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    .line 1000
    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v2

    iget-object v3, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-direct {v1, v2, v0, v3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {p1, v1}, Lantlr/Token;->setText(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    .line 1002
    :goto_0
    iput-object p1, p0, Lantlr/actions/python/ActionLexer;->_returnToken:Lantlr/Token;

    return-void
.end method

.method protected final mWS(Z)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/CharStreamException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    .line 944
    iget-object v0, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x1

    .line 952
    invoke-virtual {p0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    const/16 v4, 0xa

    const/16 v5, 0xd

    if-ne v3, v5, :cond_0

    const/4 v3, 0x2

    invoke-virtual {p0, v3}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    if-ne v3, v4, :cond_0

    .line 953
    invoke-virtual {p0, v5}, Lantlr/actions/python/ActionLexer;->match(C)V

    .line 954
    invoke-virtual {p0, v4}, Lantlr/actions/python/ActionLexer;->match(C)V

    .line 955
    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->newline()V

    goto :goto_1

    .line 957
    :cond_0
    invoke-virtual {p0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    const/16 v6, 0x20

    if-ne v3, v6, :cond_1

    .line 958
    invoke-virtual {p0, v6}, Lantlr/actions/python/ActionLexer;->match(C)V

    goto :goto_1

    .line 960
    :cond_1
    invoke-virtual {p0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    const/16 v6, 0x9

    if-ne v3, v6, :cond_2

    .line 961
    invoke-virtual {p0, v6}, Lantlr/actions/python/ActionLexer;->match(C)V

    goto :goto_1

    .line 963
    :cond_2
    invoke-virtual {p0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    if-ne v3, v5, :cond_3

    .line 964
    invoke-virtual {p0, v5}, Lantlr/actions/python/ActionLexer;->match(C)V

    .line 965
    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->newline()V

    goto :goto_1

    .line 967
    :cond_3
    invoke-virtual {p0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v3

    if-ne v3, v4, :cond_4

    .line 968
    invoke-virtual {p0, v4}, Lantlr/actions/python/ActionLexer;->match(C)V

    .line 969
    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->newline()V

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_4
    if-lt v1, v2, :cond_6

    if-eqz p1, :cond_5

    const/16 p1, 0x1d

    .line 979
    invoke-virtual {p0, p1}, Lantlr/actions/python/ActionLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    .line 980
    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v2

    iget-object v3, p0, Lantlr/actions/python/ActionLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-direct {v1, v2, v0, v3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {p1, v1}, Lantlr/Token;->setText(Ljava/lang/String;)V

    goto :goto_2

    :cond_5
    const/4 p1, 0x0

    .line 982
    :goto_2
    iput-object p1, p0, Lantlr/actions/python/ActionLexer;->_returnToken:Lantlr/Token;

    return-void

    .line 972
    :cond_6
    new-instance p1, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, v2}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v0

    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->getLine()I

    move-result v2

    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->getColumn()I

    move-result p0

    invoke-direct {p1, v0, v1, v2, p0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw p1
.end method

.method public nextToken()Lantlr/Token;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/TokenStreamException;
        }
    .end annotation

    .line 131
    :cond_0
    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->resetText()V

    const/4 v0, 0x1

    .line 134
    :try_start_0
    invoke-virtual {p0, v0}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v1

    const/4 v2, 0x3

    if-lt v1, v2, :cond_1

    invoke-virtual {p0, v0}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v1

    const/16 v2, 0xff

    if-gt v1, v2, :cond_1

    .line 135
    invoke-virtual {p0, v0}, Lantlr/actions/python/ActionLexer;->mACTION(Z)V

    .line 136
    iget-object v0, p0, Lantlr/actions/python/ActionLexer;->_returnToken:Lantlr/Token;

    goto :goto_0

    .line 139
    :cond_1
    invoke-virtual {p0, v0}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v1

    const v2, 0xffff

    if-ne v1, v2, :cond_2

    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->uponEOF()V

    invoke-virtual {p0, v0}, Lantlr/actions/python/ActionLexer;->makeToken(I)Lantlr/Token;

    move-result-object v0

    iput-object v0, p0, Lantlr/actions/python/ActionLexer;->_returnToken:Lantlr/Token;

    .line 143
    :goto_0
    iget-object v0, p0, Lantlr/actions/python/ActionLexer;->_returnToken:Lantlr/Token;

    if-eqz v0, :cond_0

    .line 144
    iget-object v0, p0, Lantlr/actions/python/ActionLexer;->_returnToken:Lantlr/Token;

    invoke-virtual {v0}, Lantlr/Token;->getType()I

    move-result v0

    .line 145
    iget-object v1, p0, Lantlr/actions/python/ActionLexer;->_returnToken:Lantlr/Token;

    invoke-virtual {v1, v0}, Lantlr/Token;->setType(I)V

    .line 146
    iget-object p0, p0, Lantlr/actions/python/ActionLexer;->_returnToken:Lantlr/Token;

    return-object p0

    .line 140
    :cond_2
    new-instance v1, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, v0}, Lantlr/actions/python/ActionLexer;->LA(I)C

    move-result v0

    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->getFilename()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->getLine()I

    move-result v3

    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->getColumn()I

    move-result p0

    invoke-direct {v1, v0, v2, v3, p0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw v1
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Lantlr/CharStreamException; {:try_start_0 .. :try_end_0} :catch_1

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

    if-eqz v0, :cond_3

    .line 154
    new-instance v0, Lantlr/TokenStreamIOException;

    check-cast p0, Lantlr/CharStreamIOException;

    iget-object p0, p0, Lantlr/CharStreamIOException;->io:Ljava/io/IOException;

    invoke-direct {v0, p0}, Lantlr/TokenStreamIOException;-><init>(Ljava/io/IOException;)V

    throw v0

    .line 157
    :cond_3
    new-instance v0, Lantlr/TokenStreamException;

    invoke-virtual {p0}, Lantlr/CharStreamException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lantlr/TokenStreamException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public reportError(Lantlr/RecognitionException;)V
    .locals 3

    .line 90
    iget-object v0, p0, Lantlr/actions/python/ActionLexer;->antlrTool:Lantlr/Tool;

    new-instance v1, Ljava/lang/StringBuffer;

    const-string v2, "Syntax error in action: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->getLine()I

    move-result v2

    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->getColumn()I

    move-result p0

    invoke-virtual {v0, p1, v1, v2, p0}, Lantlr/Tool;->error(Ljava/lang/String;Ljava/lang/String;II)V

    return-void
.end method

.method public reportError(Ljava/lang/String;)V
    .locals 3

    .line 97
    iget-object v0, p0, Lantlr/actions/python/ActionLexer;->antlrTool:Lantlr/Tool;

    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->getLine()I

    move-result v2

    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->getColumn()I

    move-result p0

    invoke-virtual {v0, p1, v1, v2, p0}, Lantlr/Tool;->error(Ljava/lang/String;Ljava/lang/String;II)V

    return-void
.end method

.method public reportWarning(Ljava/lang/String;)V
    .locals 3

    .line 102
    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->getFilename()Ljava/lang/String;

    move-result-object v0

    .line 106
    iget-object v1, p0, Lantlr/actions/python/ActionLexer;->antlrTool:Lantlr/Tool;

    if-nez v0, :cond_0

    .line 103
    invoke-virtual {v1, p1}, Lantlr/Tool;->warning(Ljava/lang/String;)V

    return-void

    .line 106
    :cond_0
    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->getFilename()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->getLine()I

    move-result v2

    invoke-virtual {p0}, Lantlr/actions/python/ActionLexer;->getColumn()I

    move-result p0

    invoke-virtual {v1, p1, v0, v2, p0}, Lantlr/Tool;->warning(Ljava/lang/String;Ljava/lang/String;II)V

    return-void
.end method

.method public setLineOffset(I)V
    .locals 0

    .line 81
    invoke-virtual {p0, p1}, Lantlr/actions/python/ActionLexer;->setLine(I)V

    return-void
.end method

.method public setTool(Lantlr/Tool;)V
    .locals 0

    .line 85
    iput-object p1, p0, Lantlr/actions/python/ActionLexer;->antlrTool:Lantlr/Tool;

    return-void
.end method
