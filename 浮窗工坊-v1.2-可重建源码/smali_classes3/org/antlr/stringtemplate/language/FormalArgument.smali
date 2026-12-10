.class public Lorg/antlr/stringtemplate/language/FormalArgument;
.super Ljava/lang/Object;
.source "FormalArgument.java"


# static fields
.field public static final ONE_OR_MORE:I = 0x8

.field public static final OPTIONAL:I = 0x1

.field public static final REQUIRED:I = 0x2

.field public static final UNKNOWN:Ljava/util/LinkedHashMap;

.field public static final ZERO_OR_MORE:I = 0x4

.field public static final suffixes:[Ljava/lang/String;


# instance fields
.field public defaultValueST:Lorg/antlr/stringtemplate/StringTemplate;

.field public name:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    const/16 v0, 0x9

    .line 32
    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const/4 v2, 0x0

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v3, "?"

    aput-object v3, v0, v1

    const/4 v1, 0x2

    const-string v3, ""

    aput-object v3, v0, v1

    const/4 v1, 0x3

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v3, "*"

    aput-object v3, v0, v1

    const/4 v1, 0x5

    aput-object v2, v0, v1

    const/4 v1, 0x6

    aput-object v2, v0, v1

    const/4 v1, 0x7

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "+"

    aput-object v2, v0, v1

    sput-object v0, Lorg/antlr/stringtemplate/language/FormalArgument;->suffixes:[Ljava/lang/String;

    .line 49
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sput-object v0, Lorg/antlr/stringtemplate/language/FormalArgument;->UNKNOWN:Ljava/util/LinkedHashMap;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 58
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/FormalArgument;->name:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Lorg/antlr/stringtemplate/StringTemplate;)V
    .locals 0

    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 62
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/FormalArgument;->name:Ljava/lang/String;

    .line 63
    iput-object p2, p0, Lorg/antlr/stringtemplate/language/FormalArgument;->defaultValueST:Lorg/antlr/stringtemplate/StringTemplate;

    return-void
.end method

.method public static getCardinalityName(I)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x1

    if-eq p0, v0, :cond_3

    const/4 v0, 0x2

    if-eq p0, v0, :cond_2

    const/4 v0, 0x4

    if-eq p0, v0, :cond_1

    const/16 v0, 0x8

    if-eq p0, v0, :cond_0

    .line 72
    const-string p0, "unknown"

    return-object p0

    .line 71
    :cond_0
    const-string p0, "one-or-more"

    return-object p0

    .line 70
    :cond_1
    const-string p0, "zero-or-more"

    return-object p0

    .line 69
    :cond_2
    const-string p0, "exactly one"

    return-object p0

    .line 68
    :cond_3
    const-string p0, "optional"

    return-object p0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 3

    const/4 v0, 0x0

    if-eqz p1, :cond_4

    .line 77
    instance-of v1, p1, Lorg/antlr/stringtemplate/language/FormalArgument;

    if-eqz v1, :cond_4

    .line 80
    check-cast p1, Lorg/antlr/stringtemplate/language/FormalArgument;

    .line 81
    iget-object v1, p0, Lorg/antlr/stringtemplate/language/FormalArgument;->name:Ljava/lang/String;

    iget-object v2, p1, Lorg/antlr/stringtemplate/language/FormalArgument;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    return v0

    .line 85
    :cond_0
    iget-object p0, p0, Lorg/antlr/stringtemplate/language/FormalArgument;->defaultValueST:Lorg/antlr/stringtemplate/StringTemplate;

    if-eqz p0, :cond_1

    iget-object v1, p1, Lorg/antlr/stringtemplate/language/FormalArgument;->defaultValueST:Lorg/antlr/stringtemplate/StringTemplate;

    if-eqz v1, :cond_2

    :cond_1
    if-nez p0, :cond_3

    iget-object p0, p1, Lorg/antlr/stringtemplate/language/FormalArgument;->defaultValueST:Lorg/antlr/stringtemplate/StringTemplate;

    if-eqz p0, :cond_3

    :cond_2
    return v0

    :cond_3
    const/4 p0, 0x1

    return p0

    :cond_4
    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 93
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/FormalArgument;->defaultValueST:Lorg/antlr/stringtemplate/StringTemplate;

    .line 96
    iget-object v1, p0, Lorg/antlr/stringtemplate/language/FormalArgument;->name:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 94
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v1, "="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    iget-object p0, p0, Lorg/antlr/stringtemplate/language/FormalArgument;->defaultValueST:Lorg/antlr/stringtemplate/StringTemplate;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    return-object v1
.end method
