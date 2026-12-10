.class public Lcom/reandroid/xml/kxml2/KXmlParser;
.super Ljava/lang/Object;
.source "KXmlParser.java"

# interfaces
.implements Lorg/xmlpull/v1/XmlPullParser;
.implements Ljava/io/Closeable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/reandroid/xml/kxml2/KXmlParser$ContentSource;,
        Lcom/reandroid/xml/kxml2/KXmlParser$ValueContext;
    }
.end annotation


# static fields
.field private static final ANY:[C

.field private static final ATTLISTDECL:I = 0xd

.field private static final COMMENT_DOUBLE_DASH:[C

.field private static final DEFAULT_ENTITIES:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final DOUBLE_QUOTE:[C

.field private static final ELEMENTDECL:I = 0xb

.field private static final EMPTY:[C

.field private static final END_CDATA:[C

.field private static final END_COMMENT:[C

.field private static final END_PROCESSING_INSTRUCTION:[C

.field private static final ENTITYDECL:I = 0xc

.field private static final FEATURE_RELAXED:Ljava/lang/String; = "http://xmlpull.org/v1/doc/features.html#relaxed"

.field private static final FIXED:[C

.field private static final ILLEGAL_TYPE:Ljava/lang/String; = "Wrong event type"

.field private static final IMPLIED:[C

.field private static final NDATA:[C

.field private static final NOTATION:[C

.field private static final NOTATIONDECL:I = 0xe

.field private static final PARAMETER_ENTITY_REF:I = 0xf

.field private static final PROPERTY_LOCATION:Ljava/lang/String; = "http://xmlpull.org/v1/doc/properties.html#location"

.field private static final PROPERTY_XMLDECL_STANDALONE:Ljava/lang/String; = "http://xmlpull.org/v1/doc/properties.html#xmldecl-standalone"

.field private static final PROPERTY_XMLDECL_VERSION:Ljava/lang/String; = "http://xmlpull.org/v1/doc/properties.html#xmldecl-version"

.field private static final PUBLIC:[C

.field private static final REQUIRED:[C

.field private static final SINGLE_QUOTE:[C

.field private static final START_ATTLIST:[C

.field private static final START_CDATA:[C

.field private static final START_COMMENT:[C

.field private static final START_DOCTYPE:[C

.field private static final START_ELEMENT:[C

.field private static final START_ENTITY:[C

.field private static final START_NOTATION:[C

.field private static final START_PROCESSING_INSTRUCTION:[C

.field private static final SYSTEM:[C

.field private static final UNEXPECTED_EOF:Ljava/lang/String; = "Unexpected EOF"

.field private static final XML_DECLARATION:I = 0x3e6


# instance fields
.field private attributeCount:I

.field private attributes:[Ljava/lang/String;

.field private buffer:[C

.field private bufferCapture:Ljava/lang/StringBuilder;

.field private bufferStartColumn:I

.field private bufferStartLine:I

.field private defaultAttributes:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field private degenerated:Z

.field private depth:I

.field private documentEntities:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[C>;"
        }
    .end annotation
.end field

.field private elementStack:[Ljava/lang/String;

.field private encoding:Ljava/lang/String;

.field private error:Ljava/lang/String;

.field private isWhitespace:Z

.field private keepNamespaceAttributes:Z

.field private limit:I

.field private location:Ljava/lang/Object;

.field private mClosedWithTag:Z

.field private name:Ljava/lang/String;

.field private namespace:Ljava/lang/String;

.field private nextContentSource:Lcom/reandroid/xml/kxml2/KXmlParser$ContentSource;

.field private nspCounts:[I

.field private nspStack:[Ljava/lang/String;

.field private parsedTopLevelStartTag:Z

.field private position:I

.field private prefix:Ljava/lang/String;

.field private processDocDecl:Z

.field private processNsp:Z

.field private publicId:Ljava/lang/String;

.field private reader:Ljava/io/Reader;

.field private relaxed:Z

.field private rootElementName:Ljava/lang/String;

.field private standalone:Ljava/lang/Boolean;

.field private systemId:Ljava/lang/String;

.field private text:Ljava/lang/String;

.field private type:I

.field private unresolved:Z

.field private version:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 44
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/reandroid/xml/kxml2/KXmlParser;->DEFAULT_ENTITIES:Ljava/util/Map;

    .line 46
    const-string v1, "lt"

    const-string v2, "<"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 47
    const-string v1, "gt"

    const-string v2, ">"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 48
    const-string v1, "amp"

    const-string v2, "&"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 49
    const-string v1, "apos"

    const-string v2, "\'"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 50
    const-string v1, "quot"

    const-string v2, "\""

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v0, 0x4

    .line 58
    new-array v0, v0, [C

    fill-array-data v0, :array_0

    sput-object v0, Lcom/reandroid/xml/kxml2/KXmlParser;->START_COMMENT:[C

    const/4 v0, 0x3

    .line 59
    new-array v1, v0, [C

    fill-array-data v1, :array_1

    sput-object v1, Lcom/reandroid/xml/kxml2/KXmlParser;->END_COMMENT:[C

    const/4 v1, 0x2

    .line 60
    new-array v2, v1, [C

    fill-array-data v2, :array_2

    sput-object v2, Lcom/reandroid/xml/kxml2/KXmlParser;->COMMENT_DOUBLE_DASH:[C

    const/16 v2, 0x9

    .line 61
    new-array v3, v2, [C

    fill-array-data v3, :array_3

    sput-object v3, Lcom/reandroid/xml/kxml2/KXmlParser;->START_CDATA:[C

    .line 62
    new-array v3, v0, [C

    fill-array-data v3, :array_4

    sput-object v3, Lcom/reandroid/xml/kxml2/KXmlParser;->END_CDATA:[C

    .line 63
    new-array v3, v1, [C

    fill-array-data v3, :array_5

    sput-object v3, Lcom/reandroid/xml/kxml2/KXmlParser;->START_PROCESSING_INSTRUCTION:[C

    .line 64
    new-array v1, v1, [C

    fill-array-data v1, :array_6

    sput-object v1, Lcom/reandroid/xml/kxml2/KXmlParser;->END_PROCESSING_INSTRUCTION:[C

    .line 65
    new-array v1, v2, [C

    fill-array-data v1, :array_7

    sput-object v1, Lcom/reandroid/xml/kxml2/KXmlParser;->START_DOCTYPE:[C

    const/4 v1, 0x6

    .line 66
    new-array v1, v1, [C

    fill-array-data v1, :array_8

    sput-object v1, Lcom/reandroid/xml/kxml2/KXmlParser;->SYSTEM:[C

    const/4 v1, 0x6

    .line 67
    new-array v1, v1, [C

    fill-array-data v1, :array_9

    sput-object v1, Lcom/reandroid/xml/kxml2/KXmlParser;->PUBLIC:[C

    .line 68
    new-array v1, v2, [C

    fill-array-data v1, :array_a

    sput-object v1, Lcom/reandroid/xml/kxml2/KXmlParser;->START_ELEMENT:[C

    .line 69
    new-array v1, v2, [C

    fill-array-data v1, :array_b

    sput-object v1, Lcom/reandroid/xml/kxml2/KXmlParser;->START_ATTLIST:[C

    const/16 v1, 0x8

    .line 70
    new-array v2, v1, [C

    fill-array-data v2, :array_c

    sput-object v2, Lcom/reandroid/xml/kxml2/KXmlParser;->START_ENTITY:[C

    const/16 v2, 0xa

    .line 71
    new-array v2, v2, [C

    fill-array-data v2, :array_d

    sput-object v2, Lcom/reandroid/xml/kxml2/KXmlParser;->START_NOTATION:[C

    const/4 v2, 0x5

    .line 72
    new-array v3, v2, [C

    fill-array-data v3, :array_e

    sput-object v3, Lcom/reandroid/xml/kxml2/KXmlParser;->EMPTY:[C

    .line 73
    new-array v0, v0, [C

    fill-array-data v0, :array_f

    sput-object v0, Lcom/reandroid/xml/kxml2/KXmlParser;->ANY:[C

    .line 74
    new-array v0, v2, [C

    fill-array-data v0, :array_10

    sput-object v0, Lcom/reandroid/xml/kxml2/KXmlParser;->NDATA:[C

    .line 75
    new-array v0, v1, [C

    fill-array-data v0, :array_11

    sput-object v0, Lcom/reandroid/xml/kxml2/KXmlParser;->NOTATION:[C

    .line 76
    new-array v0, v1, [C

    fill-array-data v0, :array_12

    sput-object v0, Lcom/reandroid/xml/kxml2/KXmlParser;->REQUIRED:[C

    const/4 v0, 0x7

    .line 77
    new-array v0, v0, [C

    fill-array-data v0, :array_13

    sput-object v0, Lcom/reandroid/xml/kxml2/KXmlParser;->IMPLIED:[C

    .line 78
    new-array v0, v2, [C

    fill-array-data v0, :array_14

    sput-object v0, Lcom/reandroid/xml/kxml2/KXmlParser;->FIXED:[C

    const/4 v0, 0x1

    .line 660
    new-array v0, v0, [C

    const/16 v1, 0x27

    const/4 v2, 0x0

    aput-char v1, v0, v2

    sput-object v0, Lcom/reandroid/xml/kxml2/KXmlParser;->SINGLE_QUOTE:[C

    const/4 v0, 0x1

    .line 661
    new-array v0, v0, [C

    const/16 v1, 0x22

    aput-char v1, v0, v2

    sput-object v0, Lcom/reandroid/xml/kxml2/KXmlParser;->DOUBLE_QUOTE:[C

    return-void

    :array_0
    .array-data 2
        0x3cs
        0x21s
        0x2ds
        0x2ds
    .end array-data

    :array_1
    .array-data 2
        0x2ds
        0x2ds
        0x3es
    .end array-data

    nop

    :array_2
    .array-data 2
        0x2ds
        0x2ds
    .end array-data

    :array_3
    .array-data 2
        0x3cs
        0x21s
        0x5bs
        0x43s
        0x44s
        0x41s
        0x54s
        0x41s
        0x5bs
    .end array-data

    nop

    :array_4
    .array-data 2
        0x5ds
        0x5ds
        0x3es
    .end array-data

    nop

    :array_5
    .array-data 2
        0x3cs
        0x3fs
    .end array-data

    :array_6
    .array-data 2
        0x3fs
        0x3es
    .end array-data

    :array_7
    .array-data 2
        0x3cs
        0x21s
        0x44s
        0x4fs
        0x43s
        0x54s
        0x59s
        0x50s
        0x45s
    .end array-data

    nop

    :array_8
    .array-data 2
        0x53s
        0x59s
        0x53s
        0x54s
        0x45s
        0x4ds
    .end array-data

    :array_9
    .array-data 2
        0x50s
        0x55s
        0x42s
        0x4cs
        0x49s
        0x43s
    .end array-data

    :array_a
    .array-data 2
        0x3cs
        0x21s
        0x45s
        0x4cs
        0x45s
        0x4ds
        0x45s
        0x4es
        0x54s
    .end array-data

    nop

    :array_b
    .array-data 2
        0x3cs
        0x21s
        0x41s
        0x54s
        0x54s
        0x4cs
        0x49s
        0x53s
        0x54s
    .end array-data

    nop

    :array_c
    .array-data 2
        0x3cs
        0x21s
        0x45s
        0x4es
        0x54s
        0x49s
        0x54s
        0x59s
    .end array-data

    :array_d
    .array-data 2
        0x3cs
        0x21s
        0x4es
        0x4fs
        0x54s
        0x41s
        0x54s
        0x49s
        0x4fs
        0x4es
    .end array-data

    :array_e
    .array-data 2
        0x45s
        0x4ds
        0x50s
        0x54s
        0x59s
    .end array-data

    nop

    :array_f
    .array-data 2
        0x41s
        0x4es
        0x59s
    .end array-data

    nop

    :array_10
    .array-data 2
        0x4es
        0x44s
        0x41s
        0x54s
        0x41s
    .end array-data

    nop

    :array_11
    .array-data 2
        0x4es
        0x4fs
        0x54s
        0x41s
        0x54s
        0x49s
        0x4fs
        0x4es
    .end array-data

    :array_12
    .array-data 2
        0x52s
        0x45s
        0x51s
        0x55s
        0x49s
        0x52s
        0x45s
        0x44s
    .end array-data

    :array_13
    .array-data 2
        0x49s
        0x4ds
        0x50s
        0x4cs
        0x49s
        0x45s
        0x44s
    .end array-data

    nop

    :array_14
    .array-data 2
        0x46s
        0x49s
        0x58s
        0x45s
        0x44s
    .end array-data
.end method

.method public constructor <init>()V
    .locals 2

    .line 180
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x10

    .line 129
    new-array v1, v0, [Ljava/lang/String;

    iput-object v1, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->elementStack:[Ljava/lang/String;

    const/16 v1, 0x8

    .line 130
    new-array v1, v1, [Ljava/lang/String;

    iput-object v1, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->nspStack:[Ljava/lang/String;

    const/4 v1, 0x4

    .line 131
    new-array v1, v1, [I

    iput-object v1, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->nspCounts:[I

    const/16 v1, 0x2000

    .line 138
    new-array v1, v1, [C

    iput-object v1, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->buffer:[C

    const/4 v1, 0x0

    .line 139
    iput v1, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    .line 140
    iput v1, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->limit:I

    .line 172
    new-array v0, v0, [Ljava/lang/String;

    iput-object v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->attributes:[Ljava/lang/String;

    return-void
.end method

.method private adjustNsp()Z
    .locals 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    const/4 v0, 0x0

    move v1, v0

    move v2, v1

    .line 201
    :goto_0
    iget v3, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->attributeCount:I

    shl-int/lit8 v4, v3, 0x2

    const/4 v5, 0x0

    const/4 v6, -0x1

    const/16 v7, 0x3a

    const/4 v8, 0x1

    if-ge v1, v4, :cond_5

    .line 202
    iget-object v3, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->attributes:[Ljava/lang/String;

    add-int/lit8 v4, v1, 0x2

    aget-object v3, v3, v4

    .line 203
    invoke-virtual {v3, v7}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    .line 206
    const-string v7, "xmlns"

    if-eq v4, v6, :cond_0

    .line 207
    invoke-virtual {v3, v0, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    add-int/lit8 v4, v4, 0x1

    .line 208
    invoke-virtual {v3, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    move-object v12, v5

    move-object v5, v3

    move-object v3, v12

    goto :goto_1

    .line 209
    :cond_0
    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4

    .line 216
    :goto_1
    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    :goto_2
    move v2, v8

    goto :goto_3

    .line 219
    :cond_1
    iget-object v3, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->nspCounts:[I

    iget v4, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->depth:I

    aget v6, v3, v4

    add-int/lit8 v7, v6, 0x1

    aput v7, v3, v4

    shl-int/2addr v6, v8

    .line 221
    iget-object v3, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->nspStack:[Ljava/lang/String;

    add-int/lit8 v4, v6, 0x2

    invoke-direct {p0, v3, v4}, Lcom/reandroid/xml/kxml2/KXmlParser;->ensureCapacity([Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->nspStack:[Ljava/lang/String;

    .line 222
    aput-object v5, v3, v6

    add-int/2addr v6, v8

    .line 223
    iget-object v4, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->attributes:[Ljava/lang/String;

    add-int/lit8 v7, v1, 0x3

    aget-object v9, v4, v7

    aput-object v9, v3, v6

    if-eqz v5, :cond_2

    .line 225
    aget-object v3, v4, v7

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 226
    const-string v3, "illegal empty namespace"

    invoke-direct {p0, v3}, Lcom/reandroid/xml/kxml2/KXmlParser;->checkRelaxed(Ljava/lang/String;)V

    .line 229
    :cond_2
    iget-boolean v3, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->keepNamespaceAttributes:Z

    .line 235
    iget-object v4, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->attributes:[Ljava/lang/String;

    if-eqz v3, :cond_3

    .line 232
    const-string v2, "http://www.w3.org/2000/xmlns/"

    aput-object v2, v4, v1

    goto :goto_2

    :cond_3
    add-int/lit8 v3, v1, 0x4

    .line 235
    iget v5, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->attributeCount:I

    sub-int/2addr v5, v8

    iput v5, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->attributeCount:I

    shl-int/lit8 v5, v5, 0x2

    sub-int/2addr v5, v1

    invoke-static {v4, v3, v4, v1, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/lit8 v1, v1, -0x4

    :cond_4
    :goto_3
    add-int/lit8 v1, v1, 0x4

    goto :goto_0

    :cond_5
    if-eqz v2, :cond_9

    shl-int/lit8 v3, v3, 0x2

    add-int/lit8 v3, v3, -0x4

    :goto_4
    if-ltz v3, :cond_9

    .line 250
    iget-object v1, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->attributes:[Ljava/lang/String;

    add-int/lit8 v4, v3, 0x2

    aget-object v1, v1, v4

    .line 251
    invoke-virtual {v1, v7}, Ljava/lang/String;->indexOf(I)I

    move-result v9

    if-nez v9, :cond_6

    .line 253
    iget-boolean v10, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->relaxed:Z

    if-nez v10, :cond_6

    .line 254
    new-instance v0, Lorg/xmlpull/v1/XmlPullParserException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "illegal attribute name: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, p0, v5}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/Throwable;)V

    throw v0

    :cond_6
    if-eq v9, v6, :cond_8

    .line 257
    invoke-virtual {v1, v0, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v10

    add-int/lit8 v9, v9, 0x1

    .line 259
    invoke-virtual {v1, v9}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    .line 261
    invoke-virtual {p0, v10}, Lcom/reandroid/xml/kxml2/KXmlParser;->getNamespace(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    if-nez v9, :cond_7

    .line 263
    iget-boolean v11, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->relaxed:Z

    if-nez v11, :cond_7

    .line 264
    new-instance v0, Lorg/xmlpull/v1/XmlPullParserException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Undefined Prefix: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, p0, v5}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/Throwable;)V

    throw v0

    .line 268
    :cond_7
    iget-object v11, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->attributes:[Ljava/lang/String;

    aput-object v9, v11, v3

    add-int/lit8 v9, v3, 0x1

    .line 269
    aput-object v10, v11, v9

    .line 270
    aput-object v1, v11, v4

    :cond_8
    add-int/lit8 v3, v3, -0x4

    goto :goto_4

    .line 275
    :cond_9
    iget-object v1, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->name:Ljava/lang/String;

    invoke-virtual {v1, v7}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-nez v1, :cond_a

    .line 278
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "illegal tag name: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->name:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/reandroid/xml/kxml2/KXmlParser;->checkRelaxed(Ljava/lang/String;)V

    :cond_a
    if-eq v1, v6, :cond_b

    .line 282
    iget-object v3, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->name:Ljava/lang/String;

    invoke-virtual {v3, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->prefix:Ljava/lang/String;

    .line 283
    iget-object v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->name:Ljava/lang/String;

    add-int/2addr v1, v8

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->name:Ljava/lang/String;

    .line 286
    :cond_b
    iget-object v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->prefix:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/reandroid/xml/kxml2/KXmlParser;->getNamespace(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->namespace:Ljava/lang/String;

    if-nez v0, :cond_d

    .line 289
    iget-object v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->prefix:Ljava/lang/String;

    if-eqz v0, :cond_c

    .line 290
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "undefined prefix: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->prefix:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/reandroid/xml/kxml2/KXmlParser;->checkRelaxed(Ljava/lang/String;)V

    .line 292
    :cond_c
    const-string v0, ""

    iput-object v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->namespace:Ljava/lang/String;

    :cond_d
    return v2
.end method

.method private checkRelaxed(Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 308
    iget-boolean v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->relaxed:Z

    if-eqz v0, :cond_1

    .line 311
    iget-object v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->error:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 312
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Error: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->error:Ljava/lang/String;

    :cond_0
    return-void

    .line 309
    :cond_1
    new-instance v0, Lorg/xmlpull/v1/XmlPullParserException;

    const/4 v1, 0x0

    invoke-direct {v0, p1, p0, v1}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/Throwable;)V

    throw v0
.end method

.method private defineAttributeDefault(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 882
    iget-object v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->defaultAttributes:Ljava/util/Map;

    if-nez v0, :cond_0

    .line 883
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->defaultAttributes:Ljava/util/Map;

    .line 885
    :cond_0
    iget-object v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->defaultAttributes:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    if-nez v0, :cond_1

    .line 887
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 888
    iget-object p0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->defaultAttributes:Ljava/util/Map;

    invoke-interface {p0, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 890
    :cond_1
    invoke-interface {v0, p2, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private ensureCapacity([Ljava/lang/String;I)[Ljava/lang/String;
    .locals 1

    .line 299
    array-length p0, p1

    if-lt p0, p2, :cond_0

    return-object p1

    :cond_0
    add-int/lit8 p2, p2, 0x10

    .line 302
    new-array p0, p2, [Ljava/lang/String;

    .line 303
    array-length p2, p1

    const/4 v0, 0x0

    invoke-static {p1, v0, p0, v0, p2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object p0
.end method

.method private fillBuffer(I)Z
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 1488
    :cond_0
    iget-object v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->nextContentSource:Lcom/reandroid/xml/kxml2/KXmlParser$ContentSource;

    const/4 v1, 0x1

    if-eqz v0, :cond_2

    .line 1489
    iget v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    iget v2, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->limit:I

    if-lt v0, v2, :cond_1

    .line 1492
    invoke-direct {p0}, Lcom/reandroid/xml/kxml2/KXmlParser;->popContentSource()V

    .line 1493
    iget v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->limit:I

    iget v2, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    sub-int/2addr v0, v2

    if-lt v0, p1, :cond_0

    return v1

    .line 1490
    :cond_1
    new-instance p1, Lorg/xmlpull/v1/XmlPullParserException;

    const-string v0, "Unbalanced entity!"

    const/4 v1, 0x0

    invoke-direct {p1, v0, p0, v1}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/Throwable;)V

    throw p1

    :cond_2
    const/4 v0, 0x0

    move v2, v0

    .line 1499
    :goto_0
    iget v3, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    if-ge v2, v3, :cond_4

    .line 1500
    iget-object v3, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->buffer:[C

    aget-char v3, v3, v2

    const/16 v4, 0xa

    if-ne v3, v4, :cond_3

    .line 1501
    iget v3, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->bufferStartLine:I

    add-int/2addr v3, v1

    iput v3, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->bufferStartLine:I

    .line 1502
    iput v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->bufferStartColumn:I

    goto :goto_1

    .line 1504
    :cond_3
    iget v3, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->bufferStartColumn:I

    add-int/2addr v3, v1

    iput v3, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->bufferStartColumn:I

    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1508
    :cond_4
    iget-object v2, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->bufferCapture:Ljava/lang/StringBuilder;

    if-eqz v2, :cond_5

    .line 1509
    iget-object v4, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->buffer:[C

    invoke-virtual {v2, v4, v0, v3}, Ljava/lang/StringBuilder;->append([CII)Ljava/lang/StringBuilder;

    .line 1512
    :cond_5
    iget v2, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->limit:I

    iget v3, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    if-eq v2, v3, :cond_6

    sub-int/2addr v2, v3

    .line 1513
    iput v2, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->limit:I

    .line 1514
    iget-object v4, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->buffer:[C

    invoke-static {v4, v3, v4, v0, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto :goto_2

    .line 1516
    :cond_6
    iput v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->limit:I

    .line 1519
    :goto_2
    iput v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    .line 1521
    :cond_7
    iget-object v2, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->reader:Ljava/io/Reader;

    iget-object v3, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->buffer:[C

    iget v4, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->limit:I

    array-length v5, v3

    sub-int/2addr v5, v4

    invoke-virtual {v2, v3, v4, v5}, Ljava/io/Reader;->read([CII)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_8

    .line 1522
    iget v3, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->limit:I

    add-int/2addr v3, v2

    iput v3, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->limit:I

    if-lt v3, p1, :cond_7

    return v1

    :cond_8
    return v0
.end method

.method private next(Z)I
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 325
    iget-object v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->reader:Ljava/io/Reader;

    const/4 v1, 0x0

    if-eqz v0, :cond_c

    .line 329
    iget v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->type:I

    const/4 v2, 0x3

    const/4 v3, 0x1

    if-ne v0, v2, :cond_0

    .line 330
    iget v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->depth:I

    sub-int/2addr v0, v3

    iput v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->depth:I

    .line 336
    :cond_0
    iget-boolean v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->degenerated:Z

    const/4 v4, 0x0

    if-eqz v0, :cond_1

    .line 337
    iput-boolean v4, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->degenerated:Z

    .line 338
    iput v2, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->type:I

    return v2

    .line 342
    :cond_1
    iget-object v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->error:Ljava/lang/String;

    if-eqz v0, :cond_3

    if-eqz p1, :cond_2

    .line 344
    iput-object v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->text:Ljava/lang/String;

    const/16 p1, 0x9

    .line 345
    iput p1, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->type:I

    .line 346
    iput-object v1, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->error:Ljava/lang/String;

    return p1

    .line 349
    :cond_2
    iput-object v1, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->error:Ljava/lang/String;

    .line 353
    :cond_3
    invoke-direct {p0, v4}, Lcom/reandroid/xml/kxml2/KXmlParser;->peekType(Z)I

    move-result v0

    iput v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->type:I

    const/16 v2, 0x3e6

    if-ne v0, v2, :cond_4

    .line 356
    invoke-direct {p0}, Lcom/reandroid/xml/kxml2/KXmlParser;->readXmlDeclaration()V

    .line 357
    invoke-direct {p0, v4}, Lcom/reandroid/xml/kxml2/KXmlParser;->peekType(Z)I

    move-result v0

    iput v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->type:I

    .line 360
    :cond_4
    iput-object v1, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->text:Ljava/lang/String;

    .line 361
    iput-boolean v3, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->isWhitespace:Z

    .line 362
    iput-object v1, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->prefix:Ljava/lang/String;

    .line 363
    iput-object v1, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->name:Ljava/lang/String;

    .line 364
    iput-object v1, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->namespace:Ljava/lang/String;

    const/4 v0, -0x1

    .line 365
    iput v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->attributeCount:I

    xor-int/lit8 v0, p1, 0x1

    .line 369
    :goto_0
    iget v2, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->type:I

    const/4 v5, 0x7

    const-string v6, "Unexpected token"

    packed-switch v2, :pswitch_data_0

    .line 432
    :pswitch_0
    new-instance p1, Lorg/xmlpull/v1/XmlPullParserException;

    invoke-direct {p1, v6, p0, v1}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/Throwable;)V

    throw p1

    .line 425
    :pswitch_1
    invoke-direct {p0, p1}, Lcom/reandroid/xml/kxml2/KXmlParser;->readDoctype(Z)V

    .line 426
    iget-boolean v2, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->parsedTopLevelStartTag:Z

    if-eqz v2, :cond_6

    .line 427
    new-instance p1, Lorg/xmlpull/v1/XmlPullParserException;

    invoke-direct {p1, v6, p0, v1}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/Throwable;)V

    throw p1

    .line 412
    :pswitch_2
    invoke-direct {p0, p1}, Lcom/reandroid/xml/kxml2/KXmlParser;->readComment(Z)Ljava/lang/String;

    move-result-object v2

    if-eqz p1, :cond_6

    .line 414
    iput-object v2, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->text:Ljava/lang/String;

    goto :goto_1

    .line 418
    :pswitch_3
    sget-object v2, Lcom/reandroid/xml/kxml2/KXmlParser;->START_PROCESSING_INSTRUCTION:[C

    invoke-direct {p0, v2}, Lcom/reandroid/xml/kxml2/KXmlParser;->read([C)V

    .line 419
    sget-object v2, Lcom/reandroid/xml/kxml2/KXmlParser;->END_PROCESSING_INSTRUCTION:[C

    invoke-direct {p0, v2, p1}, Lcom/reandroid/xml/kxml2/KXmlParser;->readUntil([CZ)Ljava/lang/String;

    move-result-object v2

    if-eqz p1, :cond_6

    .line 421
    iput-object v2, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->text:Ljava/lang/String;

    goto :goto_1

    :pswitch_4
    if-eqz p1, :cond_5

    .line 390
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 391
    sget-object v7, Lcom/reandroid/xml/kxml2/KXmlParser$ValueContext;->TEXT:Lcom/reandroid/xml/kxml2/KXmlParser$ValueContext;

    invoke-direct {p0, v2, v3, v0, v7}, Lcom/reandroid/xml/kxml2/KXmlParser;->readEntity(Ljava/lang/StringBuilder;ZZLcom/reandroid/xml/kxml2/KXmlParser$ValueContext;)V

    .line 392
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->text:Ljava/lang/String;

    goto :goto_1

    .line 403
    :pswitch_5
    sget-object v2, Lcom/reandroid/xml/kxml2/KXmlParser;->START_CDATA:[C

    invoke-direct {p0, v2}, Lcom/reandroid/xml/kxml2/KXmlParser;->read([C)V

    .line 404
    sget-object v2, Lcom/reandroid/xml/kxml2/KXmlParser;->END_CDATA:[C

    invoke-direct {p0, v2, v3}, Lcom/reandroid/xml/kxml2/KXmlParser;->readUntil([CZ)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->text:Ljava/lang/String;

    goto :goto_1

    :cond_5
    :pswitch_6
    xor-int/lit8 v2, p1, 0x1

    .line 397
    sget-object v7, Lcom/reandroid/xml/kxml2/KXmlParser$ValueContext;->TEXT:Lcom/reandroid/xml/kxml2/KXmlParser$ValueContext;

    const/16 v8, 0x3c

    invoke-direct {p0, v8, v2, v0, v7}, Lcom/reandroid/xml/kxml2/KXmlParser;->readValue(CZZLcom/reandroid/xml/kxml2/KXmlParser$ValueContext;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->text:Ljava/lang/String;

    .line 398
    iget v2, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->depth:I

    if-nez v2, :cond_6

    iget-boolean v2, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->isWhitespace:Z

    if-eqz v2, :cond_6

    .line 399
    iput v5, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->type:I

    .line 435
    :cond_6
    :goto_1
    iget v2, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->depth:I

    const/4 v7, 0x4

    if-nez v2, :cond_8

    iget v2, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->type:I

    const/4 v8, 0x6

    if-eq v2, v8, :cond_7

    if-eq v2, v7, :cond_7

    const/4 v8, 0x5

    if-ne v2, v8, :cond_8

    .line 436
    :cond_7
    new-instance p1, Lorg/xmlpull/v1/XmlPullParserException;

    invoke-direct {p1, v6, p0, v1}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/Throwable;)V

    throw p1

    .line 443
    :cond_8
    iget v2, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->type:I

    if-eqz p1, :cond_9

    return v2

    :cond_9
    if-ne v2, v5, :cond_a

    .line 444
    iput-object v1, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->text:Ljava/lang/String;

    .line 452
    :cond_a
    invoke-direct {p0, v4}, Lcom/reandroid/xml/kxml2/KXmlParser;->peekType(Z)I

    move-result v2

    .line 453
    iget-object v5, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->text:Ljava/lang/String;

    if-eqz v5, :cond_b

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_b

    if-ge v2, v7, :cond_b

    .line 454
    iput v7, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->type:I

    return v7

    .line 458
    :cond_b
    iput v2, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->type:I

    goto/16 :goto_0

    .line 379
    :pswitch_7
    invoke-direct {p0}, Lcom/reandroid/xml/kxml2/KXmlParser;->readEndTag()V

    .line 380
    iget p0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->type:I

    return p0

    .line 376
    :pswitch_8
    invoke-direct {p0, v4, v0}, Lcom/reandroid/xml/kxml2/KXmlParser;->parseStartTag(ZZ)V

    .line 377
    iget p0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->type:I

    return p0

    :pswitch_9
    return v2

    .line 326
    :cond_c
    new-instance p1, Lorg/xmlpull/v1/XmlPullParserException;

    const-string v0, "setInput() must be called first."

    invoke-direct {p1, v0, p0, v1}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/Throwable;)V

    throw p1

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_0
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method private parseStartTag(ZZ)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    if-nez p1, :cond_0

    const/16 v0, 0x3c

    .line 1062
    invoke-direct {p0, v0}, Lcom/reandroid/xml/kxml2/KXmlParser;->read(C)V

    .line 1064
    :cond_0
    invoke-direct {p0}, Lcom/reandroid/xml/kxml2/KXmlParser;->readName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->name:Ljava/lang/String;

    const/4 v0, 0x0

    .line 1065
    iput v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->attributeCount:I

    .line 1068
    :cond_1
    :goto_0
    invoke-direct {p0}, Lcom/reandroid/xml/kxml2/KXmlParser;->skip()V

    .line 1070
    iget v1, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    iget v2, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->limit:I

    const-string v3, "Unexpected EOF"

    const/4 v4, 0x1

    if-lt v1, v2, :cond_2

    invoke-direct {p0, v4}, Lcom/reandroid/xml/kxml2/KXmlParser;->fillBuffer(I)Z

    move-result v1

    if-nez v1, :cond_2

    .line 1071
    invoke-direct {p0, v3}, Lcom/reandroid/xml/kxml2/KXmlParser;->checkRelaxed(Ljava/lang/String;)V

    return-void

    .line 1075
    :cond_2
    iget-object v1, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->buffer:[C

    iget v2, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    aget-char v1, v1, v2

    .line 1077
    const-string v5, ""

    const/16 v6, 0x3e

    const/4 v7, 0x0

    if-eqz p1, :cond_3

    const/16 v8, 0x3f

    if-ne v1, v8, :cond_a

    add-int/2addr v2, v4

    .line 1079
    iput v2, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    .line 1080
    invoke-direct {p0, v6}, Lcom/reandroid/xml/kxml2/KXmlParser;->read(C)V

    return-void

    :cond_3
    const/16 v8, 0x2f

    if-ne v1, v8, :cond_4

    .line 1085
    iput-boolean v4, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->degenerated:Z

    add-int/2addr v2, v4

    .line 1086
    iput v2, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    .line 1087
    invoke-direct {p0}, Lcom/reandroid/xml/kxml2/KXmlParser;->skip()V

    .line 1088
    invoke-direct {p0, v6}, Lcom/reandroid/xml/kxml2/KXmlParser;->read(C)V

    goto :goto_1

    :cond_4
    if-ne v1, v6, :cond_a

    add-int/2addr v2, v4

    .line 1091
    iput v2, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    .line 1142
    :goto_1
    iget p1, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->depth:I

    add-int/lit8 p2, p1, 0x1

    iput p2, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->depth:I

    shl-int/lit8 p1, p1, 0x2

    if-ne p2, v4, :cond_5

    .line 1144
    iput-boolean v4, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->parsedTopLevelStartTag:Z

    .line 1146
    :cond_5
    iget-object p2, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->elementStack:[Ljava/lang/String;

    add-int/lit8 v1, p1, 0x4

    invoke-direct {p0, p2, v1}, Lcom/reandroid/xml/kxml2/KXmlParser;->ensureCapacity([Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->elementStack:[Ljava/lang/String;

    add-int/lit8 v1, p1, 0x3

    .line 1147
    iget-object v2, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->name:Ljava/lang/String;

    aput-object v2, p2, v1

    .line 1149
    iget p2, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->depth:I

    iget-object v1, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->nspCounts:[I

    array-length v2, v1

    if-lt p2, v2, :cond_6

    add-int/lit8 p2, p2, 0x4

    .line 1150
    new-array p2, p2, [I

    .line 1151
    array-length v2, v1

    invoke-static {v1, v0, p2, v0, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1152
    iput-object p2, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->nspCounts:[I

    move-object v1, p2

    .line 1155
    :cond_6
    iget p2, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->depth:I

    add-int/lit8 v0, p2, -0x1

    aget v0, v1, v0

    aput v0, v1, p2

    .line 1157
    iget-boolean p2, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->processNsp:Z

    if-eqz p2, :cond_7

    .line 1158
    invoke-direct {p0}, Lcom/reandroid/xml/kxml2/KXmlParser;->adjustNsp()Z

    goto :goto_2

    .line 1160
    :cond_7
    iput-object v5, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->namespace:Ljava/lang/String;

    .line 1164
    :goto_2
    iget-object p2, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->defaultAttributes:Ljava/util/Map;

    if-eqz p2, :cond_9

    .line 1165
    iget-object v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->name:Ljava/lang/String;

    invoke-interface {p2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/Map;

    if-eqz p2, :cond_9

    .line 1167
    invoke-interface {p2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_8
    :goto_3
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_9

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 1168
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {p0, v7, v1}, Lcom/reandroid/xml/kxml2/KXmlParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_8

    .line 1172
    iget v1, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->attributeCount:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->attributeCount:I

    shl-int/lit8 v1, v1, 0x2

    .line 1173
    iget-object v2, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->attributes:[Ljava/lang/String;

    add-int/lit8 v3, v1, 0x4

    invoke-direct {p0, v2, v3}, Lcom/reandroid/xml/kxml2/KXmlParser;->ensureCapacity([Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->attributes:[Ljava/lang/String;

    .line 1174
    aput-object v5, v2, v1

    add-int/lit8 v3, v1, 0x1

    .line 1175
    aput-object v7, v2, v3

    add-int/lit8 v3, v1, 0x2

    .line 1176
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    aput-object v4, v2, v3

    .line 1177
    iget-object v2, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->attributes:[Ljava/lang/String;

    add-int/lit8 v1, v1, 0x3

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    aput-object v0, v2, v1

    goto :goto_3

    .line 1182
    :cond_9
    iget-object p2, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->elementStack:[Ljava/lang/String;

    iget-object v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->namespace:Ljava/lang/String;

    aput-object v0, p2, p1

    add-int/lit8 v0, p1, 0x1

    .line 1183
    iget-object v1, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->prefix:Ljava/lang/String;

    aput-object v1, p2, v0

    add-int/lit8 p1, p1, 0x2

    .line 1184
    iget-object p0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->name:Ljava/lang/String;

    aput-object p0, p2, p1

    return-void

    .line 1096
    :cond_a
    invoke-direct {p0}, Lcom/reandroid/xml/kxml2/KXmlParser;->readName()Ljava/lang/String;

    move-result-object v1

    .line 1098
    iget v2, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->attributeCount:I

    add-int/lit8 v6, v2, 0x1

    iput v6, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->attributeCount:I

    shl-int/lit8 v2, v2, 0x2

    .line 1099
    iget-object v6, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->attributes:[Ljava/lang/String;

    add-int/lit8 v8, v2, 0x4

    invoke-direct {p0, v6, v8}, Lcom/reandroid/xml/kxml2/KXmlParser;->ensureCapacity([Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v6

    iput-object v6, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->attributes:[Ljava/lang/String;

    .line 1100
    aput-object v5, v6, v2

    add-int/lit8 v5, v2, 0x1

    .line 1101
    aput-object v7, v6, v5

    add-int/lit8 v5, v2, 0x2

    .line 1102
    aput-object v1, v6, v5

    .line 1104
    invoke-direct {p0}, Lcom/reandroid/xml/kxml2/KXmlParser;->skip()V

    .line 1105
    iget v5, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    iget v6, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->limit:I

    if-lt v5, v6, :cond_b

    invoke-direct {p0, v4}, Lcom/reandroid/xml/kxml2/KXmlParser;->fillBuffer(I)Z

    move-result v5

    if-nez v5, :cond_b

    .line 1106
    invoke-direct {p0, v3}, Lcom/reandroid/xml/kxml2/KXmlParser;->checkRelaxed(Ljava/lang/String;)V

    return-void

    .line 1110
    :cond_b
    iget-object v5, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->buffer:[C

    iget v6, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    aget-char v5, v5, v6

    const/16 v8, 0x3d

    if-ne v5, v8, :cond_f

    add-int/lit8 v6, v6, 0x1

    .line 1111
    iput v6, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    .line 1113
    invoke-direct {p0}, Lcom/reandroid/xml/kxml2/KXmlParser;->skip()V

    .line 1114
    iget v1, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    iget v5, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->limit:I

    if-lt v1, v5, :cond_c

    invoke-direct {p0, v4}, Lcom/reandroid/xml/kxml2/KXmlParser;->fillBuffer(I)Z

    move-result v1

    if-nez v1, :cond_c

    .line 1115
    invoke-direct {p0, v3}, Lcom/reandroid/xml/kxml2/KXmlParser;->checkRelaxed(Ljava/lang/String;)V

    return-void

    .line 1118
    :cond_c
    iget-object v1, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->buffer:[C

    iget v3, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    aget-char v1, v1, v3

    const/16 v5, 0x27

    const/16 v6, 0x20

    if-eq v1, v5, :cond_e

    const/16 v5, 0x22

    if-eq v1, v5, :cond_e

    .line 1122
    iget-boolean v1, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->relaxed:Z

    if-eqz v1, :cond_d

    move v1, v6

    goto :goto_4

    .line 1125
    :cond_d
    new-instance p1, Lorg/xmlpull/v1/XmlPullParserException;

    const-string p2, "attr value delimiter missing!"

    invoke-direct {p1, p2, p0, v7}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/Throwable;)V

    throw p1

    :cond_e
    add-int/lit8 v3, v3, 0x1

    .line 1121
    iput v3, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    .line 1128
    :goto_4
    iget-object v3, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->attributes:[Ljava/lang/String;

    add-int/lit8 v2, v2, 0x3

    sget-object v5, Lcom/reandroid/xml/kxml2/KXmlParser$ValueContext;->ATTRIBUTE:Lcom/reandroid/xml/kxml2/KXmlParser$ValueContext;

    invoke-direct {p0, v1, v4, p2, v5}, Lcom/reandroid/xml/kxml2/KXmlParser;->readValue(CZZLcom/reandroid/xml/kxml2/KXmlParser$ValueContext;)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v3, v2

    if-eq v1, v6, :cond_1

    .line 1131
    invoke-direct {p0}, Lcom/reandroid/xml/kxml2/KXmlParser;->peekCharacter()I

    move-result v2

    if-ne v2, v1, :cond_1

    .line 1132
    iget v1, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    add-int/2addr v1, v4

    iput v1, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    goto/16 :goto_0

    .line 1134
    :cond_f
    iget-boolean v3, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->relaxed:Z

    if-eqz v3, :cond_10

    .line 1135
    iget-object v3, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->attributes:[Ljava/lang/String;

    add-int/lit8 v2, v2, 0x3

    aput-object v1, v3, v2

    goto/16 :goto_0

    .line 1137
    :cond_10
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Attr.value missing f. "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/reandroid/xml/kxml2/KXmlParser;->checkRelaxed(Ljava/lang/String;)V

    .line 1138
    iget-object v3, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->attributes:[Ljava/lang/String;

    add-int/lit8 v2, v2, 0x3

    aput-object v1, v3, v2

    goto/16 :goto_0
.end method

.method private peekCharacter()I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 1475
    iget v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    iget v1, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->limit:I

    if-lt v0, v1, :cond_0

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/reandroid/xml/kxml2/KXmlParser;->fillBuffer(I)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, -0x1

    return p0

    .line 1476
    :cond_0
    iget-object v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->buffer:[C

    iget p0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    aget-char p0, v0, p0

    return p0
.end method

.method private peekType(Z)I
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 996
    iput-boolean v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->mClosedWithTag:Z

    .line 997
    iget v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    iget v1, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->limit:I

    const/4 v2, 0x1

    if-lt v0, v1, :cond_0

    invoke-direct {p0, v2}, Lcom/reandroid/xml/kxml2/KXmlParser;->fillBuffer(I)Z

    move-result v0

    if-nez v0, :cond_0

    return v2

    .line 1001
    :cond_0
    iget-object v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->buffer:[C

    iget v1, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    aget-char v0, v0, v1

    const/16 v3, 0x25

    const/4 v4, 0x4

    if-eq v0, v3, :cond_13

    const/16 p1, 0x26

    const/4 v3, 0x6

    if-eq v0, p1, :cond_12

    const/16 p1, 0x3c

    if-eq v0, p1, :cond_1

    return v4

    :cond_1
    const/4 p1, 0x3

    add-int/2addr v1, p1

    .line 1005
    iget v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->limit:I

    const/4 v5, 0x0

    if-lt v1, v0, :cond_2

    invoke-direct {p0, v4}, Lcom/reandroid/xml/kxml2/KXmlParser;->fillBuffer(I)Z

    move-result v0

    if-nez v0, :cond_2

    .line 1006
    new-instance p1, Lorg/xmlpull/v1/XmlPullParserException;

    const-string v0, "Dangling <"

    invoke-direct {p1, v0, p0, v5}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/Throwable;)V

    throw p1

    .line 1009
    :cond_2
    iget-object v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->buffer:[C

    iget v1, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    add-int/lit8 v4, v1, 0x1

    aget-char v4, v0, v4

    const/16 v6, 0x21

    const/16 v7, 0x4c

    const/4 v8, 0x5

    if-eq v4, v6, :cond_a

    const/16 v0, 0x2f

    if-eq v4, v0, :cond_9

    const/16 p1, 0x3f

    if-eq v4, p1, :cond_3

    const/4 p0, 0x2

    return p0

    :cond_3
    add-int/2addr v1, v8

    .line 1015
    iget p1, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->limit:I

    if-lt v1, p1, :cond_4

    invoke-direct {p0, v3}, Lcom/reandroid/xml/kxml2/KXmlParser;->fillBuffer(I)Z

    move-result p1

    if-eqz p1, :cond_8

    :cond_4
    iget-object p1, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->buffer:[C

    iget p0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    add-int/lit8 v0, p0, 0x2

    aget-char v0, p1, v0

    const/16 v1, 0x78

    if-eq v0, v1, :cond_5

    add-int/lit8 v0, p0, 0x2

    aget-char v0, p1, v0

    const/16 v1, 0x58

    if-ne v0, v1, :cond_8

    :cond_5
    add-int/lit8 v0, p0, 0x3

    aget-char v0, p1, v0

    const/16 v1, 0x6d

    if-eq v0, v1, :cond_6

    add-int/lit8 v0, p0, 0x3

    aget-char v0, p1, v0

    const/16 v1, 0x4d

    if-ne v0, v1, :cond_8

    :cond_6
    add-int/lit8 v0, p0, 0x4

    aget-char v0, p1, v0

    const/16 v1, 0x6c

    if-eq v0, v1, :cond_7

    add-int/lit8 v0, p0, 0x4

    aget-char v0, p1, v0

    if-ne v0, v7, :cond_8

    :cond_7
    add-int/2addr p0, v8

    aget-char p0, p1, p0

    const/16 p1, 0x20

    if-ne p0, p1, :cond_8

    const/16 p0, 0x3e6

    return p0

    :cond_8
    const/16 p0, 0x8

    return p0

    .line 1011
    :cond_9
    iput-boolean v2, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->mClosedWithTag:Z

    return p1

    :cond_a
    add-int/lit8 v2, v1, 0x2

    .line 1025
    aget-char v2, v0, v2

    const/16 v3, 0x2d

    if-eq v2, v3, :cond_11

    const/16 v3, 0x41

    if-eq v2, v3, :cond_10

    const/16 v3, 0x4e

    if-eq v2, v3, :cond_f

    const/16 v4, 0x5b

    if-eq v2, v4, :cond_e

    const/16 v4, 0x44

    if-eq v2, v4, :cond_d

    const/16 v4, 0x45

    if-ne v2, v4, :cond_c

    add-int/2addr v1, p1

    .line 1033
    aget-char p1, v0, v1

    if-eq p1, v7, :cond_b

    if-ne p1, v3, :cond_c

    const/16 p0, 0xc

    return p0

    :cond_b
    const/16 p0, 0xb

    return p0

    .line 1045
    :cond_c
    new-instance p1, Lorg/xmlpull/v1/XmlPullParserException;

    const-string v0, "Unexpected <!"

    invoke-direct {p1, v0, p0, v5}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/Throwable;)V

    throw p1

    :cond_d
    const/16 p0, 0xa

    return p0

    :cond_e
    return v8

    :cond_f
    const/16 p0, 0xe

    return p0

    :cond_10
    const/16 p0, 0xd

    return p0

    :cond_11
    const/16 p0, 0x9

    return p0

    :cond_12
    return v3

    :cond_13
    if-eqz p1, :cond_14

    const/16 p0, 0xf

    return p0

    :cond_14
    return v4
.end method

.method private popContentSource()V
    .locals 1

    .line 2177
    iget-object v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->nextContentSource:Lcom/reandroid/xml/kxml2/KXmlParser$ContentSource;

    invoke-static {v0}, Lcom/reandroid/xml/kxml2/KXmlParser$ContentSource;->access$000(Lcom/reandroid/xml/kxml2/KXmlParser$ContentSource;)[C

    move-result-object v0

    iput-object v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->buffer:[C

    .line 2178
    iget-object v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->nextContentSource:Lcom/reandroid/xml/kxml2/KXmlParser$ContentSource;

    invoke-static {v0}, Lcom/reandroid/xml/kxml2/KXmlParser$ContentSource;->access$100(Lcom/reandroid/xml/kxml2/KXmlParser$ContentSource;)I

    move-result v0

    iput v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    .line 2179
    iget-object v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->nextContentSource:Lcom/reandroid/xml/kxml2/KXmlParser$ContentSource;

    invoke-static {v0}, Lcom/reandroid/xml/kxml2/KXmlParser$ContentSource;->access$200(Lcom/reandroid/xml/kxml2/KXmlParser$ContentSource;)I

    move-result v0

    iput v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->limit:I

    .line 2180
    iget-object v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->nextContentSource:Lcom/reandroid/xml/kxml2/KXmlParser$ContentSource;

    invoke-static {v0}, Lcom/reandroid/xml/kxml2/KXmlParser$ContentSource;->access$300(Lcom/reandroid/xml/kxml2/KXmlParser$ContentSource;)Lcom/reandroid/xml/kxml2/KXmlParser$ContentSource;

    move-result-object v0

    iput-object v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->nextContentSource:Lcom/reandroid/xml/kxml2/KXmlParser$ContentSource;

    return-void
.end method

.method private pushContentSource([C)V
    .locals 5

    .line 2167
    new-instance v0, Lcom/reandroid/xml/kxml2/KXmlParser$ContentSource;

    iget-object v1, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->nextContentSource:Lcom/reandroid/xml/kxml2/KXmlParser$ContentSource;

    iget-object v2, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->buffer:[C

    iget v3, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    iget v4, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->limit:I

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/reandroid/xml/kxml2/KXmlParser$ContentSource;-><init>(Lcom/reandroid/xml/kxml2/KXmlParser$ContentSource;[CII)V

    iput-object v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->nextContentSource:Lcom/reandroid/xml/kxml2/KXmlParser$ContentSource;

    .line 2168
    iput-object p1, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->buffer:[C

    const/4 v0, 0x0

    .line 2169
    iput v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    .line 2170
    array-length p1, p1

    iput p1, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->limit:I

    return-void
.end method

.method private read(C)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 1446
    invoke-direct {p0}, Lcom/reandroid/xml/kxml2/KXmlParser;->peekCharacter()I

    move-result v0

    if-eq v0, p1, :cond_0

    .line 1448
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "expected: \'"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "\' actual: \'"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    int-to-char v1, v0

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "\'"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/reandroid/xml/kxml2/KXmlParser;->checkRelaxed(Ljava/lang/String;)V

    const/4 p1, -0x1

    if-ne v0, p1, :cond_0

    return-void

    .line 1453
    :cond_0
    iget p1, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    return-void
.end method

.method private read([C)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 1457
    iget v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    array-length v1, p1

    add-int/2addr v0, v1

    iget v1, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->limit:I

    if-le v0, v1, :cond_0

    array-length v0, p1

    invoke-direct {p0, v0}, Lcom/reandroid/xml/kxml2/KXmlParser;->fillBuffer(I)Z

    move-result v0

    if-nez v0, :cond_0

    .line 1458
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "expected: \'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    new-instance v1, Ljava/lang/String;

    invoke-direct {v1, p1}, Ljava/lang/String;-><init>([C)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\' but was EOF"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/reandroid/xml/kxml2/KXmlParser;->checkRelaxed(Ljava/lang/String;)V

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 1464
    :goto_0
    array-length v1, p1

    if-ge v0, v1, :cond_2

    .line 1465
    iget-object v1, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->buffer:[C

    iget v2, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    add-int/2addr v2, v0

    aget-char v1, v1, v2

    aget-char v2, p1, v0

    if-eq v1, v2, :cond_1

    .line 1466
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "expected: \""

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    new-instance v2, Ljava/lang/String;

    invoke-direct {v2, p1}, Ljava/lang/String;-><init>([C)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\" but was \""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    new-instance v2, Ljava/lang/String;

    iget-object v3, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->buffer:[C

    iget v4, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    array-length v5, p1

    invoke-direct {v2, v3, v4, v5}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "...\""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/reandroid/xml/kxml2/KXmlParser;->checkRelaxed(Ljava/lang/String;)V

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 1471
    :cond_2
    iget v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    array-length p1, p1

    add-int/2addr v0, p1

    iput v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    return-void
.end method

.method private readAttributeListDeclaration()V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 806
    sget-object v0, Lcom/reandroid/xml/kxml2/KXmlParser;->START_ATTLIST:[C

    invoke-direct {p0, v0}, Lcom/reandroid/xml/kxml2/KXmlParser;->read([C)V

    .line 807
    invoke-direct {p0}, Lcom/reandroid/xml/kxml2/KXmlParser;->skip()V

    .line 808
    invoke-direct {p0}, Lcom/reandroid/xml/kxml2/KXmlParser;->readName()Ljava/lang/String;

    move-result-object v0

    .line 811
    :cond_0
    :goto_0
    invoke-direct {p0}, Lcom/reandroid/xml/kxml2/KXmlParser;->skip()V

    .line 812
    invoke-direct {p0}, Lcom/reandroid/xml/kxml2/KXmlParser;->peekCharacter()I

    move-result v1

    const/16 v2, 0x3e

    const/4 v3, 0x1

    if-ne v1, v2, :cond_1

    .line 814
    iget v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    add-int/2addr v0, v3

    iput v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    return-void

    .line 819
    :cond_1
    invoke-direct {p0}, Lcom/reandroid/xml/kxml2/KXmlParser;->readName()Ljava/lang/String;

    move-result-object v1

    .line 822
    invoke-direct {p0}, Lcom/reandroid/xml/kxml2/KXmlParser;->skip()V

    .line 823
    iget v2, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    add-int/2addr v2, v3

    iget v4, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->limit:I

    const/4 v5, 0x0

    if-lt v2, v4, :cond_2

    const/4 v2, 0x2

    invoke-direct {p0, v2}, Lcom/reandroid/xml/kxml2/KXmlParser;->fillBuffer(I)Z

    move-result v2

    if-nez v2, :cond_2

    .line 824
    new-instance v0, Lorg/xmlpull/v1/XmlPullParserException;

    const-string v1, "Malformed attribute list"

    invoke-direct {v0, v1, p0, v5}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/Throwable;)V

    throw v0

    .line 826
    :cond_2
    iget-object v2, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->buffer:[C

    iget v4, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    aget-char v6, v2, v4

    sget-object v7, Lcom/reandroid/xml/kxml2/KXmlParser;->NOTATION:[C

    const/4 v8, 0x0

    aget-char v8, v7, v8

    if-ne v6, v8, :cond_3

    add-int/lit8 v4, v4, 0x1

    aget-char v2, v2, v4

    aget-char v4, v7, v3

    if-ne v2, v4, :cond_3

    .line 827
    invoke-direct {p0, v7}, Lcom/reandroid/xml/kxml2/KXmlParser;->read([C)V

    .line 828
    invoke-direct {p0}, Lcom/reandroid/xml/kxml2/KXmlParser;->skip()V

    .line 830
    :cond_3
    invoke-direct {p0}, Lcom/reandroid/xml/kxml2/KXmlParser;->peekCharacter()I

    move-result v2

    const/16 v4, 0x28

    .line 831
    const-string v6, "Malformed attribute type"

    if-ne v2, v4, :cond_6

    .line 832
    iget v2, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    add-int/2addr v2, v3

    iput v2, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    .line 834
    :goto_1
    invoke-direct {p0}, Lcom/reandroid/xml/kxml2/KXmlParser;->skip()V

    .line 835
    invoke-direct {p0}, Lcom/reandroid/xml/kxml2/KXmlParser;->readName()Ljava/lang/String;

    .line 836
    invoke-direct {p0}, Lcom/reandroid/xml/kxml2/KXmlParser;->skip()V

    .line 837
    invoke-direct {p0}, Lcom/reandroid/xml/kxml2/KXmlParser;->peekCharacter()I

    move-result v2

    const/16 v4, 0x29

    if-ne v2, v4, :cond_4

    .line 839
    iget v2, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    add-int/2addr v2, v3

    iput v2, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    goto :goto_2

    :cond_4
    const/16 v4, 0x7c

    if-ne v2, v4, :cond_5

    .line 842
    iget v2, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    add-int/2addr v2, v3

    iput v2, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    goto :goto_1

    .line 844
    :cond_5
    new-instance v0, Lorg/xmlpull/v1/XmlPullParserException;

    invoke-direct {v0, v6, p0, v5}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/Throwable;)V

    throw v0

    .line 848
    :cond_6
    invoke-direct {p0}, Lcom/reandroid/xml/kxml2/KXmlParser;->readName()Ljava/lang/String;

    .line 852
    :goto_2
    invoke-direct {p0}, Lcom/reandroid/xml/kxml2/KXmlParser;->skip()V

    .line 853
    invoke-direct {p0}, Lcom/reandroid/xml/kxml2/KXmlParser;->peekCharacter()I

    move-result v2

    const/16 v4, 0x23

    if-ne v2, v4, :cond_a

    .line 855
    iget v2, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    add-int/2addr v2, v3

    iput v2, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    .line 856
    invoke-direct {p0}, Lcom/reandroid/xml/kxml2/KXmlParser;->peekCharacter()I

    move-result v2

    const/16 v4, 0x52

    if-ne v2, v4, :cond_7

    .line 858
    sget-object v2, Lcom/reandroid/xml/kxml2/KXmlParser;->REQUIRED:[C

    invoke-direct {p0, v2}, Lcom/reandroid/xml/kxml2/KXmlParser;->read([C)V

    goto :goto_3

    :cond_7
    const/16 v4, 0x49

    if-ne v2, v4, :cond_8

    .line 860
    sget-object v2, Lcom/reandroid/xml/kxml2/KXmlParser;->IMPLIED:[C

    invoke-direct {p0, v2}, Lcom/reandroid/xml/kxml2/KXmlParser;->read([C)V

    goto :goto_3

    :cond_8
    const/16 v4, 0x46

    if-ne v2, v4, :cond_9

    .line 862
    sget-object v2, Lcom/reandroid/xml/kxml2/KXmlParser;->FIXED:[C

    invoke-direct {p0, v2}, Lcom/reandroid/xml/kxml2/KXmlParser;->read([C)V

    .line 866
    :goto_3
    invoke-direct {p0}, Lcom/reandroid/xml/kxml2/KXmlParser;->skip()V

    .line 867
    invoke-direct {p0}, Lcom/reandroid/xml/kxml2/KXmlParser;->peekCharacter()I

    move-result v2

    goto :goto_4

    .line 864
    :cond_9
    new-instance v0, Lorg/xmlpull/v1/XmlPullParserException;

    invoke-direct {v0, v6, p0, v5}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/Throwable;)V

    throw v0

    :cond_a
    :goto_4
    const/16 v4, 0x22

    if-eq v2, v4, :cond_b

    const/16 v4, 0x27

    if-ne v2, v4, :cond_0

    .line 870
    :cond_b
    iget v4, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    add-int/2addr v4, v3

    iput v4, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    int-to-char v4, v2

    .line 872
    sget-object v5, Lcom/reandroid/xml/kxml2/KXmlParser$ValueContext;->ATTRIBUTE:Lcom/reandroid/xml/kxml2/KXmlParser$ValueContext;

    invoke-direct {p0, v4, v3, v3, v5}, Lcom/reandroid/xml/kxml2/KXmlParser;->readValue(CZZLcom/reandroid/xml/kxml2/KXmlParser$ValueContext;)Ljava/lang/String;

    move-result-object v4

    .line 873
    invoke-direct {p0}, Lcom/reandroid/xml/kxml2/KXmlParser;->peekCharacter()I

    move-result v5

    if-ne v5, v2, :cond_c

    .line 874
    iget v2, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    add-int/2addr v2, v3

    iput v2, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    .line 876
    :cond_c
    invoke-direct {p0, v0, v1, v4}, Lcom/reandroid/xml/kxml2/KXmlParser;->defineAttributeDefault(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_0
.end method

.method private readComment(Z)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 566
    sget-object v0, Lcom/reandroid/xml/kxml2/KXmlParser;->START_COMMENT:[C

    invoke-direct {p0, v0}, Lcom/reandroid/xml/kxml2/KXmlParser;->read([C)V

    .line 568
    iget-boolean v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->relaxed:Z

    if-eqz v0, :cond_0

    .line 569
    sget-object v0, Lcom/reandroid/xml/kxml2/KXmlParser;->END_COMMENT:[C

    invoke-direct {p0, v0, p1}, Lcom/reandroid/xml/kxml2/KXmlParser;->readUntil([CZ)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 572
    :cond_0
    sget-object v0, Lcom/reandroid/xml/kxml2/KXmlParser;->COMMENT_DOUBLE_DASH:[C

    invoke-direct {p0, v0, p1}, Lcom/reandroid/xml/kxml2/KXmlParser;->readUntil([CZ)Ljava/lang/String;

    move-result-object p1

    .line 573
    invoke-direct {p0}, Lcom/reandroid/xml/kxml2/KXmlParser;->peekCharacter()I

    move-result v0

    const/16 v1, 0x3e

    if-ne v0, v1, :cond_1

    .line 576
    iget v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    return-object p1

    .line 574
    :cond_1
    new-instance p1, Lorg/xmlpull/v1/XmlPullParserException;

    const-string v0, "Comments may not contain --"

    const/4 v1, 0x0

    invoke-direct {p1, v0, p0, v1}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/Throwable;)V

    throw p1
.end method

.method private readContentSpec()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 760
    invoke-direct {p0}, Lcom/reandroid/xml/kxml2/KXmlParser;->skip()V

    .line 761
    invoke-direct {p0}, Lcom/reandroid/xml/kxml2/KXmlParser;->peekCharacter()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/16 v3, 0x28

    if-ne v0, v3, :cond_5

    :cond_0
    if-ne v0, v3, :cond_1

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const/16 v4, 0x29

    if-ne v0, v4, :cond_2

    add-int/lit8 v2, v2, -0x1

    goto :goto_0

    :cond_2
    const/4 v4, -0x1

    if-eq v0, v4, :cond_4

    .line 773
    :goto_0
    iget v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    .line 774
    invoke-direct {p0}, Lcom/reandroid/xml/kxml2/KXmlParser;->peekCharacter()I

    move-result v0

    if-gtz v2, :cond_0

    const/16 v1, 0x2a

    if-eq v0, v1, :cond_3

    const/16 v1, 0x3f

    if-eq v0, v1, :cond_3

    const/16 v1, 0x2b

    if-eq v0, v1, :cond_3

    return-void

    .line 778
    :cond_3
    iget v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    return-void

    .line 770
    :cond_4
    new-instance v0, Lorg/xmlpull/v1/XmlPullParserException;

    const-string v2, "Unterminated element content spec"

    invoke-direct {v0, v2, p0, v1}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/Throwable;)V

    throw v0

    .line 780
    :cond_5
    sget-object v3, Lcom/reandroid/xml/kxml2/KXmlParser;->EMPTY:[C

    aget-char v4, v3, v2

    if-ne v0, v4, :cond_6

    .line 781
    invoke-direct {p0, v3}, Lcom/reandroid/xml/kxml2/KXmlParser;->read([C)V

    return-void

    .line 782
    :cond_6
    sget-object v3, Lcom/reandroid/xml/kxml2/KXmlParser;->ANY:[C

    aget-char v2, v3, v2

    if-ne v0, v2, :cond_7

    .line 783
    invoke-direct {p0, v3}, Lcom/reandroid/xml/kxml2/KXmlParser;->read([C)V

    return-void

    .line 785
    :cond_7
    new-instance v0, Lorg/xmlpull/v1/XmlPullParserException;

    const-string v2, "Expected element content spec"

    invoke-direct {v0, v2, p0, v1}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/Throwable;)V

    throw v0
.end method

.method private readDoctype(Z)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 585
    sget-object v0, Lcom/reandroid/xml/kxml2/KXmlParser;->START_DOCTYPE:[C

    invoke-direct {p0, v0}, Lcom/reandroid/xml/kxml2/KXmlParser;->read([C)V

    if-eqz p1, :cond_0

    .line 589
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->bufferCapture:Ljava/lang/StringBuilder;

    .line 590
    iget v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    goto :goto_0

    :cond_0
    const/4 v0, -0x1

    :goto_0
    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 593
    :try_start_0
    invoke-direct {p0}, Lcom/reandroid/xml/kxml2/KXmlParser;->skip()V

    .line 594
    invoke-direct {p0}, Lcom/reandroid/xml/kxml2/KXmlParser;->readName()Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->rootElementName:Ljava/lang/String;

    const/4 v3, 0x1

    .line 595
    invoke-direct {p0, v3, v3}, Lcom/reandroid/xml/kxml2/KXmlParser;->readExternalId(ZZ)Z

    .line 596
    invoke-direct {p0}, Lcom/reandroid/xml/kxml2/KXmlParser;->skip()V

    .line 597
    invoke-direct {p0}, Lcom/reandroid/xml/kxml2/KXmlParser;->peekCharacter()I

    move-result v3

    const/16 v4, 0x5b

    if-ne v3, v4, :cond_1

    .line 598
    invoke-direct {p0}, Lcom/reandroid/xml/kxml2/KXmlParser;->readInternalSubset()V

    .line 600
    :cond_1
    invoke-direct {p0}, Lcom/reandroid/xml/kxml2/KXmlParser;->skip()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p1, :cond_2

    .line 603
    iget-object p1, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->bufferCapture:Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->buffer:[C

    iget v4, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    invoke-virtual {p1, v3, v2, v4}, Ljava/lang/StringBuilder;->append([CII)Ljava/lang/StringBuilder;

    .line 604
    iget-object p1, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->bufferCapture:Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2, v0}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    .line 605
    iget-object p1, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->bufferCapture:Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->text:Ljava/lang/String;

    .line 606
    iput-object v1, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->bufferCapture:Ljava/lang/StringBuilder;

    :cond_2
    const/16 p1, 0x3e

    .line 610
    invoke-direct {p0, p1}, Lcom/reandroid/xml/kxml2/KXmlParser;->read(C)V

    return-void

    :catchall_0
    move-exception v3

    if-eqz p1, :cond_3

    .line 603
    iget-object p1, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->bufferCapture:Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->buffer:[C

    iget v5, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    invoke-virtual {p1, v4, v2, v5}, Ljava/lang/StringBuilder;->append([CII)Ljava/lang/StringBuilder;

    .line 604
    iget-object p1, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->bufferCapture:Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2, v0}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    .line 605
    iget-object p1, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->bufferCapture:Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->text:Ljava/lang/String;

    .line 606
    iput-object v1, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->bufferCapture:Ljava/lang/StringBuilder;

    .line 608
    :cond_3
    throw v3
.end method

.method private readElementDeclaration()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 734
    sget-object v0, Lcom/reandroid/xml/kxml2/KXmlParser;->START_ELEMENT:[C

    invoke-direct {p0, v0}, Lcom/reandroid/xml/kxml2/KXmlParser;->read([C)V

    .line 735
    invoke-direct {p0}, Lcom/reandroid/xml/kxml2/KXmlParser;->skip()V

    .line 736
    invoke-direct {p0}, Lcom/reandroid/xml/kxml2/KXmlParser;->readName()Ljava/lang/String;

    .line 737
    invoke-direct {p0}, Lcom/reandroid/xml/kxml2/KXmlParser;->readContentSpec()V

    .line 738
    invoke-direct {p0}, Lcom/reandroid/xml/kxml2/KXmlParser;->skip()V

    const/16 v0, 0x3e

    .line 739
    invoke-direct {p0, v0}, Lcom/reandroid/xml/kxml2/KXmlParser;->read(C)V

    return-void
.end method

.method private readEndTag()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    const/16 v0, 0x3c

    .line 968
    invoke-direct {p0, v0}, Lcom/reandroid/xml/kxml2/KXmlParser;->read(C)V

    const/16 v0, 0x2f

    .line 969
    invoke-direct {p0, v0}, Lcom/reandroid/xml/kxml2/KXmlParser;->read(C)V

    .line 970
    invoke-direct {p0}, Lcom/reandroid/xml/kxml2/KXmlParser;->readName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->name:Ljava/lang/String;

    .line 971
    invoke-direct {p0}, Lcom/reandroid/xml/kxml2/KXmlParser;->skip()V

    const/16 v0, 0x3e

    .line 972
    invoke-direct {p0, v0}, Lcom/reandroid/xml/kxml2/KXmlParser;->read(C)V

    .line 974
    iget v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->depth:I

    add-int/lit8 v1, v0, -0x1

    shl-int/lit8 v1, v1, 0x2

    .line 982
    iget-object v2, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->name:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 977
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "read end tag "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " with no tags open"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/reandroid/xml/kxml2/KXmlParser;->checkRelaxed(Ljava/lang/String;)V

    const/16 v0, 0x9

    .line 978
    iput v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->type:I

    return-void

    .line 982
    :cond_0
    iget-object v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->elementStack:[Ljava/lang/String;

    add-int/lit8 v3, v1, 0x3

    aget-object v0, v0, v3

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 983
    iget-object v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->elementStack:[Ljava/lang/String;

    aget-object v2, v0, v1

    iput-object v2, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->namespace:Ljava/lang/String;

    add-int/lit8 v2, v1, 0x1

    .line 984
    aget-object v2, v0, v2

    iput-object v2, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->prefix:Ljava/lang/String;

    add-int/lit8 v1, v1, 0x2

    .line 985
    aget-object v0, v0, v1

    iput-object v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->name:Ljava/lang/String;

    return-void

    .line 986
    :cond_1
    iget-boolean v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->relaxed:Z

    if-eqz v0, :cond_2

    return-void

    .line 987
    :cond_2
    new-instance v0, Lorg/xmlpull/v1/XmlPullParserException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "expected: /"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->elementStack:[Ljava/lang/String;

    aget-object v2, v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " read: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-direct {v0, v1, p0, v2}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/Throwable;)V

    throw v0
.end method

.method private readEntity(Ljava/lang/StringBuilder;ZZLcom/reandroid/xml/kxml2/KXmlParser$ValueContext;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 1194
    const-string v0, "Invalid character reference: &"

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    .line 1196
    iget-object v2, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->buffer:[C

    iget v3, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    add-int/lit8 v4, v3, 0x1

    iput v4, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    aget-char v2, v2, v3

    const/16 v3, 0x26

    if-ne v2, v3, :cond_e

    .line 1200
    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1203
    :goto_0
    invoke-direct {p0}, Lcom/reandroid/xml/kxml2/KXmlParser;->peekCharacter()I

    move-result v2

    const/16 v3, 0x3b

    const/4 v4, 0x1

    if-ne v2, v3, :cond_7

    .line 1206
    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1207
    iget v2, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    add-int/2addr v2, v4

    iput v2, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    add-int/lit8 v2, v1, 0x1

    .line 1229
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    sub-int/2addr v3, v4

    invoke-virtual {p1, v2, v3}, Ljava/lang/StringBuilder;->substring(II)Ljava/lang/String;

    move-result-object v2

    if-eqz p2, :cond_0

    .line 1232
    iput-object v2, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->name:Ljava/lang/String;

    .line 1235
    :cond_0
    const-string p2, "#"

    invoke-virtual {v2, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p2

    const/4 v3, 0x0

    if-eqz p2, :cond_2

    .line 1237
    :try_start_0
    const-string p2, "#x"

    invoke-virtual {v2, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_1

    const/4 p2, 0x2

    .line 1238
    invoke-virtual {v2, p2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p2

    const/16 p3, 0x10

    invoke-static {p2, p3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result p2

    goto :goto_1

    .line 1239
    :cond_1
    invoke-virtual {v2, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p2

    .line 1240
    :goto_1
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->length()I

    move-result p3

    invoke-virtual {p1, v1, p3}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    .line 1241
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->appendCodePoint(I)Ljava/lang/StringBuilder;

    .line 1242
    iput-boolean v3, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->unresolved:Z
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 1247
    :catch_0
    new-instance p0, Lorg/xmlpull/v1/XmlPullParserException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 1245
    :catch_1
    new-instance p0, Lorg/xmlpull/v1/XmlPullParserException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 1251
    :cond_2
    sget-object p2, Lcom/reandroid/xml/kxml2/KXmlParser$ValueContext;->ENTITY_DECLARATION:Lcom/reandroid/xml/kxml2/KXmlParser$ValueContext;

    if-eq p4, p2, :cond_b

    .line 1256
    sget-object p2, Lcom/reandroid/xml/kxml2/KXmlParser;->DEFAULT_ENTITIES:Ljava/util/Map;

    invoke-interface {p2, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    if-eqz p2, :cond_3

    .line 1258
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->length()I

    move-result p3

    invoke-virtual {p1, v1, p3}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    .line 1259
    iput-boolean v3, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->unresolved:Z

    .line 1260
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void

    .line 1265
    :cond_3
    iget-object p2, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->documentEntities:Ljava/util/Map;

    if-eqz p2, :cond_5

    invoke-interface {p2, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [C

    if-eqz p2, :cond_5

    .line 1266
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->length()I

    move-result p3

    invoke-virtual {p1, v1, p3}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    .line 1267
    iput-boolean v3, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->unresolved:Z

    .line 1268
    iget-boolean p3, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->processDocDecl:Z

    if-eqz p3, :cond_4

    .line 1269
    invoke-direct {p0, p2}, Lcom/reandroid/xml/kxml2/KXmlParser;->pushContentSource([C)V

    return-void

    .line 1271
    :cond_4
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append([C)Ljava/lang/StringBuilder;

    return-void

    .line 1282
    :cond_5
    iget-object p2, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->systemId:Ljava/lang/String;

    if-eqz p2, :cond_6

    .line 1283
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    invoke-virtual {p1, v1, p0}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    return-void

    .line 1288
    :cond_6
    iput-boolean v4, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->unresolved:Z

    if-eqz p3, :cond_b

    .line 1290
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "unresolved: &"

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ";"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/reandroid/xml/kxml2/KXmlParser;->checkRelaxed(Ljava/lang/String;)V

    return-void

    :cond_7
    const/16 v3, 0x80

    if-ge v2, v3, :cond_d

    const/16 v3, 0x30

    if-lt v2, v3, :cond_8

    const/16 v3, 0x39

    if-le v2, v3, :cond_d

    :cond_8
    const/16 v3, 0x61

    if-lt v2, v3, :cond_9

    const/16 v3, 0x7a

    if-le v2, v3, :cond_d

    :cond_9
    const/16 v3, 0x41

    if-lt v2, v3, :cond_a

    const/16 v3, 0x5a

    if-le v2, v3, :cond_d

    :cond_a
    const/16 v3, 0x5f

    if-eq v2, v3, :cond_d

    const/16 v3, 0x2d

    if-eq v2, v3, :cond_d

    const/16 v3, 0x23

    if-eq v2, v3, :cond_d

    .line 1220
    iget-boolean p1, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->relaxed:Z

    if-eqz p1, :cond_c

    :cond_b
    return-void

    .line 1225
    :cond_c
    new-instance p1, Lorg/xmlpull/v1/XmlPullParserException;

    const-string p2, "unterminated entity ref"

    const/4 p3, 0x0

    invoke-direct {p1, p2, p0, p3}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/Throwable;)V

    throw p1

    .line 1217
    :cond_d
    iget v3, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    add-int/2addr v3, v4

    iput v3, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    int-to-char v2, v2

    .line 1218
    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto/16 :goto_0

    .line 1197
    :cond_e
    new-instance p0, Ljava/lang/AssertionError;

    invoke-direct {p0}, Ljava/lang/AssertionError;-><init>()V

    throw p0
.end method

.method private readEntityDeclaration()V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 907
    sget-object v0, Lcom/reandroid/xml/kxml2/KXmlParser;->START_ENTITY:[C

    invoke-direct {p0, v0}, Lcom/reandroid/xml/kxml2/KXmlParser;->read([C)V

    .line 910
    invoke-direct {p0}, Lcom/reandroid/xml/kxml2/KXmlParser;->skip()V

    .line 911
    invoke-direct {p0}, Lcom/reandroid/xml/kxml2/KXmlParser;->peekCharacter()I

    move-result v0

    const/16 v1, 0x25

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v0, v1, :cond_0

    .line 913
    iget v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    add-int/2addr v0, v3

    iput v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    .line 914
    invoke-direct {p0}, Lcom/reandroid/xml/kxml2/KXmlParser;->skip()V

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v3

    .line 917
    :goto_0
    invoke-direct {p0}, Lcom/reandroid/xml/kxml2/KXmlParser;->readName()Ljava/lang/String;

    move-result-object v1

    .line 919
    invoke-direct {p0}, Lcom/reandroid/xml/kxml2/KXmlParser;->skip()V

    .line 920
    invoke-direct {p0}, Lcom/reandroid/xml/kxml2/KXmlParser;->peekCharacter()I

    move-result v4

    const/16 v5, 0x22

    if-eq v4, v5, :cond_3

    const/16 v5, 0x27

    if-eq v4, v5, :cond_3

    .line 928
    invoke-direct {p0, v3, v2}, Lcom/reandroid/xml/kxml2/KXmlParser;->readExternalId(ZZ)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 934
    invoke-direct {p0}, Lcom/reandroid/xml/kxml2/KXmlParser;->skip()V

    .line 935
    invoke-direct {p0}, Lcom/reandroid/xml/kxml2/KXmlParser;->peekCharacter()I

    move-result v3

    sget-object v4, Lcom/reandroid/xml/kxml2/KXmlParser;->NDATA:[C

    aget-char v2, v4, v2

    if-ne v3, v2, :cond_1

    .line 936
    invoke-direct {p0, v4}, Lcom/reandroid/xml/kxml2/KXmlParser;->read([C)V

    .line 937
    invoke-direct {p0}, Lcom/reandroid/xml/kxml2/KXmlParser;->skip()V

    .line 938
    invoke-direct {p0}, Lcom/reandroid/xml/kxml2/KXmlParser;->readName()Ljava/lang/String;

    .line 944
    :cond_1
    const-string v2, ""

    goto :goto_1

    .line 941
    :cond_2
    new-instance v0, Lorg/xmlpull/v1/XmlPullParserException;

    const-string v1, "Expected entity value or external ID"

    const/4 v2, 0x0

    invoke-direct {v0, v1, p0, v2}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/Throwable;)V

    throw v0

    .line 923
    :cond_3
    iget v5, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    add-int/2addr v5, v3

    iput v5, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    int-to-char v5, v4

    .line 924
    sget-object v6, Lcom/reandroid/xml/kxml2/KXmlParser$ValueContext;->ENTITY_DECLARATION:Lcom/reandroid/xml/kxml2/KXmlParser$ValueContext;

    invoke-direct {p0, v5, v3, v2, v6}, Lcom/reandroid/xml/kxml2/KXmlParser;->readValue(CZZLcom/reandroid/xml/kxml2/KXmlParser$ValueContext;)Ljava/lang/String;

    move-result-object v2

    .line 925
    invoke-direct {p0}, Lcom/reandroid/xml/kxml2/KXmlParser;->peekCharacter()I

    move-result v5

    if-ne v5, v4, :cond_4

    .line 926
    iget v4, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    add-int/2addr v4, v3

    iput v4, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    :cond_4
    :goto_1
    if-eqz v0, :cond_6

    .line 944
    iget-boolean v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->processDocDecl:Z

    if-eqz v0, :cond_6

    .line 945
    iget-object v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->documentEntities:Ljava/util/Map;

    if-nez v0, :cond_5

    .line 946
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->documentEntities:Ljava/util/Map;

    .line 948
    :cond_5
    iget-object v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->documentEntities:Ljava/util/Map;

    invoke-virtual {v2}, Ljava/lang/String;->toCharArray()[C

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 951
    :cond_6
    invoke-direct {p0}, Lcom/reandroid/xml/kxml2/KXmlParser;->skip()V

    const/16 v0, 0x3e

    .line 952
    invoke-direct {p0, v0}, Lcom/reandroid/xml/kxml2/KXmlParser;->read(C)V

    return-void
.end method

.method private readExternalId(ZZ)Z
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 626
    invoke-direct {p0}, Lcom/reandroid/xml/kxml2/KXmlParser;->skip()V

    .line 627
    invoke-direct {p0}, Lcom/reandroid/xml/kxml2/KXmlParser;->peekCharacter()I

    move-result v0

    const/16 v1, 0x53

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v0, v1, :cond_0

    .line 630
    sget-object v0, Lcom/reandroid/xml/kxml2/KXmlParser;->SYSTEM:[C

    invoke-direct {p0, v0}, Lcom/reandroid/xml/kxml2/KXmlParser;->read([C)V

    goto :goto_0

    :cond_0
    const/16 v1, 0x50

    if-ne v0, v1, :cond_4

    .line 632
    sget-object v0, Lcom/reandroid/xml/kxml2/KXmlParser;->PUBLIC:[C

    invoke-direct {p0, v0}, Lcom/reandroid/xml/kxml2/KXmlParser;->read([C)V

    .line 633
    invoke-direct {p0}, Lcom/reandroid/xml/kxml2/KXmlParser;->skip()V

    if-eqz p2, :cond_1

    .line 635
    invoke-direct {p0, v3}, Lcom/reandroid/xml/kxml2/KXmlParser;->readQuotedId(Z)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->publicId:Ljava/lang/String;

    goto :goto_0

    .line 637
    :cond_1
    invoke-direct {p0, v2}, Lcom/reandroid/xml/kxml2/KXmlParser;->readQuotedId(Z)Ljava/lang/String;

    .line 643
    :goto_0
    invoke-direct {p0}, Lcom/reandroid/xml/kxml2/KXmlParser;->skip()V

    if-nez p1, :cond_2

    .line 646
    invoke-direct {p0}, Lcom/reandroid/xml/kxml2/KXmlParser;->peekCharacter()I

    move-result p1

    const/16 v0, 0x22

    if-eq p1, v0, :cond_2

    const/16 v0, 0x27

    if-eq p1, v0, :cond_2

    return v3

    :cond_2
    if-eqz p2, :cond_3

    .line 653
    invoke-direct {p0, v3}, Lcom/reandroid/xml/kxml2/KXmlParser;->readQuotedId(Z)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->systemId:Ljava/lang/String;

    goto :goto_1

    .line 655
    :cond_3
    invoke-direct {p0, v2}, Lcom/reandroid/xml/kxml2/KXmlParser;->readQuotedId(Z)Ljava/lang/String;

    :goto_1
    return v3

    :cond_4
    return v2
.end method

.method private readInternalSubset()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    const/16 v0, 0x5b

    .line 681
    invoke-direct {p0, v0}, Lcom/reandroid/xml/kxml2/KXmlParser;->read(C)V

    .line 684
    :goto_0
    invoke-direct {p0}, Lcom/reandroid/xml/kxml2/KXmlParser;->skip()V

    .line 685
    invoke-direct {p0}, Lcom/reandroid/xml/kxml2/KXmlParser;->peekCharacter()I

    move-result v0

    const/16 v1, 0x5d

    const/4 v2, 0x1

    if-ne v0, v1, :cond_0

    .line 686
    iget v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    add-int/2addr v0, v2

    iput v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    return-void

    .line 690
    :cond_0
    invoke-direct {p0, v2}, Lcom/reandroid/xml/kxml2/KXmlParser;->peekType(Z)I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    packed-switch v0, :pswitch_data_0

    .line 722
    :pswitch_0
    new-instance v0, Lorg/xmlpull/v1/XmlPullParserException;

    const-string v2, "Unexpected token"

    invoke-direct {v0, v2, p0, v1}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/Throwable;)V

    throw v0

    .line 718
    :pswitch_1
    new-instance v0, Lorg/xmlpull/v1/XmlPullParserException;

    const-string v2, "Parameter entity references are not supported"

    invoke-direct {v0, v2, p0, v1}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/Throwable;)V

    throw v0

    .line 705
    :pswitch_2
    invoke-direct {p0}, Lcom/reandroid/xml/kxml2/KXmlParser;->readNotationDeclaration()V

    goto :goto_0

    .line 697
    :pswitch_3
    invoke-direct {p0}, Lcom/reandroid/xml/kxml2/KXmlParser;->readAttributeListDeclaration()V

    goto :goto_0

    .line 701
    :pswitch_4
    invoke-direct {p0}, Lcom/reandroid/xml/kxml2/KXmlParser;->readEntityDeclaration()V

    goto :goto_0

    .line 693
    :pswitch_5
    invoke-direct {p0}, Lcom/reandroid/xml/kxml2/KXmlParser;->readElementDeclaration()V

    goto :goto_0

    .line 714
    :pswitch_6
    invoke-direct {p0, v2}, Lcom/reandroid/xml/kxml2/KXmlParser;->readComment(Z)Ljava/lang/String;

    goto :goto_0

    .line 709
    :pswitch_7
    sget-object v0, Lcom/reandroid/xml/kxml2/KXmlParser;->START_PROCESSING_INSTRUCTION:[C

    invoke-direct {p0, v0}, Lcom/reandroid/xml/kxml2/KXmlParser;->read([C)V

    .line 710
    sget-object v0, Lcom/reandroid/xml/kxml2/KXmlParser;->END_PROCESSING_INSTRUCTION:[C

    invoke-direct {p0, v0, v2}, Lcom/reandroid/xml/kxml2/KXmlParser;->readUntil([CZ)Ljava/lang/String;

    goto :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x8
        :pswitch_7
        :pswitch_6
        :pswitch_0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method private readName()Ljava/lang/String;
    .locals 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 1535
    iget v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    iget v1, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->limit:I

    const-string v2, ""

    const-string v3, "name expected"

    const/4 v4, 0x1

    if-lt v0, v1, :cond_0

    invoke-direct {p0, v4}, Lcom/reandroid/xml/kxml2/KXmlParser;->fillBuffer(I)Z

    move-result v0

    if-nez v0, :cond_0

    .line 1536
    invoke-direct {p0, v3}, Lcom/reandroid/xml/kxml2/KXmlParser;->checkRelaxed(Ljava/lang/String;)V

    return-object v2

    .line 1540
    :cond_0
    iget v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    .line 1544
    iget-object v1, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->buffer:[C

    aget-char v1, v1, v0

    const/16 v5, 0x3a

    const/16 v6, 0x5a

    const/16 v7, 0x5f

    const/16 v8, 0x7a

    const/16 v9, 0x41

    const/16 v10, 0x61

    if-lt v1, v10, :cond_1

    if-le v1, v8, :cond_3

    :cond_1
    if-lt v1, v9, :cond_2

    if-le v1, v6, :cond_3

    :cond_2
    if-eq v1, v7, :cond_3

    if-eq v1, v5, :cond_3

    const/16 v11, 0xc0

    if-ge v1, v11, :cond_3

    .line 1545
    iget-boolean v1, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->relaxed:Z

    if-nez v1, :cond_3

    .line 1553
    invoke-direct {p0, v3}, Lcom/reandroid/xml/kxml2/KXmlParser;->checkRelaxed(Ljava/lang/String;)V

    return-object v2

    :cond_3
    add-int/lit8 v1, v0, 0x1

    .line 1551
    iput v1, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    const/4 v1, 0x0

    .line 1563
    :goto_0
    iget v2, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    iget v3, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->limit:I

    if-lt v2, v3, :cond_6

    if-nez v1, :cond_4

    .line 1565
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 1567
    :cond_4
    iget-object v2, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->buffer:[C

    iget v3, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    sub-int/2addr v3, v0

    invoke-virtual {v1, v2, v0, v3}, Ljava/lang/StringBuilder;->append([CII)Ljava/lang/StringBuilder;

    .line 1568
    invoke-direct {p0, v4}, Lcom/reandroid/xml/kxml2/KXmlParser;->fillBuffer(I)Z

    move-result v0

    if-nez v0, :cond_5

    .line 1569
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 1571
    :cond_5
    iget v2, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    move v0, v2

    .line 1575
    :cond_6
    iget-object v3, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->buffer:[C

    aget-char v11, v3, v2

    if-lt v11, v10, :cond_7

    if-le v11, v8, :cond_b

    :cond_7
    if-lt v11, v9, :cond_8

    if-le v11, v6, :cond_b

    :cond_8
    const/16 v12, 0x30

    if-lt v11, v12, :cond_9

    const/16 v12, 0x39

    if-le v11, v12, :cond_b

    :cond_9
    if-eq v11, v7, :cond_b

    const/16 v12, 0x2d

    if-eq v11, v12, :cond_b

    if-eq v11, v5, :cond_b

    const/16 v12, 0x2e

    if-eq v11, v12, :cond_b

    const/16 v12, 0xb7

    if-ge v11, v12, :cond_b

    if-nez v1, :cond_a

    .line 1590
    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->buffer:[C

    iget p0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    sub-int/2addr p0, v0

    invoke-direct {v1, v2, v0, p0}, Ljava/lang/String;-><init>([CII)V

    return-object v1

    :cond_a
    sub-int/2addr v2, v0

    .line 1592
    invoke-virtual {v1, v3, v0, v2}, Ljava/lang/StringBuilder;->append([CII)Ljava/lang/StringBuilder;

    .line 1593
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_b
    add-int/lit8 v2, v2, 0x1

    .line 1584
    iput v2, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    goto :goto_0
.end method

.method private readNotationDeclaration()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 956
    sget-object v0, Lcom/reandroid/xml/kxml2/KXmlParser;->START_NOTATION:[C

    invoke-direct {p0, v0}, Lcom/reandroid/xml/kxml2/KXmlParser;->read([C)V

    .line 957
    invoke-direct {p0}, Lcom/reandroid/xml/kxml2/KXmlParser;->skip()V

    .line 958
    invoke-direct {p0}, Lcom/reandroid/xml/kxml2/KXmlParser;->readName()Ljava/lang/String;

    const/4 v0, 0x0

    .line 959
    invoke-direct {p0, v0, v0}, Lcom/reandroid/xml/kxml2/KXmlParser;->readExternalId(ZZ)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 963
    invoke-direct {p0}, Lcom/reandroid/xml/kxml2/KXmlParser;->skip()V

    const/16 v0, 0x3e

    .line 964
    invoke-direct {p0, v0}, Lcom/reandroid/xml/kxml2/KXmlParser;->read(C)V

    return-void

    .line 960
    :cond_0
    new-instance v0, Lorg/xmlpull/v1/XmlPullParserException;

    const-string v1, "Expected external ID or public ID for notation"

    const/4 v2, 0x0

    invoke-direct {v0, v1, p0, v2}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/Throwable;)V

    throw v0
.end method

.method private readQuotedId(Z)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 667
    invoke-direct {p0}, Lcom/reandroid/xml/kxml2/KXmlParser;->peekCharacter()I

    move-result v0

    const/16 v1, 0x22

    if-ne v0, v1, :cond_0

    .line 670
    sget-object v0, Lcom/reandroid/xml/kxml2/KXmlParser;->DOUBLE_QUOTE:[C

    goto :goto_0

    :cond_0
    const/16 v1, 0x27

    if-ne v0, v1, :cond_1

    .line 672
    sget-object v0, Lcom/reandroid/xml/kxml2/KXmlParser;->SINGLE_QUOTE:[C

    .line 676
    :goto_0
    iget v1, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    .line 677
    invoke-direct {p0, v0, p1}, Lcom/reandroid/xml/kxml2/KXmlParser;->readUntil([CZ)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 674
    :cond_1
    new-instance p1, Lorg/xmlpull/v1/XmlPullParserException;

    const-string v0, "Expected a quoted string"

    const/4 v1, 0x0

    invoke-direct {p1, v0, p0, v1}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/Throwable;)V

    throw p1
.end method

.method private readUntil([CZ)Ljava/lang/String;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 471
    iget v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    const/4 v1, 0x0

    if-eqz p2, :cond_0

    .line 474
    iget-object v2, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->text:Ljava/lang/String;

    if-eqz v2, :cond_0

    .line 475
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 476
    iget-object v3, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->text:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_0
    move-object v2, v1

    .line 481
    :goto_0
    iget v3, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    array-length v4, p1

    add-int/2addr v4, v3

    iget v5, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->limit:I

    if-le v4, v5, :cond_4

    if-ge v0, v3, :cond_2

    if-eqz p2, :cond_2

    if-nez v2, :cond_1

    .line 484
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 486
    :cond_1
    iget-object v3, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->buffer:[C

    iget v4, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    sub-int/2addr v4, v0

    invoke-virtual {v2, v3, v0, v4}, Ljava/lang/StringBuilder;->append([CII)Ljava/lang/StringBuilder;

    .line 488
    :cond_2
    array-length v0, p1

    invoke-direct {p0, v0}, Lcom/reandroid/xml/kxml2/KXmlParser;->fillBuffer(I)Z

    move-result v0

    if-nez v0, :cond_3

    .line 489
    const-string p1, "Unexpected EOF"

    invoke-direct {p0, p1}, Lcom/reandroid/xml/kxml2/KXmlParser;->checkRelaxed(Ljava/lang/String;)V

    const/16 p1, 0x9

    .line 490
    iput p1, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->type:I

    return-object v1

    .line 493
    :cond_3
    iget v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    :cond_4
    const/4 v3, 0x0

    .line 498
    :goto_1
    array-length v4, p1

    if-ge v3, v4, :cond_6

    .line 499
    iget-object v4, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->buffer:[C

    iget v5, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    add-int v6, v5, v3

    aget-char v4, v4, v6

    aget-char v6, p1, v3

    if-eq v4, v6, :cond_5

    add-int/lit8 v5, v5, 0x1

    .line 500
    iput v5, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    goto :goto_0

    :cond_5
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 508
    :cond_6
    iget v3, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    .line 509
    array-length p1, p1

    add-int/2addr p1, v3

    iput p1, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    if-nez p2, :cond_7

    return-object v1

    .line 516
    :cond_7
    iget-object p0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->buffer:[C

    if-nez v2, :cond_8

    .line 514
    new-instance p1, Ljava/lang/String;

    sub-int/2addr v3, v0

    invoke-direct {p1, p0, v0, v3}, Ljava/lang/String;-><init>([CII)V

    return-object p1

    :cond_8
    sub-int/2addr v3, v0

    .line 516
    invoke-virtual {v2, p0, v0, v3}, Ljava/lang/StringBuilder;->append([CII)Ljava/lang/StringBuilder;

    .line 517
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private readValue(CZZLcom/reandroid/xml/kxml2/KXmlParser$ValueContext;)Ljava/lang/String;
    .locals 17
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    move-object/from16 v0, p0

    move/from16 v1, p1

    move-object/from16 v2, p4

    .line 1339
    iget v3, v0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    .line 1343
    sget-object v4, Lcom/reandroid/xml/kxml2/KXmlParser$ValueContext;->TEXT:Lcom/reandroid/xml/kxml2/KXmlParser$ValueContext;

    if-ne v2, v4, :cond_0

    iget-object v4, v0, Lcom/reandroid/xml/kxml2/KXmlParser;->text:Ljava/lang/String;

    if-eqz v4, :cond_0

    .line 1344
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 1345
    iget-object v6, v0, Lcom/reandroid/xml/kxml2/KXmlParser;->text:Ljava/lang/String;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_0
    const/4 v4, 0x0

    .line 1355
    :goto_0
    iget v6, v0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    iget v7, v0, Lcom/reandroid/xml/kxml2/KXmlParser;->limit:I

    const/4 v8, 0x1

    if-lt v6, v7, :cond_5

    if-ge v3, v6, :cond_2

    if-nez v4, :cond_1

    .line 1358
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 1360
    :cond_1
    iget-object v6, v0, Lcom/reandroid/xml/kxml2/KXmlParser;->buffer:[C

    iget v7, v0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    sub-int/2addr v7, v3

    invoke-virtual {v4, v6, v3, v7}, Ljava/lang/StringBuilder;->append([CII)Ljava/lang/StringBuilder;

    .line 1362
    :cond_2
    invoke-direct {v0, v8}, Lcom/reandroid/xml/kxml2/KXmlParser;->fillBuffer(I)Z

    move-result v3

    if-nez v3, :cond_4

    if-eqz v4, :cond_3

    .line 1363
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_3
    const-string v0, ""

    return-object v0

    .line 1365
    :cond_4
    iget v6, v0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    move v3, v6

    .line 1368
    :cond_5
    iget-object v7, v0, Lcom/reandroid/xml/kxml2/KXmlParser;->buffer:[C

    aget-char v9, v7, v6

    if-eq v9, v1, :cond_1a

    const/16 v10, 0x3e

    const/16 v11, 0x20

    if-ne v1, v11, :cond_6

    if-le v9, v11, :cond_1a

    if-eq v9, v10, :cond_1a

    :cond_6
    const/16 v12, 0x26

    if-ne v9, v12, :cond_7

    if-eqz p2, :cond_1a

    :cond_7
    const/16 v6, 0x25

    const/16 v7, 0x3c

    const/16 v13, 0xd

    const/16 v14, 0x5d

    const/16 v15, 0xa

    move/from16 v16, v8

    const/4 v8, 0x0

    if-eq v9, v13, :cond_c

    if-ne v9, v15, :cond_8

    .line 1376
    sget-object v5, Lcom/reandroid/xml/kxml2/KXmlParser$ValueContext;->ATTRIBUTE:Lcom/reandroid/xml/kxml2/KXmlParser$ValueContext;

    if-eq v2, v5, :cond_c

    :cond_8
    if-eq v9, v12, :cond_c

    if-eq v9, v7, :cond_c

    if-ne v9, v14, :cond_9

    sget-object v5, Lcom/reandroid/xml/kxml2/KXmlParser$ValueContext;->TEXT:Lcom/reandroid/xml/kxml2/KXmlParser$ValueContext;

    if-eq v2, v5, :cond_c

    :cond_9
    if-ne v9, v6, :cond_a

    sget-object v5, Lcom/reandroid/xml/kxml2/KXmlParser$ValueContext;->ENTITY_DECLARATION:Lcom/reandroid/xml/kxml2/KXmlParser$ValueContext;

    if-eq v2, v5, :cond_c

    .line 1382
    :cond_a
    iget-boolean v5, v0, Lcom/reandroid/xml/kxml2/KXmlParser;->isWhitespace:Z

    if-gt v9, v11, :cond_b

    move/from16 v8, v16

    :cond_b
    and-int/2addr v5, v8

    iput-boolean v5, v0, Lcom/reandroid/xml/kxml2/KXmlParser;->isWhitespace:Z

    .line 1383
    iget v5, v0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    add-int/lit8 v5, v5, 0x1

    iput v5, v0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    goto :goto_0

    :cond_c
    if-nez v4, :cond_d

    .line 1392
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 1394
    :cond_d
    iget-object v5, v0, Lcom/reandroid/xml/kxml2/KXmlParser;->buffer:[C

    iget v11, v0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    sub-int/2addr v11, v3

    invoke-virtual {v4, v5, v3, v11}, Ljava/lang/StringBuilder;->append([CII)Ljava/lang/StringBuilder;

    const/4 v3, 0x2

    if-ne v9, v13, :cond_10

    .line 1397
    iget v5, v0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    add-int/lit8 v5, v5, 0x1

    iget v6, v0, Lcom/reandroid/xml/kxml2/KXmlParser;->limit:I

    if-lt v5, v6, :cond_e

    invoke-direct {v0, v3}, Lcom/reandroid/xml/kxml2/KXmlParser;->fillBuffer(I)Z

    move-result v3

    if-eqz v3, :cond_f

    :cond_e
    iget-object v3, v0, Lcom/reandroid/xml/kxml2/KXmlParser;->buffer:[C

    iget v5, v0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    add-int/lit8 v6, v5, 0x1

    aget-char v3, v3, v6

    if-ne v3, v15, :cond_f

    add-int/lit8 v5, v5, 0x1

    .line 1398
    iput v5, v0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    .line 1400
    :cond_f
    sget-object v3, Lcom/reandroid/xml/kxml2/KXmlParser$ValueContext;->ATTRIBUTE:Lcom/reandroid/xml/kxml2/KXmlParser$ValueContext;

    if-eq v2, v3, :cond_11

    move v9, v15

    goto :goto_1

    :cond_10
    if-ne v9, v15, :cond_12

    :cond_11
    const/16 v9, 0x20

    goto :goto_1

    :cond_12
    if-ne v9, v12, :cond_13

    .line 1406
    iput-boolean v8, v0, Lcom/reandroid/xml/kxml2/KXmlParser;->isWhitespace:Z

    move/from16 v5, p3

    .line 1407
    invoke-direct {v0, v4, v8, v5, v2}, Lcom/reandroid/xml/kxml2/KXmlParser;->readEntity(Ljava/lang/StringBuilder;ZZLcom/reandroid/xml/kxml2/KXmlParser$ValueContext;)V

    .line 1408
    iget v3, v0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    goto/16 :goto_0

    :cond_13
    if-ne v9, v7, :cond_15

    .line 1412
    sget-object v3, Lcom/reandroid/xml/kxml2/KXmlParser$ValueContext;->ATTRIBUTE:Lcom/reandroid/xml/kxml2/KXmlParser$ValueContext;

    if-ne v2, v3, :cond_14

    .line 1413
    const-string v3, "Illegal: \"<\" inside attribute value"

    invoke-direct {v0, v3}, Lcom/reandroid/xml/kxml2/KXmlParser;->checkRelaxed(Ljava/lang/String;)V

    .line 1415
    :cond_14
    iput-boolean v8, v0, Lcom/reandroid/xml/kxml2/KXmlParser;->isWhitespace:Z

    goto :goto_1

    :cond_15
    if-ne v9, v14, :cond_18

    .line 1418
    iget v6, v0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    add-int/2addr v6, v3

    iget v3, v0, Lcom/reandroid/xml/kxml2/KXmlParser;->limit:I

    if-lt v6, v3, :cond_16

    const/4 v3, 0x3

    invoke-direct {v0, v3}, Lcom/reandroid/xml/kxml2/KXmlParser;->fillBuffer(I)Z

    move-result v3

    if-eqz v3, :cond_17

    :cond_16
    iget-object v3, v0, Lcom/reandroid/xml/kxml2/KXmlParser;->buffer:[C

    iget v6, v0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    add-int/lit8 v7, v6, 0x1

    aget-char v7, v3, v7

    if-ne v7, v14, :cond_17

    add-int/lit8 v6, v6, 0x2

    aget-char v3, v3, v6

    if-ne v3, v10, :cond_17

    .line 1420
    const-string v3, "Illegal: \"]]>\" outside CDATA section"

    invoke-direct {v0, v3}, Lcom/reandroid/xml/kxml2/KXmlParser;->checkRelaxed(Ljava/lang/String;)V

    .line 1422
    :cond_17
    iput-boolean v8, v0, Lcom/reandroid/xml/kxml2/KXmlParser;->isWhitespace:Z

    .line 1432
    :goto_1
    iget v3, v0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    add-int/lit8 v3, v3, 0x1

    iput v3, v0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    .line 1433
    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1434
    iget v3, v0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    goto/16 :goto_0

    :cond_18
    if-ne v9, v6, :cond_19

    .line 1425
    new-instance v1, Lorg/xmlpull/v1/XmlPullParserException;

    const-string v2, "This parser doesn\'t support parameter entities"

    const/4 v3, 0x0

    invoke-direct {v1, v2, v0, v3}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/Throwable;)V

    throw v1

    .line 1429
    :cond_19
    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    :cond_1a
    if-nez v4, :cond_1b

    .line 1438
    new-instance v1, Ljava/lang/String;

    iget-object v2, v0, Lcom/reandroid/xml/kxml2/KXmlParser;->buffer:[C

    iget v0, v0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    sub-int/2addr v0, v3

    invoke-direct {v1, v2, v3, v0}, Ljava/lang/String;-><init>([CII)V

    return-object v1

    :cond_1b
    sub-int/2addr v6, v3

    .line 1440
    invoke-virtual {v4, v7, v3, v6}, Ljava/lang/StringBuilder;->append([CII)Ljava/lang/StringBuilder;

    .line 1441
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private readXmlDeclaration()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 525
    iget v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->bufferStartLine:I

    if-nez v0, :cond_0

    iget v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->bufferStartColumn:I

    if-nez v0, :cond_0

    iget v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    if-eqz v0, :cond_1

    .line 526
    :cond_0
    const-string v0, "processing instructions must not start with xml"

    invoke-direct {p0, v0}, Lcom/reandroid/xml/kxml2/KXmlParser;->checkRelaxed(Ljava/lang/String;)V

    .line 529
    :cond_1
    sget-object v0, Lcom/reandroid/xml/kxml2/KXmlParser;->START_PROCESSING_INSTRUCTION:[C

    invoke-direct {p0, v0}, Lcom/reandroid/xml/kxml2/KXmlParser;->read([C)V

    const/4 v0, 0x1

    .line 530
    invoke-direct {p0, v0, v0}, Lcom/reandroid/xml/kxml2/KXmlParser;->parseStartTag(ZZ)V

    .line 532
    iget v1, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->attributeCount:I

    const/4 v2, 0x2

    if-lt v1, v0, :cond_2

    iget-object v1, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->attributes:[Ljava/lang/String;

    aget-object v1, v1, v2

    const-string v3, "version"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    .line 533
    :cond_2
    const-string v1, "version expected"

    invoke-direct {p0, v1}, Lcom/reandroid/xml/kxml2/KXmlParser;->checkRelaxed(Ljava/lang/String;)V

    .line 536
    :cond_3
    iget-object v1, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->attributes:[Ljava/lang/String;

    const/4 v3, 0x3

    aget-object v4, v1, v3

    iput-object v4, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->version:Ljava/lang/String;

    .line 540
    iget v4, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->attributeCount:I

    if-ge v0, v4, :cond_4

    const/4 v4, 0x6

    aget-object v1, v1, v4

    const-string v4, "encoding"

    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 541
    iget-object v1, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->attributes:[Ljava/lang/String;

    const/4 v4, 0x7

    aget-object v1, v1, v4

    iput-object v1, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->encoding:Ljava/lang/String;

    goto :goto_0

    :cond_4
    move v2, v0

    .line 545
    :goto_0
    iget v1, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->attributeCount:I

    if-ge v2, v1, :cond_7

    iget-object v1, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->attributes:[Ljava/lang/String;

    shl-int/lit8 v4, v2, 0x2

    add-int/lit8 v5, v4, 0x2

    aget-object v1, v1, v5

    const-string v5, "standalone"

    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7

    .line 546
    iget-object v1, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->attributes:[Ljava/lang/String;

    add-int/2addr v4, v3

    aget-object v1, v1, v4

    .line 547
    const-string v3, "yes"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5

    .line 548
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iput-object v1, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->standalone:Ljava/lang/Boolean;

    goto :goto_1

    .line 549
    :cond_5
    const-string v3, "no"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6

    .line 550
    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iput-object v1, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->standalone:Ljava/lang/Boolean;

    goto :goto_1

    .line 552
    :cond_6
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "illegal standalone value: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/reandroid/xml/kxml2/KXmlParser;->checkRelaxed(Ljava/lang/String;)V

    :goto_1
    add-int/lit8 v2, v2, 0x1

    .line 557
    :cond_7
    iget v1, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->attributeCount:I

    if-eq v2, v1, :cond_8

    .line 558
    const-string v1, "unexpected attributes in XML declaration"

    invoke-direct {p0, v1}, Lcom/reandroid/xml/kxml2/KXmlParser;->checkRelaxed(Ljava/lang/String;)V

    .line 561
    :cond_8
    iput-boolean v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->isWhitespace:Z

    const/4 v0, 0x0

    .line 562
    iput-object v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->text:Ljava/lang/String;

    return-void
.end method

.method private skip()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 1599
    :goto_0
    iget v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    iget v1, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->limit:I

    if-lt v0, v1, :cond_0

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/reandroid/xml/kxml2/KXmlParser;->fillBuffer(I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1600
    :cond_0
    iget-object v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->buffer:[C

    iget v1, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    aget-char v0, v0, v1

    const/16 v2, 0x20

    if-le v0, v2, :cond_2

    :cond_1
    return-void

    :cond_2
    add-int/lit8 v1, v1, 0x1

    .line 1604
    iput v1, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    goto :goto_0
.end method


# virtual methods
.method public close()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1761
    iget-object p0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->reader:Ljava/io/Reader;

    if-eqz p0, :cond_0

    .line 1762
    invoke-virtual {p0}, Ljava/io/Reader;->close()V

    :cond_0
    return-void
.end method

.method public defineEntityReplacementText(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 1784
    iget-boolean v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->processDocDecl:Z

    if-nez v0, :cond_2

    .line 1788
    iget-object v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->reader:Ljava/io/Reader;

    if-eqz v0, :cond_1

    .line 1792
    iget-object v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->documentEntities:Ljava/util/Map;

    if-nez v0, :cond_0

    .line 1793
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->documentEntities:Ljava/util/Map;

    .line 1795
    :cond_0
    iget-object p0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->documentEntities:Ljava/util/Map;

    invoke-virtual {p2}, Ljava/lang/String;->toCharArray()[C

    move-result-object p2

    invoke-interface {p0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 1789
    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Entity replacement text must be defined after setInput()"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 1785
    :cond_2
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Entity replacement text may not be defined with DOCTYPE processing enabled."

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public getAttributeCount()I
    .locals 0

    .line 2034
    iget p0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->attributeCount:I

    return p0
.end method

.method public getAttributeName(I)Ljava/lang/String;
    .locals 1

    .line 2053
    iget v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->attributeCount:I

    if-ge p1, v0, :cond_0

    .line 2056
    iget-object p0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->attributes:[Ljava/lang/String;

    shl-int/lit8 p1, p1, 0x2

    add-int/lit8 p1, p1, 0x2

    aget-object p0, p0, p1

    return-object p0

    .line 2054
    :cond_0
    new-instance p0, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {p0}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw p0
.end method

.method public getAttributeNamespace(I)Ljava/lang/String;
    .locals 1

    .line 2046
    iget v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->attributeCount:I

    if-ge p1, v0, :cond_0

    .line 2049
    iget-object p0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->attributes:[Ljava/lang/String;

    shl-int/lit8 p1, p1, 0x2

    aget-object p0, p0, p1

    return-object p0

    .line 2047
    :cond_0
    new-instance p0, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {p0}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw p0
.end method

.method public getAttributePrefix(I)Ljava/lang/String;
    .locals 1

    .line 2060
    iget v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->attributeCount:I

    if-ge p1, v0, :cond_0

    .line 2063
    iget-object p0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->attributes:[Ljava/lang/String;

    shl-int/lit8 p1, p1, 0x2

    add-int/lit8 p1, p1, 0x1

    aget-object p0, p0, p1

    return-object p0

    .line 2061
    :cond_0
    new-instance p0, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {p0}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw p0
.end method

.method public getAttributeType(I)Ljava/lang/String;
    .locals 0

    .line 2038
    const-string p0, "CDATA"

    return-object p0
.end method

.method public getAttributeValue(I)Ljava/lang/String;
    .locals 1

    .line 2067
    iget v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->attributeCount:I

    if-ge p1, v0, :cond_0

    .line 2070
    iget-object p0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->attributes:[Ljava/lang/String;

    shl-int/lit8 p1, p1, 0x2

    add-int/lit8 p1, p1, 0x3

    aget-object p0, p0, p1

    return-object p0

    .line 2068
    :cond_0
    new-instance p0, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {p0}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw p0
.end method

.method public getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 2074
    iget v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->attributeCount:I

    shl-int/lit8 v0, v0, 0x2

    add-int/lit8 v0, v0, -0x4

    :goto_0
    if-ltz v0, :cond_2

    .line 2075
    iget-object v1, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->attributes:[Ljava/lang/String;

    add-int/lit8 v2, v0, 0x2

    aget-object v1, v1, v2

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    if-eqz p1, :cond_0

    iget-object v1, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->attributes:[Ljava/lang/String;

    aget-object v1, v1, v0

    .line 2076
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 2077
    :cond_0
    iget-object p0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->attributes:[Ljava/lang/String;

    add-int/lit8 v0, v0, 0x3

    aget-object p0, p0, v0

    return-object p0

    :cond_1
    add-int/lit8 v0, v0, -0x4

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    return-object p0
.end method

.method public getColumnNumber()I
    .locals 5

    .line 1973
    iget v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->bufferStartColumn:I

    const/4 v1, 0x0

    move v2, v1

    .line 1974
    :goto_0
    iget v3, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    if-ge v2, v3, :cond_1

    .line 1975
    iget-object v3, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->buffer:[C

    aget-char v3, v3, v2

    const/16 v4, 0xa

    if-ne v3, v4, :cond_0

    move v0, v1

    goto :goto_1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    add-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public getDepth()I
    .locals 0

    .line 1870
    iget p0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->depth:I

    return p0
.end method

.method public getEventType()I
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 2085
    iget p0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->type:I

    return p0
.end method

.method public getFeature(Ljava/lang/String;)Z
    .locals 1

    .line 1767
    const-string v0, "http://xmlpull.org/v1/doc/features.html#process-namespaces"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1768
    iget-boolean p0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->processNsp:Z

    return p0

    .line 1769
    :cond_0
    const-string v0, "http://xmlpull.org/v1/doc/features.html#relaxed"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1770
    iget-boolean p0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->relaxed:Z

    return p0

    .line 1771
    :cond_1
    const-string v0, "http://xmlpull.org/v1/doc/features.html#process-docdecl"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 1772
    iget-boolean p0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->processDocDecl:Z

    return p0

    :cond_2
    const/4 p0, 0x0

    return p0
.end method

.method public getInputEncoding()Ljava/lang/String;
    .locals 0

    .line 1779
    iget-object p0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->encoding:Ljava/lang/String;

    return-object p0
.end method

.method public getLineNumber()I
    .locals 5

    .line 1951
    iget v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->bufferStartLine:I

    .line 1952
    iget v1, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    add-int/lit8 v1, v1, -0x1

    .line 1953
    iget-object p0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->buffer:[C

    const/4 v2, 0x0

    :goto_0
    const/16 v3, 0xa

    if-ge v2, v1, :cond_1

    .line 1956
    aget-char v4, p0, v2

    if-ne v4, v3, :cond_0

    add-int/lit8 v0, v0, 0x1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    if-ltz v2, :cond_3

    .line 1961
    aget-char v1, p0, v2

    const/16 v4, 0x20

    if-gt v1, v4, :cond_3

    if-ne v1, v3, :cond_2

    add-int/lit8 v0, v0, -0x1

    :cond_2
    add-int/lit8 v2, v2, -0x1

    goto :goto_1

    :cond_3
    add-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    .line 2019
    iget-object p0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->name:Ljava/lang/String;

    return-object p0
.end method

.method public getNamespace()Ljava/lang/String;
    .locals 0

    .line 2015
    iget-object p0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->namespace:Ljava/lang/String;

    return-object p0
.end method

.method public getNamespace(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 1850
    const-string v0, "xml"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1851
    const-string p0, "http://www.w3.org/XML/1998/namespace"

    return-object p0

    .line 1853
    :cond_0
    const-string v0, "xmlns"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1854
    const-string p0, "http://www.w3.org/2000/xmlns/"

    return-object p0

    .line 1857
    :cond_1
    iget v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->depth:I

    invoke-virtual {p0, v0}, Lcom/reandroid/xml/kxml2/KXmlParser;->getNamespaceCount(I)I

    move-result v0

    shl-int/lit8 v0, v0, 0x1

    add-int/lit8 v0, v0, -0x2

    :goto_0
    if-ltz v0, :cond_4

    .line 1862
    iget-object v1, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->nspStack:[Ljava/lang/String;

    if-nez p1, :cond_2

    .line 1859
    aget-object v2, v1, v0

    if-nez v2, :cond_3

    add-int/lit8 v0, v0, 0x1

    .line 1860
    aget-object p0, v1, v0

    return-object p0

    .line 1862
    :cond_2
    aget-object v1, v1, v0

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 1863
    iget-object p0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->nspStack:[Ljava/lang/String;

    add-int/lit8 v0, v0, 0x1

    aget-object p0, p0, v0

    return-object p0

    :cond_3
    add-int/lit8 v0, v0, -0x2

    goto :goto_0

    :cond_4
    const/4 p0, 0x0

    return-object p0
.end method

.method public getNamespaceCount(I)I
    .locals 1

    .line 1835
    iget v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->depth:I

    if-gt p1, v0, :cond_0

    .line 1838
    iget-object p0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->nspCounts:[I

    aget p0, p0, p1

    return p0

    .line 1836
    :cond_0
    new-instance p0, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {p0}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw p0
.end method

.method public getNamespacePrefix(I)Ljava/lang/String;
    .locals 0

    .line 1842
    iget-object p0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->nspStack:[Ljava/lang/String;

    shl-int/lit8 p1, p1, 0x1

    aget-object p0, p0, p1

    return-object p0
.end method

.method public getNamespaceUri(I)Ljava/lang/String;
    .locals 0

    .line 1846
    iget-object p0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->nspStack:[Ljava/lang/String;

    shl-int/lit8 p1, p1, 0x1

    add-int/lit8 p1, p1, 0x1

    aget-object p0, p0, p1

    return-object p0
.end method

.method public getPositionDescription()Ljava/lang/String;
    .locals 10

    .line 1874
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1876
    iget-object v1, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->location:Ljava/lang/Object;

    const/16 v2, 0x20

    if-eqz v1, :cond_0

    .line 1878
    const-string v3, " at "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1879
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 1880
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_0
    const/16 v1, 0x5b

    .line 1882
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1883
    invoke-virtual {p0}, Lcom/reandroid/xml/kxml2/KXmlParser;->getLineNumber()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1884
    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1885
    invoke-virtual {p0}, Lcom/reandroid/xml/kxml2/KXmlParser;->getColumnNumber()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1886
    const-string v3, "]\n"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1888
    iget v3, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->type:I

    sget-object v4, Lcom/reandroid/xml/kxml2/KXmlParser;->TYPES:[Ljava/lang/String;

    array-length v4, v4

    if-ge v3, v4, :cond_1

    sget-object v3, Lcom/reandroid/xml/kxml2/KXmlParser;->TYPES:[Ljava/lang/String;

    iget v4, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->type:I

    aget-object v3, v3, v4

    goto :goto_0

    :cond_1
    const-string v3, "unknown"

    :goto_0
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1889
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1891
    iget v3, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->type:I

    const/4 v4, 0x0

    const/4 v5, 0x3

    const/4 v6, 0x2

    if-eq v3, v6, :cond_6

    if-eq v3, v5, :cond_6

    const/4 v1, 0x7

    .line 1918
    const-string v2, "(whitespace)"

    if-ne v3, v1, :cond_2

    .line 1919
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_2

    :cond_2
    const/4 v1, 0x4

    if-eq v3, v1, :cond_3

    .line 1921
    invoke-virtual {p0}, Lcom/reandroid/xml/kxml2/KXmlParser;->getText()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_2

    .line 1922
    :cond_3
    iget-boolean v1, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->isWhitespace:Z

    if-eqz v1, :cond_4

    .line 1923
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_2

    .line 1925
    :cond_4
    invoke-virtual {p0}, Lcom/reandroid/xml/kxml2/KXmlParser;->getText()Ljava/lang/String;

    move-result-object p0

    .line 1926
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x10

    if-le v1, v2, :cond_5

    .line 1927
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v4, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "..."

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 1929
    :cond_5
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_2

    .line 1892
    :cond_6
    iget-boolean v3, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->degenerated:Z

    if-eqz v3, :cond_7

    .line 1893
    const-string v3, "(empty) "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_7
    const/16 v3, 0x3c

    .line 1895
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1896
    iget v3, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->type:I

    if-ne v3, v5, :cond_8

    const/16 v3, 0x2f

    .line 1897
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1900
    :cond_8
    iget-object v3, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->prefix:Ljava/lang/String;

    const-string v5, "}"

    const-string v7, "{"

    if-eqz v3, :cond_9

    .line 1901
    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v8, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->namespace:Ljava/lang/String;

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v8, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->prefix:Ljava/lang/String;

    .line 1902
    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1904
    :cond_9
    iget-object v3, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->name:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1906
    iget v3, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->attributeCount:I

    shl-int/2addr v3, v6

    :goto_1
    if-ge v4, v3, :cond_b

    .line 1908
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1909
    iget-object v6, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->attributes:[Ljava/lang/String;

    add-int/lit8 v8, v4, 0x1

    aget-object v6, v6, v8

    if-eqz v6, :cond_a

    .line 1910
    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v9, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->attributes:[Ljava/lang/String;

    aget-object v9, v9, v4

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v9, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->attributes:[Ljava/lang/String;

    aget-object v8, v9, v8

    .line 1911
    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1913
    :cond_a
    iget-object v6, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->attributes:[Ljava/lang/String;

    add-int/lit8 v8, v4, 0x2

    aget-object v6, v6, v8

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, "=\'"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v8, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->attributes:[Ljava/lang/String;

    add-int/lit8 v9, v4, 0x3

    aget-object v8, v8, v9

    .line 1914
    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, "\'"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v4, v4, 0x4

    goto :goto_1

    :cond_b
    const/16 p0, 0x3e

    .line 1917
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1932
    :goto_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getPrefix()Ljava/lang/String;
    .locals 0

    .line 2023
    iget-object p0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->prefix:Ljava/lang/String;

    return-object p0
.end method

.method public getProperty(Ljava/lang/String;)Ljava/lang/Object;
    .locals 1

    .line 1799
    const-string v0, "http://xmlpull.org/v1/doc/properties.html#xmldecl-version"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1800
    iget-object p0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->version:Ljava/lang/String;

    return-object p0

    .line 1801
    :cond_0
    const-string v0, "http://xmlpull.org/v1/doc/properties.html#xmldecl-standalone"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1802
    iget-object p0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->standalone:Ljava/lang/Boolean;

    return-object p0

    .line 1803
    :cond_1
    const-string v0, "http://xmlpull.org/v1/doc/properties.html#location"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 1804
    iget-object p0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->location:Ljava/lang/Object;

    return-object p0

    :cond_2
    const/4 p0, 0x0

    return-object p0
.end method

.method public getPublicId()Ljava/lang/String;
    .locals 0

    .line 1831
    iget-object p0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->publicId:Ljava/lang/String;

    return-object p0
.end method

.method public getRootElementName()Ljava/lang/String;
    .locals 0

    .line 1815
    iget-object p0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->rootElementName:Ljava/lang/String;

    return-object p0
.end method

.method public getSimplePositionDescription()Ljava/lang/String;
    .locals 3

    .line 1936
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1938
    iget-object v1, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->location:Ljava/lang/Object;

    if-eqz v1, :cond_0

    .line 1940
    const-string v2, "at "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1941
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v1, 0x20

    .line 1942
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1944
    :cond_0
    const-string v1, "[line = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1945
    invoke-virtual {p0}, Lcom/reandroid/xml/kxml2/KXmlParser;->getLineNumber()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 p0, 0x5d

    .line 1946
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1947
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getSystemId()Ljava/lang/String;
    .locals 0

    .line 1823
    iget-object p0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->systemId:Ljava/lang/String;

    return-object p0
.end method

.method public getText()Ljava/lang/String;
    .locals 2

    .line 1992
    iget v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->type:I

    const/4 v1, 0x4

    if-lt v0, v1, :cond_2

    const/4 v1, 0x6

    if-ne v0, v1, :cond_0

    iget-boolean v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->unresolved:Z

    if-nez v0, :cond_2

    .line 1994
    :cond_0
    iget-object p0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->text:Ljava/lang/String;

    if-nez p0, :cond_1

    .line 1995
    const-string p0, ""

    :cond_1
    return-object p0

    :cond_2
    const/4 p0, 0x0

    return-object p0
.end method

.method public getTextCharacters([I)[C
    .locals 2

    .line 2002
    invoke-virtual {p0}, Lcom/reandroid/xml/kxml2/KXmlParser;->getText()Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-nez p0, :cond_0

    const/4 p0, -0x1

    .line 2004
    aput p0, p1, v1

    .line 2005
    aput p0, p1, v0

    const/4 p0, 0x0

    return-object p0

    .line 2008
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->toCharArray()[C

    move-result-object p0

    .line 2009
    aput v1, p1, v1

    .line 2010
    array-length v1, p0

    aput v1, p1, v0

    return-object p0
.end method

.method public isAttributeDefault(I)Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public isClosedWithTag()Z
    .locals 0

    .line 195
    iget-boolean p0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->mClosedWithTag:Z

    return p0
.end method

.method public isEmptyElementTag()Z
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 2027
    iget v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->type:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    .line 2030
    iget-boolean p0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->degenerated:Z

    return p0

    .line 2028
    :cond_0
    new-instance v0, Lorg/xmlpull/v1/XmlPullParserException;

    const-string v1, "Wrong event type"

    const/4 v2, 0x0

    invoke-direct {v0, v1, p0, v2}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/Throwable;)V

    throw v0
.end method

.method public isWhitespace()Z
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 1985
    iget v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->type:I

    const/4 v1, 0x4

    if-eq v0, v1, :cond_0

    const/4 v1, 0x7

    if-eq v0, v1, :cond_0

    const/4 v1, 0x5

    if-eq v0, v1, :cond_0

    .line 1986
    new-instance v0, Lorg/xmlpull/v1/XmlPullParserException;

    const-string v1, "Wrong event type"

    const/4 v2, 0x0

    invoke-direct {v0, v1, p0, v2}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/Throwable;)V

    throw v0

    .line 1988
    :cond_0
    iget-boolean p0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->isWhitespace:Z

    return p0
.end method

.method public keepNamespaceAttributes()V
    .locals 1

    const/4 v0, 0x1

    .line 191
    iput-boolean v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->keepNamespaceAttributes:Z

    return-void
.end method

.method public next()I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 317
    invoke-direct {p0, v0}, Lcom/reandroid/xml/kxml2/KXmlParser;->next(Z)I

    move-result p0

    return p0
.end method

.method public nextTag()I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 2091
    invoke-virtual {p0}, Lcom/reandroid/xml/kxml2/KXmlParser;->next()I

    .line 2092
    iget v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->type:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_0

    iget-boolean v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->isWhitespace:Z

    if-eqz v0, :cond_0

    .line 2093
    invoke-virtual {p0}, Lcom/reandroid/xml/kxml2/KXmlParser;->next()I

    .line 2096
    :cond_0
    iget v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->type:I

    const/4 v1, 0x3

    if-eq v0, v1, :cond_1

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    .line 2097
    new-instance v0, Lorg/xmlpull/v1/XmlPullParserException;

    const-string v1, "unexpected type"

    const/4 v2, 0x0

    invoke-direct {v0, v1, p0, v2}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/Throwable;)V

    throw v0

    :cond_1
    return v0
.end method

.method public nextText()Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 2114
    iget v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->type:I

    const/4 v1, 0x2

    const/4 v2, 0x0

    if-ne v0, v1, :cond_2

    .line 2118
    invoke-virtual {p0}, Lcom/reandroid/xml/kxml2/KXmlParser;->next()I

    .line 2121
    iget v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->type:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_0

    .line 2122
    invoke-virtual {p0}, Lcom/reandroid/xml/kxml2/KXmlParser;->getText()Ljava/lang/String;

    move-result-object v0

    .line 2123
    invoke-virtual {p0}, Lcom/reandroid/xml/kxml2/KXmlParser;->next()I

    goto :goto_0

    .line 2125
    :cond_0
    const-string v0, ""

    .line 2128
    :goto_0
    iget v1, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->type:I

    const/4 v3, 0x3

    if-ne v1, v3, :cond_1

    return-object v0

    .line 2129
    :cond_1
    new-instance v0, Lorg/xmlpull/v1/XmlPullParserException;

    const-string v1, "END_TAG expected"

    invoke-direct {v0, v1, p0, v2}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/Throwable;)V

    throw v0

    .line 2115
    :cond_2
    new-instance v0, Lorg/xmlpull/v1/XmlPullParserException;

    const-string v1, "precondition: START_TAG"

    invoke-direct {v0, v1, p0, v2}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/Throwable;)V

    throw v0
.end method

.method public nextToken()I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 321
    invoke-direct {p0, v0}, Lcom/reandroid/xml/kxml2/KXmlParser;->next(Z)I

    move-result p0

    return p0
.end method

.method public require(ILjava/lang/String;Ljava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 2105
    iget v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->type:I

    if-ne p1, v0, :cond_2

    if-eqz p2, :cond_0

    .line 2106
    invoke-virtual {p0}, Lcom/reandroid/xml/kxml2/KXmlParser;->getNamespace()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_0
    if-eqz p3, :cond_1

    .line 2107
    invoke-virtual {p0}, Lcom/reandroid/xml/kxml2/KXmlParser;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_1
    return-void

    .line 2108
    :cond_2
    new-instance v0, Lorg/xmlpull/v1/XmlPullParserException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "expected: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v2, Lcom/reandroid/xml/kxml2/KXmlParser;->TYPES:[Ljava/lang/String;

    aget-object p1, v2, p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " {"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "}"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    invoke-direct {v0, p1, p0, p2}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/Throwable;)V

    throw v0
.end method

.method public setFeature(Ljava/lang/String;Z)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 2136
    const-string v0, "http://xmlpull.org/v1/doc/features.html#process-namespaces"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2137
    iput-boolean p2, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->processNsp:Z

    return-void

    .line 2138
    :cond_0
    const-string v0, "http://xmlpull.org/v1/doc/features.html#process-docdecl"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 2139
    iput-boolean p2, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->processDocDecl:Z

    return-void

    .line 2140
    :cond_1
    const-string v0, "http://xmlpull.org/v1/doc/features.html#relaxed"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 2141
    iput-boolean p2, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->relaxed:Z

    return-void

    .line 2143
    :cond_2
    new-instance p2, Lorg/xmlpull/v1/XmlPullParserException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "unsupported feature: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    invoke-direct {p2, p1, p0, v0}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/Throwable;)V

    throw p2
.end method

.method public setInput(Ljava/io/InputStream;Ljava/lang/String;)V
    .locals 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 1636
    iput v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    .line 1637
    iput v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->limit:I

    const/4 v1, 0x1

    if-nez p2, :cond_0

    move v2, v1

    goto :goto_0

    :cond_0
    move v2, v0

    :goto_0
    if-eqz p1, :cond_9

    .line 1645
    const-string v3, "UTF-8"

    if-eqz v2, :cond_6

    move v4, v0

    .line 1648
    :goto_1
    :try_start_0
    iget v5, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->limit:I

    const/4 v6, 0x4

    const/4 v7, -0x1

    if-ge v5, v6, :cond_1

    .line 1649
    invoke-virtual {p1}, Ljava/io/InputStream;->read()I

    move-result v5

    if-eq v5, v7, :cond_1

    shl-int/lit8 v4, v4, 0x8

    or-int/2addr v4, v5

    .line 1654
    iget-object v6, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->buffer:[C

    iget v7, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->limit:I

    add-int/lit8 v8, v7, 0x1

    iput v8, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->limit:I

    int-to-char v5, v5

    aput-char v5, v6, v7

    goto :goto_1

    .line 1657
    :cond_1
    iget v5, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->limit:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-ne v5, v6, :cond_6

    const/16 v5, 0x3f

    .line 1658
    const-string v6, "UTF-16LE"

    const-string v8, "UTF-16BE"

    const-string v9, "UTF-32BE"

    const-string v10, "UTF-32LE"

    const/4 v11, 0x2

    const/16 v12, 0x3c

    sparse-switch v4, :sswitch_data_0

    const/high16 v5, -0x10000

    and-int/2addr v5, v4

    const/high16 v7, -0x1010000

    const/4 v9, 0x3

    if-ne v5, v7, :cond_4

    .line 1722
    :try_start_1
    iget-object p2, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->buffer:[C

    goto/16 :goto_5

    .line 1697
    :cond_2
    :sswitch_0
    invoke-virtual {p1}, Ljava/io/InputStream;->read()I

    move-result v4

    if-eq v4, v7, :cond_6

    .line 1701
    iget-object v5, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->buffer:[C

    iget v6, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->limit:I

    add-int/lit8 v8, v6, 0x1

    iput v8, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->limit:I

    int-to-char v8, v4

    aput-char v8, v5, v6

    const/16 v5, 0x3e

    if-ne v4, v5, :cond_2

    .line 1703
    new-instance v4, Ljava/lang/String;

    iget-object v5, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->buffer:[C

    iget v6, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->limit:I

    invoke-direct {v4, v5, v0, v6}, Ljava/lang/String;-><init>([CII)V

    .line 1704
    const-string v5, "encoding"

    invoke-virtual {v4, v5}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v5

    if-eq v5, v7, :cond_6

    .line 1706
    :goto_2
    invoke-virtual {v4, v5}, Ljava/lang/String;->charAt(I)C

    move-result p2

    const/16 v6, 0x22

    if-eq p2, v6, :cond_3

    invoke-virtual {v4, v5}, Ljava/lang/String;->charAt(I)C

    move-result p2

    const/16 v6, 0x27

    if-eq p2, v6, :cond_3

    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    :cond_3
    add-int/lit8 p2, v5, 0x1

    .line 1709
    invoke-virtual {v4, v5}, Ljava/lang/String;->charAt(I)C

    move-result v5

    .line 1710
    invoke-virtual {v4, v5, p2}, Ljava/lang/String;->indexOf(II)I

    move-result v5

    .line 1711
    invoke-virtual {v4, p2, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p2

    goto :goto_8

    .line 1690
    :sswitch_1
    iget-object p2, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->buffer:[C

    aput-char v12, p2, v0

    .line 1691
    aput-char v5, p2, v1

    .line 1692
    iput v11, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->limit:I

    goto :goto_7

    .line 1677
    :sswitch_2
    iget-object p2, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->buffer:[C

    aput-char v12, p2, v0

    .line 1678
    iput v1, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->limit:I

    goto :goto_4

    .line 1683
    :sswitch_3
    iget-object p2, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->buffer:[C

    aput-char v12, p2, v0

    .line 1684
    aput-char v5, p2, v1

    .line 1685
    iput v11, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->limit:I

    goto :goto_6

    .line 1661
    :sswitch_4
    iput v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->limit:I

    goto :goto_3

    .line 1671
    :sswitch_5
    iget-object p2, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->buffer:[C

    aput-char v12, p2, v0

    .line 1672
    iput v1, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->limit:I

    :goto_3
    move-object p2, v9

    goto :goto_8

    .line 1666
    :sswitch_6
    iput v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->limit:I

    :goto_4
    move-object p2, v10

    goto :goto_8

    .line 1722
    :goto_5
    aget-char v4, p2, v11

    shl-int/lit8 v4, v4, 0x8

    aget-char v5, p2, v9

    or-int/2addr v4, v5

    int-to-char v4, v4

    aput-char v4, p2, v0

    .line 1723
    iput v1, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->limit:I

    :goto_6
    move-object p2, v8

    goto :goto_8

    :cond_4
    const/high16 v7, -0x20000

    if-ne v5, v7, :cond_5

    .line 1726
    iget-object p2, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->buffer:[C

    aget-char v4, p2, v9

    shl-int/lit8 v4, v4, 0x8

    aget-char v5, p2, v11

    or-int/2addr v4, v5

    int-to-char v4, v4

    aput-char v4, p2, v0

    .line 1727
    iput v1, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->limit:I

    :goto_7
    move-object p2, v6

    goto :goto_8

    :cond_5
    and-int/lit16 v4, v4, -0x100

    const v5, -0x10444100

    if-ne v4, v5, :cond_6

    .line 1730
    iget-object p2, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->buffer:[C

    aget-char v4, p2, v9

    aput-char v4, p2, v0

    .line 1731
    iput v1, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->limit:I

    move-object p2, v3

    :cond_6
    :goto_8
    if-eqz p2, :cond_7

    move-object v3, p2

    .line 1741
    :cond_7
    iget p2, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->limit:I

    .line 1742
    new-instance v4, Ljava/io/InputStreamReader;

    invoke-direct {v4, p1, v3}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-virtual {p0, v4}, Lcom/reandroid/xml/kxml2/KXmlParser;->setInput(Ljava/io/Reader;)V

    .line 1743
    iput-object v3, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->encoding:Ljava/lang/String;

    .line 1744
    iput p2, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->limit:I

    if-nez v2, :cond_8

    .line 1751
    invoke-direct {p0}, Lcom/reandroid/xml/kxml2/KXmlParser;->peekCharacter()I

    move-result p1

    const p2, 0xfeff

    if-ne p1, p2, :cond_8

    .line 1752
    iget p1, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->limit:I

    sub-int/2addr p1, v1

    iput p1, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->limit:I

    .line 1753
    iget-object p2, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->buffer:[C

    invoke-static {p2, v1, p2, v0, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    :cond_8
    return-void

    :catch_0
    move-exception p1

    .line 1756
    new-instance p2, Lorg/xmlpull/v1/XmlPullParserException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid stream or encoding: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p2, v0, p0, p1}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/Throwable;)V

    throw p2

    .line 1641
    :cond_9
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "is == null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :sswitch_data_0
    .sparse-switch
        -0x20000 -> :sswitch_6
        0x3c -> :sswitch_5
        0xfeff -> :sswitch_4
        0x3c003f -> :sswitch_3
        0x3c000000 -> :sswitch_2
        0x3c003f00 -> :sswitch_1
        0x3c3f786d -> :sswitch_0
    .end sparse-switch
.end method

.method public setInput(Ljava/io/Reader;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 1611
    iput-object p1, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->reader:Ljava/io/Reader;

    const/4 v0, 0x0

    .line 1613
    iput v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->type:I

    .line 1614
    iput-boolean v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->parsedTopLevelStartTag:Z

    const/4 v1, 0x0

    .line 1615
    iput-object v1, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->name:Ljava/lang/String;

    .line 1616
    iput-object v1, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->namespace:Ljava/lang/String;

    .line 1617
    iput-boolean v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->degenerated:Z

    const/4 v2, -0x1

    .line 1618
    iput v2, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->attributeCount:I

    .line 1619
    iput-object v1, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->encoding:Ljava/lang/String;

    .line 1620
    iput-object v1, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->version:Ljava/lang/String;

    .line 1621
    iput-object v1, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->standalone:Ljava/lang/Boolean;

    if-nez p1, :cond_0

    return-void

    .line 1627
    :cond_0
    iput v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->position:I

    .line 1628
    iput v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->limit:I

    .line 1629
    iput v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->bufferStartLine:I

    .line 1630
    iput v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->bufferStartColumn:I

    .line 1631
    iput v0, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->depth:I

    .line 1632
    iput-object v1, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->documentEntities:Ljava/util/Map;

    return-void
.end method

.method public setProperty(Ljava/lang/String;Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 2148
    const-string v0, "http://xmlpull.org/v1/doc/properties.html#location"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2149
    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/reandroid/xml/kxml2/KXmlParser;->location:Ljava/lang/Object;

    return-void

    .line 2151
    :cond_0
    new-instance p0, Lorg/xmlpull/v1/XmlPullParserException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "unsupported property: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
