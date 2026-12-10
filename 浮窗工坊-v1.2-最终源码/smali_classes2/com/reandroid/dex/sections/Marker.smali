.class public Lcom/reandroid/dex/sections/Marker;
.super Ljava/lang/Object;
.source "Marker.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/reandroid/dex/sections/Marker$Backend;,
        Lcom/reandroid/dex/sections/Marker$Tool;
    }
.end annotation


# static fields
.field private static final ANDROID_PLATFORM_BUILD:Ljava/lang/String; = "platform"

.field public static final BACKEND:Ljava/lang/String; = "backend"

.field public static final COMPILATION_MODE:Ljava/lang/String; = "compilation-mode"

.field private static final D8_PREFIX:Ljava/lang/String;

.field public static final D8_TEMPLATE:Ljava/lang/String; = "~~D8{\"backend\":\"dex\",\"compilation-mode\":\"release\",\"has-checksums\":false,\"min-api\":24,\"version\":\"4.0.48\"}"

.field public static final DESUGARED_LIBRARY_IDENTIFIERS:Ljava/lang/String; = "desugared-library-identifiers"

.field public static final HAS_CHECKSUMS:Ljava/lang/String; = "has-checksums"

.field private static final L8_PREFIX:Ljava/lang/String;

.field public static final MIN_API:Ljava/lang/String; = "min-api"

.field public static final PG_MAP_ID:Ljava/lang/String; = "pg-map-id"

.field private static final PREFIX:Ljava/lang/String; = "~~"

.field private static final PREFIX_CHAR:C = '~'

.field public static final R8_MODE:Ljava/lang/String; = "r8-mode"

.field private static final R8_PREFIX:Ljava/lang/String;

.field public static final R8_TEMPLATE:Ljava/lang/String; = "~~R8{\"backend\":\"dex\",\"compilation-mode\":\"release\",\"has-checksums\":false,\"r8-mode\":\"compatibility\",\"version\":\"3.2.74\"}"

.field public static final SHA1:Ljava/lang/String; = "sha-1"

.field public static final VERSION:Ljava/lang/String; = "version"


# instance fields
.field private jsonObject:Lcom/reandroid/json/JSONObject;

.field private stringId:Lcom/reandroid/dex/id/StringId;

.field private tool:Lcom/reandroid/dex/sections/Marker$Tool;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 44
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "~~"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v2, Lcom/reandroid/dex/sections/Marker$Tool;->D8:Lcom/reandroid/dex/sections/Marker$Tool;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "{"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/dex/sections/Marker;->D8_PREFIX:Ljava/lang/String;

    .line 45
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v3, Lcom/reandroid/dex/sections/Marker$Tool;->R8:Lcom/reandroid/dex/sections/Marker$Tool;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/dex/sections/Marker;->R8_PREFIX:Ljava/lang/String;

    .line 46
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lcom/reandroid/dex/sections/Marker$Tool;->L8:Lcom/reandroid/dex/sections/Marker$Tool;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/dex/sections/Marker;->L8_PREFIX:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lcom/reandroid/dex/sections/Marker$Tool;)V
    .locals 1

    .line 51
    new-instance v0, Lcom/reandroid/json/JSONObject;

    invoke-direct {v0}, Lcom/reandroid/json/JSONObject;-><init>()V

    invoke-direct {p0, p1, v0}, Lcom/reandroid/dex/sections/Marker;-><init>(Lcom/reandroid/dex/sections/Marker$Tool;Lcom/reandroid/json/JSONObject;)V

    return-void
.end method

.method public constructor <init>(Lcom/reandroid/dex/sections/Marker$Tool;Lcom/reandroid/json/JSONObject;)V
    .locals 0

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 54
    iput-object p1, p0, Lcom/reandroid/dex/sections/Marker;->tool:Lcom/reandroid/dex/sections/Marker$Tool;

    .line 55
    iput-object p2, p0, Lcom/reandroid/dex/sections/Marker;->jsonObject:Lcom/reandroid/json/JSONObject;

    return-void
.end method

.method public static createD8()Lcom/reandroid/dex/sections/Marker;
    .locals 1

    .line 299
    const-string v0, "~~D8{\"backend\":\"dex\",\"compilation-mode\":\"release\",\"has-checksums\":false,\"min-api\":24,\"version\":\"4.0.48\"}"

    invoke-static {v0}, Lcom/reandroid/dex/sections/Marker;->parse(Ljava/lang/String;)Lcom/reandroid/dex/sections/Marker;

    move-result-object v0

    return-object v0
.end method

.method public static createR8()Lcom/reandroid/dex/sections/Marker;
    .locals 1

    .line 296
    const-string v0, "~~R8{\"backend\":\"dex\",\"compilation-mode\":\"release\",\"has-checksums\":false,\"r8-mode\":\"compatibility\",\"version\":\"3.2.74\"}"

    invoke-static {v0}, Lcom/reandroid/dex/sections/Marker;->parse(Ljava/lang/String;)Lcom/reandroid/dex/sections/Marker;

    move-result-object v0

    return-object v0
.end method

.method public static hasMarkerPrefix(Ljava/lang/String;)Z
    .locals 3

    const/4 v0, 0x0

    if-eqz p0, :cond_0

    .line 302
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x3

    if-lt v1, v2, :cond_0

    .line 305
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v2, 0x7e

    if-ne v1, v2, :cond_0

    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result p0

    if-ne p0, v2, :cond_0

    return v1

    :cond_0
    return v0
.end method

.method private static internalParse(Lcom/reandroid/dex/sections/Marker$Tool;Ljava/lang/String;)Lcom/reandroid/dex/sections/Marker;
    .locals 2

    .line 310
    :try_start_0
    new-instance v0, Lcom/reandroid/dex/sections/Marker;

    new-instance v1, Lcom/reandroid/json/JSONObject;

    invoke-direct {v1, p1}, Lcom/reandroid/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, p0, v1}, Lcom/reandroid/dex/sections/Marker;-><init>(Lcom/reandroid/dex/sections/Marker$Tool;Lcom/reandroid/json/JSONObject;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static parse(Lcom/reandroid/dex/id/StringId;)Lcom/reandroid/dex/sections/Marker;
    .locals 4

    .line 264
    invoke-virtual {p0}, Lcom/reandroid/dex/id/StringId;->getString()Ljava/lang/String;

    move-result-object v0

    .line 265
    invoke-static {v0}, Lcom/reandroid/dex/sections/Marker;->hasMarkerPrefix(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_3

    .line 267
    sget-object v1, Lcom/reandroid/dex/sections/Marker;->D8_PREFIX:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 268
    sget-object v2, Lcom/reandroid/dex/sections/Marker$Tool;->D8:Lcom/reandroid/dex/sections/Marker$Tool;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/reandroid/dex/sections/Marker;->internalParse(Lcom/reandroid/dex/sections/Marker$Tool;Ljava/lang/String;)Lcom/reandroid/dex/sections/Marker;

    move-result-object v2

    goto :goto_0

    .line 269
    :cond_0
    sget-object v1, Lcom/reandroid/dex/sections/Marker;->R8_PREFIX:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 270
    sget-object v2, Lcom/reandroid/dex/sections/Marker$Tool;->R8:Lcom/reandroid/dex/sections/Marker$Tool;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/reandroid/dex/sections/Marker;->internalParse(Lcom/reandroid/dex/sections/Marker$Tool;Ljava/lang/String;)Lcom/reandroid/dex/sections/Marker;

    move-result-object v2

    goto :goto_0

    .line 271
    :cond_1
    sget-object v1, Lcom/reandroid/dex/sections/Marker;->L8_PREFIX:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 272
    sget-object v2, Lcom/reandroid/dex/sections/Marker$Tool;->L8:Lcom/reandroid/dex/sections/Marker$Tool;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/reandroid/dex/sections/Marker;->internalParse(Lcom/reandroid/dex/sections/Marker$Tool;Ljava/lang/String;)Lcom/reandroid/dex/sections/Marker;

    move-result-object v2

    :cond_2
    :goto_0
    if-eqz v2, :cond_3

    .line 275
    invoke-virtual {v2, p0}, Lcom/reandroid/dex/sections/Marker;->setStringId(Lcom/reandroid/dex/id/StringId;)V

    :cond_3
    return-object v2
.end method

.method public static parse(Ljava/lang/String;)Lcom/reandroid/dex/sections/Marker;
    .locals 2

    .line 282
    invoke-static {p0}, Lcom/reandroid/dex/sections/Marker;->hasMarkerPrefix(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 283
    sget-object v0, Lcom/reandroid/dex/sections/Marker;->D8_PREFIX:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 284
    sget-object v1, Lcom/reandroid/dex/sections/Marker$Tool;->D8:Lcom/reandroid/dex/sections/Marker$Tool;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/reandroid/dex/sections/Marker;->internalParse(Lcom/reandroid/dex/sections/Marker$Tool;Ljava/lang/String;)Lcom/reandroid/dex/sections/Marker;

    move-result-object p0

    return-object p0

    .line 286
    :cond_0
    sget-object v0, Lcom/reandroid/dex/sections/Marker;->R8_PREFIX:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 287
    sget-object v1, Lcom/reandroid/dex/sections/Marker$Tool;->R8:Lcom/reandroid/dex/sections/Marker$Tool;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/reandroid/dex/sections/Marker;->internalParse(Lcom/reandroid/dex/sections/Marker$Tool;Ljava/lang/String;)Lcom/reandroid/dex/sections/Marker;

    move-result-object p0

    return-object p0

    .line 289
    :cond_1
    sget-object v0, Lcom/reandroid/dex/sections/Marker;->L8_PREFIX:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 290
    sget-object v1, Lcom/reandroid/dex/sections/Marker$Tool;->L8:Lcom/reandroid/dex/sections/Marker$Tool;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/reandroid/dex/sections/Marker;->internalParse(Lcom/reandroid/dex/sections/Marker$Tool;Ljava/lang/String;)Lcom/reandroid/dex/sections/Marker;

    move-result-object p0

    return-object p0

    :cond_2
    const/4 p0, 0x0

    return-object p0
.end method

.method public static parse(Lcom/reandroid/dex/model/DexLayout;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/model/DexLayout;",
            ")",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/sections/Marker;",
            ">;"
        }
    .end annotation

    .line 252
    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->STRING_ID:Lcom/reandroid/dex/sections/SectionType;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/model/DexLayout;->getSection(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/Section;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/dex/sections/Marker;->parse(Lcom/reandroid/dex/sections/Section;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public static parse(Lcom/reandroid/dex/sections/Section;)Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/sections/Section<",
            "Lcom/reandroid/dex/id/StringId;",
            ">;)",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/sections/Marker;",
            ">;"
        }
    .end annotation

    if-nez p0, :cond_0

    .line 256
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0

    .line 258
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/Section;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/dex/sections/Marker;->parse(Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public static parse(Ljava/util/Iterator;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/id/StringId;",
            ">;)",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/sections/Marker;",
            ">;"
        }
    .end annotation

    .line 261
    new-instance v0, Lcom/reandroid/dex/sections/Marker$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/reandroid/dex/sections/Marker$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {p0, v0}, Lcom/reandroid/utils/collection/ComputeIterator;->of(Ljava/util/Iterator;Ljava/util/function/Function;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public buildString()Ljava/lang/String;
    .locals 3

    .line 231
    iget-object v0, p0, Lcom/reandroid/dex/sections/Marker;->jsonObject:Lcom/reandroid/json/JSONObject;

    invoke-static {}, Lcom/reandroid/utils/CompareUtil;->getComparableComparator()Ljava/util/Comparator;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/json/JSONObject;->sort(Ljava/util/Comparator;Z)V

    .line 232
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "~~"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/reandroid/dex/sections/Marker;->tool:Lcom/reandroid/dex/sections/Marker$Tool;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object p0, p0, Lcom/reandroid/dex/sections/Marker;->jsonObject:Lcom/reandroid/json/JSONObject;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 3

    .line 240
    instance-of v0, p1, Lcom/reandroid/dex/sections/Marker;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 241
    check-cast p1, Lcom/reandroid/dex/sections/Marker;

    .line 242
    iget-object v0, p0, Lcom/reandroid/dex/sections/Marker;->tool:Lcom/reandroid/dex/sections/Marker$Tool;

    iget-object v2, p1, Lcom/reandroid/dex/sections/Marker;->tool:Lcom/reandroid/dex/sections/Marker$Tool;

    if-ne v0, v2, :cond_0

    iget-object p0, p0, Lcom/reandroid/dex/sections/Marker;->jsonObject:Lcom/reandroid/json/JSONObject;

    iget-object p1, p1, Lcom/reandroid/dex/sections/Marker;->jsonObject:Lcom/reandroid/json/JSONObject;

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    return v1
.end method

.method public getBackend()Ljava/lang/String;
    .locals 1

    .line 174
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/Marker;->hasBackend()Z

    move-result v0

    if-nez v0, :cond_1

    .line 176
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/Marker;->hasMinApi()Z

    move-result p0

    if-eqz p0, :cond_0

    sget-object p0, Lcom/reandroid/dex/sections/Marker$Backend;->DEX:Lcom/reandroid/dex/sections/Marker$Backend;

    .line 177
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/Marker$Backend;->name()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/StringsUtil;->toLowercase(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    sget-object p0, Lcom/reandroid/dex/sections/Marker$Backend;->CF:Lcom/reandroid/dex/sections/Marker$Backend;

    .line 178
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/Marker$Backend;->name()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/StringsUtil;->toLowercase(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 180
    :cond_1
    iget-object p0, p0, Lcom/reandroid/dex/sections/Marker;->jsonObject:Lcom/reandroid/json/JSONObject;

    const-string v0, "backend"

    invoke-virtual {p0, v0}, Lcom/reandroid/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getCompilationMode()Ljava/lang/String;
    .locals 2

    .line 162
    iget-object p0, p0, Lcom/reandroid/dex/sections/Marker;->jsonObject:Lcom/reandroid/json/JSONObject;

    const-string v0, "compilation-mode"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getDesugaredLibraryIdentifiers()[Ljava/lang/String;
    .locals 3

    .line 132
    iget-object v0, p0, Lcom/reandroid/dex/sections/Marker;->jsonObject:Lcom/reandroid/json/JSONObject;

    const-string v1, "desugared-library-identifiers"

    invoke-virtual {v0, v1}, Lcom/reandroid/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    .line 133
    iget-object p0, p0, Lcom/reandroid/dex/sections/Marker;->jsonObject:Lcom/reandroid/json/JSONObject;

    invoke-virtual {p0, v1}, Lcom/reandroid/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lcom/reandroid/json/JSONArray;

    move-result-object p0

    .line 134
    invoke-virtual {p0}, Lcom/reandroid/json/JSONArray;->length()I

    move-result v0

    new-array v0, v0, [Ljava/lang/String;

    .line 135
    :goto_0
    invoke-virtual {p0}, Lcom/reandroid/json/JSONArray;->length()I

    move-result v1

    if-ge v2, v1, :cond_0

    .line 136
    invoke-virtual {p0, v2}, Lcom/reandroid/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object v0

    .line 140
    :cond_1
    new-array p0, v2, [Ljava/lang/String;

    return-object p0
.end method

.method public getHasChecksums()Ljava/lang/Boolean;
    .locals 2

    .line 197
    iget-object v0, p0, Lcom/reandroid/dex/sections/Marker;->jsonObject:Lcom/reandroid/json/JSONObject;

    const-string v1, "has-checksums"

    invoke-virtual {v0, v1}, Lcom/reandroid/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 198
    iget-object p0, p0, Lcom/reandroid/dex/sections/Marker;->jsonObject:Lcom/reandroid/json/JSONObject;

    invoke-virtual {p0, v1}, Lcom/reandroid/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getJsonObject()Lcom/reandroid/json/JSONObject;
    .locals 0

    .line 59
    iget-object p0, p0, Lcom/reandroid/dex/sections/Marker;->jsonObject:Lcom/reandroid/json/JSONObject;

    return-object p0
.end method

.method public getMinApi()Ljava/lang/Long;
    .locals 2

    .line 122
    iget-object p0, p0, Lcom/reandroid/dex/sections/Marker;->jsonObject:Lcom/reandroid/json/JSONObject;

    const-string v0, "min-api"

    invoke-virtual {p0, v0}, Lcom/reandroid/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    return-object p0
.end method

.method public getPgMapId()Ljava/lang/String;
    .locals 2

    .line 207
    iget-object p0, p0, Lcom/reandroid/dex/sections/Marker;->jsonObject:Lcom/reandroid/json/JSONObject;

    const-string v0, "pg-map-id"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getR8Mode()Ljava/lang/String;
    .locals 1

    .line 214
    iget-object p0, p0, Lcom/reandroid/dex/sections/Marker;->jsonObject:Lcom/reandroid/json/JSONObject;

    const-string v0, "r8-mode"

    invoke-virtual {p0, v0}, Lcom/reandroid/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getSha1()Ljava/lang/String;
    .locals 2

    .line 155
    iget-object p0, p0, Lcom/reandroid/dex/sections/Marker;->jsonObject:Lcom/reandroid/json/JSONObject;

    const-string v0, "sha-1"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getStringId()Lcom/reandroid/dex/id/StringId;
    .locals 0

    .line 69
    iget-object p0, p0, Lcom/reandroid/dex/sections/Marker;->stringId:Lcom/reandroid/dex/id/StringId;

    return-object p0
.end method

.method public getTool()Lcom/reandroid/dex/sections/Marker$Tool;
    .locals 0

    .line 92
    iget-object p0, p0, Lcom/reandroid/dex/sections/Marker;->tool:Lcom/reandroid/dex/sections/Marker$Tool;

    return-object p0
.end method

.method public getVersion()Ljava/lang/String;
    .locals 2

    .line 107
    iget-object p0, p0, Lcom/reandroid/dex/sections/Marker;->jsonObject:Lcom/reandroid/json/JSONObject;

    const-string v0, "version"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public hasBackend()Z
    .locals 1

    .line 171
    iget-object p0, p0, Lcom/reandroid/dex/sections/Marker;->jsonObject:Lcom/reandroid/json/JSONObject;

    const-string v0, "backend"

    invoke-virtual {p0, v0}, Lcom/reandroid/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public hasDesugaredLibraryIdentifiers()Z
    .locals 1

    .line 129
    iget-object p0, p0, Lcom/reandroid/dex/sections/Marker;->jsonObject:Lcom/reandroid/json/JSONObject;

    const-string v0, "desugared-library-identifiers"

    invoke-virtual {p0, v0}, Lcom/reandroid/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public hasMinApi()Z
    .locals 1

    .line 119
    iget-object p0, p0, Lcom/reandroid/dex/sections/Marker;->jsonObject:Lcom/reandroid/json/JSONObject;

    const-string v0, "min-api"

    invoke-virtual {p0, v0}, Lcom/reandroid/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public hashCode()I
    .locals 1

    .line 248
    iget-object v0, p0, Lcom/reandroid/dex/sections/Marker;->tool:Lcom/reandroid/dex/sections/Marker$Tool;

    invoke-virtual {v0}, Lcom/reandroid/dex/sections/Marker$Tool;->hashCode()I

    move-result v0

    iget-object p0, p0, Lcom/reandroid/dex/sections/Marker;->jsonObject:Lcom/reandroid/json/JSONObject;

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    mul-int/lit8 p0, p0, 0x3

    add-int/2addr v0, p0

    return v0
.end method

.method public isAndroidPlatformBuild()Ljava/lang/Boolean;
    .locals 2

    .line 221
    iget-object v0, p0, Lcom/reandroid/dex/sections/Marker;->jsonObject:Lcom/reandroid/json/JSONObject;

    const-string v1, "platform"

    invoke-virtual {v0, v1}, Lcom/reandroid/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 222
    iget-object p0, p0, Lcom/reandroid/dex/sections/Marker;->jsonObject:Lcom/reandroid/json/JSONObject;

    invoke-virtual {p0, v1}, Lcom/reandroid/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public isCfBackend()Z
    .locals 1

    .line 183
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/Marker;->getBackend()Ljava/lang/String;

    move-result-object p0

    sget-object v0, Lcom/reandroid/dex/sections/Marker$Backend;->CF:Lcom/reandroid/dex/sections/Marker$Backend;

    invoke-virtual {v0}, Lcom/reandroid/dex/sections/Marker$Backend;->name()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/utils/StringsUtil;->toLowercase(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public isD8()Z
    .locals 1

    .line 95
    iget-object p0, p0, Lcom/reandroid/dex/sections/Marker;->tool:Lcom/reandroid/dex/sections/Marker$Tool;

    sget-object v0, Lcom/reandroid/dex/sections/Marker$Tool;->D8:Lcom/reandroid/dex/sections/Marker$Tool;

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isDesugared()Z
    .locals 0

    .line 116
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/Marker;->hasMinApi()Z

    move-result p0

    return p0
.end method

.method public isDexBackend()Z
    .locals 1

    .line 186
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/Marker;->getBackend()Ljava/lang/String;

    move-result-object p0

    sget-object v0, Lcom/reandroid/dex/sections/Marker$Backend;->DEX:Lcom/reandroid/dex/sections/Marker$Backend;

    invoke-virtual {v0}, Lcom/reandroid/dex/sections/Marker$Backend;->name()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/utils/StringsUtil;->toLowercase(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public isL8()Z
    .locals 1

    .line 101
    iget-object p0, p0, Lcom/reandroid/dex/sections/Marker;->tool:Lcom/reandroid/dex/sections/Marker$Tool;

    sget-object v0, Lcom/reandroid/dex/sections/Marker$Tool;->L8:Lcom/reandroid/dex/sections/Marker$Tool;

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isR8()Z
    .locals 1

    .line 98
    iget-object p0, p0, Lcom/reandroid/dex/sections/Marker;->tool:Lcom/reandroid/dex/sections/Marker$Tool;

    sget-object v0, Lcom/reandroid/dex/sections/Marker$Tool;->R8:Lcom/reandroid/dex/sections/Marker$Tool;

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isRelocator()Z
    .locals 1

    .line 104
    iget-object p0, p0, Lcom/reandroid/dex/sections/Marker;->tool:Lcom/reandroid/dex/sections/Marker$Tool;

    sget-object v0, Lcom/reandroid/dex/sections/Marker$Tool;->Relocator:Lcom/reandroid/dex/sections/Marker$Tool;

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public removeSelf()V
    .locals 2

    .line 78
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/Marker;->getStringId()Lcom/reandroid/dex/id/StringId;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 80
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/sections/Marker;->setStringId(Lcom/reandroid/dex/id/StringId;)V

    .line 81
    invoke-virtual {v0}, Lcom/reandroid/dex/id/StringId;->removeSelf()V

    :cond_0
    return-void
.end method

.method public save()V
    .locals 1

    .line 85
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/Marker;->getStringId()Lcom/reandroid/dex/id/StringId;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 87
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/Marker;->buildString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/id/StringId;->setString(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public setAndroidPlatformBuild(Ljava/lang/Boolean;)Lcom/reandroid/dex/sections/Marker;
    .locals 2

    .line 227
    iget-object v0, p0, Lcom/reandroid/dex/sections/Marker;->jsonObject:Lcom/reandroid/json/JSONObject;

    const-string v1, "platform"

    invoke-virtual {v0, v1, p1}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    return-object p0
.end method

.method public setBackend(Lcom/reandroid/dex/sections/Marker$Backend;)Lcom/reandroid/dex/sections/Marker;
    .locals 2

    .line 192
    iget-object v0, p0, Lcom/reandroid/dex/sections/Marker;->jsonObject:Lcom/reandroid/json/JSONObject;

    .line 189
    const-string v1, "backend"

    if-nez p1, :cond_0

    .line 190
    invoke-virtual {v0, v1}, Lcom/reandroid/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    return-object p0

    .line 192
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/dex/sections/Marker$Backend;->name()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/reandroid/utils/StringsUtil;->toLowercase(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    return-object p0
.end method

.method public setCompilationMode(Ljava/lang/String;)Lcom/reandroid/dex/sections/Marker;
    .locals 2

    .line 166
    iget-object v0, p0, Lcom/reandroid/dex/sections/Marker;->jsonObject:Lcom/reandroid/json/JSONObject;

    const-string v1, "compilation-mode"

    invoke-virtual {v0, v1, p1}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    return-object p0
.end method

.method public setDesugaredLibraryIdentifiers([Ljava/lang/String;)Lcom/reandroid/dex/sections/Marker;
    .locals 5

    .line 143
    const-string v0, "desugared-library-identifiers"

    if-eqz p1, :cond_1

    array-length v1, p1

    if-eqz v1, :cond_1

    .line 147
    new-instance v1, Lcom/reandroid/json/JSONArray;

    invoke-direct {v1}, Lcom/reandroid/json/JSONArray;-><init>()V

    .line 148
    array-length v2, p1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_0

    aget-object v4, p1, v3

    .line 149
    invoke-virtual {v1, v4}, Lcom/reandroid/json/JSONArray;->put(Ljava/lang/Object;)Lcom/reandroid/json/JSONArray;

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 151
    :cond_0
    iget-object p1, p0, Lcom/reandroid/dex/sections/Marker;->jsonObject:Lcom/reandroid/json/JSONObject;

    invoke-virtual {p1, v0, v1}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    return-object p0

    .line 144
    :cond_1
    iget-object p1, p0, Lcom/reandroid/dex/sections/Marker;->jsonObject:Lcom/reandroid/json/JSONObject;

    invoke-virtual {p1, v0}, Lcom/reandroid/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    return-object p0
.end method

.method public setHasChecksums(Ljava/lang/Boolean;)Lcom/reandroid/dex/sections/Marker;
    .locals 2

    .line 203
    iget-object v0, p0, Lcom/reandroid/dex/sections/Marker;->jsonObject:Lcom/reandroid/json/JSONObject;

    const-string v1, "has-checksums"

    invoke-virtual {v0, v1, p1}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    return-object p0
.end method

.method public setJsonObject(Lcom/reandroid/json/JSONObject;)V
    .locals 0

    .line 62
    iput-object p1, p0, Lcom/reandroid/dex/sections/Marker;->jsonObject:Lcom/reandroid/json/JSONObject;

    return-void
.end method

.method public setMinApi(Ljava/lang/Long;)Lcom/reandroid/dex/sections/Marker;
    .locals 2

    .line 125
    iget-object v0, p0, Lcom/reandroid/dex/sections/Marker;->jsonObject:Lcom/reandroid/json/JSONObject;

    const-string v1, "min-api"

    invoke-virtual {v0, v1, p1}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    return-object p0
.end method

.method public setPgMapId(Ljava/lang/String;)Lcom/reandroid/dex/sections/Marker;
    .locals 2

    .line 210
    iget-object v0, p0, Lcom/reandroid/dex/sections/Marker;->jsonObject:Lcom/reandroid/json/JSONObject;

    const-string v1, "pg-map-id"

    invoke-virtual {v0, v1, p1}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    return-object p0
.end method

.method public setR8Mode(Ljava/lang/String;)Lcom/reandroid/dex/sections/Marker;
    .locals 2

    .line 217
    iget-object v0, p0, Lcom/reandroid/dex/sections/Marker;->jsonObject:Lcom/reandroid/json/JSONObject;

    const-string v1, "r8-mode"

    invoke-virtual {v0, v1, p1}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    return-object p0
.end method

.method public setSha1(Ljava/lang/String;)Lcom/reandroid/dex/sections/Marker;
    .locals 2

    .line 158
    iget-object v0, p0, Lcom/reandroid/dex/sections/Marker;->jsonObject:Lcom/reandroid/json/JSONObject;

    const-string v1, "sha-1"

    invoke-virtual {v0, v1, p1}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    return-object p0
.end method

.method public setStringId(Lcom/reandroid/dex/id/StringId;)V
    .locals 0

    .line 72
    iput-object p1, p0, Lcom/reandroid/dex/sections/Marker;->stringId:Lcom/reandroid/dex/id/StringId;

    if-eqz p1, :cond_0

    .line 74
    sget p0, Lcom/reandroid/dex/base/UsageMarker;->USAGE_MARKER:I

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/id/StringId;->addUsageType(I)V

    :cond_0
    return-void
.end method

.method public setTool(Lcom/reandroid/dex/sections/Marker$Tool;)V
    .locals 0

    .line 65
    iput-object p1, p0, Lcom/reandroid/dex/sections/Marker;->tool:Lcom/reandroid/dex/sections/Marker$Tool;

    return-void
.end method

.method public setVersion(Ljava/lang/String;)Lcom/reandroid/dex/sections/Marker;
    .locals 2

    .line 110
    iget-object v0, p0, Lcom/reandroid/dex/sections/Marker;->jsonObject:Lcom/reandroid/json/JSONObject;

    const-string v1, "version"

    invoke-virtual {v0, v1, p1}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 236
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "~~"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/reandroid/dex/sections/Marker;->tool:Lcom/reandroid/dex/sections/Marker$Tool;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object p0, p0, Lcom/reandroid/dex/sections/Marker;->jsonObject:Lcom/reandroid/json/JSONObject;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
