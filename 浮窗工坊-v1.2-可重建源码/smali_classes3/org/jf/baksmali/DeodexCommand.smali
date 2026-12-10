.class public Lorg/jf/baksmali/DeodexCommand;
.super Lorg/jf/baksmali/DisassembleCommand;
.source "DeodexCommand.java"


# annotations
.annotation runtime Lcom/beust/jcommander/Parameters;
    commandDescription = "Deodexes an odex/oat file"
.end annotation

.annotation runtime Lorg/jf/util/jcommander/ExtendedParameters;
    commandAliases = {
        "de",
        "x"
    }
    commandName = "deodex"
.end annotation


# instance fields
.field protected checkPackagePrivateArgument:Lorg/jf/baksmali/AnalysisArguments$CheckPackagePrivateArgument;
    .annotation runtime Lcom/beust/jcommander/ParametersDelegate;
    .end annotation
.end field

.field private inlineTable:Ljava/lang/String;
    .annotation runtime Lcom/beust/jcommander/Parameter;
        description = "Specify a file containing a custom inline method table to use. See the \"deodexerant\" tool in the smali github repository to dump the inline method table from a device that uses dalvik."
        names = {
            "--inline-table",
            "--inline",
            "--it"
        }
    .end annotation

    .annotation runtime Lorg/jf/util/jcommander/ExtendedParameter;
        argumentNames = {
            "file"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/beust/jcommander/JCommander;",
            ">;)V"
        }
    .end annotation

    .line 67
    invoke-direct {p0, p1}, Lorg/jf/baksmali/DisassembleCommand;-><init>(Ljava/util/List;)V

    .line 56
    new-instance p1, Lorg/jf/baksmali/AnalysisArguments$CheckPackagePrivateArgument;

    invoke-direct {p1}, Lorg/jf/baksmali/AnalysisArguments$CheckPackagePrivateArgument;-><init>()V

    iput-object p1, p0, Lorg/jf/baksmali/DeodexCommand;->checkPackagePrivateArgument:Lorg/jf/baksmali/AnalysisArguments$CheckPackagePrivateArgument;

    return-void
.end method


# virtual methods
.method protected getOptions()Lorg/jf/baksmali/BaksmaliOptions;
    .locals 5

    .line 72
    invoke-super {p0}, Lorg/jf/baksmali/DisassembleCommand;->getOptions()Lorg/jf/baksmali/BaksmaliOptions;

    move-result-object v0

    const/4 v1, 0x1

    .line 74
    iput-boolean v1, v0, Lorg/jf/baksmali/BaksmaliOptions;->deodex:Z

    .line 76
    iget-object v1, p0, Lorg/jf/baksmali/DeodexCommand;->dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    instance-of v1, v1, Lorg/jf/dexlib2/dexbacked/DexBackedOdexFile;

    if-eqz v1, :cond_2

    .line 77
    iget-object v1, p0, Lorg/jf/baksmali/DeodexCommand;->inlineTable:Ljava/lang/String;

    if-nez v1, :cond_0

    .line 78
    iget-object p0, p0, Lorg/jf/baksmali/DeodexCommand;->dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    check-cast p0, Lorg/jf/dexlib2/dexbacked/DexBackedOdexFile;

    .line 79
    invoke-virtual {p0}, Lorg/jf/dexlib2/dexbacked/DexBackedOdexFile;->getOdexVersion()I

    move-result p0

    .line 78
    invoke-static {p0}, Lorg/jf/dexlib2/analysis/InlineMethodResolver;->createInlineMethodResolver(I)Lorg/jf/dexlib2/analysis/InlineMethodResolver;

    move-result-object p0

    iput-object p0, v0, Lorg/jf/baksmali/BaksmaliOptions;->inlineResolver:Lorg/jf/dexlib2/analysis/InlineMethodResolver;

    return-object v0

    .line 81
    :cond_0
    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lorg/jf/baksmali/DeodexCommand;->inlineTable:Ljava/lang/String;

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 82
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    const/4 v3, -0x1

    if-nez v2, :cond_1

    .line 83
    sget-object v2, Ljava/lang/System;->err:Ljava/io/PrintStream;

    iget-object p0, p0, Lorg/jf/baksmali/DeodexCommand;->inlineTable:Ljava/lang/String;

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v4, "Could not find file: %s"

    invoke-static {v4, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 84
    invoke-static {v3}, Ljava/lang/System;->exit(I)V

    .line 87
    :cond_1
    :try_start_0
    new-instance p0, Lorg/jf/dexlib2/analysis/CustomInlineMethodResolver;

    iget-object v2, v0, Lorg/jf/baksmali/BaksmaliOptions;->classPath:Lorg/jf/dexlib2/analysis/ClassPath;

    invoke-direct {p0, v2, v1}, Lorg/jf/dexlib2/analysis/CustomInlineMethodResolver;-><init>(Lorg/jf/dexlib2/analysis/ClassPath;Ljava/io/File;)V

    iput-object p0, v0, Lorg/jf/baksmali/BaksmaliOptions;->inlineResolver:Lorg/jf/dexlib2/analysis/InlineMethodResolver;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception p0

    .line 89
    sget-object v2, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v4, "Error while reading file: %s"

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v4, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 90
    sget-object v1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {p0, v1}, Ljava/io/IOException;->printStackTrace(Ljava/io/PrintStream;)V

    .line 91
    invoke-static {v3}, Ljava/lang/System;->exit(I)V

    :cond_2
    return-object v0
.end method

.method protected needsClassPath()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method protected shouldCheckPackagePrivateAccess()Z
    .locals 0

    .line 101
    iget-object p0, p0, Lorg/jf/baksmali/DeodexCommand;->checkPackagePrivateArgument:Lorg/jf/baksmali/AnalysisArguments$CheckPackagePrivateArgument;

    iget-boolean p0, p0, Lorg/jf/baksmali/AnalysisArguments$CheckPackagePrivateArgument;->checkPackagePrivateAccess:Z

    return p0
.end method

.method protected showDeodexWarning()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method
