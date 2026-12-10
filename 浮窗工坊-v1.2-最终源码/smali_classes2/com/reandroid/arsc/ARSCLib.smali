.class public Lcom/reandroid/arsc/ARSCLib;
.super Ljava/lang/Object;
.source "ARSCLib.java"


# static fields
.field public static final NAME_arsc_lib_version:Ljava/lang/String; = "arsc_lib_version"

.field private static sProperties:Ljava/util/Properties;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getDescription()Ljava/lang/String;
    .locals 3

    .line 37
    invoke-static {}, Lcom/reandroid/arsc/ARSCLib;->getProperties()Ljava/util/Properties;

    move-result-object v0

    .line 38
    const-string v1, "lib.description"

    const-string v2, "Failed to load properties"

    invoke-virtual {v0, v1, v2}, Ljava/util/Properties;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getName()Ljava/lang/String;
    .locals 3

    .line 25
    invoke-static {}, Lcom/reandroid/arsc/ARSCLib;->getProperties()Ljava/util/Properties;

    move-result-object v0

    .line 26
    const-string v1, "lib.name"

    const-string v2, "ARSCLib"

    invoke-virtual {v0, v1, v2}, Ljava/util/Properties;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static getProperties()Ljava/util/Properties;
    .locals 1

    .line 42
    sget-object v0, Lcom/reandroid/arsc/ARSCLib;->sProperties:Ljava/util/Properties;

    if-nez v0, :cond_0

    .line 43
    invoke-static {}, Lcom/reandroid/arsc/ARSCLib;->loadProperties()Ljava/util/Properties;

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/ARSCLib;->sProperties:Ljava/util/Properties;

    :cond_0
    return-object v0
.end method

.method public static getRepo()Ljava/lang/String;
    .locals 3

    .line 33
    invoke-static {}, Lcom/reandroid/arsc/ARSCLib;->getProperties()Ljava/util/Properties;

    move-result-object v0

    .line 34
    const-string v1, "lib.repo"

    const-string v2, "https://github.com/REAndroid"

    invoke-virtual {v0, v1, v2}, Ljava/util/Properties;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getVersion()Ljava/lang/String;
    .locals 3

    .line 29
    invoke-static {}, Lcom/reandroid/arsc/ARSCLib;->getProperties()Ljava/util/Properties;

    move-result-object v0

    .line 30
    const-string v1, "lib.version"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Ljava/util/Properties;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static loadProperties()Ljava/util/Properties;
    .locals 2

    .line 48
    const-class v0, Lcom/reandroid/arsc/ARSCLib;

    const-string v1, "/arsclib.properties"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getResourceAsStream(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    .line 49
    new-instance v1, Ljava/util/Properties;

    invoke-direct {v1}, Ljava/util/Properties;-><init>()V

    .line 51
    :try_start_0
    invoke-virtual {v1, v0}, Ljava/util/Properties;->load(Ljava/io/InputStream;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-object v1
.end method
