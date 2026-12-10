.class public Lorg/antlr/stringtemplate/language/GroupLexer;
.super Lantlr/CharScanner;
.source "GroupLexer.java"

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

    .line 912
    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lorg/antlr/stringtemplate/language/GroupLexer;->mk_tokenSet_0()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lorg/antlr/stringtemplate/language/GroupLexer;->_tokenSet_0:Lantlr/collections/impl/BitSet;

    .line 921
    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lorg/antlr/stringtemplate/language/GroupLexer;->mk_tokenSet_1()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lorg/antlr/stringtemplate/language/GroupLexer;->_tokenSet_1:Lantlr/collections/impl/BitSet;

    .line 929
    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lorg/antlr/stringtemplate/language/GroupLexer;->mk_tokenSet_2()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lorg/antlr/stringtemplate/language/GroupLexer;->_tokenSet_2:Lantlr/collections/impl/BitSet;

    return-void
.end method

.method public constructor <init>(Lantlr/InputBuffer;)V
    .locals 1

    .line 67
    new-instance v0, Lantlr/LexerSharedInputState;

    invoke-direct {v0, p1}, Lantlr/LexerSharedInputState;-><init>(Lantlr/InputBuffer;)V

    invoke-direct {p0, v0}, Lorg/antlr/stringtemplate/language/GroupLexer;-><init>(Lantlr/LexerSharedInputState;)V

    return-void
.end method

.method public constructor <init>(Lantlr/LexerSharedInputState;)V
    .locals 3

    .line 70
    invoke-direct {p0, p1}, Lantlr/CharScanner;-><init>(Lantlr/LexerSharedInputState;)V

    const/4 p1, 0x1

    .line 71
    iput-boolean p1, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->caseSensitiveLiterals:Z

    .line 72
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/GroupLexer;->setCaseSensitive(Z)V

    .line 73
    new-instance p1, Ljava/util/Hashtable;

    invoke-direct {p1}, Ljava/util/Hashtable;-><init>()V

    iput-object p1, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->literals:Ljava/util/Hashtable;

    .line 74
    iget-object p1, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->literals:Ljava/util/Hashtable;

    new-instance v0, Lantlr/ANTLRHashString;

    const-string v1, "default"

    invoke-direct {v0, v1, p0}, Lantlr/ANTLRHashString;-><init>(Ljava/lang/String;Lantlr/CharScanner;)V

    new-instance v1, Ljava/lang/Integer;

    const/16 v2, 0x15

    invoke-direct {v1, v2}, Ljava/lang/Integer;-><init>(I)V

    invoke-virtual {p1, v0, v1}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 75
    iget-object p1, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->literals:Ljava/util/Hashtable;

    new-instance v0, Lantlr/ANTLRHashString;

    const-string v1, "group"

    invoke-direct {v0, v1, p0}, Lantlr/ANTLRHashString;-><init>(Ljava/lang/String;Lantlr/CharScanner;)V

    new-instance v1, Ljava/lang/Integer;

    const/4 v2, 0x4

    invoke-direct {v1, v2}, Ljava/lang/Integer;-><init>(I)V

    invoke-virtual {p1, v0, v1}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 76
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

    .line 61
    new-instance v0, Lantlr/ByteBuffer;

    invoke-direct {v0, p1}, Lantlr/ByteBuffer;-><init>(Ljava/io/InputStream;)V

    invoke-direct {p0, v0}, Lorg/antlr/stringtemplate/language/GroupLexer;-><init>(Lantlr/InputBuffer;)V

    return-void
.end method

.method public constructor <init>(Ljava/io/Reader;)V
    .locals 1

    .line 64
    new-instance v0, Lantlr/CharBuffer;

    invoke-direct {v0, p1}, Lantlr/CharBuffer;-><init>(Ljava/io/Reader;)V

    invoke-direct {p0, v0}, Lorg/antlr/stringtemplate/language/GroupLexer;-><init>(Lantlr/InputBuffer;)V

    return-void
.end method

.method private static final mk_tokenSet_0()[J
    .locals 4

    const/16 v0, 0x800

    .line 906
    new-array v0, v0, [J

    const/4 v1, 0x0

    const-wide v2, -0x400000001L

    .line 907
    aput-wide v2, v0, v1

    const/4 v1, 0x1

    :goto_0
    const/16 v2, 0x3fe

    if-gt v1, v2, :cond_0

    const-wide/16 v2, -0x1

    .line 908
    aput-wide v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    const/16 v1, 0x3ff

    const-wide v2, 0x7fffffffffffffffL

    .line 909
    aput-wide v2, v0, v1

    return-object v0
.end method

.method private static final mk_tokenSet_1()[J
    .locals 4

    const/16 v0, 0x800

    .line 914
    new-array v0, v0, [J

    const/4 v1, 0x0

    const-wide v2, -0x400000001L

    .line 915
    aput-wide v2, v0, v1

    const/4 v1, 0x1

    const-wide/32 v2, -0x10000001

    .line 916
    aput-wide v2, v0, v1

    const/4 v1, 0x2

    :goto_0
    const/16 v2, 0x3fe

    if-gt v1, v2, :cond_0

    const-wide/16 v2, -0x1

    .line 917
    aput-wide v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    const/16 v1, 0x3ff

    const-wide v2, 0x7fffffffffffffffL

    .line 918
    aput-wide v2, v0, v1

    return-object v0
.end method

.method private static final mk_tokenSet_2()[J
    .locals 4

    const/16 v0, 0x800

    .line 923
    new-array v0, v0, [J

    const/4 v1, 0x0

    const-wide/16 v2, -0x2401

    .line 924
    aput-wide v2, v0, v1

    const/4 v1, 0x1

    :goto_0
    const/16 v2, 0x3fe

    if-gt v1, v2, :cond_0

    const-wide/16 v2, -0x1

    .line 925
    aput-wide v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    const/16 v1, 0x3ff

    const-wide v2, 0x7fffffffffffffffL

    .line 926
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

    .line 493
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    .line 501
    iget-object v1, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v1}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v1

    const/16 v2, 0x7b

    .line 502
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(C)V

    .line 503
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2, v1}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    :goto_0
    const/4 v1, 0x1

    .line 508
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v2

    const/16 v3, 0x7d

    if-eq v2, v3, :cond_5

    .line 509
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

    .line 511
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v2

    if-eq v2, v6, :cond_2

    if-ne v2, v5, :cond_1

    .line 514
    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(C)V

    goto :goto_1

    .line 523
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

    .line 527
    :cond_2
    :goto_1
    invoke-virtual {p0, v6}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(C)V

    .line 528
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/GroupLexer;->newline()V

    goto :goto_0

    .line 530
    :cond_3
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v2

    const/16 v5, 0x5c

    if-ne v2, v5, :cond_4

    invoke-virtual {p0, v7}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v2

    if-ne v2, v3, :cond_4

    .line 531
    iget-object v1, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v1}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v1

    .line 532
    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(C)V

    .line 533
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2, v1}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    .line 534
    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(C)V

    goto :goto_0

    .line 536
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

    .line 537
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupLexer;->matchNot(C)V

    goto/16 :goto_0

    .line 545
    :cond_5
    iget-object v1, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v1}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v1

    .line 546
    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(C)V

    .line 547
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2, v1}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    if-eqz p1, :cond_6

    const/16 p1, 0x12

    .line 549
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/GroupLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    .line 550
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

    .line 552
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

    .line 712
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/16 v1, 0x3d

    .line 716
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(C)V

    if-eqz p1, :cond_0

    const/16 p1, 0x11

    .line 718
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/GroupLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    .line 719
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

    .line 721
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

    .line 556
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/16 v1, 0x40

    .line 560
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(C)V

    if-eqz p1, :cond_0

    const/16 p1, 0xa

    .line 562
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/GroupLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    .line 563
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

    .line 565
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

    .line 386
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    .line 390
    iget-object v1, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v1}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v1

    .line 391
    const-string v2, "<<"

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(Ljava/lang/String;)V

    .line 392
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2, v1}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    const/4 v1, 0x1

    .line 394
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

    .line 396
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v2

    if-eq v2, v6, :cond_2

    if-ne v2, v4, :cond_1

    .line 399
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    .line 400
    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(C)V

    .line 401
    iget-object v7, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v7, v2}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    goto :goto_0

    .line 410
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

    .line 414
    :cond_2
    :goto_0
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    .line 415
    invoke-virtual {p0, v6}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(C)V

    .line 416
    iget-object v7, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v7, v2}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    .line 417
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/GroupLexer;->newline()V

    goto :goto_1

    .line 419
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

    .line 430
    :goto_1
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v2

    const/16 v7, 0x3e

    if-ne v2, v7, :cond_4

    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v2

    if-eq v2, v7, :cond_c

    .line 431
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

    .line 432
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    .line 433
    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(C)V

    .line 434
    iget-object v7, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v7, v2}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    .line 435
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    .line 436
    invoke-virtual {p0, v6}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(C)V

    .line 437
    iget-object v7, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v7, v2}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    .line 438
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/GroupLexer;->newline()V

    goto :goto_1

    .line 440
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

    .line 441
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    .line 442
    invoke-virtual {p0, v6}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(C)V

    .line 443
    iget-object v7, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v7, v2}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    .line 444
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/GroupLexer;->newline()V

    goto :goto_1

    .line 446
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

    .line 448
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v2

    if-eq v2, v6, :cond_9

    if-ne v2, v4, :cond_8

    .line 451
    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(C)V

    goto :goto_2

    .line 460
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

    .line 464
    :cond_9
    :goto_2
    invoke-virtual {p0, v6}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(C)V

    .line 465
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/GroupLexer;->newline()V

    goto/16 :goto_1

    .line 467
    :cond_a
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v2

    const/16 v8, 0x5c

    if-ne v2, v8, :cond_b

    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v2

    if-ne v2, v7, :cond_b

    .line 468
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v2

    .line 469
    invoke-virtual {p0, v8}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(C)V

    .line 470
    iget-object v8, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v8, v2}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    .line 471
    invoke-virtual {p0, v7}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(C)V

    goto/16 :goto_1

    .line 473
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

    .line 474
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/GroupLexer;->matchNot(C)V

    goto/16 :goto_1

    .line 482
    :cond_c
    iget-object v1, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v1}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v1

    .line 483
    const-string v2, ">>"

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(Ljava/lang/String;)V

    .line 484
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2, v1}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    if-eqz p1, :cond_d

    const/16 p1, 0x10

    .line 486
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/GroupLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    .line 487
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

    .line 489
    :goto_3
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->_returnToken:Lantlr/Token;

    return-void

    .line 422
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

    .line 673
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/16 v1, 0x3a

    .line 677
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(C)V

    if-eqz p1, :cond_0

    const/4 p1, 0x6

    .line 679
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/GroupLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    .line 680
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

    .line 682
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

    .line 621
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/16 v1, 0x2c

    .line 625
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(C)V

    if-eqz p1, :cond_0

    const/16 p1, 0x8

    .line 627
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/GroupLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    .line 628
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

    .line 630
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

    .line 647
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    .line 651
    const-string v1, "::="

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(Ljava/lang/String;)V

    if-eqz p1, :cond_0

    const/16 p1, 0xe

    .line 653
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/GroupLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    .line 654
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

    .line 656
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

    .line 634
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/16 v1, 0x2e

    .line 638
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(C)V

    if-eqz p1, :cond_0

    const/16 p1, 0xb

    .line 640
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/GroupLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    .line 641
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

    .line 643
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

    .line 248
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/4 v1, 0x1

    .line 253
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v2

    const/16 v3, 0x7a

    const/16 v4, 0x61

    const/16 v5, 0x5a

    const/16 v6, 0x41

    const/16 v7, 0x5f

    packed-switch v2, :pswitch_data_0

    .line 283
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

    .line 262
    :pswitch_1
    invoke-virtual {p0, v4, v3}, Lorg/antlr/stringtemplate/language/GroupLexer;->matchRange(CC)V

    goto :goto_0

    .line 278
    :pswitch_2
    invoke-virtual {p0, v7}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(C)V

    goto :goto_0

    .line 273
    :pswitch_3
    invoke-virtual {p0, v6, v5}, Lorg/antlr/stringtemplate/language/GroupLexer;->matchRange(CC)V

    .line 290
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

    .line 337
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupLexer;->testLiteralsTable(I)I

    move-result v1

    if-eqz p1, :cond_0

    const/4 p1, -0x1

    if-eq v1, p1, :cond_0

    .line 339
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    .line 340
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

    .line 342
    :goto_1
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->_returnToken:Lantlr/Token;

    return-void

    .line 299
    :pswitch_4
    invoke-virtual {p0, v4, v3}, Lorg/antlr/stringtemplate/language/GroupLexer;->matchRange(CC)V

    goto :goto_0

    .line 310
    :pswitch_5
    invoke-virtual {p0, v6, v5}, Lorg/antlr/stringtemplate/language/GroupLexer;->matchRange(CC)V

    goto :goto_0

    :pswitch_6
    const/16 v2, 0x30

    const/16 v8, 0x39

    .line 317
    invoke-virtual {p0, v2, v8}, Lorg/antlr/stringtemplate/language/GroupLexer;->matchRange(CC)V

    goto :goto_0

    .line 327
    :cond_1
    invoke-virtual {p0, v7}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(C)V

    goto :goto_0

    .line 322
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

    .line 595
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/16 v1, 0x5b

    .line 599
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(C)V

    if-eqz p1, :cond_0

    const/16 p1, 0x13

    .line 601
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/GroupLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    .line 602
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

    .line 604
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

    .line 569
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/16 v1, 0x28

    .line 573
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(C)V

    if-eqz p1, :cond_0

    const/16 p1, 0xc

    .line 575
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/GroupLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    .line 576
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

    .line 578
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

    .line 791
    iget-object p1, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {p1}, Lantlr/ANTLRStringBuffer;->length()I

    .line 795
    const-string p1, "/*"

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(Ljava/lang/String;)V

    :goto_0
    const/4 p1, 0x1

    .line 800
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v0

    const/16 v1, 0x2a

    const/4 v2, 0x2

    if-ne v0, v1, :cond_0

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v0

    const/16 v1, 0x2f

    if-eq v0, v1, :cond_5

    .line 801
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

    .line 803
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v0

    if-eq v0, v4, :cond_3

    if-ne v0, v3, :cond_2

    .line 806
    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(C)V

    goto :goto_1

    .line 815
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

    .line 819
    :cond_3
    :goto_1
    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(C)V

    .line 820
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/GroupLexer;->newline()V

    goto :goto_0

    .line 822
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

    .line 823
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/GroupLexer;->matchNot(C)V

    goto :goto_0

    .line 831
    :cond_5
    const-string p1, "*/"

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(Ljava/lang/String;)V

    const/4 p1, 0x0

    .line 837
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

    .line 725
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/16 v1, 0x3f

    .line 729
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(C)V

    if-eqz p1, :cond_0

    const/16 p1, 0x18

    .line 731
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/GroupLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    .line 732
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

    .line 734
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

    .line 699
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/16 v1, 0x2b

    .line 703
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(C)V

    if-eqz p1, :cond_0

    const/16 p1, 0x17

    .line 705
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/GroupLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    .line 706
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

    .line 708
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

    .line 608
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/16 v1, 0x5d

    .line 612
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(C)V

    if-eqz p1, :cond_0

    const/16 p1, 0x14

    .line 614
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/GroupLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    .line 615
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

    .line 617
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

    .line 582
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/16 v1, 0x29

    .line 586
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(C)V

    if-eqz p1, :cond_0

    const/16 p1, 0xd

    .line 588
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/GroupLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    .line 589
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

    .line 591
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

    .line 660
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/16 v1, 0x3b

    .line 664
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(C)V

    if-eqz p1, :cond_0

    const/16 p1, 0x9

    .line 666
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/GroupLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    .line 667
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

    .line 669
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

    .line 738
    iget-object p1, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {p1}, Lantlr/ANTLRStringBuffer;->length()I

    .line 742
    const-string p1, "//"

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(Ljava/lang/String;)V

    .line 746
    :goto_0
    sget-object p1, Lorg/antlr/stringtemplate/language/GroupLexer;->_tokenSet_2:Lantlr/collections/impl/BitSet;

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v1

    invoke-virtual {p1, v1}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 748
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(Lantlr/collections/impl/BitSet;)V

    goto :goto_0

    .line 758
    :cond_0
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result p1

    const/16 v1, 0xd

    const/16 v2, 0xa

    if-eq p1, v2, :cond_1

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result p1

    if-ne p1, v1, :cond_4

    .line 760
    :cond_1
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result p1

    if-eq p1, v2, :cond_3

    if-ne p1, v1, :cond_2

    .line 763
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(C)V

    goto :goto_1

    .line 772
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

    .line 776
    :cond_3
    :goto_1
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(C)V

    .line 782
    :cond_4
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/GroupLexer;->newline()V

    const/4 p1, 0x0

    .line 787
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

    .line 686
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/16 v1, 0x2a

    .line 690
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(C)V

    if-eqz p1, :cond_0

    const/16 p1, 0x16

    .line 692
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/GroupLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    .line 693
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

    .line 695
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

    .line 346
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    .line 350
    iget-object v1, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v1}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v1

    const/16 v2, 0x22

    .line 351
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(C)V

    .line 352
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3, v1}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    :goto_0
    const/4 v1, 0x1

    .line 356
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v3

    const/4 v4, 0x2

    const/16 v5, 0x5c

    if-ne v3, v5, :cond_0

    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v3

    if-ne v3, v2, :cond_0

    .line 357
    iget-object v1, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v1}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v1

    .line 358
    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(C)V

    .line 359
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3, v1}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    .line 360
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(C)V

    goto :goto_0

    .line 362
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

    .line 363
    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(C)V

    .line 364
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/GroupLexer;->matchNot(C)V

    goto :goto_0

    .line 366
    :cond_1
    sget-object v3, Lorg/antlr/stringtemplate/language/GroupLexer;->_tokenSet_1:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v1

    invoke-virtual {v3, v1}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 367
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/GroupLexer;->matchNot(C)V

    goto :goto_0

    .line 375
    :cond_2
    iget-object v1, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v1}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v1

    .line 376
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(C)V

    .line 377
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2, v1}, Lantlr/ANTLRStringBuffer;->setLength(I)V

    if-eqz p1, :cond_3

    const/16 p1, 0xf

    .line 379
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/GroupLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    .line 380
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

    .line 382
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

    .line 841
    iget-object p1, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {p1}, Lantlr/ANTLRStringBuffer;->length()I

    const/4 p1, 0x0

    :goto_0
    const/4 v0, 0x1

    .line 849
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

    .line 901
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->_returnToken:Lantlr/Token;

    return-void

    .line 890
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

    .line 852
    :cond_1
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(C)V

    goto :goto_2

    .line 862
    :cond_2
    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(C)V

    goto :goto_2

    .line 868
    :cond_3
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v1

    if-eq v1, v3, :cond_5

    if-ne v1, v2, :cond_4

    .line 871
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(C)V

    goto :goto_1

    .line 880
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

    .line 884
    :cond_5
    :goto_1
    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/GroupLexer;->match(C)V

    .line 885
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/GroupLexer;->newline()V

    goto :goto_2

    .line 857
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

    .line 85
    :cond_0
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/GroupLexer;->resetText()V

    const/4 v0, 0x1

    .line 88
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

    .line 206
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v1

    const/4 v2, 0x2

    const/16 v3, 0x3a

    if-ne v1, v3, :cond_1

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v1

    if-ne v1, v3, :cond_1

    .line 207
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/GroupLexer;->mDEFINED_TO_BE(Z)V

    .line 208
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->_returnToken:Lantlr/Token;

    goto/16 :goto_0

    .line 210
    :cond_1
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v1

    const/16 v4, 0x2f

    if-ne v1, v4, :cond_2

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v1

    if-ne v1, v4, :cond_2

    .line 211
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/GroupLexer;->mSL_COMMENT(Z)V

    .line 212
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->_returnToken:Lantlr/Token;

    goto/16 :goto_0

    .line 214
    :cond_2
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v1

    if-ne v1, v4, :cond_3

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v1

    const/16 v2, 0x2a

    if-ne v1, v2, :cond_3

    .line 215
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/GroupLexer;->mML_COMMENT(Z)V

    .line 216
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->_returnToken:Lantlr/Token;

    goto/16 :goto_0

    .line 218
    :cond_3
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/GroupLexer;->LA(I)C

    move-result v1

    if-ne v1, v3, :cond_4

    .line 219
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/GroupLexer;->mCOLON(Z)V

    .line 220
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->_returnToken:Lantlr/Token;

    goto/16 :goto_0

    .line 223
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

    .line 224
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

    .line 122
    :pswitch_0
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/GroupLexer;->mANONYMOUS_TEMPLATE(Z)V

    .line 123
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->_returnToken:Lantlr/Token;

    goto/16 :goto_0

    .line 146
    :pswitch_1
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/GroupLexer;->mLBRACK(Z)V

    .line 147
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->_returnToken:Lantlr/Token;

    goto :goto_0

    .line 128
    :pswitch_2
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/GroupLexer;->mAT(Z)V

    .line 129
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->_returnToken:Lantlr/Token;

    goto :goto_0

    .line 194
    :pswitch_3
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/GroupLexer;->mOPTIONAL(Z)V

    .line 195
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->_returnToken:Lantlr/Token;

    goto :goto_0

    .line 188
    :pswitch_4
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/GroupLexer;->mASSIGN(Z)V

    .line 189
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->_returnToken:Lantlr/Token;

    goto :goto_0

    .line 116
    :pswitch_5
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/GroupLexer;->mBIGSTRING(Z)V

    .line 117
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->_returnToken:Lantlr/Token;

    goto :goto_0

    .line 170
    :pswitch_6
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/GroupLexer;->mSEMI(Z)V

    .line 171
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->_returnToken:Lantlr/Token;

    goto :goto_0

    .line 158
    :pswitch_7
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/GroupLexer;->mCOMMA(Z)V

    .line 159
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->_returnToken:Lantlr/Token;

    goto :goto_0

    .line 182
    :pswitch_8
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/GroupLexer;->mPLUS(Z)V

    .line 183
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->_returnToken:Lantlr/Token;

    goto :goto_0

    .line 176
    :pswitch_9
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/GroupLexer;->mSTAR(Z)V

    .line 177
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->_returnToken:Lantlr/Token;

    goto :goto_0

    .line 140
    :pswitch_a
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/GroupLexer;->mRPAREN(Z)V

    .line 141
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->_returnToken:Lantlr/Token;

    goto :goto_0

    .line 134
    :pswitch_b
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/GroupLexer;->mLPAREN(Z)V

    .line 135
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->_returnToken:Lantlr/Token;

    goto :goto_0

    .line 104
    :cond_6
    :pswitch_c
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/GroupLexer;->mID(Z)V

    .line 105
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->_returnToken:Lantlr/Token;

    goto :goto_0

    .line 152
    :cond_7
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/GroupLexer;->mRBRACK(Z)V

    .line 153
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->_returnToken:Lantlr/Token;

    goto :goto_0

    .line 164
    :cond_8
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/GroupLexer;->mDOT(Z)V

    .line 165
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->_returnToken:Lantlr/Token;

    goto :goto_0

    .line 110
    :cond_9
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/GroupLexer;->mSTRING(Z)V

    .line 111
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->_returnToken:Lantlr/Token;

    goto :goto_0

    .line 201
    :cond_a
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/GroupLexer;->mWS(Z)V

    .line 202
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->_returnToken:Lantlr/Token;

    .line 227
    :goto_0
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->_returnToken:Lantlr/Token;

    if-eqz v0, :cond_0

    .line 228
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->_returnToken:Lantlr/Token;

    invoke-virtual {v0}, Lantlr/Token;->getType()I

    move-result v0

    .line 229
    iget-object v1, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->_returnToken:Lantlr/Token;

    invoke-virtual {v1, v0}, Lantlr/Token;->setType(I)V

    .line 230
    iget-object p0, p0, Lorg/antlr/stringtemplate/language/GroupLexer;->_returnToken:Lantlr/Token;
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Lantlr/CharStreamException; {:try_start_0 .. :try_end_0} :catch_1

    return-object p0

    :catch_0
    move-exception p0

    .line 233
    :try_start_1
    new-instance v0, Lantlr/TokenStreamRecognitionException;

    invoke-direct {v0, p0}, Lantlr/TokenStreamRecognitionException;-><init>(Lantlr/RecognitionException;)V

    throw v0
    :try_end_1
    .catch Lantlr/CharStreamException; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    move-exception p0

    .line 237
    instance-of v0, p0, Lantlr/CharStreamIOException;

    if-eqz v0, :cond_b

    .line 238
    new-instance v0, Lantlr/TokenStreamIOException;

    check-cast p0, Lantlr/CharStreamIOException;

    iget-object p0, p0, Lantlr/CharStreamIOException;->io:Ljava/io/IOException;

    invoke-direct {v0, p0}, Lantlr/TokenStreamIOException;-><init>(Ljava/io/IOException;)V

    throw v0

    .line 241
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
