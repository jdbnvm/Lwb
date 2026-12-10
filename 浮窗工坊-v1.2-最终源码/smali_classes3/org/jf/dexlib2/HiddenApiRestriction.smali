.class public final enum Lorg/jf/dexlib2/HiddenApiRestriction;
.super Ljava/lang/Enum;
.source "HiddenApiRestriction.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/jf/dexlib2/HiddenApiRestriction;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lorg/jf/dexlib2/HiddenApiRestriction;

.field public static final enum BLACKLIST:Lorg/jf/dexlib2/HiddenApiRestriction;

.field public static final enum CORE_PLATFORM_API:Lorg/jf/dexlib2/HiddenApiRestriction;

.field public static final enum GREYLIST:Lorg/jf/dexlib2/HiddenApiRestriction;

.field public static final enum GREYLIST_MAX_O:Lorg/jf/dexlib2/HiddenApiRestriction;

.field public static final enum GREYLIST_MAX_P:Lorg/jf/dexlib2/HiddenApiRestriction;

.field public static final enum GREYLIST_MAX_Q:Lorg/jf/dexlib2/HiddenApiRestriction;

.field public static final enum GREYLIST_MAX_R:Lorg/jf/dexlib2/HiddenApiRestriction;

.field private static final HIDDENAPI_FLAG_MASK:I = 0x7

.field public static final enum TEST_API:Lorg/jf/dexlib2/HiddenApiRestriction;

.field public static final enum WHITELIST:Lorg/jf/dexlib2/HiddenApiRestriction;

.field private static final domainSpecificApiFlags:[Lorg/jf/dexlib2/HiddenApiRestriction;

.field private static final hiddenApiFlags:[Lorg/jf/dexlib2/HiddenApiRestriction;

.field private static final hiddenApiRestrictionsByName:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/jf/dexlib2/HiddenApiRestriction;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final isDomainSpecificApiFlag:Z

.field private final name:Ljava/lang/String;

.field private final value:I


# direct methods
.method static constructor <clinit>()V
    .locals 14

    .line 42
    new-instance v0, Lorg/jf/dexlib2/HiddenApiRestriction;

    const-string v4, "whitelist"

    const/4 v5, 0x0

    const-string v1, "WHITELIST"

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-direct/range {v0 .. v5}, Lorg/jf/dexlib2/HiddenApiRestriction;-><init>(Ljava/lang/String;IILjava/lang/String;Z)V

    sput-object v0, Lorg/jf/dexlib2/HiddenApiRestriction;->WHITELIST:Lorg/jf/dexlib2/HiddenApiRestriction;

    .line 43
    new-instance v1, Lorg/jf/dexlib2/HiddenApiRestriction;

    const-string v5, "greylist"

    const/4 v6, 0x0

    const-string v2, "GREYLIST"

    const/4 v3, 0x1

    const/4 v4, 0x1

    invoke-direct/range {v1 .. v6}, Lorg/jf/dexlib2/HiddenApiRestriction;-><init>(Ljava/lang/String;IILjava/lang/String;Z)V

    sput-object v1, Lorg/jf/dexlib2/HiddenApiRestriction;->GREYLIST:Lorg/jf/dexlib2/HiddenApiRestriction;

    .line 44
    new-instance v2, Lorg/jf/dexlib2/HiddenApiRestriction;

    const-string v6, "blacklist"

    const/4 v7, 0x0

    const-string v3, "BLACKLIST"

    const/4 v4, 0x2

    const/4 v5, 0x2

    invoke-direct/range {v2 .. v7}, Lorg/jf/dexlib2/HiddenApiRestriction;-><init>(Ljava/lang/String;IILjava/lang/String;Z)V

    sput-object v2, Lorg/jf/dexlib2/HiddenApiRestriction;->BLACKLIST:Lorg/jf/dexlib2/HiddenApiRestriction;

    .line 45
    new-instance v3, Lorg/jf/dexlib2/HiddenApiRestriction;

    const-string v7, "greylist-max-o"

    const/4 v8, 0x0

    const-string v4, "GREYLIST_MAX_O"

    const/4 v5, 0x3

    const/4 v6, 0x3

    invoke-direct/range {v3 .. v8}, Lorg/jf/dexlib2/HiddenApiRestriction;-><init>(Ljava/lang/String;IILjava/lang/String;Z)V

    sput-object v3, Lorg/jf/dexlib2/HiddenApiRestriction;->GREYLIST_MAX_O:Lorg/jf/dexlib2/HiddenApiRestriction;

    .line 46
    new-instance v4, Lorg/jf/dexlib2/HiddenApiRestriction;

    const-string v8, "greylist-max-p"

    const/4 v9, 0x0

    const-string v5, "GREYLIST_MAX_P"

    const/4 v6, 0x4

    const/4 v7, 0x4

    invoke-direct/range {v4 .. v9}, Lorg/jf/dexlib2/HiddenApiRestriction;-><init>(Ljava/lang/String;IILjava/lang/String;Z)V

    sput-object v4, Lorg/jf/dexlib2/HiddenApiRestriction;->GREYLIST_MAX_P:Lorg/jf/dexlib2/HiddenApiRestriction;

    .line 47
    new-instance v5, Lorg/jf/dexlib2/HiddenApiRestriction;

    const-string v9, "greylist-max-q"

    const/4 v10, 0x0

    const-string v6, "GREYLIST_MAX_Q"

    const/4 v7, 0x5

    const/4 v8, 0x5

    invoke-direct/range {v5 .. v10}, Lorg/jf/dexlib2/HiddenApiRestriction;-><init>(Ljava/lang/String;IILjava/lang/String;Z)V

    sput-object v5, Lorg/jf/dexlib2/HiddenApiRestriction;->GREYLIST_MAX_Q:Lorg/jf/dexlib2/HiddenApiRestriction;

    .line 48
    new-instance v6, Lorg/jf/dexlib2/HiddenApiRestriction;

    const-string v10, "greylist-max-r"

    const/4 v11, 0x0

    const-string v7, "GREYLIST_MAX_R"

    const/4 v8, 0x6

    const/4 v9, 0x6

    invoke-direct/range {v6 .. v11}, Lorg/jf/dexlib2/HiddenApiRestriction;-><init>(Ljava/lang/String;IILjava/lang/String;Z)V

    sput-object v6, Lorg/jf/dexlib2/HiddenApiRestriction;->GREYLIST_MAX_R:Lorg/jf/dexlib2/HiddenApiRestriction;

    .line 49
    new-instance v7, Lorg/jf/dexlib2/HiddenApiRestriction;

    const-string v11, "core-platform-api"

    const/4 v12, 0x1

    const-string v8, "CORE_PLATFORM_API"

    const/4 v9, 0x7

    const/16 v10, 0x8

    invoke-direct/range {v7 .. v12}, Lorg/jf/dexlib2/HiddenApiRestriction;-><init>(Ljava/lang/String;IILjava/lang/String;Z)V

    sput-object v7, Lorg/jf/dexlib2/HiddenApiRestriction;->CORE_PLATFORM_API:Lorg/jf/dexlib2/HiddenApiRestriction;

    .line 50
    new-instance v8, Lorg/jf/dexlib2/HiddenApiRestriction;

    const-string v12, "test-api"

    const/4 v13, 0x1

    const-string v9, "TEST_API"

    const/16 v11, 0x10

    invoke-direct/range {v8 .. v13}, Lorg/jf/dexlib2/HiddenApiRestriction;-><init>(Ljava/lang/String;IILjava/lang/String;Z)V

    sput-object v8, Lorg/jf/dexlib2/HiddenApiRestriction;->TEST_API:Lorg/jf/dexlib2/HiddenApiRestriction;

    .line 41
    filled-new-array/range {v0 .. v8}, [Lorg/jf/dexlib2/HiddenApiRestriction;

    move-result-object v9

    sput-object v9, Lorg/jf/dexlib2/HiddenApiRestriction;->$VALUES:[Lorg/jf/dexlib2/HiddenApiRestriction;

    .line 52
    filled-new-array/range {v0 .. v6}, [Lorg/jf/dexlib2/HiddenApiRestriction;

    move-result-object v0

    sput-object v0, Lorg/jf/dexlib2/HiddenApiRestriction;->hiddenApiFlags:[Lorg/jf/dexlib2/HiddenApiRestriction;

    .line 62
    filled-new-array {v7, v8}, [Lorg/jf/dexlib2/HiddenApiRestriction;

    move-result-object v0

    sput-object v0, Lorg/jf/dexlib2/HiddenApiRestriction;->domainSpecificApiFlags:[Lorg/jf/dexlib2/HiddenApiRestriction;

    .line 70
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lorg/jf/dexlib2/HiddenApiRestriction;->hiddenApiRestrictionsByName:Ljava/util/Map;

    .line 71
    invoke-static {}, Lorg/jf/dexlib2/HiddenApiRestriction;->values()[Lorg/jf/dexlib2/HiddenApiRestriction;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    .line 72
    sget-object v4, Lorg/jf/dexlib2/HiddenApiRestriction;->hiddenApiRestrictionsByName:Ljava/util/Map;

    invoke-virtual {v3}, Lorg/jf/dexlib2/HiddenApiRestriction;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4, v5, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IILjava/lang/String;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            "Z)V"
        }
    .end annotation

    .line 82
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 83
    iput p3, p0, Lorg/jf/dexlib2/HiddenApiRestriction;->value:I

    .line 84
    iput-object p4, p0, Lorg/jf/dexlib2/HiddenApiRestriction;->name:Ljava/lang/String;

    .line 85
    iput-boolean p5, p0, Lorg/jf/dexlib2/HiddenApiRestriction;->isDomainSpecificApiFlag:Z

    return-void
.end method

.method public static combineFlags(Ljava/lang/Iterable;)I
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable<",
            "Lorg/jf/dexlib2/HiddenApiRestriction;",
            ">;)I"
        }
    .end annotation

    .line 139
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jf/dexlib2/HiddenApiRestriction;

    .line 140
    iget-boolean v3, v2, Lorg/jf/dexlib2/HiddenApiRestriction;->isDomainSpecificApiFlag:Z

    if-eqz v3, :cond_0

    .line 141
    iget v2, v2, Lorg/jf/dexlib2/HiddenApiRestriction;->value:I

    add-int/2addr v0, v2

    goto :goto_0

    :cond_0
    if-nez v1, :cond_1

    .line 148
    iget v1, v2, Lorg/jf/dexlib2/HiddenApiRestriction;->value:I

    add-int/2addr v0, v1

    const/4 v1, 0x1

    goto :goto_0

    .line 144
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Cannot combine multiple flags for hidden api restrictions"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    return v0
.end method

.method public static forName(Ljava/lang/String;)Lorg/jf/dexlib2/HiddenApiRestriction;
    .locals 1

    .line 156
    sget-object v0, Lorg/jf/dexlib2/HiddenApiRestriction;->hiddenApiRestrictionsByName:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/jf/dexlib2/HiddenApiRestriction;

    return-object p0
.end method

.method public static formatHiddenRestrictions(I)Ljava/lang/String;
    .locals 2

    .line 127
    new-instance v0, Ljava/util/StringJoiner;

    const-string v1, "|"

    invoke-direct {v0, v1}, Ljava/util/StringJoiner;-><init>(Ljava/lang/CharSequence;)V

    .line 128
    invoke-static {p0}, Lorg/jf/dexlib2/HiddenApiRestriction;->getAllFlags(I)Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jf/dexlib2/HiddenApiRestriction;

    .line 129
    invoke-virtual {v1}, Lorg/jf/dexlib2/HiddenApiRestriction;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    goto :goto_0

    .line 131
    :cond_0
    invoke-virtual {v0}, Ljava/util/StringJoiner;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getAllFlags(I)Ljava/util/Set;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/Set<",
            "Lorg/jf/dexlib2/HiddenApiRestriction;",
            ">;"
        }
    .end annotation

    .line 109
    sget-object v0, Lorg/jf/dexlib2/HiddenApiRestriction;->hiddenApiFlags:[Lorg/jf/dexlib2/HiddenApiRestriction;

    and-int/lit8 v1, p0, 0x7

    aget-object v0, v0, v1

    and-int/lit8 v1, p0, -0x8

    if-nez v1, :cond_0

    .line 113
    filled-new-array {v0}, [Lorg/jf/dexlib2/HiddenApiRestriction;

    move-result-object p0

    invoke-static {p0}, Lorg/jf/util/collection/ArraySet;->of([Ljava/lang/Object;)Lorg/jf/util/collection/ArraySet;

    move-result-object p0

    return-object p0

    .line 116
    :cond_0
    new-instance v1, Lorg/jf/util/collection/ArraySet;

    invoke-direct {v1}, Lorg/jf/util/collection/ArraySet;-><init>()V

    .line 117
    invoke-virtual {v1, v0}, Lorg/jf/util/collection/ArraySet;->add(Ljava/lang/Object;)Z

    .line 118
    sget-object v0, Lorg/jf/dexlib2/HiddenApiRestriction;->domainSpecificApiFlags:[Lorg/jf/dexlib2/HiddenApiRestriction;

    array-length v2, v0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_2

    aget-object v4, v0, v3

    .line 119
    invoke-virtual {v4, p0}, Lorg/jf/dexlib2/HiddenApiRestriction;->isSet(I)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 120
    invoke-virtual {v1, v4}, Lorg/jf/util/collection/ArraySet;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    return-object v1
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/jf/dexlib2/HiddenApiRestriction;
    .locals 1

    .line 41
    const-class v0, Lorg/jf/dexlib2/HiddenApiRestriction;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/jf/dexlib2/HiddenApiRestriction;

    return-object p0
.end method

.method public static values()[Lorg/jf/dexlib2/HiddenApiRestriction;
    .locals 1

    .line 41
    sget-object v0, Lorg/jf/dexlib2/HiddenApiRestriction;->$VALUES:[Lorg/jf/dexlib2/HiddenApiRestriction;

    invoke-virtual {v0}, [Lorg/jf/dexlib2/HiddenApiRestriction;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/jf/dexlib2/HiddenApiRestriction;

    return-object v0
.end method


# virtual methods
.method public getValue()I
    .locals 0

    .line 93
    iget p0, p0, Lorg/jf/dexlib2/HiddenApiRestriction;->value:I

    return p0
.end method

.method public isDomainSpecificApiFlag()Z
    .locals 0

    .line 105
    iget-boolean p0, p0, Lorg/jf/dexlib2/HiddenApiRestriction;->isDomainSpecificApiFlag:Z

    return p0
.end method

.method public isSet(I)Z
    .locals 3

    .line 97
    iget-boolean v0, p0, Lorg/jf/dexlib2/HiddenApiRestriction;->isDomainSpecificApiFlag:Z

    .line 100
    iget p0, p0, Lorg/jf/dexlib2/HiddenApiRestriction;->value:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    and-int/2addr p1, p0

    if-eqz p1, :cond_0

    return v1

    :cond_0
    return v2

    :cond_1
    and-int/lit8 p1, p1, 0x7

    if-ne p1, p0, :cond_2

    return v1

    :cond_2
    return v2
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 89
    iget-object p0, p0, Lorg/jf/dexlib2/HiddenApiRestriction;->name:Ljava/lang/String;

    return-object p0
.end method
