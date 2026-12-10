.class public Lcom/reandroid/arsc/chunk/PolicyFlag;
.super Ljava/lang/Object;
.source "PolicyFlag.java"


# static fields
.field public static final ACTOR_SIGNATURE:Lcom/reandroid/arsc/chunk/PolicyFlag;

.field public static final ATTR_type:Ljava/lang/String;

.field public static final CONFIG_SIGNATURE:Lcom/reandroid/arsc/chunk/PolicyFlag;

.field public static final ODM_PARTITION:Lcom/reandroid/arsc/chunk/PolicyFlag;

.field public static final OEM_PARTITION:Lcom/reandroid/arsc/chunk/PolicyFlag;

.field public static final PRODUCT_PARTITION:Lcom/reandroid/arsc/chunk/PolicyFlag;

.field public static final PUBLIC:Lcom/reandroid/arsc/chunk/PolicyFlag;

.field public static final SIGNATURE:Lcom/reandroid/arsc/chunk/PolicyFlag;

.field public static final SYSTEM_PARTITION:Lcom/reandroid/arsc/chunk/PolicyFlag;

.field private static final VALUES:[Lcom/reandroid/arsc/chunk/PolicyFlag;

.field public static final VENDOR_PARTITION:Lcom/reandroid/arsc/chunk/PolicyFlag;

.field private static final nameMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/reandroid/arsc/chunk/PolicyFlag;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final flag:I

.field private final name:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 11

    .line 47
    const-string v0, "type"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/chunk/PolicyFlag;->ATTR_type:Ljava/lang/String;

    .line 49
    new-instance v1, Lcom/reandroid/arsc/chunk/PolicyFlag;

    const/4 v0, 0x1

    const-string v2, "public"

    invoke-direct {v1, v0, v2}, Lcom/reandroid/arsc/chunk/PolicyFlag;-><init>(ILjava/lang/String;)V

    sput-object v1, Lcom/reandroid/arsc/chunk/PolicyFlag;->PUBLIC:Lcom/reandroid/arsc/chunk/PolicyFlag;

    .line 50
    new-instance v2, Lcom/reandroid/arsc/chunk/PolicyFlag;

    const/4 v0, 0x2

    const-string v3, "system"

    invoke-direct {v2, v0, v3}, Lcom/reandroid/arsc/chunk/PolicyFlag;-><init>(ILjava/lang/String;)V

    sput-object v2, Lcom/reandroid/arsc/chunk/PolicyFlag;->SYSTEM_PARTITION:Lcom/reandroid/arsc/chunk/PolicyFlag;

    .line 51
    new-instance v3, Lcom/reandroid/arsc/chunk/PolicyFlag;

    const/4 v0, 0x4

    const-string v4, "vendor"

    invoke-direct {v3, v0, v4}, Lcom/reandroid/arsc/chunk/PolicyFlag;-><init>(ILjava/lang/String;)V

    sput-object v3, Lcom/reandroid/arsc/chunk/PolicyFlag;->VENDOR_PARTITION:Lcom/reandroid/arsc/chunk/PolicyFlag;

    .line 52
    new-instance v4, Lcom/reandroid/arsc/chunk/PolicyFlag;

    const/16 v0, 0x8

    const-string v5, "product"

    invoke-direct {v4, v0, v5}, Lcom/reandroid/arsc/chunk/PolicyFlag;-><init>(ILjava/lang/String;)V

    sput-object v4, Lcom/reandroid/arsc/chunk/PolicyFlag;->PRODUCT_PARTITION:Lcom/reandroid/arsc/chunk/PolicyFlag;

    .line 53
    new-instance v5, Lcom/reandroid/arsc/chunk/PolicyFlag;

    const/16 v0, 0x10

    const-string v6, "signature"

    invoke-direct {v5, v0, v6}, Lcom/reandroid/arsc/chunk/PolicyFlag;-><init>(ILjava/lang/String;)V

    sput-object v5, Lcom/reandroid/arsc/chunk/PolicyFlag;->SIGNATURE:Lcom/reandroid/arsc/chunk/PolicyFlag;

    .line 54
    new-instance v6, Lcom/reandroid/arsc/chunk/PolicyFlag;

    const/16 v0, 0x20

    const-string v7, "odm"

    invoke-direct {v6, v0, v7}, Lcom/reandroid/arsc/chunk/PolicyFlag;-><init>(ILjava/lang/String;)V

    sput-object v6, Lcom/reandroid/arsc/chunk/PolicyFlag;->ODM_PARTITION:Lcom/reandroid/arsc/chunk/PolicyFlag;

    .line 55
    new-instance v7, Lcom/reandroid/arsc/chunk/PolicyFlag;

    const/16 v0, 0x40

    const-string v8, "oem"

    invoke-direct {v7, v0, v8}, Lcom/reandroid/arsc/chunk/PolicyFlag;-><init>(ILjava/lang/String;)V

    sput-object v7, Lcom/reandroid/arsc/chunk/PolicyFlag;->OEM_PARTITION:Lcom/reandroid/arsc/chunk/PolicyFlag;

    .line 56
    new-instance v8, Lcom/reandroid/arsc/chunk/PolicyFlag;

    const/16 v0, 0x80

    const-string v9, "actor"

    invoke-direct {v8, v0, v9}, Lcom/reandroid/arsc/chunk/PolicyFlag;-><init>(ILjava/lang/String;)V

    sput-object v8, Lcom/reandroid/arsc/chunk/PolicyFlag;->ACTOR_SIGNATURE:Lcom/reandroid/arsc/chunk/PolicyFlag;

    .line 57
    new-instance v9, Lcom/reandroid/arsc/chunk/PolicyFlag;

    const/16 v0, 0x100

    const-string v10, "config"

    invoke-direct {v9, v0, v10}, Lcom/reandroid/arsc/chunk/PolicyFlag;-><init>(ILjava/lang/String;)V

    sput-object v9, Lcom/reandroid/arsc/chunk/PolicyFlag;->CONFIG_SIGNATURE:Lcom/reandroid/arsc/chunk/PolicyFlag;

    .line 59
    filled-new-array/range {v1 .. v9}, [Lcom/reandroid/arsc/chunk/PolicyFlag;

    move-result-object v0

    .line 70
    sput-object v0, Lcom/reandroid/arsc/chunk/PolicyFlag;->VALUES:[Lcom/reandroid/arsc/chunk/PolicyFlag;

    .line 71
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 72
    sput-object v1, Lcom/reandroid/arsc/chunk/PolicyFlag;->nameMap:Ljava/util/Map;

    const/4 v2, 0x0

    :goto_0
    const/16 v3, 0x9

    if-ge v2, v3, :cond_0

    .line 73
    aget-object v3, v0, v2

    .line 74
    invoke-virtual {v3}, Lcom/reandroid/arsc/chunk/PolicyFlag;->name()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private constructor <init>(ILjava/lang/String;)V
    .locals 0

    .line 81
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 82
    iput p1, p0, Lcom/reandroid/arsc/chunk/PolicyFlag;->flag:I

    .line 83
    iput-object p2, p0, Lcom/reandroid/arsc/chunk/PolicyFlag;->name:Ljava/lang/String;

    return-void
.end method

.method public static contains([Lcom/reandroid/arsc/chunk/PolicyFlag;Lcom/reandroid/arsc/chunk/PolicyFlag;)Z
    .locals 5

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p0, :cond_3

    .line 144
    array-length v2, p0

    if-eqz v2, :cond_3

    if-nez p1, :cond_0

    return v1

    .line 150
    :cond_0
    array-length v2, p0

    move v3, v1

    :goto_0
    if-ge v3, v2, :cond_2

    aget-object v4, p0, v3

    .line 151
    invoke-virtual {p1, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    return v0

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    return v1

    :cond_3
    if-nez p1, :cond_4

    return v0

    :cond_4
    return v1
.end method

.method public static nameOf(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/PolicyFlag;
    .locals 1

    .line 255
    sget-object v0, Lcom/reandroid/arsc/chunk/PolicyFlag;->nameMap:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/chunk/PolicyFlag;

    return-object p0
.end method

.method public static parse(Lorg/xmlpull/v1/XmlPullParser;)I
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 159
    sget-object v1, Lcom/reandroid/arsc/chunk/PolicyFlag;->ATTR_type:Ljava/lang/String;

    invoke-interface {p0, v0, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 160
    invoke-static {v0}, Lcom/reandroid/utils/StringsUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    return v2

    :cond_0
    const/16 v1, 0x7c

    .line 166
    invoke-static {v0, v1}, Lcom/reandroid/utils/StringsUtil;->split(Ljava/lang/String;C)[Ljava/lang/String;

    move-result-object v0

    .line 167
    array-length v1, v0

    move v3, v2

    :goto_0
    if-ge v2, v1, :cond_3

    aget-object v4, v0, v2

    .line 168
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 169
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    if-eqz v5, :cond_2

    .line 170
    invoke-static {v4}, Lcom/reandroid/arsc/chunk/PolicyFlag;->nameOf(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/PolicyFlag;

    move-result-object v5

    if-eqz v5, :cond_1

    .line 174
    invoke-virtual {v5}, Lcom/reandroid/arsc/chunk/PolicyFlag;->flag()I

    move-result v4

    or-int/2addr v3, v4

    goto :goto_1

    .line 172
    :cond_1
    new-instance v0, Lcom/reandroid/apk/xmlencoder/EncodeException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unknown policy flag \'"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/reandroid/apk/xmlencoder/EncodeException;-><init>(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)V

    throw v0

    :cond_2
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    return v3
.end method

.method public static serialize(Lorg/xmlpull/v1/XmlSerializer;I)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 180
    invoke-static {p1}, Lcom/reandroid/arsc/chunk/PolicyFlag;->toString(I)Ljava/lang/String;

    move-result-object p1

    .line 181
    invoke-static {p1}, Lcom/reandroid/utils/StringsUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    .line 182
    sget-object v1, Lcom/reandroid/arsc/chunk/PolicyFlag;->ATTR_type:Ljava/lang/String;

    invoke-interface {p0, v0, v1, p1}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    :cond_0
    return-void
.end method

.method public static sum([Lcom/reandroid/arsc/chunk/PolicyFlag;)I
    .locals 4

    const/4 v0, 0x0

    if-eqz p0, :cond_2

    .line 131
    array-length v1, p0

    if-eqz v1, :cond_2

    .line 135
    array-length v1, p0

    move v2, v0

    :goto_0
    if-ge v0, v1, :cond_1

    aget-object v3, p0, v0

    if-eqz v3, :cond_0

    .line 137
    invoke-virtual {v3}, Lcom/reandroid/arsc/chunk/PolicyFlag;->flag()I

    move-result v3

    or-int/2addr v2, v3

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return v2

    :cond_2
    return v0
.end method

.method public static toString(I)Ljava/lang/String;
    .locals 7

    if-nez p0, :cond_0

    .line 187
    sget-object p0, Lcom/reandroid/utils/StringsUtil;->EMPTY:Ljava/lang/String;

    return-object p0

    .line 189
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 191
    sget-object v1, Lcom/reandroid/arsc/chunk/PolicyFlag;->VALUES:[Lcom/reandroid/arsc/chunk/PolicyFlag;

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v3, v2, :cond_3

    aget-object v5, v1, v3

    .line 192
    invoke-virtual {v5, p0}, Lcom/reandroid/arsc/chunk/PolicyFlag;->isSet(I)Z

    move-result v6

    if-eqz v6, :cond_2

    if-eqz v4, :cond_1

    const/16 v4, 0x7c

    .line 194
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 196
    :cond_1
    invoke-virtual {v5}, Lcom/reandroid/arsc/chunk/PolicyFlag;->name()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v4, 0x1

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 200
    :cond_3
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static toString([Lcom/reandroid/arsc/chunk/PolicyFlag;)Ljava/lang/String;
    .locals 5

    if-eqz p0, :cond_3

    .line 204
    array-length v0, p0

    if-eqz v0, :cond_3

    .line 207
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 209
    array-length v1, p0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v4, p0, v2

    if-eqz v4, :cond_1

    if-eqz v3, :cond_0

    const/16 v3, 0x7c

    .line 214
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 216
    :cond_0
    invoke-virtual {v4}, Lcom/reandroid/arsc/chunk/PolicyFlag;->name()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v3, 0x1

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 219
    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 205
    :cond_3
    sget-object p0, Lcom/reandroid/utils/StringsUtil;->EMPTY:Ljava/lang/String;

    return-object p0
.end method

.method public static valuesOf(I)[Lcom/reandroid/arsc/chunk/PolicyFlag;
    .locals 9

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 103
    :cond_0
    sget-object v1, Lcom/reandroid/arsc/chunk/PolicyFlag;->VALUES:[Lcom/reandroid/arsc/chunk/PolicyFlag;

    .line 104
    array-length v2, v1

    new-array v3, v2, [Lcom/reandroid/arsc/chunk/PolicyFlag;

    const/4 v4, 0x0

    move v5, v4

    move v6, v5

    .line 106
    :goto_0
    array-length v7, v1

    if-ge v5, v7, :cond_2

    .line 107
    aget-object v7, v1, v5

    .line 108
    invoke-virtual {v7, p0}, Lcom/reandroid/arsc/chunk/PolicyFlag;->isSet(I)Z

    move-result v8

    if-eqz v8, :cond_1

    .line 109
    aput-object v7, v3, v5

    add-int/lit8 v6, v6, 0x1

    :cond_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_2
    if-nez v6, :cond_3

    return-object v0

    :cond_3
    if-ne v6, v2, :cond_4

    return-object v3

    .line 119
    :cond_4
    new-array p0, v6, [Lcom/reandroid/arsc/chunk/PolicyFlag;

    move v0, v4

    :goto_1
    if-ge v4, v2, :cond_6

    .line 122
    aget-object v1, v3, v4

    if-eqz v1, :cond_5

    .line 123
    aput-object v1, p0, v0

    add-int/lit8 v0, v0, 0x1

    :cond_5
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_6
    return-object p0
.end method

.method public static valuesOf(Ljava/lang/String;)[Lcom/reandroid/arsc/chunk/PolicyFlag;
    .locals 7

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 226
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 227
    const-string v1, "\\s*\\|\\s*"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 228
    array-length v1, p0

    new-array v2, v1, [Lcom/reandroid/arsc/chunk/PolicyFlag;

    const/4 v3, 0x0

    move v4, v3

    move v5, v4

    .line 230
    :goto_0
    array-length v6, p0

    if-ge v4, v6, :cond_2

    .line 231
    aget-object v6, p0, v4

    invoke-static {v6}, Lcom/reandroid/arsc/chunk/PolicyFlag;->nameOf(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/PolicyFlag;

    move-result-object v6

    if-eqz v6, :cond_1

    .line 233
    aput-object v6, v2, v4

    add-int/lit8 v5, v5, 0x1

    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_2
    if-nez v5, :cond_3

    return-object v0

    :cond_3
    if-ne v5, v1, :cond_4

    return-object v2

    .line 243
    :cond_4
    new-array p0, v5, [Lcom/reandroid/arsc/chunk/PolicyFlag;

    move v0, v3

    :goto_1
    if-ge v3, v1, :cond_6

    .line 246
    aget-object v4, v2, v3

    if-eqz v4, :cond_5

    .line 247
    aput-object v4, p0, v0

    add-int/lit8 v0, v0, 0x1

    :cond_5
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_6
    return-object p0
.end method


# virtual methods
.method public flag()I
    .locals 0

    .line 87
    iget p0, p0, Lcom/reandroid/arsc/chunk/PolicyFlag;->flag:I

    return p0
.end method

.method public isSet(I)Z
    .locals 0

    .line 95
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PolicyFlag;->flag()I

    move-result p0

    and-int/2addr p1, p0

    if-ne p1, p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public name()Ljava/lang/String;
    .locals 0

    .line 91
    iget-object p0, p0, Lcom/reandroid/arsc/chunk/PolicyFlag;->name:Ljava/lang/String;

    return-object p0
.end method
