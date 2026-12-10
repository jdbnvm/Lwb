.class public Lcom/reandroid/dex/common/HiddenApiFlag;
.super Lcom/reandroid/dex/common/Modifier;
.source "HiddenApiFlag.java"

# interfaces
.implements Lcom/reandroid/dex/smali/SmaliFormat;


# static fields
.field public static final BLACKLIST:Lcom/reandroid/dex/common/HiddenApiFlag;

.field public static final CORE_PLATFORM_API:Lcom/reandroid/dex/common/HiddenApiFlag;

.field private static final DOMAIN_VALUES:[Lcom/reandroid/dex/common/HiddenApiFlag;

.field public static final GREYLIST:Lcom/reandroid/dex/common/HiddenApiFlag;

.field public static final GREYLIST_MAX_O:Lcom/reandroid/dex/common/HiddenApiFlag;

.field public static final GREYLIST_MAX_P:Lcom/reandroid/dex/common/HiddenApiFlag;

.field public static final GREYLIST_MAX_Q:Lcom/reandroid/dex/common/HiddenApiFlag;

.field public static final GREYLIST_MAX_R:Lcom/reandroid/dex/common/HiddenApiFlag;

.field private static final NAME_MAP:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/reandroid/dex/common/HiddenApiFlag;",
            ">;"
        }
    .end annotation
.end field

.field public static final NO_RESTRICTION:I

.field private static final RESTRICTION_VALUES:[Lcom/reandroid/dex/common/HiddenApiFlag;

.field public static final TEST_API:Lcom/reandroid/dex/common/HiddenApiFlag;

.field private static final VALUES:[Lcom/reandroid/dex/common/HiddenApiFlag;

.field public static final WHITELIST:Lcom/reandroid/dex/common/HiddenApiFlag;


# instance fields
.field private final domainFlag:Z


# direct methods
.method static constructor <clinit>()V
    .locals 13

    .line 54
    new-instance v0, Lcom/reandroid/dex/common/HiddenApiFlag;

    const-string v1, "whitelist"

    const/4 v7, 0x0

    invoke-direct {v0, v7, v1}, Lcom/reandroid/dex/common/HiddenApiFlag;-><init>(ILjava/lang/String;)V

    sput-object v0, Lcom/reandroid/dex/common/HiddenApiFlag;->WHITELIST:Lcom/reandroid/dex/common/HiddenApiFlag;

    .line 55
    new-instance v1, Lcom/reandroid/dex/common/HiddenApiFlag;

    const-string v2, "greylist"

    const/4 v3, 0x1

    invoke-direct {v1, v3, v2}, Lcom/reandroid/dex/common/HiddenApiFlag;-><init>(ILjava/lang/String;)V

    sput-object v1, Lcom/reandroid/dex/common/HiddenApiFlag;->GREYLIST:Lcom/reandroid/dex/common/HiddenApiFlag;

    .line 56
    new-instance v2, Lcom/reandroid/dex/common/HiddenApiFlag;

    const/4 v4, 0x2

    const-string v5, "blacklist"

    invoke-direct {v2, v4, v5}, Lcom/reandroid/dex/common/HiddenApiFlag;-><init>(ILjava/lang/String;)V

    sput-object v2, Lcom/reandroid/dex/common/HiddenApiFlag;->BLACKLIST:Lcom/reandroid/dex/common/HiddenApiFlag;

    move v4, v3

    .line 57
    new-instance v3, Lcom/reandroid/dex/common/HiddenApiFlag;

    const/4 v5, 0x3

    const-string v6, "greylist-max-o"

    invoke-direct {v3, v5, v6}, Lcom/reandroid/dex/common/HiddenApiFlag;-><init>(ILjava/lang/String;)V

    sput-object v3, Lcom/reandroid/dex/common/HiddenApiFlag;->GREYLIST_MAX_O:Lcom/reandroid/dex/common/HiddenApiFlag;

    move v5, v4

    .line 58
    new-instance v4, Lcom/reandroid/dex/common/HiddenApiFlag;

    const/4 v6, 0x4

    const-string v8, "greylist-max-p"

    invoke-direct {v4, v6, v8}, Lcom/reandroid/dex/common/HiddenApiFlag;-><init>(ILjava/lang/String;)V

    sput-object v4, Lcom/reandroid/dex/common/HiddenApiFlag;->GREYLIST_MAX_P:Lcom/reandroid/dex/common/HiddenApiFlag;

    move v6, v5

    .line 59
    new-instance v5, Lcom/reandroid/dex/common/HiddenApiFlag;

    const/4 v8, 0x5

    const-string v9, "greylist-max-q"

    invoke-direct {v5, v8, v9}, Lcom/reandroid/dex/common/HiddenApiFlag;-><init>(ILjava/lang/String;)V

    sput-object v5, Lcom/reandroid/dex/common/HiddenApiFlag;->GREYLIST_MAX_Q:Lcom/reandroid/dex/common/HiddenApiFlag;

    move v8, v6

    .line 60
    new-instance v6, Lcom/reandroid/dex/common/HiddenApiFlag;

    const/4 v9, 0x6

    const-string v10, "greylist-max-r"

    invoke-direct {v6, v9, v10}, Lcom/reandroid/dex/common/HiddenApiFlag;-><init>(ILjava/lang/String;)V

    sput-object v6, Lcom/reandroid/dex/common/HiddenApiFlag;->GREYLIST_MAX_R:Lcom/reandroid/dex/common/HiddenApiFlag;

    .line 62
    new-instance v9, Lcom/reandroid/dex/common/HiddenApiFlag;

    const/16 v10, 0x8

    const-string v11, "core-platform-api"

    invoke-direct {v9, v10, v11, v8}, Lcom/reandroid/dex/common/HiddenApiFlag;-><init>(ILjava/lang/String;Z)V

    sput-object v9, Lcom/reandroid/dex/common/HiddenApiFlag;->CORE_PLATFORM_API:Lcom/reandroid/dex/common/HiddenApiFlag;

    .line 63
    new-instance v10, Lcom/reandroid/dex/common/HiddenApiFlag;

    const/16 v11, 0x10

    const-string v12, "test-api"

    invoke-direct {v10, v11, v12, v8}, Lcom/reandroid/dex/common/HiddenApiFlag;-><init>(ILjava/lang/String;Z)V

    sput-object v10, Lcom/reandroid/dex/common/HiddenApiFlag;->TEST_API:Lcom/reandroid/dex/common/HiddenApiFlag;

    const/4 v8, 0x7

    .line 65
    invoke-static {v8}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v8

    sput v8, Lcom/reandroid/dex/common/HiddenApiFlag;->NO_RESTRICTION:I

    .line 67
    filled-new-array/range {v0 .. v6}, [Lcom/reandroid/dex/common/HiddenApiFlag;

    move-result-object v0

    sput-object v0, Lcom/reandroid/dex/common/HiddenApiFlag;->RESTRICTION_VALUES:[Lcom/reandroid/dex/common/HiddenApiFlag;

    .line 76
    filled-new-array {v9, v10}, [Lcom/reandroid/dex/common/HiddenApiFlag;

    move-result-object v1

    sput-object v1, Lcom/reandroid/dex/common/HiddenApiFlag;->DOMAIN_VALUES:[Lcom/reandroid/dex/common/HiddenApiFlag;

    .line 80
    array-length v2, v0

    array-length v1, v1

    add-int/2addr v2, v1

    new-array v1, v2, [Lcom/reandroid/dex/common/HiddenApiFlag;

    sput-object v1, Lcom/reandroid/dex/common/HiddenApiFlag;->VALUES:[Lcom/reandroid/dex/common/HiddenApiFlag;

    .line 82
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 84
    array-length v2, v0

    move v3, v7

    move v4, v3

    :goto_0
    if-ge v3, v2, :cond_0

    aget-object v5, v0, v3

    .line 85
    sget-object v6, Lcom/reandroid/dex/common/HiddenApiFlag;->VALUES:[Lcom/reandroid/dex/common/HiddenApiFlag;

    add-int/lit8 v8, v4, 0x1

    aput-object v5, v6, v4

    .line 86
    invoke-virtual {v5}, Lcom/reandroid/dex/common/HiddenApiFlag;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v3, v3, 0x1

    move v4, v8

    goto :goto_0

    .line 88
    :cond_0
    sget-object v0, Lcom/reandroid/dex/common/HiddenApiFlag;->DOMAIN_VALUES:[Lcom/reandroid/dex/common/HiddenApiFlag;

    array-length v2, v0

    :goto_1
    if-ge v7, v2, :cond_1

    aget-object v3, v0, v7

    .line 89
    sget-object v5, Lcom/reandroid/dex/common/HiddenApiFlag;->VALUES:[Lcom/reandroid/dex/common/HiddenApiFlag;

    add-int/lit8 v6, v4, 0x1

    aput-object v3, v5, v4

    .line 90
    invoke-virtual {v3}, Lcom/reandroid/dex/common/HiddenApiFlag;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v7, v7, 0x1

    move v4, v6

    goto :goto_1

    .line 92
    :cond_1
    sput-object v1, Lcom/reandroid/dex/common/HiddenApiFlag;->NAME_MAP:Ljava/util/Map;

    return-void
.end method

.method private constructor <init>(ILjava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 102
    invoke-direct {p0, p1, p2, v0}, Lcom/reandroid/dex/common/HiddenApiFlag;-><init>(ILjava/lang/String;Z)V

    return-void
.end method

.method private constructor <init>(ILjava/lang/String;Z)V
    .locals 0

    .line 98
    invoke-direct {p0, p1, p2}, Lcom/reandroid/dex/common/Modifier;-><init>(ILjava/lang/String;)V

    .line 99
    iput-boolean p3, p0, Lcom/reandroid/dex/common/HiddenApiFlag;->domainFlag:Z

    return-void
.end method

.method public static combineHiddenApiFlag(Ljava/util/Iterator;)I
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator<",
            "+",
            "Lcom/reandroid/dex/common/Modifier;",
            ">;)I"
        }
    .end annotation

    .line 202
    sget v0, Lcom/reandroid/dex/common/HiddenApiFlag;->NO_RESTRICTION:I

    .line 203
    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 204
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/common/Modifier;

    .line 205
    instance-of v2, v1, Lcom/reandroid/dex/common/AccessFlag;

    if-eqz v2, :cond_0

    .line 206
    invoke-virtual {v1}, Lcom/reandroid/dex/common/Modifier;->getValue()I

    move-result v1

    .line 207
    sget v2, Lcom/reandroid/dex/common/HiddenApiFlag;->NO_RESTRICTION:I

    if-ne v0, v2, :cond_1

    move v0, v1

    goto :goto_0

    :cond_1
    or-int/2addr v0, v1

    goto :goto_0

    :cond_2
    return v0
.end method

.method public static combineHiddenApiFlag([Lcom/reandroid/dex/common/HiddenApiFlag;)I
    .locals 5

    .line 187
    sget v0, Lcom/reandroid/dex/common/HiddenApiFlag;->NO_RESTRICTION:I

    if-eqz p0, :cond_1

    .line 189
    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, p0, v2

    .line 190
    invoke-virtual {v3}, Lcom/reandroid/dex/common/HiddenApiFlag;->getValue()I

    move-result v3

    .line 191
    sget v4, Lcom/reandroid/dex/common/HiddenApiFlag;->NO_RESTRICTION:I

    if-ne v0, v4, :cond_0

    move v0, v3

    goto :goto_1

    :cond_0
    or-int/2addr v0, v3

    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method public static domainOf(I)Lcom/reandroid/dex/common/HiddenApiFlag;
    .locals 5

    .line 146
    sget-object v0, Lcom/reandroid/dex/common/HiddenApiFlag;->DOMAIN_VALUES:[Lcom/reandroid/dex/common/HiddenApiFlag;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 147
    invoke-virtual {v3, p0}, Lcom/reandroid/dex/common/HiddenApiFlag;->isSet(I)Z

    move-result v4

    if-eqz v4, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public static getValues()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/common/HiddenApiFlag;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 132
    invoke-static {v0}, Lcom/reandroid/dex/common/HiddenApiFlag;->getValues(Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object v0

    return-object v0
.end method

.method public static getValues(Ljava/util/function/Predicate;)Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "Lcom/reandroid/dex/common/HiddenApiFlag;",
            ">;)",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/common/HiddenApiFlag;",
            ">;"
        }
    .end annotation

    .line 135
    new-instance v0, Lcom/reandroid/utils/collection/ArrayIterator;

    sget-object v1, Lcom/reandroid/dex/common/HiddenApiFlag;->VALUES:[Lcom/reandroid/dex/common/HiddenApiFlag;

    invoke-direct {v0, v1, p0}, Lcom/reandroid/utils/collection/ArrayIterator;-><init>([Ljava/lang/Object;Ljava/util/function/Predicate;)V

    return-object v0
.end method

.method static synthetic lambda$valuesOf$0(ILcom/reandroid/dex/common/HiddenApiFlag;)Z
    .locals 0

    .line 129
    invoke-virtual {p1, p0}, Lcom/reandroid/dex/common/HiddenApiFlag;->isSet(I)Z

    move-result p0

    return p0
.end method

.method public static parse(Lcom/reandroid/dex/smali/SmaliReader;)[Lcom/reandroid/dex/common/HiddenApiFlag;
    .locals 3

    const/4 v0, 0x0

    move-object v1, v0

    .line 160
    :goto_0
    invoke-static {p0}, Lcom/reandroid/dex/common/HiddenApiFlag;->parseNext(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/common/HiddenApiFlag;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 161
    invoke-static {v1, v2}, Lcom/reandroid/utils/ObjectsStore;->add(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    goto :goto_0

    :cond_0
    if-nez v1, :cond_1

    return-object v0

    .line 166
    :cond_1
    invoke-static {v1}, Lcom/reandroid/utils/ObjectsStore;->size(Ljava/lang/Object;)I

    move-result v0

    .line 167
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespaces()Z

    .line 168
    new-array p0, v0, [Lcom/reandroid/dex/common/HiddenApiFlag;

    .line 169
    invoke-static {v1, p0}, Lcom/reandroid/utils/ObjectsStore;->collect(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-object p0
.end method

.method private static parseNext(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/common/HiddenApiFlag;
    .locals 3

    .line 173
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespaces()Z

    const/16 v0, 0x20

    .line 174
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/SmaliReader;->indexOf(C)I

    move-result v0

    if-gez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 178
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->position()I

    move-result v1

    .line 179
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->position()I

    move-result v2

    sub-int/2addr v0, v2

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/SmaliReader;->readString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/dex/common/HiddenApiFlag;->valueOf(Ljava/lang/String;)Lcom/reandroid/dex/common/HiddenApiFlag;

    move-result-object v0

    if-nez v0, :cond_1

    .line 181
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/smali/SmaliReader;->position(I)V

    :cond_1
    return-object v0
.end method

.method public static parseValues(Lcom/reandroid/dex/smali/SmaliReader;)I
    .locals 0

    .line 155
    invoke-static {p0}, Lcom/reandroid/dex/common/HiddenApiFlag;->parse(Lcom/reandroid/dex/smali/SmaliReader;)[Lcom/reandroid/dex/common/HiddenApiFlag;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/dex/common/HiddenApiFlag;->combineHiddenApiFlag([Lcom/reandroid/dex/common/HiddenApiFlag;)I

    move-result p0

    return p0
.end method

.method public static restrictionOf(I)Lcom/reandroid/dex/common/HiddenApiFlag;
    .locals 5

    .line 138
    sget-object v0, Lcom/reandroid/dex/common/HiddenApiFlag;->RESTRICTION_VALUES:[Lcom/reandroid/dex/common/HiddenApiFlag;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 139
    invoke-virtual {v3, p0}, Lcom/reandroid/dex/common/HiddenApiFlag;->isSet(I)Z

    move-result v4

    if-eqz v4, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/reandroid/dex/common/HiddenApiFlag;
    .locals 1

    .line 119
    sget-object v0, Lcom/reandroid/dex/common/HiddenApiFlag;->NAME_MAP:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/common/HiddenApiFlag;

    return-object p0
.end method

.method public static valuesOf(I)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/common/HiddenApiFlag;",
            ">;"
        }
    .end annotation

    .line 123
    sget v0, Lcom/reandroid/dex/common/HiddenApiFlag;->NO_RESTRICTION:I

    if-ne p0, v0, :cond_0

    .line 124
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0

    :cond_0
    if-ltz p0, :cond_1

    if-ge p0, v0, :cond_1

    .line 127
    sget-object v0, Lcom/reandroid/dex/common/HiddenApiFlag;->RESTRICTION_VALUES:[Lcom/reandroid/dex/common/HiddenApiFlag;

    aget-object p0, v0, p0

    invoke-static {p0}, Lcom/reandroid/utils/collection/SingleIterator;->of(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0

    .line 129
    :cond_1
    new-instance v0, Lcom/reandroid/dex/common/HiddenApiFlag$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/reandroid/dex/common/HiddenApiFlag$$ExternalSyntheticLambda0;-><init>(I)V

    invoke-static {v0}, Lcom/reandroid/dex/common/HiddenApiFlag;->getValues(Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public isDomainFlag()Z
    .locals 0

    .line 115
    iget-boolean p0, p0, Lcom/reandroid/dex/common/HiddenApiFlag;->domainFlag:Z

    return p0
.end method

.method public isSet(I)Z
    .locals 3

    .line 107
    invoke-virtual {p0}, Lcom/reandroid/dex/common/HiddenApiFlag;->getValue()I

    move-result v0

    .line 108
    iget-boolean p0, p0, Lcom/reandroid/dex/common/HiddenApiFlag;->domainFlag:Z

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz p0, :cond_1

    and-int/2addr p1, v0

    if-ne p1, v0, :cond_0

    return v1

    :cond_0
    return v2

    .line 111
    :cond_1
    sget p0, Lcom/reandroid/dex/common/HiddenApiFlag;->NO_RESTRICTION:I

    and-int/2addr p1, p0

    if-ne p1, v0, :cond_2

    return v1

    :cond_2
    return v2
.end method
