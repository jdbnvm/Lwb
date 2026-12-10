.class public Lcom/reandroid/json/XMLParserConfiguration;
.super Ljava/lang/Object;
.source "XMLParserConfiguration.java"


# static fields
.field public static final KEEP_STRINGS:Lcom/reandroid/json/XMLParserConfiguration;

.field public static final ORIGINAL:Lcom/reandroid/json/XMLParserConfiguration;


# instance fields
.field private cDataTagName:Ljava/lang/String;

.field private convertNilAttributeToNull:Z

.field private keepStrings:Z

.field private xsiTypeMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/reandroid/json/XMLXsiTypeConverter<",
            "*>;>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 14
    new-instance v0, Lcom/reandroid/json/XMLParserConfiguration;

    invoke-direct {v0}, Lcom/reandroid/json/XMLParserConfiguration;-><init>()V

    sput-object v0, Lcom/reandroid/json/XMLParserConfiguration;->ORIGINAL:Lcom/reandroid/json/XMLParserConfiguration;

    .line 17
    new-instance v0, Lcom/reandroid/json/XMLParserConfiguration;

    invoke-direct {v0}, Lcom/reandroid/json/XMLParserConfiguration;-><init>()V

    const/4 v1, 0x1

    .line 18
    invoke-virtual {v0, v1}, Lcom/reandroid/json/XMLParserConfiguration;->withKeepStrings(Z)Lcom/reandroid/json/XMLParserConfiguration;

    move-result-object v0

    sput-object v0, Lcom/reandroid/json/XMLParserConfiguration;->KEEP_STRINGS:Lcom/reandroid/json/XMLParserConfiguration;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 31
    iput-boolean v0, p0, Lcom/reandroid/json/XMLParserConfiguration;->keepStrings:Z

    .line 32
    const-string v1, "content"

    iput-object v1, p0, Lcom/reandroid/json/XMLParserConfiguration;->cDataTagName:Ljava/lang/String;

    .line 33
    iput-boolean v0, p0, Lcom/reandroid/json/XMLParserConfiguration;->convertNilAttributeToNull:Z

    .line 34
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/reandroid/json/XMLParserConfiguration;->xsiTypeMap:Ljava/util/Map;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const/4 v0, 0x0

    .line 44
    invoke-direct {p0, v0, p1, v0}, Lcom/reandroid/json/XMLParserConfiguration;-><init>(ZLjava/lang/String;Z)V

    return-void
.end method

.method public constructor <init>(Z)V
    .locals 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 39
    const-string v0, "content"

    const/4 v1, 0x0

    invoke-direct {p0, p1, v0, v1}, Lcom/reandroid/json/XMLParserConfiguration;-><init>(ZLjava/lang/String;Z)V

    return-void
.end method

.method public constructor <init>(ZLjava/lang/String;)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    iput-boolean p1, p0, Lcom/reandroid/json/XMLParserConfiguration;->keepStrings:Z

    .line 50
    iput-object p2, p0, Lcom/reandroid/json/XMLParserConfiguration;->cDataTagName:Ljava/lang/String;

    const/4 p1, 0x0

    .line 51
    iput-boolean p1, p0, Lcom/reandroid/json/XMLParserConfiguration;->convertNilAttributeToNull:Z

    return-void
.end method

.method public constructor <init>(ZLjava/lang/String;Z)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 56
    iput-boolean p1, p0, Lcom/reandroid/json/XMLParserConfiguration;->keepStrings:Z

    .line 57
    iput-object p2, p0, Lcom/reandroid/json/XMLParserConfiguration;->cDataTagName:Ljava/lang/String;

    .line 58
    iput-boolean p3, p0, Lcom/reandroid/json/XMLParserConfiguration;->convertNilAttributeToNull:Z

    return-void
.end method

.method private constructor <init>(ZLjava/lang/String;ZLjava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Ljava/lang/String;",
            "Z",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/reandroid/json/XMLXsiTypeConverter<",
            "*>;>;)V"
        }
    .end annotation

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 63
    iput-boolean p1, p0, Lcom/reandroid/json/XMLParserConfiguration;->keepStrings:Z

    .line 64
    iput-object p2, p0, Lcom/reandroid/json/XMLParserConfiguration;->cDataTagName:Ljava/lang/String;

    .line 65
    iput-boolean p3, p0, Lcom/reandroid/json/XMLParserConfiguration;->convertNilAttributeToNull:Z

    .line 66
    invoke-static {p4}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object p1

    iput-object p1, p0, Lcom/reandroid/json/XMLParserConfiguration;->xsiTypeMap:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method protected clone()Lcom/reandroid/json/XMLParserConfiguration;
    .locals 4

    .line 76
    new-instance v0, Lcom/reandroid/json/XMLParserConfiguration;

    iget-boolean v1, p0, Lcom/reandroid/json/XMLParserConfiguration;->keepStrings:Z

    iget-object v2, p0, Lcom/reandroid/json/XMLParserConfiguration;->cDataTagName:Ljava/lang/String;

    iget-boolean v3, p0, Lcom/reandroid/json/XMLParserConfiguration;->convertNilAttributeToNull:Z

    iget-object p0, p0, Lcom/reandroid/json/XMLParserConfiguration;->xsiTypeMap:Ljava/util/Map;

    invoke-direct {v0, v1, v2, v3, p0}, Lcom/reandroid/json/XMLParserConfiguration;-><init>(ZLjava/lang/String;ZLjava/util/Map;)V

    return-object v0
.end method

.method protected bridge synthetic clone()Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 11
    invoke-virtual {p0}, Lcom/reandroid/json/XMLParserConfiguration;->clone()Lcom/reandroid/json/XMLParserConfiguration;

    move-result-object p0

    return-object p0
.end method

.method public getXsiTypeMap()Ljava/util/Map;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/reandroid/json/XMLXsiTypeConverter<",
            "*>;>;"
        }
    .end annotation

    .line 116
    iget-object p0, p0, Lcom/reandroid/json/XMLParserConfiguration;->xsiTypeMap:Ljava/util/Map;

    return-object p0
.end method

.method public getcDataTagName()Ljava/lang/String;
    .locals 0

    .line 96
    iget-object p0, p0, Lcom/reandroid/json/XMLParserConfiguration;->cDataTagName:Ljava/lang/String;

    return-object p0
.end method

.method public isConvertNilAttributeToNull()Z
    .locals 0

    .line 106
    iget-boolean p0, p0, Lcom/reandroid/json/XMLParserConfiguration;->convertNilAttributeToNull:Z

    return p0
.end method

.method public isKeepStrings()Z
    .locals 0

    .line 86
    iget-boolean p0, p0, Lcom/reandroid/json/XMLParserConfiguration;->keepStrings:Z

    return p0
.end method

.method public withConvertNilAttributeToNull(Z)Lcom/reandroid/json/XMLParserConfiguration;
    .locals 0

    .line 110
    invoke-virtual {p0}, Lcom/reandroid/json/XMLParserConfiguration;->clone()Lcom/reandroid/json/XMLParserConfiguration;

    move-result-object p0

    .line 111
    iput-boolean p1, p0, Lcom/reandroid/json/XMLParserConfiguration;->convertNilAttributeToNull:Z

    return-object p0
.end method

.method public withKeepStrings(Z)Lcom/reandroid/json/XMLParserConfiguration;
    .locals 0

    .line 90
    invoke-virtual {p0}, Lcom/reandroid/json/XMLParserConfiguration;->clone()Lcom/reandroid/json/XMLParserConfiguration;

    move-result-object p0

    .line 91
    iput-boolean p1, p0, Lcom/reandroid/json/XMLParserConfiguration;->keepStrings:Z

    return-object p0
.end method

.method public withXsiTypeMap(Ljava/util/Map;)Lcom/reandroid/json/XMLParserConfiguration;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/reandroid/json/XMLXsiTypeConverter<",
            "*>;>;)",
            "Lcom/reandroid/json/XMLParserConfiguration;"
        }
    .end annotation

    .line 120
    invoke-virtual {p0}, Lcom/reandroid/json/XMLParserConfiguration;->clone()Lcom/reandroid/json/XMLParserConfiguration;

    move-result-object p0

    .line 121
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0, p1}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    .line 122
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object p1

    iput-object p1, p0, Lcom/reandroid/json/XMLParserConfiguration;->xsiTypeMap:Ljava/util/Map;

    return-object p0
.end method

.method public withcDataTagName(Ljava/lang/String;)Lcom/reandroid/json/XMLParserConfiguration;
    .locals 0

    .line 100
    invoke-virtual {p0}, Lcom/reandroid/json/XMLParserConfiguration;->clone()Lcom/reandroid/json/XMLParserConfiguration;

    move-result-object p0

    .line 101
    iput-object p1, p0, Lcom/reandroid/json/XMLParserConfiguration;->cDataTagName:Ljava/lang/String;

    return-object p0
.end method
