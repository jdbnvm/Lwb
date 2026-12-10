.class public Lorg/jf/baksmali/ListClassesCommand;
.super Lorg/jf/baksmali/DexInputCommand;
.source "ListClassesCommand.java"


# annotations
.annotation runtime Lcom/beust/jcommander/Parameters;
    commandDescription = "Lists the classes in a dex file."
.end annotation

.annotation runtime Lorg/jf/util/jcommander/ExtendedParameters;
    commandAliases = {
        "class",
        "c"
    }
    commandName = "classes"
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

    .line 55
    invoke-direct {p0, p1}, Lorg/jf/baksmali/DexInputCommand;-><init>(Ljava/util/List;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 60
    iget-boolean v0, p0, Lorg/jf/baksmali/ListClassesCommand;->help:Z

    if-nez v0, :cond_2

    iget-object v0, p0, Lorg/jf/baksmali/ListClassesCommand;->inputList:Ljava/util/List;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lorg/jf/baksmali/ListClassesCommand;->inputList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    .line 65
    iget-object v0, p0, Lorg/jf/baksmali/ListClassesCommand;->inputList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_0

    .line 66
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v1, "Too many files specified"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 67
    invoke-virtual {p0}, Lorg/jf/baksmali/ListClassesCommand;->usage()V

    return-void

    .line 71
    :cond_0
    iget-object v0, p0, Lorg/jf/baksmali/ListClassesCommand;->inputList:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 72
    invoke-virtual {p0, v0}, Lorg/jf/baksmali/ListClassesCommand;->loadDexFile(Ljava/lang/String;)V

    .line 74
    new-instance v0, Lorg/jf/baksmali/formatter/BaksmaliFormatter;

    invoke-direct {v0}, Lorg/jf/baksmali/formatter/BaksmaliFormatter;-><init>()V

    .line 76
    iget-object p0, p0, Lorg/jf/baksmali/ListClassesCommand;->dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {p0}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->getClasses()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jf/dexlib2/iface/ClassDef;

    .line 77
    sget-object v2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-interface {v1}, Lorg/jf/dexlib2/iface/ClassDef;->getType()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/jf/baksmali/formatter/BaksmaliFormatter;->getType(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    return-void

    .line 61
    :cond_2
    invoke-virtual {p0}, Lorg/jf/baksmali/ListClassesCommand;->usage()V

    return-void
.end method
