.class public Lcom/beust/jcommander/internal/DefaultConverterFactory;
.super Ljava/lang/Object;
.source "DefaultConverterFactory.java"

# interfaces
.implements Lcom/beust/jcommander/IStringConverterFactory;


# static fields
.field private static m_classConverters:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Class;",
            "Ljava/lang/Class<",
            "+",
            "Lcom/beust/jcommander/IStringConverter<",
            "*>;>;>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 51
    invoke-static {}, Lcom/beust/jcommander/internal/Maps;->newHashMap()Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lcom/beust/jcommander/internal/DefaultConverterFactory;->m_classConverters:Ljava/util/Map;

    .line 52
    const-class v1, Ljava/lang/String;

    const-class v2, Lcom/beust/jcommander/converters/StringConverter;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 53
    sget-object v0, Lcom/beust/jcommander/internal/DefaultConverterFactory;->m_classConverters:Ljava/util/Map;

    const-class v1, Ljava/lang/Integer;

    const-class v2, Lcom/beust/jcommander/converters/IntegerConverter;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 54
    sget-object v0, Lcom/beust/jcommander/internal/DefaultConverterFactory;->m_classConverters:Ljava/util/Map;

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 55
    sget-object v0, Lcom/beust/jcommander/internal/DefaultConverterFactory;->m_classConverters:Ljava/util/Map;

    const-class v1, Ljava/lang/Long;

    const-class v2, Lcom/beust/jcommander/converters/LongConverter;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 56
    sget-object v0, Lcom/beust/jcommander/internal/DefaultConverterFactory;->m_classConverters:Ljava/util/Map;

    sget-object v1, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 57
    sget-object v0, Lcom/beust/jcommander/internal/DefaultConverterFactory;->m_classConverters:Ljava/util/Map;

    const-class v1, Ljava/lang/Float;

    const-class v2, Lcom/beust/jcommander/converters/FloatConverter;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 58
    sget-object v0, Lcom/beust/jcommander/internal/DefaultConverterFactory;->m_classConverters:Ljava/util/Map;

    sget-object v1, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 59
    sget-object v0, Lcom/beust/jcommander/internal/DefaultConverterFactory;->m_classConverters:Ljava/util/Map;

    const-class v1, Ljava/lang/Double;

    const-class v2, Lcom/beust/jcommander/converters/DoubleConverter;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 60
    sget-object v0, Lcom/beust/jcommander/internal/DefaultConverterFactory;->m_classConverters:Ljava/util/Map;

    sget-object v1, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 61
    sget-object v0, Lcom/beust/jcommander/internal/DefaultConverterFactory;->m_classConverters:Ljava/util/Map;

    const-class v1, Ljava/lang/Boolean;

    const-class v2, Lcom/beust/jcommander/converters/BooleanConverter;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 62
    sget-object v0, Lcom/beust/jcommander/internal/DefaultConverterFactory;->m_classConverters:Ljava/util/Map;

    sget-object v1, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 63
    sget-object v0, Lcom/beust/jcommander/internal/DefaultConverterFactory;->m_classConverters:Ljava/util/Map;

    const-class v1, Ljava/io/File;

    const-class v2, Lcom/beust/jcommander/converters/FileConverter;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 64
    sget-object v0, Lcom/beust/jcommander/internal/DefaultConverterFactory;->m_classConverters:Ljava/util/Map;

    const-class v1, Ljava/math/BigDecimal;

    const-class v2, Lcom/beust/jcommander/converters/BigDecimalConverter;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 65
    sget-object v0, Lcom/beust/jcommander/internal/DefaultConverterFactory;->m_classConverters:Ljava/util/Map;

    const-class v1, Ljava/util/Date;

    const-class v2, Lcom/beust/jcommander/converters/ISO8601DateConverter;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 66
    sget-object v0, Lcom/beust/jcommander/internal/DefaultConverterFactory;->m_classConverters:Ljava/util/Map;

    const-class v1, Ljava/nio/file/Path;

    const-class v2, Lcom/beust/jcommander/converters/PathConverter;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 67
    sget-object v0, Lcom/beust/jcommander/internal/DefaultConverterFactory;->m_classConverters:Ljava/util/Map;

    const-class v1, Ljava/net/URI;

    const-class v2, Lcom/beust/jcommander/converters/URIConverter;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 68
    sget-object v0, Lcom/beust/jcommander/internal/DefaultConverterFactory;->m_classConverters:Ljava/util/Map;

    const-class v1, Ljava/net/URL;

    const-class v2, Lcom/beust/jcommander/converters/URLConverter;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getConverter(Ljava/lang/Class;)Ljava/lang/Class;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class;",
            ")",
            "Ljava/lang/Class<",
            "+",
            "Lcom/beust/jcommander/IStringConverter<",
            "*>;>;"
        }
    .end annotation

    .line 72
    sget-object p0, Lcom/beust/jcommander/internal/DefaultConverterFactory;->m_classConverters:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Class;

    return-object p0
.end method
