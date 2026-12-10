.class public Lcom/reandroid/apkeditor/merge/MergerOptions;
.super Lcom/reandroid/apkeditor/Options;
.source "MergerOptions.java"


# annotations
.annotation runtime Lcom/reandroid/jcommand/annotations/CommandOptions;
    alternates = {
        "merge"
    }
    description = "merge_description"
    examples = {
        "merge_example_1"
    }
    name = "m"
.end annotation


# instance fields
.field public cleanMeta:Z
    .annotation runtime Lcom/reandroid/jcommand/annotations/OptionArg;
        description = "clean_meta"
        flag = true
        name = "-clean-meta"
    .end annotation
.end field

.field public extractNativeLibs:Ljava/lang/String;
    .annotation runtime Lcom/reandroid/jcommand/annotations/ChoiceArg;
        description = "extract_native_libs"
        name = "-extractNativeLibs"
        values = {
            "manifest",
            "none",
            "false",
            "true"
        }
    .end annotation
.end field

.field public resDirName:Ljava/lang/String;
    .annotation runtime Lcom/reandroid/jcommand/annotations/OptionArg;
        description = "res_dir_name"
        name = "-res-dir"
    .end annotation
.end field

.field public validateModules:Z
    .annotation runtime Lcom/reandroid/jcommand/annotations/OptionArg;
        description = "validate_modules"
        flag = true
        name = "-validate-modules"
    .end annotation
.end field

.field public validateResDir:Z
    .annotation runtime Lcom/reandroid/jcommand/annotations/OptionArg;
        description = "validate_resources_dir"
        flag = true
        name = "-vrd"
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 60
    invoke-direct {p0}, Lcom/reandroid/apkeditor/Options;-><init>()V

    return-void
.end method


# virtual methods
.method public generateOutputFromInput(Ljava/io/File;)Ljava/io/File;
    .locals 1

    .line 75
    const-string v0, "_merged.apk"

    invoke-virtual {p0, p1, v0}, Lcom/reandroid/apkeditor/merge/MergerOptions;->generateOutputFromInput(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    return-object p0
.end method

.method public getExtractNativeLibs()Ljava/lang/String;
    .locals 0

    .line 79
    iget-object p0, p0, Lcom/reandroid/apkeditor/merge/MergerOptions;->extractNativeLibs:Ljava/lang/String;

    if-nez p0, :cond_0

    .line 81
    const-string p0, "manifest"

    :cond_0
    return-object p0
.end method

.method public bridge synthetic newCommandExecutor()Lcom/reandroid/apkeditor/CommandExecutor;
    .locals 0

    .line 26
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/merge/MergerOptions;->newCommandExecutor()Lcom/reandroid/apkeditor/merge/Merger;

    move-result-object p0

    return-object p0
.end method

.method public newCommandExecutor()Lcom/reandroid/apkeditor/merge/Merger;
    .locals 1

    .line 65
    new-instance v0, Lcom/reandroid/apkeditor/merge/Merger;

    invoke-direct {v0, p0}, Lcom/reandroid/apkeditor/merge/Merger;-><init>(Lcom/reandroid/apkeditor/merge/MergerOptions;)V

    return-object v0
.end method

.method public validateInput(ZZ)V
    .locals 0

    const/4 p1, 0x1

    .line 70
    invoke-super {p0, p1, p1}, Lcom/reandroid/apkeditor/Options;->validateInput(ZZ)V

    return-void
.end method
