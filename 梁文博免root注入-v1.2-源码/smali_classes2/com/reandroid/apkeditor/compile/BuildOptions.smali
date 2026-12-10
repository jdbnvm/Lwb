.class public Lcom/reandroid/apkeditor/compile/BuildOptions;
.super Lcom/reandroid/apkeditor/OptionsWithFramework;


# annotations
.annotation runtime Lcom/reandroid/jcommand/annotations/CommandOptions;
    alternates = {
        "build"
    }
    description = "build_description"
    examples = {
        "build_example_1",
        "build_example_2",
        "build_example_3",
        "build_example_4"
    }
    name = "b"
.end annotation


# instance fields
.field public dexLib:Ljava/lang/String;
    .annotation runtime Lcom/reandroid/jcommand/annotations/ChoiceArg;
        description = "dex_lib"
        name = "-dex-lib"
        values = {
            "internal",
            "jf"
        }
    .end annotation
.end field

.field public dexProfile:Z
    .annotation runtime Lcom/reandroid/jcommand/annotations/OptionArg;
        description = "encode_dex_profile"
        flag = true
        name = "-dex-profile"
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

.field public noCache:Z
    .annotation runtime Lcom/reandroid/jcommand/annotations/OptionArg;
        description = "build_no_cache"
        flag = true
        name = "-no-cache"
    .end annotation
.end field

.field public resDirName:Ljava/lang/String;
    .annotation runtime Lcom/reandroid/jcommand/annotations/OptionArg;
        description = "res_dir_name"
        name = "-res-dir"
    .end annotation
.end field

.field public signaturesDirectory:Ljava/io/File;
    .annotation runtime Lcom/reandroid/jcommand/annotations/OptionArg;
        description = "signatures_path"
        name = "-sig"
    .end annotation
.end field

.field public type:Ljava/lang/String;
    .annotation runtime Lcom/reandroid/jcommand/annotations/ChoiceArg;
        description = "build_types"
        name = "-t"
        values = {
            "xml",
            "json",
            "raw",
            "sig"
        }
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
    .locals 1

    invoke-direct {p0}, Lcom/reandroid/apkeditor/OptionsWithFramework;-><init>()V

    const-string v0, "internal"

    iput-object v0, p0, Lcom/reandroid/apkeditor/compile/BuildOptions;->dexLib:Ljava/lang/String;

    return-void
.end method

.method private evaluateInputDirectoryType()V
    .locals 2

    iget-object v0, p0, Lcom/reandroid/apkeditor/compile/BuildOptions;->type:Ljava/lang/String;

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/reandroid/apkeditor/compile/BuildOptions;->inputFile:Ljava/io/File;

    invoke-static {v0}, Lcom/reandroid/apkeditor/compile/BuildOptions;->isRawInputDirectory(Ljava/io/File;)Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v0, "raw"

    goto :goto_0

    :cond_1
    invoke-static {v0}, Lcom/reandroid/apkeditor/compile/BuildOptions;->isJsonInputDirectory(Ljava/io/File;)Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object v0, p0, Lcom/reandroid/apkeditor/compile/BuildOptions;->inputFile:Ljava/io/File;

    invoke-static {v0}, Lcom/reandroid/apkeditor/compile/BuildOptions;->getJsonInDir(Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    iput-object v0, p0, Lcom/reandroid/apkeditor/compile/BuildOptions;->inputFile:Ljava/io/File;

    const-string v0, "json"

    goto :goto_0

    :cond_2
    invoke-static {v0}, Lcom/reandroid/apkeditor/compile/BuildOptions;->isXmlInputDirectory(Ljava/io/File;)Z

    move-result v1

    if-eqz v1, :cond_3

    const-string v0, "xml"

    goto :goto_0

    :cond_3
    iget-object v1, p0, Lcom/reandroid/apkeditor/compile/BuildOptions;->signaturesDirectory:Ljava/io/File;

    if-eqz v1, :cond_4

    const-string v0, "sig"

    :goto_0
    iput-object v0, p0, Lcom/reandroid/apkeditor/compile/BuildOptions;->type:Ljava/lang/String;

    return-void

    :cond_4
    new-instance p0, Lcom/reandroid/jcommand/exceptions/CommandException;

    const-string v1, "unknown_build_directory"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-direct {p0, v1, v0}, Lcom/reandroid/jcommand/exceptions/CommandException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p0
.end method

.method private static getJsonInDir(Ljava/io/File;)Ljava/io/File;
    .locals 5

    invoke-static {p0}, Lcom/reandroid/apkeditor/compile/BuildOptions;->isModuleDir(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p0

    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_3

    array-length v1, v0

    if-eqz v1, :cond_3

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v3, v0, v2

    invoke-static {v3}, Lcom/reandroid/apkeditor/compile/BuildOptions;->isModuleDir(Ljava/io/File;)Z

    move-result v4

    if-eqz v4, :cond_1

    return-object v3

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    new-instance v0, Lcom/reandroid/jcommand/exceptions/CommandException;

    const-string v1, "Invalid directory: \'%s\', missing file \"uncompressed-files.json\""

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Lcom/reandroid/jcommand/exceptions/CommandException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0

    :cond_3
    new-instance v0, Lcom/reandroid/jcommand/exceptions/CommandException;

    const-string v1, "Empty directory: %s"

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Lcom/reandroid/jcommand/exceptions/CommandException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0
.end method

.method private static isJsonInputDirectory(Ljava/io/File;)Z
    .locals 5

    invoke-static {p0}, Lcom/reandroid/apkeditor/compile/BuildOptions;->isModuleDir(Ljava/io/File;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_1

    return v0

    :cond_1
    array-length v2, p0

    move v3, v0

    :goto_0
    if-ge v3, v2, :cond_3

    aget-object v4, p0, v3

    invoke-static {v4}, Lcom/reandroid/apkeditor/compile/BuildOptions;->isModuleDir(Ljava/io/File;)Z

    move-result v4

    if-eqz v4, :cond_2

    return v1

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    return v0
.end method

.method private static isModuleDir(Ljava/io/File;)Z
    .locals 2

    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/reandroid/app/AndroidManifest;->FILE_NAME_JSON:Ljava/lang/String;

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result p0

    return p0
.end method

.method private static isRawInputDirectory(Ljava/io/File;)Z
    .locals 2

    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/reandroid/app/AndroidManifest;->FILE_NAME_BIN:Ljava/lang/String;

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-nez v1, :cond_0

    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/reandroid/arsc/chunk/TableBlock;->FILE_NAME:Ljava/lang/String;

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    :cond_0
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result p0

    return p0
.end method

.method private static isXmlInputDirectory(Ljava/io/File;)Z
    .locals 2

    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/reandroid/app/AndroidManifest;->FILE_NAME:Ljava/lang/String;

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result p0

    return p0
.end method

.method private validateSignaturesDirectory()V
    .locals 3

    const-string v0, "sig"

    iget-object v1, p0, Lcom/reandroid/apkeditor/compile/BuildOptions;->type:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    iget-object v1, p0, Lcom/reandroid/apkeditor/compile/BuildOptions;->signaturesDirectory:Ljava/io/File;

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    invoke-virtual {p0, v1, v2, v0}, Lcom/reandroid/apkeditor/compile/BuildOptions;->validateInputFile(Ljava/io/File;ZZ)V

    return-void

    :cond_0
    new-instance p0, Lcom/reandroid/jcommand/exceptions/CommandException;

    const-string v0, "missing_sig_directory"

    new-array v1, v2, [Ljava/lang/Object;

    invoke-direct {p0, v0, v1}, Lcom/reandroid/jcommand/exceptions/CommandException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p0

    :cond_1
    if-nez v1, :cond_2

    return-void

    :cond_2
    new-instance p0, Lcom/reandroid/jcommand/exceptions/CommandException;

    const-string v0, "invalid_sig_parameter_combination"

    new-array v1, v2, [Ljava/lang/Object;

    invoke-direct {p0, v0, v1}, Lcom/reandroid/jcommand/exceptions/CommandException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p0
.end method


# virtual methods
.method public generateOutputFromInput(Ljava/io/File;)Ljava/io/File;
    .locals 1

    const-string v0, "_out.apk"

    invoke-virtual {p0, p1, v0}, Lcom/reandroid/apkeditor/compile/BuildOptions;->generateOutputFromInput(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    return-object p0
.end method

.method public getExtractNativeLibs()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/apkeditor/compile/BuildOptions;->extractNativeLibs:Ljava/lang/String;

    if-nez p0, :cond_0

    const-string p0, "manifest"

    :cond_0
    return-object p0
.end method

.method public bridge synthetic newCommandExecutor()Lcom/reandroid/apkeditor/CommandExecutor;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/apkeditor/compile/BuildOptions;->newCommandExecutor()Lcom/reandroid/apkeditor/compile/Builder;

    move-result-object p0

    return-object p0
.end method

.method public newCommandExecutor()Lcom/reandroid/apkeditor/compile/Builder;
    .locals 1

    new-instance v0, Lcom/reandroid/apkeditor/compile/Builder;

    invoke-direct {v0, p0}, Lcom/reandroid/apkeditor/compile/Builder;-><init>(Lcom/reandroid/apkeditor/compile/BuildOptions;)V

    return-object v0
.end method

.method public validateInput(ZZ)V
    .locals 0

    const-string p1, "sig"

    iget-object p2, p0, Lcom/reandroid/apkeditor/compile/BuildOptions;->type:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    xor-int/lit8 p2, p1, 0x1

    invoke-super {p0, p1, p2}, Lcom/reandroid/apkeditor/OptionsWithFramework;->validateInput(ZZ)V

    invoke-direct {p0}, Lcom/reandroid/apkeditor/compile/BuildOptions;->evaluateInputDirectoryType()V

    invoke-direct {p0}, Lcom/reandroid/apkeditor/compile/BuildOptions;->validateSignaturesDirectory()V

    return-void
.end method

.method public validateOutput(Z)V
    .locals 0

    const/4 p1, 0x1

    invoke-super {p0, p1}, Lcom/reandroid/apkeditor/OptionsWithFramework;->validateOutput(Z)V

    return-void
.end method
