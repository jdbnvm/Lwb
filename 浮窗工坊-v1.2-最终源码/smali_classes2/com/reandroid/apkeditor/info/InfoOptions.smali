.class public Lcom/reandroid/apkeditor/info/InfoOptions;
.super Lcom/reandroid/apkeditor/OptionsWithFramework;
.source "InfoOptions.java"


# annotations
.annotation runtime Lcom/reandroid/jcommand/annotations/CommandOptions;
    description = "info_description"
    examples = {
        "info_example_1",
        "info_example_2",
        "info_example_3"
    }
    name = "info"
.end annotation


# instance fields
.field public activities:Z
    .annotation runtime Lcom/reandroid/jcommand/annotations/OptionArg;
        description = "info_activities"
        flag = true
        name = "-activities"
    .end annotation
.end field

.field public appClass:Z
    .annotation runtime Lcom/reandroid/jcommand/annotations/OptionArg;
        description = "info_app_class_name"
        flag = true
        name = "-app-class"
    .end annotation
.end field

.field public appIcon:Z
    .annotation runtime Lcom/reandroid/jcommand/annotations/OptionArg;
        description = "info_app_icon"
        flag = true
        name = "-app-icon"
    .end annotation
.end field

.field public appName:Z
    .annotation runtime Lcom/reandroid/jcommand/annotations/OptionArg;
        description = "info_app_name"
        flag = true
        name = "-app-name"
    .end annotation
.end field

.field public appRoundIcon:Z
    .annotation runtime Lcom/reandroid/jcommand/annotations/OptionArg;
        description = "info_app_icon_round"
        flag = true
        name = "-app-round-icon"
    .end annotation
.end field

.field public configurations:Z
    .annotation runtime Lcom/reandroid/jcommand/annotations/OptionArg;
        description = "info_configurations"
        flag = true
        name = "-configurations"
    .end annotation
.end field

.field public dex:Z
    .annotation runtime Lcom/reandroid/jcommand/annotations/OptionArg;
        description = "info_dex"
        flag = true
        name = "-dex"
    .end annotation
.end field

.field public languages:Z
    .annotation runtime Lcom/reandroid/jcommand/annotations/OptionArg;
        description = "info_languages"
        flag = true
        name = "-languages"
    .end annotation
.end field

.field public listFiles:Z
    .annotation runtime Lcom/reandroid/jcommand/annotations/OptionArg;
        description = "info_list_files"
        flag = true
        name = "-list-files"
    .end annotation
.end field

.field public listXmlFiles:Z
    .annotation runtime Lcom/reandroid/jcommand/annotations/OptionArg;
        description = "info_list_xml_files"
        flag = true
        name = "-list-xml-files"
    .end annotation
.end field

.field public locales:Z
    .annotation runtime Lcom/reandroid/jcommand/annotations/OptionArg;
        description = "info_locales"
        flag = true
        name = "-locales"
    .end annotation
.end field

.field public minSdkVersion:Z
    .annotation runtime Lcom/reandroid/jcommand/annotations/OptionArg;
        description = "info_min_sdk_version"
        flag = true
        name = "-min-sdk-version"
    .end annotation
.end field

.field public packageName:Z
    .annotation runtime Lcom/reandroid/jcommand/annotations/OptionArg;
        description = "info_package_name"
        flag = true
        name = "-package"
    .end annotation
.end field

.field public permissions:Z
    .annotation runtime Lcom/reandroid/jcommand/annotations/OptionArg;
        description = "info_permissions"
        flag = true
        name = "-permissions"
    .end annotation
.end field

.field public final resList:Ljava/util/List;
    .annotation runtime Lcom/reandroid/jcommand/annotations/OptionArg;
        description = "info_res"
        name = "-res"
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public resources:Z
    .annotation runtime Lcom/reandroid/jcommand/annotations/OptionArg;
        description = "info_resources"
        flag = true
        name = "-resources"
    .end annotation
.end field

.field public signatures:Z
    .annotation runtime Lcom/reandroid/jcommand/annotations/OptionArg;
        description = "info_signatures"
        flag = true
        name = "-signatures"
    .end annotation
.end field

.field public signatures_base64:Z
    .annotation runtime Lcom/reandroid/jcommand/annotations/OptionArg;
        description = "info_signatures_base64"
        flag = true
        name = "-signatures-base64"
    .end annotation
.end field

.field public strings:Z
    .annotation runtime Lcom/reandroid/jcommand/annotations/OptionArg;
        description = "info_strings"
        flag = true
        name = "-strings"
    .end annotation
.end field

.field public targetSdkVersion:Z
    .annotation runtime Lcom/reandroid/jcommand/annotations/OptionArg;
        description = "info_target_sdk_version"
        flag = true
        name = "-target-sdk-version"
    .end annotation
.end field

.field public type:Ljava/lang/String;
    .annotation runtime Lcom/reandroid/jcommand/annotations/ChoiceArg;
        description = "info_print_types"
        name = "-t"
        values = {
            "text",
            "json",
            "xml"
        }
    .end annotation
.end field

.field public final typeFilterList:Ljava/util/List;
    .annotation runtime Lcom/reandroid/jcommand/annotations/OptionArg;
        description = "info_filter_type"
        name = "-filter-type"
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public verbose:Z
    .annotation runtime Lcom/reandroid/jcommand/annotations/OptionArg;
        description = "info_verbose_mode"
        flag = true
        name = "-v"
    .end annotation
.end field

.field public versionCode:Z
    .annotation runtime Lcom/reandroid/jcommand/annotations/OptionArg;
        description = "info_app_version_code"
        flag = true
        name = "-version-code"
    .end annotation
.end field

.field public versionName:Z
    .annotation runtime Lcom/reandroid/jcommand/annotations/OptionArg;
        description = "info_app_version_name"
        flag = true
        name = "-version-name"
    .end annotation
.end field

.field public xmlStrings:Ljava/util/List;
    .annotation runtime Lcom/reandroid/jcommand/annotations/OptionArg;
        description = "info_xml_strings"
        name = "-xmlstrings"
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final xmlTree:Ljava/util/List;
    .annotation runtime Lcom/reandroid/jcommand/annotations/OptionArg;
        description = "info_xml_tree"
        name = "-xmltree"
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 120
    invoke-direct {p0}, Lcom/reandroid/apkeditor/OptionsWithFramework;-><init>()V

    .line 38
    const-string v0, "text"

    iput-object v0, p0, Lcom/reandroid/apkeditor/info/InfoOptions;->type:Ljava/lang/String;

    const/4 v0, 0x0

    .line 41
    iput-boolean v0, p0, Lcom/reandroid/apkeditor/info/InfoOptions;->verbose:Z

    .line 44
    iput-boolean v0, p0, Lcom/reandroid/apkeditor/info/InfoOptions;->packageName:Z

    .line 47
    iput-boolean v0, p0, Lcom/reandroid/apkeditor/info/InfoOptions;->versionCode:Z

    .line 50
    iput-boolean v0, p0, Lcom/reandroid/apkeditor/info/InfoOptions;->versionName:Z

    .line 53
    iput-boolean v0, p0, Lcom/reandroid/apkeditor/info/InfoOptions;->minSdkVersion:Z

    .line 56
    iput-boolean v0, p0, Lcom/reandroid/apkeditor/info/InfoOptions;->targetSdkVersion:Z

    .line 59
    iput-boolean v0, p0, Lcom/reandroid/apkeditor/info/InfoOptions;->appName:Z

    .line 62
    iput-boolean v0, p0, Lcom/reandroid/apkeditor/info/InfoOptions;->appIcon:Z

    .line 65
    iput-boolean v0, p0, Lcom/reandroid/apkeditor/info/InfoOptions;->appRoundIcon:Z

    .line 68
    iput-boolean v0, p0, Lcom/reandroid/apkeditor/info/InfoOptions;->permissions:Z

    .line 71
    iput-boolean v0, p0, Lcom/reandroid/apkeditor/info/InfoOptions;->appClass:Z

    .line 74
    iput-boolean v0, p0, Lcom/reandroid/apkeditor/info/InfoOptions;->activities:Z

    .line 77
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/reandroid/apkeditor/info/InfoOptions;->resList:Ljava/util/List;

    .line 80
    iput-boolean v0, p0, Lcom/reandroid/apkeditor/info/InfoOptions;->resources:Z

    .line 83
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/reandroid/apkeditor/info/InfoOptions;->typeFilterList:Ljava/util/List;

    .line 86
    iput-boolean v0, p0, Lcom/reandroid/apkeditor/info/InfoOptions;->dex:Z

    .line 89
    iput-boolean v0, p0, Lcom/reandroid/apkeditor/info/InfoOptions;->signatures:Z

    .line 92
    iput-boolean v0, p0, Lcom/reandroid/apkeditor/info/InfoOptions;->signatures_base64:Z

    .line 95
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/reandroid/apkeditor/info/InfoOptions;->xmlStrings:Ljava/util/List;

    .line 98
    iput-boolean v0, p0, Lcom/reandroid/apkeditor/info/InfoOptions;->strings:Z

    .line 101
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/reandroid/apkeditor/info/InfoOptions;->xmlTree:Ljava/util/List;

    .line 104
    iput-boolean v0, p0, Lcom/reandroid/apkeditor/info/InfoOptions;->listFiles:Z

    .line 107
    iput-boolean v0, p0, Lcom/reandroid/apkeditor/info/InfoOptions;->listXmlFiles:Z

    .line 110
    iput-boolean v0, p0, Lcom/reandroid/apkeditor/info/InfoOptions;->configurations:Z

    .line 113
    iput-boolean v0, p0, Lcom/reandroid/apkeditor/info/InfoOptions;->languages:Z

    .line 116
    iput-boolean v0, p0, Lcom/reandroid/apkeditor/info/InfoOptions;->locales:Z

    return-void
.end method

.method private initializeDefaults()V
    .locals 2

    .line 167
    invoke-direct {p0}, Lcom/reandroid/apkeditor/info/InfoOptions;->isDefault()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    .line 170
    iput-boolean v0, p0, Lcom/reandroid/apkeditor/info/InfoOptions;->appName:Z

    .line 171
    iput-boolean v0, p0, Lcom/reandroid/apkeditor/info/InfoOptions;->appIcon:Z

    .line 172
    iput-boolean v0, p0, Lcom/reandroid/apkeditor/info/InfoOptions;->activities:Z

    .line 173
    iput-boolean v0, p0, Lcom/reandroid/apkeditor/info/InfoOptions;->appClass:Z

    .line 174
    iput-boolean v0, p0, Lcom/reandroid/apkeditor/info/InfoOptions;->packageName:Z

    .line 175
    iput-boolean v0, p0, Lcom/reandroid/apkeditor/info/InfoOptions;->versionCode:Z

    .line 176
    iput-boolean v0, p0, Lcom/reandroid/apkeditor/info/InfoOptions;->versionName:Z

    .line 177
    iget-boolean v1, p0, Lcom/reandroid/apkeditor/info/InfoOptions;->verbose:Z

    if-eqz v1, :cond_0

    .line 178
    iput-boolean v0, p0, Lcom/reandroid/apkeditor/info/InfoOptions;->permissions:Z

    :cond_0
    return-void
.end method

.method private isDefault()Z
    .locals 1

    .line 182
    iget-boolean v0, p0, Lcom/reandroid/apkeditor/info/InfoOptions;->activities:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/reandroid/apkeditor/info/InfoOptions;->appClass:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/reandroid/apkeditor/info/InfoOptions;->appIcon:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/reandroid/apkeditor/info/InfoOptions;->appName:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/reandroid/apkeditor/info/InfoOptions;->appRoundIcon:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/reandroid/apkeditor/info/InfoOptions;->dex:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/reandroid/apkeditor/info/InfoOptions;->minSdkVersion:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/reandroid/apkeditor/info/InfoOptions;->packageName:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/reandroid/apkeditor/info/InfoOptions;->permissions:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/reandroid/apkeditor/info/InfoOptions;->targetSdkVersion:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/reandroid/apkeditor/info/InfoOptions;->resources:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/reandroid/apkeditor/info/InfoOptions;->signatures:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/reandroid/apkeditor/info/InfoOptions;->signatures_base64:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/reandroid/apkeditor/info/InfoOptions;->versionCode:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/reandroid/apkeditor/info/InfoOptions;->versionName:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/reandroid/apkeditor/info/InfoOptions;->listFiles:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/reandroid/apkeditor/info/InfoOptions;->listXmlFiles:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/reandroid/apkeditor/info/InfoOptions;->configurations:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/reandroid/apkeditor/info/InfoOptions;->languages:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/reandroid/apkeditor/info/InfoOptions;->locales:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/reandroid/apkeditor/info/InfoOptions;->strings:Z

    if-nez v0, :cond_0

    .line 187
    iget-object v0, p0, Lcom/reandroid/apkeditor/info/InfoOptions;->resList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/reandroid/apkeditor/info/InfoOptions;->typeFilterList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/reandroid/apkeditor/info/InfoOptions;->xmlTree:Ljava/util/List;

    .line 188
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/reandroid/apkeditor/info/InfoOptions;->xmlStrings:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private validateOutputExtension()V
    .locals 4

    .line 146
    iget-object v0, p0, Lcom/reandroid/apkeditor/info/InfoOptions;->outputFile:Ljava/io/File;

    if-eqz v0, :cond_2

    .line 150
    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    .line 152
    const-string v2, "text"

    iget-object v3, p0, Lcom/reandroid/apkeditor/info/InfoOptions;->type:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 153
    const-string p0, ".text"

    invoke-virtual {v1, p0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 156
    const-string p0, ".txt"

    goto :goto_0

    .line 159
    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "."

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/reandroid/apkeditor/info/InfoOptions;->type:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 161
    :cond_1
    :goto_0
    invoke-virtual {v1, p0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    :cond_2
    return-void

    .line 162
    :cond_3
    new-instance v1, Lcom/reandroid/jcommand/exceptions/CommandException;

    const-string v2, "info_invalid_output_extension"

    filled-new-array {p0, v0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-direct {v1, v2, p0}, Lcom/reandroid/jcommand/exceptions/CommandException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v1
.end method


# virtual methods
.method public bridge synthetic newCommandExecutor()Lcom/reandroid/apkeditor/CommandExecutor;
    .locals 0

    .line 28
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/info/InfoOptions;->newCommandExecutor()Lcom/reandroid/apkeditor/info/Info;

    move-result-object p0

    return-object p0
.end method

.method public newCommandExecutor()Lcom/reandroid/apkeditor/info/Info;
    .locals 1

    .line 125
    new-instance v0, Lcom/reandroid/apkeditor/info/Info;

    invoke-direct {v0, p0}, Lcom/reandroid/apkeditor/info/Info;-><init>(Lcom/reandroid/apkeditor/info/InfoOptions;)V

    return-object v0
.end method

.method public validateInput(ZZ)V
    .locals 0

    const/4 p1, 0x1

    const/4 p2, 0x0

    .line 136
    invoke-super {p0, p1, p2}, Lcom/reandroid/apkeditor/OptionsWithFramework;->validateInput(ZZ)V

    return-void
.end method

.method public validateOutput(Z)V
    .locals 0

    const/4 p1, 0x1

    .line 141
    invoke-super {p0, p1}, Lcom/reandroid/apkeditor/OptionsWithFramework;->validateOutput(Z)V

    .line 142
    invoke-direct {p0}, Lcom/reandroid/apkeditor/info/InfoOptions;->validateOutputExtension()V

    return-void
.end method

.method public validateValues()V
    .locals 0

    .line 130
    invoke-super {p0}, Lcom/reandroid/apkeditor/OptionsWithFramework;->validateValues()V

    .line 131
    invoke-direct {p0}, Lcom/reandroid/apkeditor/info/InfoOptions;->initializeDefaults()V

    return-void
.end method
