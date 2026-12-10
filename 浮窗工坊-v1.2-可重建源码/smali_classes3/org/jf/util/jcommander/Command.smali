.class public abstract Lorg/jf/util/jcommander/Command;
.super Ljava/lang/Object;
.source "Command.java"


# instance fields
.field protected final commandAncestors:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/beust/jcommander/JCommander;",
            ">;"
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

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    iput-object p1, p0, Lorg/jf/util/jcommander/Command;->commandAncestors:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public getCommandHierarchy()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/beust/jcommander/JCommander;",
            ">;"
        }
    .end annotation

    .line 66
    iget-object v0, p0, Lorg/jf/util/jcommander/Command;->commandAncestors:Ljava/util/List;

    invoke-static {v0}, Lorg/jf/util/collection/ListUtil;->newArrayList(Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v0

    .line 67
    invoke-virtual {p0}, Lorg/jf/util/jcommander/Command;->getJCommander()Lcom/beust/jcommander/JCommander;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method protected getJCommander()Lcom/beust/jcommander/JCommander;
    .locals 2

    .line 61
    iget-object v0, p0, Lorg/jf/util/jcommander/Command;->commandAncestors:Ljava/util/List;

    invoke-static {v0}, Lorg/jf/util/collection/Iterables;->getLast(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/beust/jcommander/JCommander;

    .line 62
    invoke-virtual {v0}, Lcom/beust/jcommander/JCommander;->getCommands()Ljava/util/Map;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    const-class v1, Lorg/jf/util/jcommander/ExtendedParameters;

    invoke-virtual {p0, v1}, Ljava/lang/Class;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object p0

    check-cast p0, Lorg/jf/util/jcommander/ExtendedParameters;

    invoke-interface {p0}, Lorg/jf/util/jcommander/ExtendedParameters;->commandName()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/beust/jcommander/JCommander;

    return-object p0
.end method

.method public abstract run()V
.end method

.method protected setupCommand(Lcom/beust/jcommander/JCommander;)V
    .locals 0

    return-void
.end method

.method public usage()V
    .locals 3

    .line 52
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v1, Lorg/jf/util/jcommander/HelpFormatter;

    invoke-direct {v1}, Lorg/jf/util/jcommander/HelpFormatter;-><init>()V

    .line 53
    invoke-static {}, Lorg/jf/util/ConsoleUtil;->getConsoleWidth()I

    move-result v2

    invoke-virtual {v1, v2}, Lorg/jf/util/jcommander/HelpFormatter;->width(I)Lorg/jf/util/jcommander/HelpFormatter;

    move-result-object v1

    .line 54
    invoke-virtual {p0}, Lorg/jf/util/jcommander/Command;->getCommandHierarchy()Ljava/util/List;

    move-result-object p0

    invoke-virtual {v1, p0}, Lorg/jf/util/jcommander/HelpFormatter;->format(Ljava/util/List;)Ljava/lang/String;

    move-result-object p0

    .line 52
    invoke-virtual {v0, p0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return-void
.end method
