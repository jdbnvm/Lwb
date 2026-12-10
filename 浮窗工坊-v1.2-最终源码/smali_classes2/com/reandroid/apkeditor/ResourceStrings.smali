.class public Lcom/reandroid/apkeditor/ResourceStrings;
.super Ljava/lang/Object;
.source "ResourceStrings.java"

# interfaces
.implements Lcom/reandroid/jcommand/CommandStringResource;


# static fields
.field private static final DEFAULT_CONFIG:Ljava/lang/String; = ""

.field public static final INSTANCE:Lcom/reandroid/apkeditor/ResourceStrings;


# instance fields
.field private config:Ljava/lang/String;

.field private defaultProperties:Ljava/util/Properties;

.field private ignoreMissingResource:Z

.field private properties:Ljava/util/Properties;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 46
    new-instance v0, Lcom/reandroid/apkeditor/ResourceStrings;

    invoke-direct {v0}, Lcom/reandroid/apkeditor/ResourceStrings;-><init>()V

    sput-object v0, Lcom/reandroid/apkeditor/ResourceStrings;->INSTANCE:Lcom/reandroid/apkeditor/ResourceStrings;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private getAvailableConfig(Ljava/util/Locale;)Ljava/lang/String;
    .locals 2

    if-eqz p1, :cond_1

    .line 113
    invoke-virtual {p1}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v0

    .line 114
    invoke-virtual {p1}, Ljava/util/Locale;->getCountry()Ljava/lang/String;

    move-result-object p1

    .line 115
    invoke-direct {p0, v0, p1}, Lcom/reandroid/apkeditor/ResourceStrings;->hasConfig(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    const/4 p1, 0x0

    .line 117
    invoke-direct {p0, v0, p1}, Lcom/reandroid/apkeditor/ResourceStrings;->hasConfig(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    move-object v0, p1

    .line 121
    :cond_0
    invoke-direct {p0, v0, p1}, Lcom/reandroid/apkeditor/ResourceStrings;->toConfig(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 123
    :cond_1
    const-string p0, ""

    return-object p0
.end method

.method private getDefaultProperties()Ljava/util/Properties;
    .locals 1

    .line 175
    iget-object v0, p0, Lcom/reandroid/apkeditor/ResourceStrings;->defaultProperties:Ljava/util/Properties;

    if-nez v0, :cond_0

    .line 177
    const-string v0, ""

    invoke-direct {p0, v0}, Lcom/reandroid/apkeditor/ResourceStrings;->loadProperties(Ljava/lang/String;)Ljava/util/Properties;

    move-result-object v0

    .line 178
    iput-object v0, p0, Lcom/reandroid/apkeditor/ResourceStrings;->defaultProperties:Ljava/util/Properties;

    .line 179
    invoke-direct {p0, v0}, Lcom/reandroid/apkeditor/ResourceStrings;->initializeDefaultProperties(Ljava/util/Properties;)V

    :cond_0
    return-object v0
.end method

.method private hasConfig(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 0

    .line 127
    invoke-direct {p0, p1, p2}, Lcom/reandroid/apkeditor/ResourceStrings;->toResourcePath(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x0

    .line 129
    :try_start_0
    const-class p2, Lcom/reandroid/apkeditor/ResourceStrings;

    invoke-virtual {p2, p0}, Ljava/lang/Class;->getResourceAsStream(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p1, 0x1

    .line 132
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return p1
.end method

.method private initializeDefaultProperties(Ljava/util/Properties;)V
    .locals 1

    .line 184
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/reandroid/apkeditor/APKEditor;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " - "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-static {}, Lcom/reandroid/apkeditor/APKEditor;->getVersion()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "title_app_name_and_version"

    invoke-virtual {p1, v0, p0}, Ljava/util/Properties;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 185
    const-string p0, "title_app_repo"

    invoke-static {}, Lcom/reandroid/apkeditor/APKEditor;->getRepo()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, p0, v0}, Ljava/util/Properties;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private loadProperties(Ljava/lang/String;)Ljava/util/Properties;
    .locals 2

    .line 188
    new-instance v0, Ljava/util/Properties;

    invoke-direct {v0}, Ljava/util/Properties;-><init>()V

    const/4 v1, 0x0

    .line 189
    invoke-direct {p0, p1, v1}, Lcom/reandroid/apkeditor/ResourceStrings;->toResourcePath(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 190
    const-class v1, Lcom/reandroid/apkeditor/ResourceStrings;

    invoke-virtual {v1, p1}, Ljava/lang/Class;->getResourceAsStream(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1

    if-nez v1, :cond_1

    .line 192
    iget-boolean p0, p0, Lcom/reandroid/apkeditor/ResourceStrings;->ignoreMissingResource:Z

    if-eqz p0, :cond_0

    return-object v0

    .line 195
    :cond_0
    new-instance p0, Ljava/lang/RuntimeException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Missing resource: \'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\'"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 198
    :cond_1
    :try_start_0
    new-instance p0, Ljava/io/InputStreamReader;

    sget-object p1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p0, v1, p1}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    invoke-virtual {v0, p0}, Ljava/util/Properties;->load(Ljava/io/Reader;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 200
    :try_start_1
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    return-object v0

    :catch_0
    move-exception p0

    .line 204
    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method private toConfig(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 142
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    .line 143
    invoke-static {p1}, Lcom/reandroid/utils/StringsUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    const/4 v0, 0x0

    .line 144
    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v2, 0x2d

    if-eq v1, v2, :cond_0

    .line 145
    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 147
    :cond_0
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 148
    invoke-static {p2}, Lcom/reandroid/utils/StringsUtil;->isEmpty(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_2

    .line 149
    invoke-virtual {p2, v0}, Ljava/lang/String;->charAt(I)C

    move-result p1

    if-eq p1, v2, :cond_1

    .line 150
    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 152
    :cond_1
    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 155
    :cond_2
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->length()I

    move-result p1

    if-nez p1, :cond_3

    .line 156
    const-string p0, ""

    return-object p0

    .line 158
    :cond_3
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private toResourcePath(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 139
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "/strings/strings"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Lcom/reandroid/apkeditor/ResourceStrings;->toConfig(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ".properties"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public getConfig()Ljava/lang/String;
    .locals 1

    .line 78
    iget-object v0, p0, Lcom/reandroid/apkeditor/ResourceStrings;->config:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 80
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/reandroid/apkeditor/ResourceStrings;->getAvailableConfig(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 81
    iput-object v0, p0, Lcom/reandroid/apkeditor/ResourceStrings;->config:Ljava/lang/String;

    :cond_0
    return-object v0
.end method

.method public getProperties()Ljava/util/Properties;
    .locals 2

    .line 162
    iget-object v0, p0, Lcom/reandroid/apkeditor/ResourceStrings;->properties:Ljava/util/Properties;

    if-nez v0, :cond_1

    .line 164
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/ResourceStrings;->getConfig()Ljava/lang/String;

    move-result-object v0

    .line 165
    const-string v1, ""

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 166
    new-instance v0, Ljava/util/Properties;

    invoke-direct {v0}, Ljava/util/Properties;-><init>()V

    goto :goto_0

    .line 168
    :cond_0
    invoke-direct {p0, v0}, Lcom/reandroid/apkeditor/ResourceStrings;->loadProperties(Ljava/lang/String;)Ljava/util/Properties;

    move-result-object v0

    .line 170
    :goto_0
    iput-object v0, p0, Lcom/reandroid/apkeditor/ResourceStrings;->properties:Ljava/util/Properties;

    :cond_1
    return-object v0
.end method

.method public getString(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 65
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/ResourceStrings;->getProperties()Ljava/util/Properties;

    move-result-object v0

    const/4 v1, 0x0

    .line 66
    invoke-virtual {v0, p1, v1}, Ljava/util/Properties;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    .line 68
    invoke-direct {p0}, Lcom/reandroid/apkeditor/ResourceStrings;->getDefaultProperties()Ljava/util/Properties;

    move-result-object p0

    .line 69
    invoke-virtual {p0, p1, p1}, Ljava/util/Properties;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    return-object v0
.end method

.method public setConfig(Ljava/lang/String;)V
    .locals 2

    .line 99
    iget-object v0, p0, Lcom/reandroid/apkeditor/ResourceStrings;->config:Ljava/lang/String;

    invoke-static {v0, p1}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const/4 v0, 0x0

    .line 100
    invoke-direct {p0, p1, v0}, Lcom/reandroid/apkeditor/ResourceStrings;->hasConfig(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    move-object p1, v0

    .line 103
    :cond_0
    iput-object p1, p0, Lcom/reandroid/apkeditor/ResourceStrings;->config:Ljava/lang/String;

    .line 104
    iput-object v0, p0, Lcom/reandroid/apkeditor/ResourceStrings;->properties:Ljava/util/Properties;

    :cond_1
    return-void
.end method

.method public setConfig(Ljava/util/Locale;)V
    .locals 0

    .line 90
    invoke-direct {p0, p1}, Lcom/reandroid/apkeditor/ResourceStrings;->getAvailableConfig(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/apkeditor/ResourceStrings;->setConfig(Ljava/lang/String;)V

    return-void
.end method

.method public setIgnoreMissingResource(Z)V
    .locals 0

    .line 108
    iput-boolean p1, p0, Lcom/reandroid/apkeditor/ResourceStrings;->ignoreMissingResource:Z

    return-void
.end method
