.class public Lorg/jf/baksmali/ListCommand;
.super Lorg/jf/util/jcommander/Command;
.source "ListCommand.java"


# annotations
.annotation runtime Lcom/beust/jcommander/Parameters;
    commandDescription = "Lists various objects in a dex file."
.end annotation

.annotation runtime Lorg/jf/util/jcommander/ExtendedParameters;
    commandAliases = {
        "l"
    }
    commandName = "list"
.end annotation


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

    .line 56
    invoke-direct {p0, p1}, Lorg/jf/util/jcommander/Command;-><init>(Ljava/util/List;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 78
    invoke-virtual {p0}, Lorg/jf/baksmali/ListCommand;->getJCommander()Lcom/beust/jcommander/JCommander;

    move-result-object v0

    .line 79
    iget-boolean v1, p0, Lorg/jf/baksmali/ListCommand;->help:Z

    if-nez v1, :cond_0

    invoke-virtual {v0}, Lcom/beust/jcommander/JCommander;->getParsedCommand()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 84
    invoke-virtual {v0}, Lcom/beust/jcommander/JCommander;->getCommands()Ljava/util/Map;

    move-result-object p0

    invoke-virtual {v0}, Lcom/beust/jcommander/JCommander;->getParsedCommand()Ljava/lang/String;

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

    .line 85
    invoke-virtual {p0}, Lorg/jf/util/jcommander/Command;->run()V

    return-void

    .line 80
    :cond_0
    invoke-virtual {p0}, Lorg/jf/baksmali/ListCommand;->usage()V

    return-void
.end method

.method protected setupCommand(Lcom/beust/jcommander/JCommander;)V
    .locals 1

    .line 61
    invoke-virtual {p0}, Lorg/jf/baksmali/ListCommand;->getCommandHierarchy()Ljava/util/List;

    move-result-object p0

    .line 63
    new-instance v0, Lorg/jf/baksmali/ListStringsCommand;

    invoke-direct {v0, p0}, Lorg/jf/baksmali/ListStringsCommand;-><init>(Ljava/util/List;)V

    invoke-static {p1, v0}, Lorg/jf/util/jcommander/ExtendedCommands;->addExtendedCommand(Lcom/beust/jcommander/JCommander;Lorg/jf/util/jcommander/Command;)V

    .line 64
    new-instance v0, Lorg/jf/baksmali/ListMethodsCommand;

    invoke-direct {v0, p0}, Lorg/jf/baksmali/ListMethodsCommand;-><init>(Ljava/util/List;)V

    invoke-static {p1, v0}, Lorg/jf/util/jcommander/ExtendedCommands;->addExtendedCommand(Lcom/beust/jcommander/JCommander;Lorg/jf/util/jcommander/Command;)V

    .line 65
    new-instance v0, Lorg/jf/baksmali/ListFieldsCommand;

    invoke-direct {v0, p0}, Lorg/jf/baksmali/ListFieldsCommand;-><init>(Ljava/util/List;)V

    invoke-static {p1, v0}, Lorg/jf/util/jcommander/ExtendedCommands;->addExtendedCommand(Lcom/beust/jcommander/JCommander;Lorg/jf/util/jcommander/Command;)V

    .line 66
    new-instance v0, Lorg/jf/baksmali/ListTypesCommand;

    invoke-direct {v0, p0}, Lorg/jf/baksmali/ListTypesCommand;-><init>(Ljava/util/List;)V

    invoke-static {p1, v0}, Lorg/jf/util/jcommander/ExtendedCommands;->addExtendedCommand(Lcom/beust/jcommander/JCommander;Lorg/jf/util/jcommander/Command;)V

    .line 67
    new-instance v0, Lorg/jf/baksmali/ListClassesCommand;

    invoke-direct {v0, p0}, Lorg/jf/baksmali/ListClassesCommand;-><init>(Ljava/util/List;)V

    invoke-static {p1, v0}, Lorg/jf/util/jcommander/ExtendedCommands;->addExtendedCommand(Lcom/beust/jcommander/JCommander;Lorg/jf/util/jcommander/Command;)V

    .line 68
    new-instance v0, Lorg/jf/baksmali/ListDexCommand;

    invoke-direct {v0, p0}, Lorg/jf/baksmali/ListDexCommand;-><init>(Ljava/util/List;)V

    invoke-static {p1, v0}, Lorg/jf/util/jcommander/ExtendedCommands;->addExtendedCommand(Lcom/beust/jcommander/JCommander;Lorg/jf/util/jcommander/Command;)V

    .line 69
    new-instance v0, Lorg/jf/baksmali/ListVtablesCommand;

    invoke-direct {v0, p0}, Lorg/jf/baksmali/ListVtablesCommand;-><init>(Ljava/util/List;)V

    invoke-static {p1, v0}, Lorg/jf/util/jcommander/ExtendedCommands;->addExtendedCommand(Lcom/beust/jcommander/JCommander;Lorg/jf/util/jcommander/Command;)V

    .line 70
    new-instance v0, Lorg/jf/baksmali/ListFieldOffsetsCommand;

    invoke-direct {v0, p0}, Lorg/jf/baksmali/ListFieldOffsetsCommand;-><init>(Ljava/util/List;)V

    invoke-static {p1, v0}, Lorg/jf/util/jcommander/ExtendedCommands;->addExtendedCommand(Lcom/beust/jcommander/JCommander;Lorg/jf/util/jcommander/Command;)V

    .line 71
    new-instance v0, Lorg/jf/baksmali/ListDependenciesCommand;

    invoke-direct {v0, p0}, Lorg/jf/baksmali/ListDependenciesCommand;-><init>(Ljava/util/List;)V

    invoke-static {p1, v0}, Lorg/jf/util/jcommander/ExtendedCommands;->addExtendedCommand(Lcom/beust/jcommander/JCommander;Lorg/jf/util/jcommander/Command;)V

    .line 72
    new-instance v0, Lorg/jf/baksmali/ListHelpCommand;

    invoke-direct {v0, p0}, Lorg/jf/baksmali/ListHelpCommand;-><init>(Ljava/util/List;)V

    invoke-static {p1, v0}, Lorg/jf/util/jcommander/ExtendedCommands;->addExtendedCommand(Lcom/beust/jcommander/JCommander;Lorg/jf/util/jcommander/Command;)V

    .line 73
    new-instance v0, Lorg/jf/baksmali/ListHelpCommand$ListHlepCommand;

    invoke-direct {v0, p0}, Lorg/jf/baksmali/ListHelpCommand$ListHlepCommand;-><init>(Ljava/util/List;)V

    invoke-static {p1, v0}, Lorg/jf/util/jcommander/ExtendedCommands;->addExtendedCommand(Lcom/beust/jcommander/JCommander;Lorg/jf/util/jcommander/Command;)V

    return-void
.end method
