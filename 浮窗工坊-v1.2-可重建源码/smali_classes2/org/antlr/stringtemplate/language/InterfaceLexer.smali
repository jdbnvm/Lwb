.class public Lorg/antlr/stringtemplate/language/InterfaceLexer;
.super Lantlr/CharScanner;
.source "InterfaceLexer.java"

# interfaces
.implements Lorg/antlr/stringtemplate/language/InterfaceParserTokenTypes;
.implements Lantlr/TokenStream;


# static fields
.field public static final _tokenSet_0:Lantlr/collections/impl/BitSet;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 516
    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lorg/antlr/stringtemplate/language/InterfaceLexer;->mk_tokenSet_0()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lorg/antlr/stringtemplate/language/InterfaceLexer;->_tokenSet_0:Lantlr/collections/impl/BitSet;

    return-void
.end method

.method public constructor <init>(Lantlr/InputBuffer;)V
    .locals 1

    .line 67
    new-instance v0, Lantlr/LexerSharedInputState;

    invoke-direct {v0, p1}, Lantlr/LexerSharedInputState;-><init>(Lantlr/InputBuffer;)V

    invoke-direct {p0, v0}, Lorg/antlr/stringtemplate/language/InterfaceLexer;-><init>(Lantlr/LexerSharedInputState;)V

    return-void
.end method

.method public constructor <init>(Lantlr/LexerSharedInputState;)V
    .locals 3

    .line 70
    invoke-direct {p0, p1}, Lantlr/CharScanner;-><init>(Lantlr/LexerSharedInputState;)V

    const/4 p1, 0x1

    .line 71
    iput-boolean p1, p0, Lorg/antlr/stringtemplate/language/InterfaceLexer;->caseSensitiveLiterals:Z

    .line 72
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/InterfaceLexer;->setCaseSensitive(Z)V

    .line 73
    new-instance p1, Ljava/util/Hashtable;

    invoke-direct {p1}, Ljava/util/Hashtable;-><init>()V

    iput-object p1, p0, Lorg/antlr/stringtemplate/language/InterfaceLexer;->literals:Ljava/util/Hashtable;

    .line 74
    iget-object p1, p0, Lorg/antlr/stringtemplate/language/InterfaceLexer;->literals:Ljava/util/Hashtable;

    new-instance v0, Lantlr/ANTLRHashString;

    const-string v1, "interface"

    invoke-direct {v0, v1, p0}, Lantlr/ANTLRHashString;-><init>(Ljava/lang/String;Lantlr/CharScanner;)V

    new-instance v1, Ljava/lang/Integer;

    const/4 v2, 0x4

    invoke-direct {v1, v2}, Ljava/lang/Integer;-><init>(I)V

    invoke-virtual {p1, v0, v1}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 75
    iget-object p1, p0, Lorg/antlr/stringtemplate/language/InterfaceLexer;->literals:Ljava/util/Hashtable;

    new-instance v0, Lantlr/ANTLRHashString;

    const-string v1, "optional"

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

    invoke-direct {p0, v0}, Lorg/antlr/stringtemplate/language/InterfaceLexer;-><init>(Lantlr/InputBuffer;)V

    return-void
.end method

.method public constructor <init>(Ljava/io/Reader;)V
    .locals 1

    .line 64
    new-instance v0, Lantlr/CharBuffer;

    invoke-direct {v0, p1}, Lantlr/CharBuffer;-><init>(Ljava/io/Reader;)V

    invoke-direct {p0, v0}, Lorg/antlr/stringtemplate/language/InterfaceLexer;-><init>(Lantlr/InputBuffer;)V

    return-void
.end method

.method private static final mk_tokenSet_0()[J
    .locals 4

    const/16 v0, 0x800

    .line 510
    new-array v0, v0, [J

    const/4 v1, 0x0

    const-wide/16 v2, -0x2401

    .line 511
    aput-wide v2, v0, v1

    const/4 v1, 0x1

    :goto_0
    const/16 v2, 0x3fe

    if-gt v1, v2, :cond_0

    const-wide/16 v2, -0x1

    .line 512
    aput-wide v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    const/16 v1, 0x3ff

    const-wide v2, 0x7fffffffffffffffL

    .line 513
    aput-wide v2, v0, v1

    return-object v0
.end method


# virtual methods
.method public final mCOLON(Z)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/CharStreamException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    .line 329
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/InterfaceLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/16 v1, 0x3a

    .line 333
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/InterfaceLexer;->match(C)V

    if-eqz p1, :cond_0

    const/16 p1, 0xb

    .line 335
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/InterfaceLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    .line 336
    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/InterfaceLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v2

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/InterfaceLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-direct {v1, v2, v0, v3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {p1, v1}, Lantlr/Token;->setText(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 338
    :goto_0
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/InterfaceLexer;->_returnToken:Lantlr/Token;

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

    .line 303
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/InterfaceLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/16 v1, 0x2c

    .line 307
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/InterfaceLexer;->match(C)V

    if-eqz p1, :cond_0

    const/16 p1, 0xa

    .line 309
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/InterfaceLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    .line 310
    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/InterfaceLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v2

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/InterfaceLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-direct {v1, v2, v0, v3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {p1, v1}, Lantlr/Token;->setText(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 312
    :goto_0
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/InterfaceLexer;->_returnToken:Lantlr/Token;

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

    .line 180
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/InterfaceLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/4 v1, 0x1

    .line 185
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/InterfaceLexer;->LA(I)C

    move-result v2

    const/16 v3, 0x7a

    const/16 v4, 0x61

    const/16 v5, 0x5a

    const/16 v6, 0x41

    const/16 v7, 0x5f

    packed-switch v2, :pswitch_data_0

    .line 215
    :pswitch_0
    new-instance p1, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/InterfaceLexer;->LA(I)C

    move-result v0

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/InterfaceLexer;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/InterfaceLexer;->getLine()I

    move-result v2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/InterfaceLexer;->getColumn()I

    move-result p0

    invoke-direct {p1, v0, v1, v2, p0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw p1

    .line 194
    :pswitch_1
    invoke-virtual {p0, v4, v3}, Lorg/antlr/stringtemplate/language/InterfaceLexer;->matchRange(CC)V

    goto :goto_0

    .line 210
    :pswitch_2
    invoke-virtual {p0, v7}, Lorg/antlr/stringtemplate/language/InterfaceLexer;->match(C)V

    goto :goto_0

    .line 205
    :pswitch_3
    invoke-virtual {p0, v6, v5}, Lorg/antlr/stringtemplate/language/InterfaceLexer;->matchRange(CC)V

    .line 222
    :goto_0
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/InterfaceLexer;->LA(I)C

    move-result v2

    const/16 v8, 0x2d

    if-eq v2, v8, :cond_2

    if-eq v2, v7, :cond_1

    packed-switch v2, :pswitch_data_1

    packed-switch v2, :pswitch_data_2

    packed-switch v2, :pswitch_data_3

    if-eqz p1, :cond_0

    const/4 p1, 0x5

    .line 270
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/InterfaceLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    .line 271
    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/InterfaceLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v2

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/InterfaceLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-direct {v1, v2, v0, v3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {p1, v1}, Lantlr/Token;->setText(Ljava/lang/String;)V

    goto :goto_1

    :cond_0
    const/4 p1, 0x0

    .line 273
    :goto_1
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/InterfaceLexer;->_returnToken:Lantlr/Token;

    return-void

    .line 231
    :pswitch_4
    invoke-virtual {p0, v4, v3}, Lorg/antlr/stringtemplate/language/InterfaceLexer;->matchRange(CC)V

    goto :goto_0

    .line 242
    :pswitch_5
    invoke-virtual {p0, v6, v5}, Lorg/antlr/stringtemplate/language/InterfaceLexer;->matchRange(CC)V

    goto :goto_0

    :pswitch_6
    const/16 v2, 0x30

    const/16 v8, 0x39

    .line 249
    invoke-virtual {p0, v2, v8}, Lorg/antlr/stringtemplate/language/InterfaceLexer;->matchRange(CC)V

    goto :goto_0

    .line 259
    :cond_1
    invoke-virtual {p0, v7}, Lorg/antlr/stringtemplate/language/InterfaceLexer;->match(C)V

    goto :goto_0

    .line 254
    :cond_2
    invoke-virtual {p0, v8}, Lorg/antlr/stringtemplate/language/InterfaceLexer;->match(C)V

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

.method public final mLPAREN(Z)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/CharStreamException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    .line 277
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/InterfaceLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/16 v1, 0x28

    .line 281
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/InterfaceLexer;->match(C)V

    if-eqz p1, :cond_0

    const/16 p1, 0x8

    .line 283
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/InterfaceLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    .line 284
    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/InterfaceLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v2

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/InterfaceLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-direct {v1, v2, v0, v3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {p1, v1}, Lantlr/Token;->setText(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 286
    :goto_0
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/InterfaceLexer;->_returnToken:Lantlr/Token;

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

    .line 395
    iget-object p1, p0, Lorg/antlr/stringtemplate/language/InterfaceLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {p1}, Lantlr/ANTLRStringBuffer;->length()I

    .line 399
    const-string p1, "/*"

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/InterfaceLexer;->match(Ljava/lang/String;)V

    :goto_0
    const/4 p1, 0x1

    .line 404
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/InterfaceLexer;->LA(I)C

    move-result v0

    const/16 v1, 0x2a

    const/4 v2, 0x2

    if-ne v0, v1, :cond_0

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/InterfaceLexer;->LA(I)C

    move-result v0

    const/16 v1, 0x2f

    if-eq v0, v1, :cond_5

    .line 405
    :cond_0
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/InterfaceLexer;->LA(I)C

    move-result v0

    const v1, 0xfffe

    const/16 v3, 0xd

    const/16 v4, 0xa

    if-eq v0, v4, :cond_1

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/InterfaceLexer;->LA(I)C

    move-result v0

    if-ne v0, v3, :cond_4

    :cond_1
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/InterfaceLexer;->LA(I)C

    move-result v0

    if-ltz v0, :cond_4

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/InterfaceLexer;->LA(I)C

    move-result v0

    if-gt v0, v1, :cond_4

    .line 407
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/InterfaceLexer;->LA(I)C

    move-result v0

    if-eq v0, v4, :cond_3

    if-ne v0, v3, :cond_2

    .line 410
    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/InterfaceLexer;->match(C)V

    goto :goto_1

    .line 419
    :cond_2
    new-instance v0, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/InterfaceLexer;->LA(I)C

    move-result p1

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/InterfaceLexer;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/InterfaceLexer;->getLine()I

    move-result v2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/InterfaceLexer;->getColumn()I

    move-result p0

    invoke-direct {v0, p1, v1, v2, p0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw v0

    .line 423
    :cond_3
    :goto_1
    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/InterfaceLexer;->match(C)V

    .line 424
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/InterfaceLexer;->newline()V

    goto :goto_0

    .line 426
    :cond_4
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/InterfaceLexer;->LA(I)C

    move-result v0

    if-ltz v0, :cond_5

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/InterfaceLexer;->LA(I)C

    move-result p1

    if-gt p1, v1, :cond_5

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/InterfaceLexer;->LA(I)C

    move-result p1

    if-ltz p1, :cond_5

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/InterfaceLexer;->LA(I)C

    move-result p1

    if-gt p1, v1, :cond_5

    const p1, 0xffff

    .line 427
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/InterfaceLexer;->matchNot(C)V

    goto :goto_0

    .line 435
    :cond_5
    const-string p1, "*/"

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/InterfaceLexer;->match(Ljava/lang/String;)V

    const/4 p1, 0x0

    .line 441
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/InterfaceLexer;->_returnToken:Lantlr/Token;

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

    .line 290
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/InterfaceLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/16 v1, 0x29

    .line 294
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/InterfaceLexer;->match(C)V

    if-eqz p1, :cond_0

    const/16 p1, 0x9

    .line 296
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/InterfaceLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    .line 297
    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/InterfaceLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v2

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/InterfaceLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-direct {v1, v2, v0, v3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {p1, v1}, Lantlr/Token;->setText(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 299
    :goto_0
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/InterfaceLexer;->_returnToken:Lantlr/Token;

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

    .line 316
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/InterfaceLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v0}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v0

    const/16 v1, 0x3b

    .line 320
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/InterfaceLexer;->match(C)V

    if-eqz p1, :cond_0

    const/4 p1, 0x6

    .line 322
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/InterfaceLexer;->makeToken(I)Lantlr/Token;

    move-result-object p1

    .line 323
    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/InterfaceLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v2}, Lantlr/ANTLRStringBuffer;->getBuffer()[C

    move-result-object v2

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/InterfaceLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {v3}, Lantlr/ANTLRStringBuffer;->length()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-direct {v1, v2, v0, v3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {p1, v1}, Lantlr/Token;->setText(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 325
    :goto_0
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/InterfaceLexer;->_returnToken:Lantlr/Token;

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

    .line 342
    iget-object p1, p0, Lorg/antlr/stringtemplate/language/InterfaceLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {p1}, Lantlr/ANTLRStringBuffer;->length()I

    .line 346
    const-string p1, "//"

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/InterfaceLexer;->match(Ljava/lang/String;)V

    .line 350
    :goto_0
    sget-object p1, Lorg/antlr/stringtemplate/language/InterfaceLexer;->_tokenSet_0:Lantlr/collections/impl/BitSet;

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/InterfaceLexer;->LA(I)C

    move-result v1

    invoke-virtual {p1, v1}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 352
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/InterfaceLexer;->match(Lantlr/collections/impl/BitSet;)V

    goto :goto_0

    .line 362
    :cond_0
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/InterfaceLexer;->LA(I)C

    move-result p1

    const/16 v1, 0xd

    const/16 v2, 0xa

    if-eq p1, v2, :cond_1

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/InterfaceLexer;->LA(I)C

    move-result p1

    if-ne p1, v1, :cond_4

    .line 364
    :cond_1
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/InterfaceLexer;->LA(I)C

    move-result p1

    if-eq p1, v2, :cond_3

    if-ne p1, v1, :cond_2

    .line 367
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/InterfaceLexer;->match(C)V

    goto :goto_1

    .line 376
    :cond_2
    new-instance p1, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/InterfaceLexer;->LA(I)C

    move-result v0

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/InterfaceLexer;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/InterfaceLexer;->getLine()I

    move-result v2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/InterfaceLexer;->getColumn()I

    move-result p0

    invoke-direct {p1, v0, v1, v2, p0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw p1

    .line 380
    :cond_3
    :goto_1
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/InterfaceLexer;->match(C)V

    .line 386
    :cond_4
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/InterfaceLexer;->newline()V

    const/4 p1, 0x0

    .line 391
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/InterfaceLexer;->_returnToken:Lantlr/Token;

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

    .line 445
    iget-object p1, p0, Lorg/antlr/stringtemplate/language/InterfaceLexer;->text:Lantlr/ANTLRStringBuffer;

    invoke-virtual {p1}, Lantlr/ANTLRStringBuffer;->length()I

    const/4 p1, 0x0

    :goto_0
    const/4 v0, 0x1

    .line 453
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/InterfaceLexer;->LA(I)C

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

    .line 505
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/InterfaceLexer;->_returnToken:Lantlr/Token;

    return-void

    .line 494
    :cond_0
    new-instance p1, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/InterfaceLexer;->LA(I)C

    move-result v0

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/InterfaceLexer;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/InterfaceLexer;->getLine()I

    move-result v2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/InterfaceLexer;->getColumn()I

    move-result p0

    invoke-direct {p1, v0, v1, v2, p0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw p1

    .line 456
    :cond_1
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/InterfaceLexer;->match(C)V

    goto :goto_2

    .line 466
    :cond_2
    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/InterfaceLexer;->match(C)V

    goto :goto_2

    .line 472
    :cond_3
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/InterfaceLexer;->LA(I)C

    move-result v1

    if-eq v1, v3, :cond_5

    if-ne v1, v2, :cond_4

    .line 475
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/InterfaceLexer;->match(C)V

    goto :goto_1

    .line 484
    :cond_4
    new-instance p1, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/InterfaceLexer;->LA(I)C

    move-result v0

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/InterfaceLexer;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/InterfaceLexer;->getLine()I

    move-result v2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/InterfaceLexer;->getColumn()I

    move-result p0

    invoke-direct {p1, v0, v1, v2, p0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw p1

    .line 488
    :cond_5
    :goto_1
    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/InterfaceLexer;->match(C)V

    .line 489
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/InterfaceLexer;->newline()V

    goto :goto_2

    .line 461
    :cond_6
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/InterfaceLexer;->match(C)V

    :goto_2
    add-int/lit8 p1, p1, 0x1

    goto :goto_0
.end method

.method public nextToken()Lantlr/Token;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/TokenStreamException;
        }
    .end annotation

    .line 84
    :cond_0
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/InterfaceLexer;->resetText()V

    const/4 v0, 0x1

    .line 87
    :try_start_0
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/InterfaceLexer;->LA(I)C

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

    const/16 v2, 0x2c

    if-eq v1, v2, :cond_9

    const/16 v2, 0x5f

    if-eq v1, v2, :cond_8

    const/16 v2, 0x28

    if-eq v1, v2, :cond_7

    const/16 v2, 0x29

    if-eq v1, v2, :cond_6

    const/16 v2, 0x3a

    if-eq v1, v2, :cond_5

    const/16 v2, 0x3b

    if-eq v1, v2, :cond_4

    packed-switch v1, :pswitch_data_0

    packed-switch v1, :pswitch_data_1

    .line 145
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/InterfaceLexer;->LA(I)C

    move-result v1

    const/4 v2, 0x2

    const/16 v3, 0x2f

    if-ne v1, v3, :cond_1

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/InterfaceLexer;->LA(I)C

    move-result v1

    if-ne v1, v3, :cond_1

    .line 146
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/InterfaceLexer;->mSL_COMMENT(Z)V

    .line 147
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/InterfaceLexer;->_returnToken:Lantlr/Token;

    goto :goto_0

    .line 149
    :cond_1
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/InterfaceLexer;->LA(I)C

    move-result v1

    if-ne v1, v3, :cond_2

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/InterfaceLexer;->LA(I)C

    move-result v1

    const/16 v2, 0x2a

    if-ne v1, v2, :cond_2

    .line 150
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/InterfaceLexer;->mML_COMMENT(Z)V

    .line 151
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/InterfaceLexer;->_returnToken:Lantlr/Token;

    goto :goto_0

    .line 154
    :cond_2
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/InterfaceLexer;->LA(I)C

    move-result v1

    const v2, 0xffff

    if-ne v1, v2, :cond_3

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/InterfaceLexer;->uponEOF()V

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/InterfaceLexer;->makeToken(I)Lantlr/Token;

    move-result-object v0

    iput-object v0, p0, Lorg/antlr/stringtemplate/language/InterfaceLexer;->_returnToken:Lantlr/Token;

    goto :goto_0

    .line 155
    :cond_3
    new-instance v1, Lantlr/NoViableAltForCharException;

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/InterfaceLexer;->LA(I)C

    move-result v0

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/InterfaceLexer;->getFilename()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/InterfaceLexer;->getLine()I

    move-result v3

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/InterfaceLexer;->getColumn()I

    move-result p0

    invoke-direct {v1, v0, v2, v3, p0}, Lantlr/NoViableAltForCharException;-><init>(CLjava/lang/String;II)V

    throw v1

    .line 127
    :cond_4
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/InterfaceLexer;->mSEMI(Z)V

    .line 128
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/InterfaceLexer;->_returnToken:Lantlr/Token;

    goto :goto_0

    .line 133
    :cond_5
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/InterfaceLexer;->mCOLON(Z)V

    .line 134
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/InterfaceLexer;->_returnToken:Lantlr/Token;

    goto :goto_0

    .line 115
    :cond_6
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/InterfaceLexer;->mRPAREN(Z)V

    .line 116
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/InterfaceLexer;->_returnToken:Lantlr/Token;

    goto :goto_0

    .line 109
    :cond_7
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/InterfaceLexer;->mLPAREN(Z)V

    .line 110
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/InterfaceLexer;->_returnToken:Lantlr/Token;

    goto :goto_0

    .line 103
    :cond_8
    :pswitch_0
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/InterfaceLexer;->mID(Z)V

    .line 104
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/InterfaceLexer;->_returnToken:Lantlr/Token;

    goto :goto_0

    .line 121
    :cond_9
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/InterfaceLexer;->mCOMMA(Z)V

    .line 122
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/InterfaceLexer;->_returnToken:Lantlr/Token;

    goto :goto_0

    .line 140
    :cond_a
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/InterfaceLexer;->mWS(Z)V

    .line 141
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/InterfaceLexer;->_returnToken:Lantlr/Token;

    .line 158
    :goto_0
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/InterfaceLexer;->_returnToken:Lantlr/Token;

    if-eqz v0, :cond_0

    .line 159
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/InterfaceLexer;->_returnToken:Lantlr/Token;

    invoke-virtual {v0}, Lantlr/Token;->getType()I

    move-result v0

    .line 160
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/InterfaceLexer;->testLiteralsTable(I)I

    move-result v0

    .line 161
    iget-object v1, p0, Lorg/antlr/stringtemplate/language/InterfaceLexer;->_returnToken:Lantlr/Token;

    invoke-virtual {v1, v0}, Lantlr/Token;->setType(I)V

    .line 162
    iget-object p0, p0, Lorg/antlr/stringtemplate/language/InterfaceLexer;->_returnToken:Lantlr/Token;
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Lantlr/CharStreamException; {:try_start_0 .. :try_end_0} :catch_1

    return-object p0

    :catch_0
    move-exception p0

    .line 165
    :try_start_1
    new-instance v0, Lantlr/TokenStreamRecognitionException;

    invoke-direct {v0, p0}, Lantlr/TokenStreamRecognitionException;-><init>(Lantlr/RecognitionException;)V

    throw v0
    :try_end_1
    .catch Lantlr/CharStreamException; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    move-exception p0

    .line 169
    instance-of v0, p0, Lantlr/CharStreamIOException;

    if-eqz v0, :cond_b

    .line 170
    new-instance v0, Lantlr/TokenStreamIOException;

    check-cast p0, Lantlr/CharStreamIOException;

    iget-object p0, p0, Lantlr/CharStreamIOException;->io:Ljava/io/IOException;

    invoke-direct {v0, p0}, Lantlr/TokenStreamIOException;-><init>(Ljava/io/IOException;)V

    throw v0

    .line 173
    :cond_b
    new-instance v0, Lantlr/TokenStreamException;

    invoke-virtual {p0}, Lantlr/CharStreamException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lantlr/TokenStreamException;-><init>(Ljava/lang/String;)V

    throw v0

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
.end method
