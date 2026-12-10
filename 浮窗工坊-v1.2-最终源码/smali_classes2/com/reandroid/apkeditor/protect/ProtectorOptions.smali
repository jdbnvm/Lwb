.class public Lcom/reandroid/apkeditor/protect/ProtectorOptions;
.super Lcom/reandroid/apkeditor/Options;
.source "ProtectorOptions.java"


# annotations
.annotation runtime Lcom/reandroid/jcommand/annotations/CommandOptions;
    alternates = {
        "protect"
    }
    description = "protect_description"
    examples = {
        "protect_example_1"
    }
    name = "p"
.end annotation


# static fields
.field private static final KEEP_ALL_TYPES:Ljava/lang/String; = "all-types"


# instance fields
.field public confuse_zip:Z
    .annotation runtime Lcom/reandroid/jcommand/annotations/OptionArg;
        description = "protect_confuse_zip"
        flag = true
        name = "-confuse-zip"
    .end annotation
.end field

.field public dexLevel:I
    .annotation runtime Lcom/reandroid/jcommand/annotations/OptionArg;
        description = "dex_protect_level"
        name = "-dex-level"
    .end annotation
.end field

.field public dic_dir_name:Ljava/io/File;
    .annotation runtime Lcom/reandroid/jcommand/annotations/OptionArg;
        description = "protect_dic_dir_name"
        name = "-dic-dir-names"
    .end annotation
.end field

.field public dic_file_name:Ljava/io/File;
    .annotation runtime Lcom/reandroid/jcommand/annotations/OptionArg;
        description = "protect_dic_file_name"
        name = "-dic-file-names"
    .end annotation
.end field

.field public final keepTypes:Ljava/util/Set;
    .annotation runtime Lcom/reandroid/jcommand/annotations/OptionArg;
        description = "protect_keep_type"
        name = "-keep-type"
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public skipManifest:Z
    .annotation runtime Lcom/reandroid/jcommand/annotations/OptionArg;
        description = "protect_skip_manifest"
        flag = true
        name = "-skip-manifest"
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 60
    invoke-direct {p0}, Lcom/reandroid/apkeditor/Options;-><init>()V

    .line 47
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/reandroid/apkeditor/protect/ProtectorOptions;->keepTypes:Ljava/util/Set;

    return-void
.end method

.method private addDefaultKeepTypes()V
    .locals 1

    .line 69
    iget-object p0, p0, Lcom/reandroid/apkeditor/protect/ProtectorOptions;->keepTypes:Ljava/util/Set;

    .line 70
    invoke-interface {p0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 73
    :cond_0
    const-string v0, "font"

    invoke-interface {p0, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private loadDictionary(Ljava/io/File;Ljava/lang/String;)[Ljava/lang/String;
    .locals 1

    if-eqz p1, :cond_0

    .line 107
    :try_start_0
    invoke-static {p1}, Lcom/reandroid/utils/io/FileUtil;->inputStream(Ljava/io/File;)Ljava/io/InputStream;

    move-result-object p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 109
    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p1

    .line 112
    :cond_0
    const-class p0, Lcom/reandroid/apkeditor/protect/ProtectorOptions;

    invoke-virtual {p0, p2}, Ljava/lang/Class;->getResourceAsStream(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    .line 116
    :goto_0
    :try_start_1
    invoke-static {p0}, Lcom/reandroid/utils/io/IOUtil;->readUtf8(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object p0
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    .line 120
    new-instance p1, Lcom/reandroid/utils/collection/ArrayCollection;

    const/16 p2, 0xa

    const/4 v0, 0x1

    .line 121
    invoke-static {p0, p2, v0}, Lcom/reandroid/utils/StringsUtil;->split(Ljava/lang/String;CZ)[Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>([Ljava/lang/Object;)V

    .line 122
    new-instance p0, Lcom/reandroid/apkeditor/protect/ProtectorOptions$$ExternalSyntheticLambda0;

    invoke-direct {p0}, Lcom/reandroid/apkeditor/protect/ProtectorOptions$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {p1, p0}, Lcom/reandroid/utils/collection/ArrayCollection;->removeIf(Ljava/util/function/Predicate;)Z

    .line 123
    invoke-virtual {p1}, Lcom/reandroid/utils/collection/ArrayCollection;->size()I

    move-result p0

    new-array p0, p0, [Ljava/lang/String;

    invoke-virtual {p1, p0}, Lcom/reandroid/utils/collection/ArrayCollection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/String;

    return-object p0

    :catch_1
    move-exception p0

    .line 118
    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method


# virtual methods
.method public generateOutputFromInput(Ljava/io/File;)Ljava/io/File;
    .locals 1

    .line 93
    const-string v0, "_protected.apk"

    invoke-virtual {p0, p1, v0}, Lcom/reandroid/apkeditor/protect/ProtectorOptions;->generateOutputFromInput(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    return-object p0
.end method

.method public isKeepAllTypes()Z
    .locals 1

    .line 131
    iget-object p0, p0, Lcom/reandroid/apkeditor/protect/ProtectorOptions;->keepTypes:Ljava/util/Set;

    const-string v0, "all-types"

    invoke-interface {p0, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public isKeepType(Ljava/lang/String;)Z
    .locals 0

    .line 126
    iget-object p0, p0, Lcom/reandroid/apkeditor/protect/ProtectorOptions;->keepTypes:Ljava/util/Set;

    .line 127
    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    const-string p1, "all-types"

    .line 128
    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public loadDirectoryNameDictionary()[Ljava/lang/String;
    .locals 2

    .line 97
    iget-object v0, p0, Lcom/reandroid/apkeditor/protect/ProtectorOptions;->dic_dir_name:Ljava/io/File;

    const-string v1, "/protect_dic_dir_name.txt"

    invoke-direct {p0, v0, v1}, Lcom/reandroid/apkeditor/protect/ProtectorOptions;->loadDictionary(Ljava/io/File;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public loadFileNameDictionary()[Ljava/lang/String;
    .locals 2

    .line 100
    iget-object v0, p0, Lcom/reandroid/apkeditor/protect/ProtectorOptions;->dic_file_name:Ljava/io/File;

    const-string v1, "/protect_dic_file_name.txt"

    invoke-direct {p0, v0, v1}, Lcom/reandroid/apkeditor/protect/ProtectorOptions;->loadDictionary(Ljava/io/File;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic newCommandExecutor()Lcom/reandroid/apkeditor/CommandExecutor;
    .locals 0

    .line 32
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/protect/ProtectorOptions;->newCommandExecutor()Lcom/reandroid/apkeditor/protect/Protector;

    move-result-object p0

    return-object p0
.end method

.method public newCommandExecutor()Lcom/reandroid/apkeditor/protect/Protector;
    .locals 1

    .line 78
    new-instance v0, Lcom/reandroid/apkeditor/protect/Protector;

    invoke-direct {v0, p0}, Lcom/reandroid/apkeditor/protect/Protector;-><init>(Lcom/reandroid/apkeditor/protect/ProtectorOptions;)V

    return-object v0
.end method

.method public validateInput(ZZ)V
    .locals 0

    const/4 p1, 0x1

    const/4 p2, 0x0

    .line 83
    invoke-super {p0, p1, p2}, Lcom/reandroid/apkeditor/Options;->validateInput(ZZ)V

    return-void
.end method

.method public validateOutput(Z)V
    .locals 0

    const/4 p1, 0x1

    .line 88
    invoke-super {p0, p1}, Lcom/reandroid/apkeditor/Options;->validateOutput(Z)V

    return-void
.end method

.method public validateValues()V
    .locals 0

    .line 65
    invoke-super {p0}, Lcom/reandroid/apkeditor/Options;->validateValues()V

    .line 66
    invoke-direct {p0}, Lcom/reandroid/apkeditor/protect/ProtectorOptions;->addDefaultKeepTypes()V

    return-void
.end method
