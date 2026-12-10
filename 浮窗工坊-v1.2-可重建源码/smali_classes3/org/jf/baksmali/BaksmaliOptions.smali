.class public Lorg/jf/baksmali/BaksmaliOptions;
.super Ljava/lang/Object;
.source "BaksmaliOptions.java"


# static fields
.field public static final ALL:I = 0x1

.field public static final ALLPOST:I = 0x4

.field public static final ALLPRE:I = 0x2

.field public static final ARGS:I = 0x8

.field public static final DEST:I = 0x10

.field public static final FULLMERGE:I = 0x40

.field public static final MERGE:I = 0x20


# instance fields
.field public accessorComments:Z

.field public allowOdex:Z

.field public apiLevel:I

.field public autoLineNumbers:Z

.field public classPath:Lorg/jf/dexlib2/analysis/ClassPath;

.field public codeOffsets:Z

.field private commentProvider:Lorg/jf/baksmali/CommentProvider;

.field public debugInfo:Z

.field public deodex:Z

.field public dumpMarkers:Z

.field public implicitReferences:Z

.field public inlineResolver:Lorg/jf/dexlib2/analysis/InlineMethodResolver;

.field public localsDirective:Z

.field public normalizeVirtualMethods:Z

.field public parameterRegisters:Z

.field public registerInfo:I

.field public resourceIds:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public sequentialLabels:Z

.field public skipDuplicateLineNumbers:Z

.field public syntheticAccessorResolver:Lorg/jf/dexlib2/util/SyntheticAccessorResolver;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 87
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0xf

    .line 51
    iput v0, p0, Lorg/jf/baksmali/BaksmaliOptions;->apiLevel:I

    const/4 v0, 0x1

    .line 53
    iput-boolean v0, p0, Lorg/jf/baksmali/BaksmaliOptions;->parameterRegisters:Z

    const/4 v1, 0x0

    .line 54
    iput-boolean v1, p0, Lorg/jf/baksmali/BaksmaliOptions;->localsDirective:Z

    .line 55
    iput-boolean v1, p0, Lorg/jf/baksmali/BaksmaliOptions;->sequentialLabels:Z

    .line 56
    iput-boolean v0, p0, Lorg/jf/baksmali/BaksmaliOptions;->debugInfo:Z

    .line 57
    iput-boolean v1, p0, Lorg/jf/baksmali/BaksmaliOptions;->codeOffsets:Z

    .line 58
    iput-boolean v0, p0, Lorg/jf/baksmali/BaksmaliOptions;->accessorComments:Z

    .line 59
    iput-boolean v1, p0, Lorg/jf/baksmali/BaksmaliOptions;->allowOdex:Z

    .line 60
    iput-boolean v1, p0, Lorg/jf/baksmali/BaksmaliOptions;->deodex:Z

    .line 61
    iput-boolean v1, p0, Lorg/jf/baksmali/BaksmaliOptions;->implicitReferences:Z

    .line 62
    iput-boolean v1, p0, Lorg/jf/baksmali/BaksmaliOptions;->normalizeVirtualMethods:Z

    .line 73
    iput v1, p0, Lorg/jf/baksmali/BaksmaliOptions;->registerInfo:I

    .line 75
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/jf/baksmali/BaksmaliOptions;->resourceIds:Ljava/util/Map;

    .line 78
    iput-boolean v1, p0, Lorg/jf/baksmali/BaksmaliOptions;->autoLineNumbers:Z

    .line 79
    iput-boolean v1, p0, Lorg/jf/baksmali/BaksmaliOptions;->skipDuplicateLineNumbers:Z

    const/4 v0, 0x0

    .line 81
    iput-object v0, p0, Lorg/jf/baksmali/BaksmaliOptions;->inlineResolver:Lorg/jf/dexlib2/analysis/InlineMethodResolver;

    .line 82
    iput-object v0, p0, Lorg/jf/baksmali/BaksmaliOptions;->classPath:Lorg/jf/dexlib2/analysis/ClassPath;

    .line 83
    iput-object v0, p0, Lorg/jf/baksmali/BaksmaliOptions;->syntheticAccessorResolver:Lorg/jf/dexlib2/util/SyntheticAccessorResolver;

    return-void
.end method


# virtual methods
.method public getCommentProvider()Lorg/jf/baksmali/CommentProvider;
    .locals 2

    .line 91
    iget-object v0, p0, Lorg/jf/baksmali/BaksmaliOptions;->commentProvider:Lorg/jf/baksmali/CommentProvider;

    if-nez v0, :cond_0

    .line 93
    new-instance v0, Lorg/jf/baksmali/CommentProvider$CommentMap;

    iget-object v1, p0, Lorg/jf/baksmali/BaksmaliOptions;->resourceIds:Ljava/util/Map;

    invoke-direct {v0, v1}, Lorg/jf/baksmali/CommentProvider$CommentMap;-><init>(Ljava/util/Map;)V

    .line 94
    iput-object v0, p0, Lorg/jf/baksmali/BaksmaliOptions;->commentProvider:Lorg/jf/baksmali/CommentProvider;

    :cond_0
    return-object v0
.end method

.method public loadResourceIds(Ljava/util/Map;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/io/File;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 108
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 110
    :try_start_0
    invoke-static {}, Ljavax/xml/parsers/SAXParserFactory;->newInstance()Ljavax/xml/parsers/SAXParserFactory;

    move-result-object v1

    .line 111
    const-string v2, "http://javax.xml.XMLConstants/feature/secure-processing"

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v3}, Ljavax/xml/parsers/SAXParserFactory;->setFeature(Ljava/lang/String;Z)V

    .line 112
    invoke-virtual {v1}, Ljavax/xml/parsers/SAXParserFactory;->newSAXParser()Ljavax/xml/parsers/SAXParser;

    move-result-object v1

    .line 114
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 115
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/io/File;

    new-instance v3, Lorg/jf/baksmali/BaksmaliOptions$1;

    invoke-direct {v3, p0, v2}, Lorg/jf/baksmali/BaksmaliOptions$1;-><init>(Lorg/jf/baksmali/BaksmaliOptions;Ljava/lang/String;)V

    invoke-virtual {v1, v0, v3}, Ljavax/xml/parsers/SAXParser;->parse(Ljava/io/File;Lorg/xml/sax/helpers/DefaultHandler;)V
    :try_end_0
    .catch Ljavax/xml/parsers/ParserConfigurationException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 130
    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p1

    :cond_0
    return-void
.end method

.method public setCommentProvider(Lorg/jf/baksmali/CommentProvider;)V
    .locals 0

    .line 99
    iput-object p1, p0, Lorg/jf/baksmali/BaksmaliOptions;->commentProvider:Lorg/jf/baksmali/CommentProvider;

    return-void
.end method
