.class public Lorg/jf/smali/Main;
.super Lorg/jf/util/jcommander/Command;
.source "Main.java"


# annotations
.annotation runtime Lorg/jf/util/jcommander/ExtendedParameters;
    commandName = "smali"
    includeParametersInUsage = true
    postfixDescription = "See smali help <command> for more information about a specific command"
.end annotation


# static fields
.field public static final VERSION:Ljava/lang/String;


# instance fields
.field private help:Z
    .annotation runtime Lcom/beust/jcommander/Parameter;
        description = "Show usage information"
        help = true
        names = {
            "-h",
            "-?",
            "--help"
        }
    .end annotation
.end field

.field private jc:Lcom/beust/jcommander/JCommander;

.field public version:Z
    .annotation runtime Lcom/beust/jcommander/Parameter;
        description = "Print the version of baksmali and then exit"
        help = true
        names = {
            "-v",
            "--version"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 52
    invoke-static {}, Lorg/jf/smali/Main;->loadVersion()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/jf/smali/Main;->VERSION:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 74
    invoke-static {}, Lorg/jf/util/collection/ListUtil;->newArrayList()Ljava/util/ArrayList;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/jf/util/jcommander/Command;-><init>(Ljava/util/List;)V

    return-void
.end method

.method private static loadVersion()Ljava/lang/String;
    .locals 2

    .line 113
    const-class v0, Lorg/jf/smali/Main;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    const-string v1, "smali.properties"

    invoke-virtual {v0, v1}, Ljava/lang/ClassLoader;->getResourceAsStream(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 116
    new-instance v1, Ljava/util/Properties;

    invoke-direct {v1}, Ljava/util/Properties;-><init>()V

    .line 118
    :try_start_0
    invoke-virtual {v1, v0}, Ljava/util/Properties;->load(Ljava/io/InputStream;)V

    .line 119
    const-string v0, "application.version"

    invoke-virtual {v1, v0}, Ljava/util/Properties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 124
    :catch_0
    :cond_0
    const-string v0, "[unknown version]"

    return-object v0
.end method

.method public static main([Ljava/lang/String;)V
    .locals 4

    .line 78
    new-instance v0, Lorg/jf/smali/Main;

    invoke-direct {v0}, Lorg/jf/smali/Main;-><init>()V

    .line 80
    new-instance v1, Lcom/beust/jcommander/JCommander;

    invoke-direct {v1, v0}, Lcom/beust/jcommander/JCommander;-><init>(Ljava/lang/Object;)V

    .line 81
    iput-object v1, v0, Lorg/jf/smali/Main;->jc:Lcom/beust/jcommander/JCommander;

    .line 82
    const-string v2, "smali"

    invoke-virtual {v1, v2}, Lcom/beust/jcommander/JCommander;->setProgramName(Ljava/lang/String;)V

    .line 83
    invoke-virtual {v0}, Lorg/jf/smali/Main;->getCommandHierarchy()Ljava/util/List;

    move-result-object v2

    .line 85
    new-instance v3, Lorg/jf/smali/AssembleCommand;

    invoke-direct {v3, v2}, Lorg/jf/smali/AssembleCommand;-><init>(Ljava/util/List;)V

    invoke-static {v1, v3}, Lorg/jf/util/jcommander/ExtendedCommands;->addExtendedCommand(Lcom/beust/jcommander/JCommander;Lorg/jf/util/jcommander/Command;)V

    .line 86
    new-instance v3, Lorg/jf/smali/PrintTokensCommand;

    invoke-direct {v3, v2}, Lorg/jf/smali/PrintTokensCommand;-><init>(Ljava/util/List;)V

    invoke-static {v1, v3}, Lorg/jf/util/jcommander/ExtendedCommands;->addExtendedCommand(Lcom/beust/jcommander/JCommander;Lorg/jf/util/jcommander/Command;)V

    .line 87
    new-instance v3, Lorg/jf/smali/HelpCommand;

    invoke-direct {v3, v2}, Lorg/jf/smali/HelpCommand;-><init>(Ljava/util/List;)V

    invoke-static {v1, v3}, Lorg/jf/util/jcommander/ExtendedCommands;->addExtendedCommand(Lcom/beust/jcommander/JCommander;Lorg/jf/util/jcommander/Command;)V

    .line 88
    new-instance v3, Lorg/jf/smali/HelpCommand$HlepCommand;

    invoke-direct {v3, v2}, Lorg/jf/smali/HelpCommand$HlepCommand;-><init>(Ljava/util/List;)V

    invoke-static {v1, v3}, Lorg/jf/util/jcommander/ExtendedCommands;->addExtendedCommand(Lcom/beust/jcommander/JCommander;Lorg/jf/util/jcommander/Command;)V

    .line 90
    invoke-virtual {v1, p0}, Lcom/beust/jcommander/JCommander;->parse([Ljava/lang/String;)V

    .line 92
    iget-boolean p0, v0, Lorg/jf/smali/Main;->version:Z

    if-eqz p0, :cond_0

    .line 93
    invoke-static {}, Lorg/jf/smali/Main;->version()V

    .line 96
    :cond_0
    invoke-virtual {v1}, Lcom/beust/jcommander/JCommander;->getParsedCommand()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_1

    iget-boolean p0, v0, Lorg/jf/smali/Main;->help:Z

    if-nez p0, :cond_1

    .line 101
    invoke-virtual {v1}, Lcom/beust/jcommander/JCommander;->getCommands()Ljava/util/Map;

    move-result-object p0

    invoke-virtual {v1}, Lcom/beust/jcommander/JCommander;->getParsedCommand()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/beust/jcommander/JCommander;

    invoke-virtual {p0}, Lcom/beust/jcommander/JCommander;->getObjects()Ljava/util/List;

    move-result-object p0

    const/4 v0, 0x0

    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/jf/util/jcommander/Command;

    .line 102
    invoke-virtual {p0}, Lorg/jf/util/jcommander/Command;->run()V

    return-void

    .line 97
    :cond_1
    invoke-virtual {v0}, Lorg/jf/smali/Main;->usage()V

    return-void
.end method

.method protected static version()V
    .locals 3

    .line 106
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "smali "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v2, Lorg/jf/smali/Main;->VERSION:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " (http://smali.org)"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 107
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "Copyright (C) 2010 Ben Gruver (JesusFreke@JesusFreke.com)"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 108
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "BSD license (http://www.opensource.org/licenses/bsd-license.php)"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 109
    invoke-static {v0}, Ljava/lang/System;->exit(I)V

    return-void
.end method


# virtual methods
.method protected getJCommander()Lcom/beust/jcommander/JCommander;
    .locals 0

    .line 70
    iget-object p0, p0, Lorg/jf/smali/Main;->jc:Lcom/beust/jcommander/JCommander;

    return-object p0
.end method

.method public run()V
    .locals 0

    return-void
.end method
