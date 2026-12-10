.class public Lorg/jf/baksmali/DumpCommand;
.super Lorg/jf/baksmali/DexInputCommand;
.source "DumpCommand.java"


# annotations
.annotation runtime Lcom/beust/jcommander/Parameters;
    commandDescription = "Prints an annotated hex dump for the given dex file"
.end annotation

.annotation runtime Lorg/jf/util/jcommander/ExtendedParameters;
    commandAliases = {
        "du"
    }
    commandName = "dump"
.end annotation


# instance fields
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

    .line 57
    invoke-direct {p0, p1}, Lorg/jf/baksmali/DexInputCommand;-><init>(Ljava/util/List;)V

    return-void
.end method

.method public static dump(Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;Ljava/io/OutputStream;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 94
    new-instance v0, Ljava/io/BufferedWriter;

    new-instance v1, Ljava/io/OutputStreamWriter;

    invoke-direct {v1, p1}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;)V

    invoke-direct {v0, v1}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;)V

    .line 97
    :try_start_0
    invoke-static {}, Lorg/jf/util/ConsoleUtil;->getConsoleWidth()I

    move-result p1

    if-gtz p1, :cond_0

    const/16 p1, 0x78

    .line 102
    :cond_0
    new-instance v1, Lorg/jf/dexlib2/dexbacked/raw/util/DexAnnotator;

    invoke-direct {v1, p0, p1}, Lorg/jf/dexlib2/dexbacked/raw/util/DexAnnotator;-><init>(Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;I)V

    .line 103
    invoke-virtual {v1, v0}, Lorg/jf/dexlib2/dexbacked/raw/util/DexAnnotator;->writeAnnotations(Ljava/io/Writer;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 105
    invoke-virtual {v0}, Ljava/io/Writer;->close()V

    return-void

    :catchall_0
    move-exception p0

    invoke-virtual {v0}, Ljava/io/Writer;->close()V

    .line 106
    throw p0
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 61
    iget-boolean v0, p0, Lorg/jf/baksmali/DumpCommand;->help:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lorg/jf/baksmali/DumpCommand;->inputList:Ljava/util/List;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lorg/jf/baksmali/DumpCommand;->inputList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 66
    iget-object v0, p0, Lorg/jf/baksmali/DumpCommand;->inputList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_0

    .line 67
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v1, "Too many files specified"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 68
    invoke-virtual {p0}, Lorg/jf/baksmali/DumpCommand;->usage()V

    return-void

    .line 72
    :cond_0
    iget-object v0, p0, Lorg/jf/baksmali/DumpCommand;->inputList:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 73
    invoke-virtual {p0, v0}, Lorg/jf/baksmali/DumpCommand;->loadDexFile(Ljava/lang/String;)V

    .line 76
    :try_start_0
    iget-object p0, p0, Lorg/jf/baksmali/DumpCommand;->dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-static {p0, v0}, Lorg/jf/baksmali/DumpCommand;->dump(Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;Ljava/io/OutputStream;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 78
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v1, "There was an error while dumping the dex file"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 79
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {p0, v0}, Ljava/io/IOException;->printStackTrace(Ljava/io/PrintStream;)V

    return-void

    .line 62
    :cond_1
    invoke-virtual {p0}, Lorg/jf/baksmali/DumpCommand;->usage()V

    return-void
.end method
