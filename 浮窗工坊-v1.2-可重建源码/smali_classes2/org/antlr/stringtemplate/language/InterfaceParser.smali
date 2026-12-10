.class public Lorg/antlr/stringtemplate/language/InterfaceParser;
.super Lantlr/LLkParser;
.source "InterfaceParser.java"

# interfaces
.implements Lorg/antlr/stringtemplate/language/InterfaceParserTokenTypes;


# static fields
.field public static final _tokenNames:[Ljava/lang/String;

.field public static final _tokenSet_0:Lantlr/collections/impl/BitSet;

.field public static final _tokenSet_1:Lantlr/collections/impl/BitSet;

.field public static final _tokenSet_2:Lantlr/collections/impl/BitSet;


# instance fields
.field protected groupI:Lorg/antlr/stringtemplate/StringTemplateGroupInterface;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const/16 v0, 0xf

    .line 224
    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "<0>"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "EOF"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "<2>"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "NULL_TREE_LOOKAHEAD"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "\"interface\""

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const-string v2, "ID"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "SEMI"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "\"optional\""

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "LPAREN"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    const-string v2, "RPAREN"

    aput-object v2, v0, v1

    const/16 v1, 0xa

    const-string v2, "COMMA"

    aput-object v2, v0, v1

    const/16 v1, 0xb

    const-string v2, "COLON"

    aput-object v2, v0, v1

    const/16 v1, 0xc

    const-string v2, "SL_COMMENT"

    aput-object v2, v0, v1

    const/16 v1, 0xd

    const-string v2, "ML_COMMENT"

    aput-object v2, v0, v1

    const/16 v1, 0xe

    const-string v2, "WS"

    aput-object v2, v0, v1

    sput-object v0, Lorg/antlr/stringtemplate/language/InterfaceParser;->_tokenNames:[Ljava/lang/String;

    .line 246
    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lorg/antlr/stringtemplate/language/InterfaceParser;->mk_tokenSet_0()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lorg/antlr/stringtemplate/language/InterfaceParser;->_tokenSet_0:Lantlr/collections/impl/BitSet;

    .line 251
    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lorg/antlr/stringtemplate/language/InterfaceParser;->mk_tokenSet_1()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lorg/antlr/stringtemplate/language/InterfaceParser;->_tokenSet_1:Lantlr/collections/impl/BitSet;

    .line 256
    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lorg/antlr/stringtemplate/language/InterfaceParser;->mk_tokenSet_2()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lorg/antlr/stringtemplate/language/InterfaceParser;->_tokenSet_2:Lantlr/collections/impl/BitSet;

    return-void
.end method

.method public constructor <init>(Lantlr/ParserSharedInputState;)V
    .locals 1

    const/4 v0, 0x3

    .line 89
    invoke-direct {p0, p1, v0}, Lantlr/LLkParser;-><init>(Lantlr/ParserSharedInputState;I)V

    .line 90
    sget-object p1, Lorg/antlr/stringtemplate/language/InterfaceParser;->_tokenNames:[Ljava/lang/String;

    iput-object p1, p0, Lorg/antlr/stringtemplate/language/InterfaceParser;->tokenNames:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lantlr/TokenBuffer;)V
    .locals 1

    const/4 v0, 0x3

    .line 76
    invoke-direct {p0, p1, v0}, Lorg/antlr/stringtemplate/language/InterfaceParser;-><init>(Lantlr/TokenBuffer;I)V

    return-void
.end method

.method protected constructor <init>(Lantlr/TokenBuffer;I)V
    .locals 0

    .line 71
    invoke-direct {p0, p1, p2}, Lantlr/LLkParser;-><init>(Lantlr/TokenBuffer;I)V

    .line 72
    sget-object p1, Lorg/antlr/stringtemplate/language/InterfaceParser;->_tokenNames:[Ljava/lang/String;

    iput-object p1, p0, Lorg/antlr/stringtemplate/language/InterfaceParser;->tokenNames:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lantlr/TokenStream;)V
    .locals 1

    const/4 v0, 0x3

    .line 85
    invoke-direct {p0, p1, v0}, Lorg/antlr/stringtemplate/language/InterfaceParser;-><init>(Lantlr/TokenStream;I)V

    return-void
.end method

.method protected constructor <init>(Lantlr/TokenStream;I)V
    .locals 0

    .line 80
    invoke-direct {p0, p1, p2}, Lantlr/LLkParser;-><init>(Lantlr/TokenStream;I)V

    .line 81
    sget-object p1, Lorg/antlr/stringtemplate/language/InterfaceParser;->_tokenNames:[Ljava/lang/String;

    iput-object p1, p0, Lorg/antlr/stringtemplate/language/InterfaceParser;->tokenNames:[Ljava/lang/String;

    return-void
.end method

.method private static final mk_tokenSet_0()[J
    .locals 1

    const/4 v0, 0x2

    .line 243
    new-array v0, v0, [J

    fill-array-data v0, :array_0

    return-object v0

    nop

    :array_0
    .array-data 8
        0x2
        0x0
    .end array-data
.end method

.method private static final mk_tokenSet_1()[J
    .locals 1

    const/4 v0, 0x2

    .line 248
    new-array v0, v0, [J

    fill-array-data v0, :array_0

    return-object v0

    nop

    :array_0
    .array-data 8
        0xa2
        0x0
    .end array-data
.end method

.method private static final mk_tokenSet_2()[J
    .locals 1

    const/4 v0, 0x2

    .line 253
    new-array v0, v0, [J

    fill-array-data v0, :array_0

    return-object v0

    nop

    :array_0
    .array-data 8
        0x200
        0x0
    .end array-data
.end method


# virtual methods
.method public final args()Ljava/util/LinkedHashMap;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    .line 191
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    const/4 v1, 0x1

    .line 197
    :try_start_0
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/InterfaceParser;->LT(I)Lantlr/Token;

    move-result-object v2

    const/4 v3, 0x5

    .line 198
    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/InterfaceParser;->match(I)V

    .line 199
    invoke-virtual {v2}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Lorg/antlr/stringtemplate/language/FormalArgument;

    invoke-virtual {v2}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v5, v2}, Lorg/antlr/stringtemplate/language/FormalArgument;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v4, v5}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 203
    :goto_0
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/InterfaceParser;->LA(I)I

    move-result v2

    const/16 v4, 0xa

    if-ne v2, v4, :cond_0

    .line 204
    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/InterfaceParser;->match(I)V

    .line 205
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/InterfaceParser;->LT(I)Lantlr/Token;

    move-result-object v2

    .line 206
    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/InterfaceParser;->match(I)V

    .line 207
    invoke-virtual {v2}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Lorg/antlr/stringtemplate/language/FormalArgument;

    invoke-virtual {v2}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v5, v2}, Lorg/antlr/stringtemplate/language/FormalArgument;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v4, v5}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :cond_0
    return-object v0

    :catch_0
    move-exception v1

    .line 217
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/InterfaceParser;->reportError(Lantlr/RecognitionException;)V

    .line 218
    sget-object v2, Lorg/antlr/stringtemplate/language/InterfaceParser;->_tokenSet_2:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v1, v2}, Lorg/antlr/stringtemplate/language/InterfaceParser;->recover(Lantlr/RecognitionException;Lantlr/collections/impl/BitSet;)V

    return-object v0
.end method

.method public final groupInterface(Lorg/antlr/stringtemplate/StringTemplateGroupInterface;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    .line 98
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/InterfaceParser;->groupI:Lorg/antlr/stringtemplate/StringTemplateGroupInterface;

    const/4 v0, 0x4

    .line 101
    :try_start_0
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/InterfaceParser;->match(I)V

    const/4 v0, 0x1

    .line 102
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/InterfaceParser;->LT(I)Lantlr/Token;

    move-result-object v1

    const/4 v2, 0x5

    .line 103
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/InterfaceParser;->match(I)V

    .line 104
    invoke-virtual {v1}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lorg/antlr/stringtemplate/StringTemplateGroupInterface;->setName(Ljava/lang/String;)V

    const/4 v1, 0x6

    .line 105
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/InterfaceParser;->match(I)V

    const/4 v1, 0x0

    .line 110
    :goto_0
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/InterfaceParser;->LA(I)I

    move-result v3

    if-eq v3, v2, :cond_1

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/InterfaceParser;->LA(I)I

    move-result v3

    const/4 v4, 0x7

    if-eq v3, v4, :cond_1

    if-lt v1, v0, :cond_0

    return-void

    .line 114
    :cond_0
    new-instance p1, Lantlr/NoViableAltException;

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/InterfaceParser;->LT(I)Lantlr/Token;

    move-result-object v0

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/InterfaceParser;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p1, v0, v1}, Lantlr/NoViableAltException;-><init>(Lantlr/Token;Ljava/lang/String;)V

    throw p1

    .line 111
    :cond_1
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/InterfaceParser;->template(Lorg/antlr/stringtemplate/StringTemplateGroupInterface;)V
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :catch_0
    move-exception p1

    .line 122
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/InterfaceParser;->reportError(Lantlr/RecognitionException;)V

    .line 123
    sget-object v0, Lorg/antlr/stringtemplate/language/InterfaceParser;->_tokenSet_0:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, p1, v0}, Lorg/antlr/stringtemplate/language/InterfaceParser;->recover(Lantlr/RecognitionException;Lantlr/collections/impl/BitSet;)V

    return-void
.end method

.method public reportError(Lantlr/RecognitionException;)V
    .locals 2

    .line 61
    iget-object p0, p0, Lorg/antlr/stringtemplate/language/InterfaceParser;->groupI:Lorg/antlr/stringtemplate/StringTemplateGroupInterface;

    if-eqz p0, :cond_0

    .line 62
    const-string v0, "template group interface parse error"

    invoke-virtual {p0, v0, p1}, Lorg/antlr/stringtemplate/StringTemplateGroupInterface;->error(Ljava/lang/String;Ljava/lang/Exception;)V

    return-void

    .line 65
    :cond_0
    sget-object p0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v0, Ljava/lang/StringBuffer;

    const-string v1, "template group interface parse error: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 66
    sget-object p0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {p1, p0}, Lantlr/RecognitionException;->printStackTrace(Ljava/io/PrintStream;)V

    return-void
.end method

.method public final template(Lorg/antlr/stringtemplate/StringTemplateGroupInterface;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    .line 134
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    const/4 v1, 0x1

    .line 140
    :try_start_0
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/InterfaceParser;->LA(I)I

    move-result v2

    const/4 v3, 0x5

    if-eq v2, v3, :cond_1

    const/4 v4, 0x7

    if-ne v2, v4, :cond_0

    .line 143
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/InterfaceParser;->LT(I)Lantlr/Token;

    move-result-object v2

    .line 144
    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/InterfaceParser;->match(I)V

    goto :goto_0

    .line 153
    :cond_0
    new-instance p1, Lantlr/NoViableAltException;

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/InterfaceParser;->LT(I)Lantlr/Token;

    move-result-object v0

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/InterfaceParser;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p1, v0, v1}, Lantlr/NoViableAltException;-><init>(Lantlr/Token;Ljava/lang/String;)V

    throw p1

    :cond_1
    const/4 v2, 0x0

    .line 157
    :goto_0
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/InterfaceParser;->LT(I)Lantlr/Token;

    move-result-object v4

    .line 158
    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/InterfaceParser;->match(I)V

    const/16 v5, 0x8

    .line 159
    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/InterfaceParser;->match(I)V

    .line 161
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/InterfaceParser;->LA(I)I

    move-result v5

    const/16 v6, 0x9

    if-eq v5, v3, :cond_2

    if-eq v5, v6, :cond_3

    .line 173
    new-instance p1, Lantlr/NoViableAltException;

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/InterfaceParser;->LT(I)Lantlr/Token;

    move-result-object v0

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/InterfaceParser;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p1, v0, v1}, Lantlr/NoViableAltException;-><init>(Lantlr/Token;Ljava/lang/String;)V

    throw p1

    .line 164
    :cond_2
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/InterfaceParser;->args()Ljava/util/LinkedHashMap;

    move-result-object v0

    .line 177
    :cond_3
    invoke-virtual {p0, v6}, Lorg/antlr/stringtemplate/language/InterfaceParser;->match(I)V

    const/4 v3, 0x6

    .line 178
    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/InterfaceParser;->match(I)V

    .line 180
    invoke-virtual {v4}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v3

    if-nez v2, :cond_4

    const/4 v1, 0x0

    .line 181
    :cond_4
    invoke-virtual {p1, v3, v0, v1}, Lorg/antlr/stringtemplate/StringTemplateGroupInterface;->defineTemplate(Ljava/lang/String;Ljava/util/LinkedHashMap;Z)V
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 185
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/InterfaceParser;->reportError(Lantlr/RecognitionException;)V

    .line 186
    sget-object v0, Lorg/antlr/stringtemplate/language/InterfaceParser;->_tokenSet_1:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, p1, v0}, Lorg/antlr/stringtemplate/language/InterfaceParser;->recover(Lantlr/RecognitionException;Lantlr/collections/impl/BitSet;)V

    return-void
.end method
