.class public Lorg/jf/baksmali/AnalysisArguments;
.super Ljava/lang/Object;
.source "AnalysisArguments.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/jf/baksmali/AnalysisArguments$CheckPackagePrivateArgument;
    }
.end annotation


# instance fields
.field public bootClassPath:Ljava/util/List;
    .annotation runtime Lcom/beust/jcommander/Parameter;
        description = "A colon separated list of the files to include in the bootclasspath when analyzing the dex file. If not specified, baksmali will attempt to choose an appropriate default. When analyzing oat files, this can simply be the path to the device\'s boot.oat file. A single empty string can be used to specify that an empty bootclasspath should be used. (e.g. --bootclasspath \"\") See baksmali help classpath for more information."
        names = {
            "-b",
            "--bootclasspath",
            "--bcp"
        }
        splitter = Lorg/jf/util/jcommander/ColonParameterSplitter;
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
            "classpath"
        }
    .end annotation
.end field

.field public classPath:Ljava/util/List;
    .annotation runtime Lcom/beust/jcommander/Parameter;
        description = "A colon separated list of additional files to include in the classpath when analyzing the dex file. These will be added to the classpath after any bootclasspath entries."
        names = {
            "-c",
            "--classpath",
            "--cp"
        }
        splitter = Lorg/jf/util/jcommander/ColonParameterSplitter;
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
            "classpath"
        }
    .end annotation
.end field

.field public classPathDirectories:Ljava/util/List;
    .annotation runtime Lcom/beust/jcommander/Parameter;
        description = "A directory to search for classpath files. This option can be used multiple times to specify multiple directories to search. They will be searched in the order they are provided."
        names = {
            "-d",
            "--classpath-dir",
            "--cpd",
            "--dir"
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
            "dir"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 54
    iput-object v0, p0, Lorg/jf/baksmali/AnalysisArguments;->bootClassPath:Ljava/util/List;

    .line 64
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lorg/jf/baksmali/AnalysisArguments;->classPath:Ljava/util/List;

    .line 71
    iput-object v0, p0, Lorg/jf/baksmali/AnalysisArguments;->classPathDirectories:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public loadClassPathForDexFile(Ljava/io/File;Lorg/jf/dexlib2/iface/MultiDexContainer$DexEntry;Z)Lorg/jf/dexlib2/analysis/ClassPath;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Lorg/jf/dexlib2/iface/MultiDexContainer$DexEntry<",
            "+",
            "Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;",
            ">;Z)",
            "Lorg/jf/dexlib2/analysis/ClassPath;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, -0x2

    .line 89
    invoke-virtual {p0, p1, p2, p3, v0}, Lorg/jf/baksmali/AnalysisArguments;->loadClassPathForDexFile(Ljava/io/File;Lorg/jf/dexlib2/iface/MultiDexContainer$DexEntry;ZI)Lorg/jf/dexlib2/analysis/ClassPath;

    move-result-object p0

    return-object p0
.end method

.method public loadClassPathForDexFile(Ljava/io/File;Lorg/jf/dexlib2/iface/MultiDexContainer$DexEntry;ZI)Lorg/jf/dexlib2/analysis/ClassPath;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Lorg/jf/dexlib2/iface/MultiDexContainer$DexEntry<",
            "+",
            "Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;",
            ">;ZI)",
            "Lorg/jf/dexlib2/analysis/ClassPath;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 99
    invoke-interface {p2}, Lorg/jf/dexlib2/iface/MultiDexContainer$DexEntry;->getContainer()Lorg/jf/dexlib2/iface/MultiDexContainer;

    move-result-object v0

    const/4 v1, -0x2

    const/4 v2, 0x1

    if-ne p4, v1, :cond_1

    .line 102
    instance-of p4, v0, Lorg/jf/dexlib2/dexbacked/OatFile;

    if-eqz p4, :cond_0

    .line 104
    move-object p3, v0

    check-cast p3, Lorg/jf/dexlib2/dexbacked/OatFile;

    invoke-virtual {p3}, Lorg/jf/dexlib2/dexbacked/OatFile;->getOatVersion()I

    move-result p4

    goto :goto_0

    .line 106
    :cond_0
    invoke-interface {p2}, Lorg/jf/dexlib2/iface/MultiDexContainer$DexEntry;->getDexFile()Lorg/jf/dexlib2/iface/DexFile;

    move-result-object p4

    check-cast p4, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {p4}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->getOpcodes()Lorg/jf/dexlib2/Opcodes;

    move-result-object p4

    iget p4, p4, Lorg/jf/dexlib2/Opcodes;->api:I

    invoke-static {p4}, Lorg/jf/dexlib2/VersionMap;->mapApiToArtVersion(I)I

    move-result p4

    goto :goto_1

    :cond_1
    :goto_0
    move p3, v2

    .line 113
    :goto_1
    iget-object v1, p0, Lorg/jf/baksmali/AnalysisArguments;->classPathDirectories:Ljava/util/List;

    if-eqz v1, :cond_2

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-nez v1, :cond_3

    .line 114
    :cond_2
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v1, p0, Lorg/jf/baksmali/AnalysisArguments;->classPathDirectories:Ljava/util/List;

    .line 115
    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 118
    :cond_3
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 119
    iget-object v1, p0, Lorg/jf/baksmali/AnalysisArguments;->classPathDirectories:Ljava/util/List;

    if-eqz v1, :cond_6

    .line 120
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 121
    new-instance v4, Ljava/io/File;

    invoke-direct {v4, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 122
    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v5

    if-nez v5, :cond_4

    .line 123
    sget-object v4, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v5, "Warning: directory %s does not exist. Ignoring."

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v5, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_2

    .line 124
    :cond_4
    invoke-virtual {v4}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-nez v4, :cond_5

    .line 125
    sget-object v4, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v5, "Warning: %s is not a directory. Ignoring."

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v5, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_2

    .line 127
    :cond_5
    invoke-interface {p1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 132
    :cond_6
    iget-object v1, p0, Lorg/jf/baksmali/AnalysisArguments;->bootClassPath:Ljava/util/List;

    if-nez v1, :cond_7

    .line 135
    new-instance v1, Lorg/jf/dexlib2/analysis/ClassPathResolver;

    iget-object p0, p0, Lorg/jf/baksmali/AnalysisArguments;->classPath:Ljava/util/List;

    invoke-direct {v1, p1, p0, p2}, Lorg/jf/dexlib2/analysis/ClassPathResolver;-><init>(Ljava/util/List;Ljava/util/List;Lorg/jf/dexlib2/iface/MultiDexContainer$DexEntry;)V

    goto :goto_3

    .line 136
    :cond_7
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ne v1, v2, :cond_8

    iget-object v1, p0, Lorg/jf/baksmali/AnalysisArguments;->bootClassPath:Ljava/util/List;

    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_8

    .line 138
    new-instance v1, Lorg/jf/dexlib2/analysis/ClassPathResolver;

    .line 139
    invoke-static {}, Lorg/jf/util/collection/EmptyList;->of()Lorg/jf/util/collection/EmptyList;

    move-result-object p1

    invoke-static {}, Lorg/jf/util/collection/EmptyList;->of()Lorg/jf/util/collection/EmptyList;

    move-result-object v2

    iget-object p0, p0, Lorg/jf/baksmali/AnalysisArguments;->classPath:Ljava/util/List;

    invoke-direct {v1, p1, v2, p0, p2}, Lorg/jf/dexlib2/analysis/ClassPathResolver;-><init>(Ljava/util/List;Ljava/util/List;Ljava/util/List;Lorg/jf/dexlib2/iface/MultiDexContainer$DexEntry;)V

    goto :goto_3

    .line 141
    :cond_8
    new-instance v1, Lorg/jf/dexlib2/analysis/ClassPathResolver;

    iget-object v2, p0, Lorg/jf/baksmali/AnalysisArguments;->bootClassPath:Ljava/util/List;

    iget-object p0, p0, Lorg/jf/baksmali/AnalysisArguments;->classPath:Ljava/util/List;

    invoke-direct {v1, p1, v2, p0, p2}, Lorg/jf/dexlib2/analysis/ClassPathResolver;-><init>(Ljava/util/List;Ljava/util/List;Ljava/util/List;Lorg/jf/dexlib2/iface/MultiDexContainer$DexEntry;)V

    :goto_3
    if-nez p4, :cond_9

    .line 144
    instance-of p0, v0, Lorg/jf/dexlib2/dexbacked/OatFile;

    if-eqz p0, :cond_9

    .line 145
    check-cast v0, Lorg/jf/dexlib2/dexbacked/OatFile;

    invoke-virtual {v0}, Lorg/jf/dexlib2/dexbacked/OatFile;->getOatVersion()I

    move-result p4

    .line 147
    :cond_9
    new-instance p0, Lorg/jf/dexlib2/analysis/ClassPath;

    invoke-virtual {v1}, Lorg/jf/dexlib2/analysis/ClassPathResolver;->getResolvedClassProviders()Ljava/util/List;

    move-result-object p1

    invoke-direct {p0, p1, p3, p4}, Lorg/jf/dexlib2/analysis/ClassPath;-><init>(Ljava/lang/Iterable;ZI)V

    return-object p0
.end method
