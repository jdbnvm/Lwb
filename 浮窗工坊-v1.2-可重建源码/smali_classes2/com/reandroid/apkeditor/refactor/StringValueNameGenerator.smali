.class public Lcom/reandroid/apkeditor/refactor/StringValueNameGenerator;
.super Ljava/lang/Object;
.source "StringValueNameGenerator.java"


# static fields
.field private static final MAX_NAME_LEN:I = 0x28

.field private static final PATH_DATA_NAME:Ljava/lang/String; = "vector_path_data"

.field private static final PATTERN_EN:Ljava/util/regex/Pattern;

.field private static final PATTERN_END_NUMBER:Ljava/util/regex/Pattern;

.field private static final PATTERN_NUMBER:Ljava/util/regex/Pattern;

.field private static final PATTERN_PATH:Ljava/util/regex/Pattern;

.field private static final PATTERN_URL:Ljava/util/regex/Pattern;

.field private static final TYPE:Ljava/lang/String; = "string"


# instance fields
.field private final mGeneratedNames:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final mSkipIds:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final tableBlock:Lcom/reandroid/arsc/chunk/TableBlock;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 277
    const-string v0, "^[A-Za-z]{2,15}(_[A-Za-z]{1,15})*[0-9]*$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/reandroid/apkeditor/refactor/StringValueNameGenerator;->PATTERN_EN:Ljava/util/regex/Pattern;

    .line 278
    const-string v0, "^M[0-9.]+[\\s,]+[0-9\\-ACLHMSVZaclhmsvz,.\\s]+$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/reandroid/apkeditor/refactor/StringValueNameGenerator;->PATTERN_PATH:Ljava/util/regex/Pattern;

    .line 279
    const-string v0, "^(https?://)(www\\.)?([^/]+)(/.*)?$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/reandroid/apkeditor/refactor/StringValueNameGenerator;->PATTERN_URL:Ljava/util/regex/Pattern;

    .line 280
    const-string v0, "^([^0-9]+)([0-9]+)\\s*([^a-zA-Z0-9]{0,2})\\s*$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/reandroid/apkeditor/refactor/StringValueNameGenerator;->PATTERN_END_NUMBER:Ljava/util/regex/Pattern;

    .line 281
    const-string v0, "^[0-9]+$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/reandroid/apkeditor/refactor/StringValueNameGenerator;->PATTERN_NUMBER:Ljava/util/regex/Pattern;

    return-void
.end method

.method public constructor <init>(Lcom/reandroid/arsc/chunk/TableBlock;)V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    iput-object p1, p0, Lcom/reandroid/apkeditor/refactor/StringValueNameGenerator;->tableBlock:Lcom/reandroid/arsc/chunk/TableBlock;

    .line 19
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    iput-object p1, p0, Lcom/reandroid/apkeditor/refactor/StringValueNameGenerator;->mGeneratedNames:Ljava/util/Set;

    .line 20
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    iput-object p1, p0, Lcom/reandroid/apkeditor/refactor/StringValueNameGenerator;->mSkipIds:Ljava/util/Set;

    return-void
.end method

.method private generate(ILjava/lang/String;)Ljava/lang/String;
    .locals 4

    const/4 v0, 0x0

    if-nez p2, :cond_0

    return-object v0

    .line 119
    :cond_0
    invoke-direct {p0, p2}, Lcom/reandroid/apkeditor/refactor/StringValueNameGenerator;->generateEnglish(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    if-nez p2, :cond_1

    return-object v0

    .line 123
    :cond_1
    iget-object v1, p0, Lcom/reandroid/apkeditor/refactor/StringValueNameGenerator;->mGeneratedNames:Ljava/util/Set;

    invoke-interface {v1, p2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return-object p2

    :cond_2
    const v1, 0xffff

    and-int/2addr p1, v1

    .line 127
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v1, "_"

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v2, "%04x"

    invoke-static {v2, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 128
    iget-object p2, p0, Lcom/reandroid/apkeditor/refactor/StringValueNameGenerator;->mGeneratedNames:Ljava/util/Set;

    invoke-interface {p2, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_3

    return-object p1

    :cond_3
    const/4 p2, 0x0

    :goto_0
    const/16 v2, 0xa

    if-ge p2, v2, :cond_5

    .line 133
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 134
    iget-object v3, p0, Lcom/reandroid/apkeditor/refactor/StringValueNameGenerator;->mGeneratedNames:Ljava/util/Set;

    invoke-interface {v3, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4

    return-object v2

    :cond_4
    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_5
    return-object v0
.end method

.method private generate()Ljava/util/Map;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 38
    iget-object v0, p0, Lcom/reandroid/apkeditor/refactor/StringValueNameGenerator;->mGeneratedNames:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 39
    iget-object v0, p0, Lcom/reandroid/apkeditor/refactor/StringValueNameGenerator;->mSkipIds:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 40
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 41
    iget-object v1, p0, Lcom/reandroid/apkeditor/refactor/StringValueNameGenerator;->mSkipIds:Ljava/util/Set;

    .line 42
    invoke-direct {p0}, Lcom/reandroid/apkeditor/refactor/StringValueNameGenerator;->listResources()Ljava/util/List;

    move-result-object v2

    .line 43
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_0
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/reandroid/arsc/model/ResourceEntry;

    .line 44
    invoke-direct {p0, v4}, Lcom/reandroid/apkeditor/refactor/StringValueNameGenerator;->isGenerated(Lcom/reandroid/arsc/model/ResourceEntry;)Z

    move-result v5

    if-nez v5, :cond_0

    .line 45
    invoke-virtual {v4}, Lcom/reandroid/arsc/model/ResourceEntry;->getResourceId()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 48
    :cond_1
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_2
    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/reandroid/arsc/model/ResourceEntry;

    .line 49
    invoke-virtual {v3}, Lcom/reandroid/arsc/model/ResourceEntry;->getResourceId()I

    move-result v4

    .line 50
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v0, v5}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_2

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v1, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_2

    .line 53
    invoke-direct {p0, v3}, Lcom/reandroid/apkeditor/refactor/StringValueNameGenerator;->getEnglishOrDefault(Lcom/reandroid/arsc/model/ResourceEntry;)Lcom/reandroid/arsc/value/Entry;

    move-result-object v3

    if-eqz v3, :cond_2

    .line 57
    invoke-virtual {v3}, Lcom/reandroid/arsc/value/Entry;->getTableEntry()Lcom/reandroid/arsc/value/TableEntry;

    move-result-object v3

    check-cast v3, Lcom/reandroid/arsc/value/ResTableEntry;

    invoke-virtual {v3}, Lcom/reandroid/arsc/value/ResTableEntry;->getValue()Lcom/reandroid/arsc/base/Block;

    move-result-object v3

    check-cast v3, Lcom/reandroid/arsc/value/ResValue;

    .line 58
    invoke-virtual {v3}, Lcom/reandroid/arsc/value/ResValue;->getValueAsString()Ljava/lang/String;

    move-result-object v3

    .line 59
    invoke-direct {p0, v4, v3}, Lcom/reandroid/apkeditor/refactor/StringValueNameGenerator;->generate(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_2

    .line 61
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v0, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 62
    iget-object v4, p0, Lcom/reandroid/apkeditor/refactor/StringValueNameGenerator;->mGeneratedNames:Ljava/util/Set;

    invoke-interface {v4, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_3
    return-object v0
.end method

.method private generateEnglish(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 142
    invoke-direct {p0, p1}, Lcom/reandroid/apkeditor/refactor/StringValueNameGenerator;->getPathDataName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    .line 144
    invoke-direct {p0, p1}, Lcom/reandroid/apkeditor/refactor/StringValueNameGenerator;->getUrlName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_0
    if-nez v0, :cond_1

    .line 147
    invoke-direct {p0, p1}, Lcom/reandroid/apkeditor/refactor/StringValueNameGenerator;->getDefaultName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    return-object v0
.end method

.method private getDefaultName(Ljava/lang/String;)Ljava/lang/String;
    .locals 8

    .line 204
    const-string v0, "\'"

    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 205
    const-string v0, "%([0-9]+\\$)?s"

    const-string v1, " STR "

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 206
    const-string v0, "%([0-9]+\\$)?d"

    const-string v1, " NUM "

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 207
    const-string v0, "&amp;"

    const-string v1, " and "

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 208
    const-string v0, "&(lt|gt);"

    const-string v1, " "

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 209
    invoke-direct {p0, p1}, Lcom/reandroid/apkeditor/refactor/StringValueNameGenerator;->replaceNonAZ(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 210
    const-string p1, "[\\s]+"

    invoke-virtual {p0, p1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 213
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    .line 214
    array-length v0, p0

    const/4 v1, 0x0

    move v2, v1

    move v3, v2

    :goto_0
    if-ge v1, v0, :cond_4

    .line 216
    aget-object v4, p0, v1

    .line 217
    invoke-static {v4}, Lcom/reandroid/apkeditor/refactor/StringValueNameGenerator;->isAToZName(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_0

    add-int/lit8 v5, v1, 0x1

    if-lt v5, v0, :cond_3

    .line 221
    invoke-static {v4}, Lcom/reandroid/apkeditor/refactor/StringValueNameGenerator;->isNumber(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_3

    if-eqz v3, :cond_3

    .line 225
    :cond_0
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    add-int v6, v2, v5

    const/16 v7, 0x28

    if-le v6, v7, :cond_1

    if-nez v3, :cond_4

    goto :goto_2

    :cond_1
    if-eqz v3, :cond_2

    const/16 v3, 0x5f

    .line 233
    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 236
    :cond_2
    invoke-virtual {v4}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v4

    .line 238
    :goto_1
    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/2addr v2, v5

    const/4 v3, 0x1

    :cond_3
    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_4
    if-eqz v3, :cond_5

    const/4 p0, 0x3

    if-lt v2, p0, :cond_5

    .line 245
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_5
    const/4 p0, 0x0

    return-object p0
.end method

.method private getEnglishOrDefault(Lcom/reandroid/arsc/model/ResourceEntry;)Lcom/reandroid/arsc/value/Entry;
    .locals 3

    .line 69
    invoke-virtual {p1}, Lcom/reandroid/arsc/model/ResourceEntry;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 p1, 0x0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/value/Entry;

    if-eqz v0, :cond_0

    .line 73
    invoke-virtual {v0}, Lcom/reandroid/arsc/value/Entry;->getTableEntry()Lcom/reandroid/arsc/value/TableEntry;

    move-result-object v1

    .line 74
    instance-of v2, v1, Lcom/reandroid/arsc/value/ResTableEntry;

    if-eqz v2, :cond_0

    .line 77
    check-cast v1, Lcom/reandroid/arsc/value/ResTableEntry;

    invoke-virtual {v1}, Lcom/reandroid/arsc/value/ResTableEntry;->getValue()Lcom/reandroid/arsc/base/Block;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/value/ResValue;

    .line 78
    invoke-virtual {v1}, Lcom/reandroid/arsc/value/ResValue;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object v1

    sget-object v2, Lcom/reandroid/arsc/value/ValueType;->STRING:Lcom/reandroid/arsc/value/ValueType;

    if-ne v1, v2, :cond_0

    .line 81
    invoke-virtual {v0}, Lcom/reandroid/arsc/value/Entry;->getResConfig()Lcom/reandroid/arsc/value/ResConfig;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/arsc/value/ResConfig;->isDefault()Z

    move-result v1

    if-eqz v1, :cond_1

    move-object p1, v0

    .line 84
    :cond_1
    invoke-virtual {v0}, Lcom/reandroid/arsc/value/Entry;->getResConfig()Lcom/reandroid/arsc/value/ResConfig;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/arsc/value/ResConfig;->getLanguage()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 88
    const-string v2, "en"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-object v0

    :cond_2
    return-object p1
.end method

.method private getPathDataName(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 154
    sget-object p0, Lcom/reandroid/apkeditor/refactor/StringValueNameGenerator;->PATTERN_PATH:Ljava/util/regex/Pattern;

    invoke-virtual {p0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 155
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 158
    :cond_0
    const-string p0, "vector_path_data"

    return-object p0
.end method

.method private getUrlName(Ljava/lang/String;)Ljava/lang/String;
    .locals 8

    .line 161
    sget-object p0, Lcom/reandroid/apkeditor/refactor/StringValueNameGenerator;->PATTERN_URL:Ljava/util/regex/Pattern;

    invoke-virtual {p0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 162
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result p1

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 165
    :cond_0
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "url_"

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x3

    .line 167
    invoke-virtual {p0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x2e

    const/16 v3, 0x2f

    .line 168
    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x4

    .line 169
    invoke-virtual {p0, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_1

    const/16 v2, 0x3f

    .line 171
    invoke-virtual {p0, v2, v3}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    const/16 v2, 0x3d

    .line 172
    invoke-virtual {p0, v2, v3}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    .line 173
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 176
    :cond_1
    const-string p0, "/"

    invoke-virtual {v1, p0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 177
    array-length v1, p0

    const/4 v2, 0x0

    move v3, v2

    move v4, v3

    :goto_0
    if-ge v2, v1, :cond_5

    .line 180
    aget-object v5, p0, v2

    .line 181
    invoke-static {v5}, Lcom/reandroid/apkeditor/refactor/StringValueNameGenerator;->isAToZName(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_4

    .line 184
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    add-int/2addr v6, v3

    const/16 v7, 0x28

    if-le v6, v7, :cond_2

    if-nez v4, :cond_5

    goto :goto_1

    :cond_2
    if-eqz v4, :cond_3

    const/16 v3, 0x5f

    .line 192
    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 194
    :cond_3
    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v3, 0x1

    move v4, v3

    move v3, v6

    :cond_4
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_5
    if-nez v4, :cond_6

    return-object v0

    .line 201
    :cond_6
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static isAToZName(Ljava/lang/String;)Z
    .locals 1

    .line 269
    sget-object v0, Lcom/reandroid/apkeditor/refactor/StringValueNameGenerator;->PATTERN_EN:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 270
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result p0

    return p0
.end method

.method private isGenerated(Lcom/reandroid/arsc/model/ResourceEntry;)Z
    .locals 1

    .line 33
    invoke-virtual {p1}, Lcom/reandroid/arsc/model/ResourceEntry;->getType()Ljava/lang/String;

    move-result-object p0

    .line 34
    invoke-virtual {p1}, Lcom/reandroid/arsc/model/ResourceEntry;->getResourceId()I

    move-result v0

    .line 32
    invoke-static {p0, v0}, Lcom/reandroid/apkeditor/refactor/RefactorUtil;->generateUniqueName(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    .line 35
    invoke-virtual {p1}, Lcom/reandroid/arsc/model/ResourceEntry;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private static isNumber(Ljava/lang/String;)Z
    .locals 1

    .line 273
    sget-object v0, Lcom/reandroid/apkeditor/refactor/StringValueNameGenerator;->PATTERN_NUMBER:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 274
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result p0

    return p0
.end method

.method private listResources()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/reandroid/arsc/model/ResourceEntry;",
            ">;"
        }
    .end annotation

    .line 95
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {p0}, Lcom/reandroid/apkeditor/refactor/StringValueNameGenerator;->mapResourceEntries()Ljava/util/Map;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method private mapResourceEntries()Ljava/util/Map;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/reandroid/arsc/model/ResourceEntry;",
            ">;"
        }
    .end annotation

    .line 98
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 99
    iget-object p0, p0, Lcom/reandroid/apkeditor/refactor/StringValueNameGenerator;->tableBlock:Lcom/reandroid/arsc/chunk/TableBlock;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->listPackages()Ljava/lang/Iterable;

    move-result-object p0

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/chunk/PackageBlock;

    .line 100
    const-string v2, "string"

    invoke-virtual {v1, v2}, Lcom/reandroid/arsc/chunk/PackageBlock;->getSpecTypePair(Ljava/lang/String;)Lcom/reandroid/arsc/container/SpecTypePair;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 104
    invoke-virtual {v1}, Lcom/reandroid/arsc/container/SpecTypePair;->getResources()Ljava/util/Iterator;

    move-result-object v1

    .line 105
    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 106
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/arsc/model/ResourceEntry;

    .line 107
    invoke-virtual {v2}, Lcom/reandroid/arsc/model/ResourceEntry;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1

    .line 110
    invoke-virtual {v2}, Lcom/reandroid/arsc/model/ResourceEntry;->getResourceId()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method private replaceNonAZ(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 250
    sget-object p0, Lcom/reandroid/apkeditor/refactor/StringValueNameGenerator;->PATTERN_END_NUMBER:Ljava/util/regex/Pattern;

    invoke-virtual {p0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 251
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x1

    .line 252
    invoke-virtual {p0, p1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x2

    .line 253
    invoke-virtual {p0, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    .line 257
    :goto_0
    const-string v0, "[^A-Za-z]+"

    const-string v1, " "

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 258
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 259
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p1, 0x20

    if-eqz p0, :cond_1

    .line 261
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 262
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 264
    :cond_1
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 265
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public refactor()V
    .locals 3

    .line 23
    invoke-direct {p0}, Lcom/reandroid/apkeditor/refactor/StringValueNameGenerator;->mapResourceEntries()Ljava/util/Map;

    move-result-object v0

    .line 24
    invoke-direct {p0}, Lcom/reandroid/apkeditor/refactor/StringValueNameGenerator;->generate()Ljava/util/Map;

    move-result-object p0

    .line 25
    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 26
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/arsc/model/ResourceEntry;

    .line 27
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 28
    invoke-virtual {v2, v1}, Lcom/reandroid/arsc/model/ResourceEntry;->setName(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    return-void
.end method
