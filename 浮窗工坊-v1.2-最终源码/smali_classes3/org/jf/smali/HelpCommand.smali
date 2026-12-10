.class public Lorg/jf/smali/HelpCommand;
.super Lorg/jf/util/jcommander/Command;
.source "HelpCommand.java"


# annotations
.annotation runtime Lcom/beust/jcommander/Parameters;
    commandDescription = "Shows usage information"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/jf/smali/HelpCommand$HlepCommand;
    }
.end annotation

.annotation runtime Lorg/jf/util/jcommander/ExtendedParameters;
    commandAliases = {
        "h"
    }
    commandName = "help"
.end annotation


# instance fields
.field private commands:Ljava/util/List;
    .annotation runtime Lcom/beust/jcommander/Parameter;
        description = "If specified, show the detailed usage information for the given commands"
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
            "commands"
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

    .line 54
    invoke-direct {p0, p1}, Lorg/jf/util/jcommander/Command;-><init>(Ljava/util/List;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    .line 58
    iget-object v0, p0, Lorg/jf/smali/HelpCommand;->commandAncestors:Ljava/util/List;

    iget-object v1, p0, Lorg/jf/smali/HelpCommand;->commandAncestors:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/beust/jcommander/JCommander;

    .line 60
    iget-object v1, p0, Lorg/jf/smali/HelpCommand;->commands:Ljava/util/List;

    if-eqz v1, :cond_3

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3

    .line 66
    iget-object v1, p0, Lorg/jf/smali/HelpCommand;->commands:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 67
    invoke-static {v0, v5}, Lorg/jf/util/jcommander/ExtendedCommands;->getSubcommand(Lcom/beust/jcommander/JCommander;Ljava/lang/String;)Lcom/beust/jcommander/JCommander;

    move-result-object v6

    if-nez v6, :cond_0

    .line 69
    sget-object v6, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "No such command: "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v6, v5}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_0

    .line 72
    :cond_0
    sget-object v4, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v5, Lorg/jf/util/jcommander/HelpFormatter;

    invoke-direct {v5}, Lorg/jf/util/jcommander/HelpFormatter;-><init>()V

    .line 73
    invoke-static {}, Lorg/jf/util/ConsoleUtil;->getConsoleWidth()I

    move-result v7

    invoke-virtual {v5, v7}, Lorg/jf/util/jcommander/HelpFormatter;->width(I)Lorg/jf/util/jcommander/HelpFormatter;

    move-result-object v5

    .line 74
    invoke-virtual {v6}, Lcom/beust/jcommander/JCommander;->getObjects()Ljava/util/List;

    move-result-object v6

    invoke-interface {v6, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/jf/util/jcommander/Command;

    invoke-virtual {v6}, Lorg/jf/util/jcommander/Command;->getCommandHierarchy()Ljava/util/List;

    move-result-object v6

    invoke-virtual {v5, v6}, Lorg/jf/util/jcommander/HelpFormatter;->format(Ljava/util/List;)Ljava/lang/String;

    move-result-object v5

    .line 72
    invoke-virtual {v4, v5}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    move v4, v2

    goto :goto_0

    :cond_1
    if-nez v4, :cond_2

    .line 78
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v1, Lorg/jf/util/jcommander/HelpFormatter;

    invoke-direct {v1}, Lorg/jf/util/jcommander/HelpFormatter;-><init>()V

    .line 79
    invoke-static {}, Lorg/jf/util/ConsoleUtil;->getConsoleWidth()I

    move-result v2

    invoke-virtual {v1, v2}, Lorg/jf/util/jcommander/HelpFormatter;->width(I)Lorg/jf/util/jcommander/HelpFormatter;

    move-result-object v1

    iget-object p0, p0, Lorg/jf/smali/HelpCommand;->commandAncestors:Ljava/util/List;

    .line 80
    invoke-virtual {v1, p0}, Lorg/jf/util/jcommander/HelpFormatter;->format(Ljava/util/List;)Ljava/lang/String;

    move-result-object p0

    .line 78
    invoke-virtual {v0, p0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :cond_2
    return-void

    .line 61
    :cond_3
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v1, Lorg/jf/util/jcommander/HelpFormatter;

    invoke-direct {v1}, Lorg/jf/util/jcommander/HelpFormatter;-><init>()V

    .line 62
    invoke-static {}, Lorg/jf/util/ConsoleUtil;->getConsoleWidth()I

    move-result v2

    invoke-virtual {v1, v2}, Lorg/jf/util/jcommander/HelpFormatter;->width(I)Lorg/jf/util/jcommander/HelpFormatter;

    move-result-object v1

    iget-object p0, p0, Lorg/jf/smali/HelpCommand;->commandAncestors:Ljava/util/List;

    .line 63
    invoke-virtual {v1, p0}, Lorg/jf/util/jcommander/HelpFormatter;->format(Ljava/util/List;)Ljava/lang/String;

    move-result-object p0

    .line 61
    invoke-virtual {v0, p0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return-void
.end method
