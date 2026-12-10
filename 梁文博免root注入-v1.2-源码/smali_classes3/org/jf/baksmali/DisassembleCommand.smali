.class public Lorg/jf/baksmali/DisassembleCommand;
.super Lorg/jf/baksmali/DexInputCommand;


# annotations
.annotation runtime Lcom/beust/jcommander/Parameters;
    commandDescription = "Disassembles a dex file."
.end annotation

.annotation runtime Lorg/jf/util/jcommander/ExtendedParameters;
    commandAliases = {
        "dis",
        "d"
    }
    commandName = "disassemble"
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z


# instance fields
.field private accessorComments:Z
    .annotation runtime Lcom/beust/jcommander/Parameter;
        arity = 0x1
        description = "Generate helper comments for synthetic accessors. True by default, use --accessor-comments=false to disable."
        names = {
            "--accessor-comments",
            "--ac"
        }
    .end annotation

    .annotation runtime Lorg/jf/util/jcommander/ExtendedParameter;
        argumentNames = {
            "boolean"
        }
    .end annotation
.end field

.field private allowOdex:Z
    .annotation runtime Lcom/beust/jcommander/Parameter;
        description = "Allows odex opcodes to be disassembled, even if the result won\'t be able to be reassembled."
        names = {
            "--allow-odex-opcodes"
        }
    .end annotation
.end field

.field protected analysisArguments:Lorg/jf/baksmali/AnalysisArguments;
    .annotation runtime Lcom/beust/jcommander/ParametersDelegate;
    .end annotation
.end field

.field private classes:Ljava/util/List;
    .annotation runtime Lcom/beust/jcommander/Parameter;
        description = "A comma separated list of classes. Only disassemble these classes"
        names = {
            "--classes"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation runtime Lorg/jf/util/jcommander/ExtendedParameter;
        argumentNames = {
            "classes"
        }
    .end annotation
.end field

.field private codeOffsets:Z
    .annotation runtime Lcom/beust/jcommander/Parameter;
        description = "Add a comment before each instruction with it\'s code offset within the method."
        names = {
            "--code-offsets",
            "--offsets",
            "--off"
        }
    .end annotation
.end field

.field private debugInfo:Z
    .annotation runtime Lcom/beust/jcommander/Parameter;
        arity = 0x1
        description = "Whether to include debug information in the output (.local, .param, .line, etc.). True by default, use --debug-info=false to disable."
        names = {
            "--debug-info",
            "--di"
        }
    .end annotation

    .annotation runtime Lorg/jf/util/jcommander/ExtendedParameter;
        argumentNames = {
            "boolean"
        }
    .end annotation
.end field

.field private dumpMarkers:Z
    .annotation runtime Lcom/beust/jcommander/Parameter;
        description = "Dump markers to file"
        names = {
            "--dump-markers",
            "--markers"
        }
    .end annotation
.end field

.field private help:Z
    .annotation runtime Lcom/beust/jcommander/Parameter;
        description = "Show usage information for this command."
        help = true
        names = {
            "-h",
            "-?",
            "--help"
        }
    .end annotation
.end field

.field private implicitReferences:Z
    .annotation runtime Lcom/beust/jcommander/Parameter;
        description = "Use implicit method and field references (without the class name) for methods and fields from the current class."
        names = {
            "--implicit-references",
            "--implicit",
            "--ir"
        }
    .end annotation
.end field

.field private jobs:I
    .annotation runtime Lcom/beust/jcommander/Parameter;
        description = "The number of threads to use. Defaults to the number of cores available."
        names = {
            "-j",
            "--jobs"
        }
        validateWith = Lcom/beust/jcommander/validators/PositiveInteger;
    .end annotation

    .annotation runtime Lorg/jf/util/jcommander/ExtendedParameter;
        argumentNames = {
            "n"
        }
    .end annotation
.end field

.field private localsDirective:Z
    .annotation runtime Lcom/beust/jcommander/Parameter;
        description = "When disassembling, output the .locals directive with the number of non-parameter registers instead of the .registers directive with the total number of registers."
        names = {
            "-l",
            "--use-locals"
        }
    .end annotation
.end field

.field private normalizeVirtualMethods:Z
    .annotation runtime Lcom/beust/jcommander/Parameter;
        description = "Normalize virtual method references to use the base class where the method is originally declared."
        names = {
            "--normalize-virtual-methods",
            "--norm",
            "--nvm"
        }
    .end annotation
.end field

.field private outputDir:Ljava/lang/String;
    .annotation runtime Lcom/beust/jcommander/Parameter;
        description = "The directory to write the disassembled files to."
        names = {
            "-o",
            "--output"
        }
    .end annotation

    .annotation runtime Lorg/jf/util/jcommander/ExtendedParameter;
        argumentNames = {
            "dir"
        }
    .end annotation
.end field

.field private parameterRegisters:Z
    .annotation runtime Lcom/beust/jcommander/Parameter;
        arity = 0x1
        description = "Use the pNN syntax for registers that refer to a method parameter on method entry. True by default, use --parameter-registers=false to disable."
        names = {
            "--parameter-registers",
            "--preg",
            "--pr"
        }
    .end annotation

    .annotation runtime Lorg/jf/util/jcommander/ExtendedParameter;
        argumentNames = {
            "boolean"
        }
    .end annotation
.end field

.field private registerInfoTypes:Ljava/util/List;
    .annotation runtime Lcom/beust/jcommander/Parameter;
        description = "Add comments before/after each instruction with information about register types. The value is a comma-separated list of any of ALL, ALLPRE, ALLPOST, ARGS, DEST, MERGE and FULLMERGE. See \"baksmali help register-info\" for more information."
        names = {
            "-r",
            "--register-info"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation runtime Lorg/jf/util/jcommander/ExtendedParameter;
        argumentNames = {
            "register info specifier"
        }
    .end annotation
.end field

.field private resourceIdFiles:Ljava/util/List;
    .annotation runtime Lcom/beust/jcommander/Parameter;
        arity = 0x2
        description = "This will attempt to find any resource id references within the bytecode and add a comment with the name of the resource being referenced. The parameter accepts 2 values:an arbitrary resource prefix and the path to a public.xml file. For example: --resolve-resources android.R framework/res/values/public.xml. This option can be specified multiple times to provide resources from multiple packages."
        names = {
            "--resolve-resources",
            "--rr"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation runtime Lorg/jf/util/jcommander/ExtendedParameter;
        argumentNames = {
            "resource prefix",
            "public.xml file"
        }
    .end annotation
.end field

.field private sequentialLabels:Z
    .annotation runtime Lcom/beust/jcommander/Parameter;
        description = "Create label names using a sequential numbering scheme per label type, rather than using the bytecode address."
        names = {
            "--sequential-labels",
            "--seq",
            "--sl"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/beust/jcommander/JCommander;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0, p1}, Lorg/jf/baksmali/DexInputCommand;-><init>(Ljava/util/List;)V

    new-instance p1, Lorg/jf/baksmali/AnalysisArguments;

    invoke-direct {p1}, Lorg/jf/baksmali/AnalysisArguments;-><init>()V

    iput-object p1, p0, Lorg/jf/baksmali/DisassembleCommand;->analysisArguments:Lorg/jf/baksmali/AnalysisArguments;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lorg/jf/baksmali/DisassembleCommand;->debugInfo:Z

    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/jf/baksmali/DisassembleCommand;->codeOffsets:Z

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lorg/jf/baksmali/DisassembleCommand;->resourceIdFiles:Ljava/util/List;

    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Runtime;->availableProcessors()I

    move-result v1

    iput v1, p0, Lorg/jf/baksmali/DisassembleCommand;->jobs:I

    iput-boolean v0, p0, Lorg/jf/baksmali/DisassembleCommand;->localsDirective:Z

    iput-boolean p1, p0, Lorg/jf/baksmali/DisassembleCommand;->accessorComments:Z

    iput-boolean v0, p0, Lorg/jf/baksmali/DisassembleCommand;->normalizeVirtualMethods:Z

    const-string v1, "out"

    iput-object v1, p0, Lorg/jf/baksmali/DisassembleCommand;->outputDir:Ljava/lang/String;

    iput-boolean p1, p0, Lorg/jf/baksmali/DisassembleCommand;->parameterRegisters:Z

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lorg/jf/baksmali/DisassembleCommand;->registerInfoTypes:Ljava/util/List;

    iput-boolean v0, p0, Lorg/jf/baksmali/DisassembleCommand;->sequentialLabels:Z

    iput-boolean v0, p0, Lorg/jf/baksmali/DisassembleCommand;->implicitReferences:Z

    iput-boolean v0, p0, Lorg/jf/baksmali/DisassembleCommand;->allowOdex:Z

    const/4 p1, 0x0

    iput-object p1, p0, Lorg/jf/baksmali/DisassembleCommand;->classes:Ljava/util/List;

    iput-boolean v0, p0, Lorg/jf/baksmali/DisassembleCommand;->dumpMarkers:Z

    return-void
.end method


# virtual methods
.method protected getOptions()Lorg/jf/baksmali/BaksmaliOptions;
    .locals 11

    const-string v0, "Error while loading resource files:"

    iget-object v1, p0, Lorg/jf/baksmali/DisassembleCommand;->dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    if-eqz v1, :cond_f

    new-instance v1, Lorg/jf/baksmali/BaksmaliOptions;

    invoke-direct {v1}, Lorg/jf/baksmali/BaksmaliOptions;-><init>()V

    invoke-virtual {p0}, Lorg/jf/baksmali/DisassembleCommand;->needsClassPath()Z

    move-result v2

    const/4 v3, -0x1

    if-eqz v2, :cond_0

    :try_start_0
    iget-object v2, p0, Lorg/jf/baksmali/DisassembleCommand;->analysisArguments:Lorg/jf/baksmali/AnalysisArguments;

    iget-object v4, p0, Lorg/jf/baksmali/DisassembleCommand;->inputFile:Ljava/io/File;

    invoke-virtual {v4}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v4

    invoke-virtual {v4}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v4

    iget-object v5, p0, Lorg/jf/baksmali/DisassembleCommand;->dexEntry:Lorg/jf/dexlib2/iface/MultiDexContainer$DexEntry;

    invoke-virtual {p0}, Lorg/jf/baksmali/DisassembleCommand;->shouldCheckPackagePrivateAccess()Z

    move-result v6

    invoke-virtual {v2, v4, v5, v6}, Lorg/jf/baksmali/AnalysisArguments;->loadClassPathForDexFile(Ljava/io/File;Lorg/jf/dexlib2/iface/MultiDexContainer$DexEntry;Z)Lorg/jf/dexlib2/analysis/ClassPath;

    move-result-object v2

    iput-object v2, v1, Lorg/jf/baksmali/BaksmaliOptions;->classPath:Lorg/jf/dexlib2/analysis/ClassPath;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v2

    sget-object v4, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v5, "\n\nError occurred while loading class path files. Aborting."

    invoke-virtual {v4, v5}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    sget-object v4, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v2, v4}, Ljava/lang/Exception;->printStackTrace(Ljava/io/PrintStream;)V

    invoke-static {v3}, Ljava/lang/System;->exit(I)V

    :cond_0
    :goto_0
    iget-object v2, p0, Lorg/jf/baksmali/DisassembleCommand;->resourceIdFiles:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    const/4 v4, 0x0

    if-nez v2, :cond_3

    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    move v5, v4

    :goto_1
    iget-object v6, p0, Lorg/jf/baksmali/DisassembleCommand;->resourceIdFiles:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    if-ge v5, v6, :cond_2

    iget-object v6, p0, Lorg/jf/baksmali/DisassembleCommand;->resourceIdFiles:Ljava/util/List;

    invoke-interface {v6, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    iget-object v7, p0, Lorg/jf/baksmali/DisassembleCommand;->resourceIdFiles:Ljava/util/List;

    add-int/lit8 v8, v5, 0x1

    invoke-interface {v7, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    new-instance v8, Ljava/io/File;

    invoke-direct {v8, v7}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8}, Ljava/io/File;->exists()Z

    move-result v7

    if-nez v7, :cond_1

    sget-object v7, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v9, "Can\'t find file: %s"

    filled-new-array {v8}, [Ljava/lang/Object;

    move-result-object v10

    invoke-static {v9, v10}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    invoke-static {v3}, Ljava/lang/System;->exit(I)V

    :cond_1
    invoke-interface {v2, v6, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v5, v5, 0x2

    goto :goto_1

    :cond_2
    :try_start_1
    invoke-virtual {v1, v2}, Lorg/jf/baksmali/BaksmaliOptions;->loadResourceIds(Ljava/util/Map;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Lorg/xml/sax/SAXException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_2

    :catch_1
    move-exception v2

    sget-object v5, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v5, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v2, v0}, Lorg/xml/sax/SAXException;->printStackTrace(Ljava/io/PrintStream;)V

    invoke-static {v3}, Ljava/lang/System;->exit(I)V

    goto :goto_2

    :catch_2
    move-exception v2

    sget-object v5, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v5, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v2, v0}, Ljava/io/IOException;->printStackTrace(Ljava/io/PrintStream;)V

    invoke-static {v3}, Ljava/lang/System;->exit(I)V

    :cond_3
    :goto_2
    iget-boolean v0, p0, Lorg/jf/baksmali/DisassembleCommand;->parameterRegisters:Z

    iput-boolean v0, v1, Lorg/jf/baksmali/BaksmaliOptions;->parameterRegisters:Z

    iget-boolean v0, p0, Lorg/jf/baksmali/DisassembleCommand;->localsDirective:Z

    iput-boolean v0, v1, Lorg/jf/baksmali/BaksmaliOptions;->localsDirective:Z

    iget-boolean v0, p0, Lorg/jf/baksmali/DisassembleCommand;->sequentialLabels:Z

    iput-boolean v0, v1, Lorg/jf/baksmali/BaksmaliOptions;->sequentialLabels:Z

    iget-boolean v0, p0, Lorg/jf/baksmali/DisassembleCommand;->debugInfo:Z

    iput-boolean v0, v1, Lorg/jf/baksmali/BaksmaliOptions;->debugInfo:Z

    iget-boolean v0, p0, Lorg/jf/baksmali/DisassembleCommand;->codeOffsets:Z

    iput-boolean v0, v1, Lorg/jf/baksmali/BaksmaliOptions;->codeOffsets:Z

    iget-boolean v0, p0, Lorg/jf/baksmali/DisassembleCommand;->accessorComments:Z

    iput-boolean v0, v1, Lorg/jf/baksmali/BaksmaliOptions;->accessorComments:Z

    iget-boolean v0, p0, Lorg/jf/baksmali/DisassembleCommand;->implicitReferences:Z

    iput-boolean v0, v1, Lorg/jf/baksmali/BaksmaliOptions;->implicitReferences:Z

    iget-boolean v0, p0, Lorg/jf/baksmali/DisassembleCommand;->normalizeVirtualMethods:Z

    iput-boolean v0, v1, Lorg/jf/baksmali/BaksmaliOptions;->normalizeVirtualMethods:Z

    iput v4, v1, Lorg/jf/baksmali/BaksmaliOptions;->registerInfo:I

    iget-object v0, p0, Lorg/jf/baksmali/DisassembleCommand;->registerInfoTypes:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_4
    :goto_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v4, 0x1

    if-eqz v2, :cond_c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    const-string v5, "ALL"

    invoke-virtual {v2, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_5

    iget v2, v1, Lorg/jf/baksmali/BaksmaliOptions;->registerInfo:I

    or-int/2addr v2, v4

    iput v2, v1, Lorg/jf/baksmali/BaksmaliOptions;->registerInfo:I

    goto/16 :goto_4

    :cond_5
    const-string v4, "ALLPRE"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_6

    iget v2, v1, Lorg/jf/baksmali/BaksmaliOptions;->registerInfo:I

    or-int/lit8 v2, v2, 0x2

    iput v2, v1, Lorg/jf/baksmali/BaksmaliOptions;->registerInfo:I

    goto :goto_4

    :cond_6
    const-string v4, "ALLPOST"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_7

    iget v2, v1, Lorg/jf/baksmali/BaksmaliOptions;->registerInfo:I

    or-int/lit8 v2, v2, 0x4

    iput v2, v1, Lorg/jf/baksmali/BaksmaliOptions;->registerInfo:I

    goto :goto_4

    :cond_7
    const-string v4, "ARGS"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_8

    iget v2, v1, Lorg/jf/baksmali/BaksmaliOptions;->registerInfo:I

    or-int/lit8 v2, v2, 0x8

    iput v2, v1, Lorg/jf/baksmali/BaksmaliOptions;->registerInfo:I

    goto :goto_4

    :cond_8
    const-string v4, "DEST"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_9

    iget v2, v1, Lorg/jf/baksmali/BaksmaliOptions;->registerInfo:I

    or-int/lit8 v2, v2, 0x10

    iput v2, v1, Lorg/jf/baksmali/BaksmaliOptions;->registerInfo:I

    goto :goto_4

    :cond_9
    const-string v4, "MERGE"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_a

    iget v2, v1, Lorg/jf/baksmali/BaksmaliOptions;->registerInfo:I

    or-int/lit8 v2, v2, 0x20

    iput v2, v1, Lorg/jf/baksmali/BaksmaliOptions;->registerInfo:I

    goto :goto_4

    :cond_a
    const-string v4, "FULLMERGE"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_b

    iget v2, v1, Lorg/jf/baksmali/BaksmaliOptions;->registerInfo:I

    or-int/lit8 v2, v2, 0x40

    iput v2, v1, Lorg/jf/baksmali/BaksmaliOptions;->registerInfo:I

    goto :goto_4

    :cond_b
    sget-object v4, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v5, "Invalid register info type: %s"

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v5, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    invoke-virtual {p0}, Lorg/jf/baksmali/DisassembleCommand;->usage()V

    invoke-static {v3}, Ljava/lang/System;->exit(I)V

    :goto_4
    iget v2, v1, Lorg/jf/baksmali/BaksmaliOptions;->registerInfo:I

    and-int/lit8 v2, v2, 0x40

    if-eqz v2, :cond_4

    iget v2, v1, Lorg/jf/baksmali/BaksmaliOptions;->registerInfo:I

    and-int/lit8 v2, v2, -0x21

    iput v2, v1, Lorg/jf/baksmali/BaksmaliOptions;->registerInfo:I

    goto/16 :goto_3

    :cond_c
    iget-boolean v0, p0, Lorg/jf/baksmali/DisassembleCommand;->accessorComments:Z

    if-eqz v0, :cond_d

    new-instance v0, Lorg/jf/dexlib2/util/SyntheticAccessorResolver;

    iget-object v2, p0, Lorg/jf/baksmali/DisassembleCommand;->dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {v2}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->getOpcodes()Lorg/jf/dexlib2/Opcodes;

    move-result-object v2

    iget-object v3, p0, Lorg/jf/baksmali/DisassembleCommand;->dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {v3}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->getClasses()Ljava/util/Set;

    move-result-object v3

    invoke-direct {v0, v2, v3}, Lorg/jf/dexlib2/util/SyntheticAccessorResolver;-><init>(Lorg/jf/dexlib2/Opcodes;Ljava/lang/Iterable;)V

    iput-object v0, v1, Lorg/jf/baksmali/BaksmaliOptions;->syntheticAccessorResolver:Lorg/jf/dexlib2/util/SyntheticAccessorResolver;

    :cond_d
    iget-boolean v0, p0, Lorg/jf/baksmali/DisassembleCommand;->allowOdex:Z

    if-eqz v0, :cond_e

    iput-boolean v4, v1, Lorg/jf/baksmali/BaksmaliOptions;->allowOdex:Z

    :cond_e
    iget-boolean p0, p0, Lorg/jf/baksmali/DisassembleCommand;->dumpMarkers:Z

    iput-boolean p0, v1, Lorg/jf/baksmali/BaksmaliOptions;->dumpMarkers:Z

    return-object v1

    :cond_f
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "You must call loadDexFile first"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method protected needsClassPath()Z
    .locals 1

    iget-object v0, p0, Lorg/jf/baksmali/DisassembleCommand;->registerInfoTypes:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-boolean p0, p0, Lorg/jf/baksmali/DisassembleCommand;->normalizeVirtualMethods:Z

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public run()V
    .locals 6

    iget-boolean v0, p0, Lorg/jf/baksmali/DisassembleCommand;->help:Z

    if-nez v0, :cond_6

    iget-object v0, p0, Lorg/jf/baksmali/DisassembleCommand;->inputList:Ljava/util/List;

    if-eqz v0, :cond_6

    iget-object v0, p0, Lorg/jf/baksmali/DisassembleCommand;->inputList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_6

    iget-object v0, p0, Lorg/jf/baksmali/DisassembleCommand;->inputList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_0

    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v1, "Too many files specified"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    invoke-virtual {p0}, Lorg/jf/baksmali/DisassembleCommand;->usage()V

    return-void

    :cond_0
    iget-object v0, p0, Lorg/jf/baksmali/DisassembleCommand;->inputList:Ljava/util/List;

    const/4 v2, 0x0

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p0, v0}, Lorg/jf/baksmali/DisassembleCommand;->loadDexFile(Ljava/lang/String;)V

    invoke-virtual {p0}, Lorg/jf/baksmali/DisassembleCommand;->showDeodexWarning()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lorg/jf/baksmali/DisassembleCommand;->dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {v0}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->supportsOptimizedOpcodes()Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v2, "Warning: You are disassembling an odex/oat file without deodexing it. You won\'t be able to re-assemble the results unless you deodex it. See \"baksmali help deodex\""

    invoke-static {}, Lorg/jf/util/ConsoleUtil;->getConsoleWidth()I

    move-result v3

    invoke-static {v0, v2, v3}, Lorg/jf/util/StringWrapper;->printWrappedString(Ljava/io/PrintStream;Ljava/lang/String;I)V

    :cond_1
    new-instance v0, Ljava/io/File;

    iget-object v2, p0, Lorg/jf/baksmali/DisassembleCommand;->outputDir:Ljava/lang/String;

    invoke-direct {v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v2

    const/4 v3, -0x1

    if-nez v2, :cond_2

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    move-result v2

    if-nez v2, :cond_2

    sget-object v2, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Can\'t create the output directory "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v5, p0, Lorg/jf/baksmali/DisassembleCommand;->outputDir:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    invoke-static {v3}, Ljava/lang/System;->exit(I)V

    :cond_2
    iget-object v2, p0, Lorg/jf/baksmali/DisassembleCommand;->analysisArguments:Lorg/jf/baksmali/AnalysisArguments;

    iget-object v2, v2, Lorg/jf/baksmali/AnalysisArguments;->classPathDirectories:Ljava/util/List;

    if-eqz v2, :cond_3

    iget-object v2, p0, Lorg/jf/baksmali/DisassembleCommand;->analysisArguments:Lorg/jf/baksmali/AnalysisArguments;

    iget-object v2, v2, Lorg/jf/baksmali/AnalysisArguments;->classPathDirectories:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_4

    :cond_3
    iget-object v2, p0, Lorg/jf/baksmali/DisassembleCommand;->analysisArguments:Lorg/jf/baksmali/AnalysisArguments;

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v4, v2, Lorg/jf/baksmali/AnalysisArguments;->classPathDirectories:Ljava/util/List;

    iget-object v1, p0, Lorg/jf/baksmali/DisassembleCommand;->analysisArguments:Lorg/jf/baksmali/AnalysisArguments;

    iget-object v1, v1, Lorg/jf/baksmali/AnalysisArguments;->classPathDirectories:Ljava/util/List;

    iget-object v2, p0, Lorg/jf/baksmali/DisassembleCommand;->inputFile:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_4
    iget-object v1, p0, Lorg/jf/baksmali/DisassembleCommand;->dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    iget v2, p0, Lorg/jf/baksmali/DisassembleCommand;->jobs:I

    invoke-virtual {p0}, Lorg/jf/baksmali/DisassembleCommand;->getOptions()Lorg/jf/baksmali/BaksmaliOptions;

    move-result-object v4

    iget-object p0, p0, Lorg/jf/baksmali/DisassembleCommand;->classes:Ljava/util/List;

    invoke-static {v1, v0, v2, v4, p0}, Lorg/jf/baksmali/Baksmali;->disassembleDexFile(Lorg/jf/dexlib2/iface/DexFile;Ljava/io/File;ILorg/jf/baksmali/BaksmaliOptions;Ljava/util/List;)Z

    move-result p0

    if-nez p0, :cond_5

    invoke-static {v3}, Ljava/lang/System;->exit(I)V

    :cond_5
    return-void

    :cond_6
    invoke-virtual {p0}, Lorg/jf/baksmali/DisassembleCommand;->usage()V

    return-void
.end method

.method protected shouldCheckPackagePrivateAccess()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method protected showDeodexWarning()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method
