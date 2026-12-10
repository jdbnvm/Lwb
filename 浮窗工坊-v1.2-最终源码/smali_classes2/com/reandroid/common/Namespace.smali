.class public interface abstract Lcom/reandroid/common/Namespace;
.super Ljava/lang/Object;
.source "Namespace.java"


# static fields
.field public static final PREFIX_ANDROID:Ljava/lang/String;

.field public static final PREFIX_APP:Ljava/lang/String;

.field public static final URI_ANDROID:Ljava/lang/String;

.field public static final URI_RES_AUTO:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 124
    const-string v0, "http://schemas.android.com/apk/res/android"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/common/Namespace;->URI_ANDROID:Ljava/lang/String;

    .line 125
    const-string v0, "http://schemas.android.com/apk/res-auto"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/common/Namespace;->URI_RES_AUTO:Ljava/lang/String;

    .line 126
    const-string v0, "android"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/common/Namespace;->PREFIX_ANDROID:Ljava/lang/String;

    .line 127
    const-string v0, "app"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/common/Namespace;->PREFIX_APP:Ljava/lang/String;

    return-void
.end method

.method public static isExternalUri(Ljava/lang/String;)Z
    .locals 1

    if-eqz p0, :cond_0

    .line 61
    const-string v0, "schemas.android.com"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static isValidNamespace(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 0

    .line 26
    invoke-static {p0}, Lcom/reandroid/common/Namespace;->isValidUri(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    invoke-static {p1}, Lcom/reandroid/common/Namespace;->isValidPrefix(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static isValidPrefix(Ljava/lang/String;)Z
    .locals 5

    const/4 v0, 0x0

    if-eqz p0, :cond_3

    .line 73
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_3

    .line 76
    invoke-virtual {p0}, Ljava/lang/String;->toCharArray()[C

    move-result-object p0

    .line 77
    aget-char v1, p0, v0

    invoke-static {v1}, Lcom/reandroid/common/Namespace;->isValidPrefixChar(C)Z

    move-result v1

    if-nez v1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x1

    move v2, v1

    .line 80
    :goto_0
    array-length v3, p0

    if-ge v2, v3, :cond_2

    .line 81
    aget-char v3, p0, v2

    .line 82
    invoke-static {v3}, Lcom/reandroid/common/Namespace;->isValidPrefixChar(C)Z

    move-result v4

    if-nez v4, :cond_1

    invoke-static {v3}, Lcom/reandroid/common/Namespace;->isValidPrefixSymbol(C)Z

    move-result v3

    if-nez v3, :cond_1

    return v0

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return v1

    :cond_3
    return v0
.end method

.method public static isValidPrefix(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 1

    .line 64
    sget-object v0, Lcom/reandroid/common/Namespace;->PREFIX_ANDROID:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 65
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    .line 67
    :cond_0
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p0, 0x0

    return p0

    .line 70
    :cond_1
    invoke-static {p0}, Lcom/reandroid/common/Namespace;->isValidPrefix(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static isValidPrefixChar(C)Z
    .locals 1

    const/16 v0, 0x5a

    if-gt p0, v0, :cond_0

    const/16 v0, 0x41

    if-ge p0, v0, :cond_1

    :cond_0
    const/16 v0, 0x7a

    if-gt p0, v0, :cond_2

    const/16 v0, 0x61

    if-lt p0, v0, :cond_2

    :cond_1
    const/4 p0, 0x1

    return p0

    :cond_2
    const/4 p0, 0x0

    return p0
.end method

.method public static isValidPrefixSymbol(C)Z
    .locals 1

    const/16 v0, 0x39

    if-gt p0, v0, :cond_0

    const/16 v0, 0x30

    if-ge p0, v0, :cond_1

    :cond_0
    const/16 v0, 0x5f

    if-ne p0, v0, :cond_2

    :cond_1
    const/4 p0, 0x1

    return p0

    :cond_2
    const/4 p0, 0x0

    return p0
.end method

.method public static isValidUri(Ljava/lang/String;)Z
    .locals 2

    if-eqz p0, :cond_0

    .line 54
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x3

    if-lt v0, v1, :cond_0

    .line 58
    const-string v0, "://"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static isValidUri(Ljava/lang/String;I)Z
    .locals 2

    shr-int/lit8 p1, p1, 0x18

    and-int/lit16 p1, p1, 0xff

    const/4 v0, 0x1

    if-nez p1, :cond_1

    .line 31
    invoke-static {p0}, Lcom/reandroid/utils/StringsUtil;->isEmpty(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    return v0

    .line 34
    :cond_0
    invoke-static {p0}, Lcom/reandroid/common/Namespace;->isExternalUri(Ljava/lang/String;)Z

    move-result p0

    return p0

    .line 39
    :cond_1
    sget-object v1, Lcom/reandroid/common/Namespace;->URI_ANDROID:Ljava/lang/String;

    if-ne p1, v0, :cond_2

    .line 37
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    .line 39
    :cond_2
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    invoke-static {p0}, Lcom/reandroid/common/Namespace;->isValidUri(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 42
    invoke-static {p0}, Lcom/reandroid/common/Namespace;->isExternalUri(Ljava/lang/String;)Z

    move-result p0

    xor-int/2addr p0, v0

    return p0

    :cond_3
    const/4 p0, 0x0

    return p0
.end method

.method public static isValidUri(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 1

    .line 45
    sget-object v0, Lcom/reandroid/common/Namespace;->PREFIX_ANDROID:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    .line 48
    sget-object v0, Lcom/reandroid/common/Namespace;->URI_ANDROID:Ljava/lang/String;

    if-eqz p1, :cond_0

    .line 46
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    .line 48
    :cond_0
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p0, 0x0

    return p0

    .line 51
    :cond_1
    invoke-static {p0}, Lcom/reandroid/common/Namespace;->isValidUri(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static prefixForResourceId(I)Ljava/lang/String;
    .locals 2

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    shr-int/lit8 p0, p0, 0x18

    and-int/lit16 p0, p0, 0xff

    const/4 v1, 0x1

    if-ne p0, v1, :cond_1

    .line 103
    sget-object p0, Lcom/reandroid/common/Namespace;->PREFIX_ANDROID:Ljava/lang/String;

    return-object p0

    :cond_1
    if-eqz p0, :cond_2

    .line 105
    sget-object p0, Lcom/reandroid/common/Namespace;->PREFIX_APP:Ljava/lang/String;

    return-object p0

    :cond_2
    return-object v0
.end method

.method public static uriForResourceId(I)Ljava/lang/String;
    .locals 2

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    shr-int/lit8 p0, p0, 0x18

    and-int/lit16 p0, p0, 0xff

    const/4 v1, 0x1

    if-ne p0, v1, :cond_1

    .line 116
    sget-object p0, Lcom/reandroid/common/Namespace;->URI_ANDROID:Ljava/lang/String;

    return-object p0

    :cond_1
    if-eqz p0, :cond_2

    .line 118
    sget-object p0, Lcom/reandroid/common/Namespace;->URI_RES_AUTO:Ljava/lang/String;

    return-object p0

    :cond_2
    return-object v0
.end method


# virtual methods
.method public abstract getPrefix()Ljava/lang/String;
.end method

.method public abstract getUri()Ljava/lang/String;
.end method
