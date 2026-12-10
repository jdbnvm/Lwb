.class public Lcom/reandroid/apkeditor/Options;
.super Ljava/lang/Object;
.source "Options.java"


# static fields
.field public static final DEX_LIB_INTERNAL:Ljava/lang/String; = "internal"

.field public static final DEX_LIB_JF:Ljava/lang/String; = "jf"

.field public static final PRINT_WIDTH:I = 0x50

.field public static final TYPE_JSON:Ljava/lang/String; = "json"

.field public static final TYPE_RAW:Ljava/lang/String; = "raw"

.field public static final TYPE_SIG:Ljava/lang/String; = "sig"

.field public static final TYPE_TEXT:Ljava/lang/String; = "text"

.field public static final TYPE_XML:Ljava/lang/String; = "xml"


# instance fields
.field public force:Z
    .annotation runtime Lcom/reandroid/jcommand/annotations/OptionArg;
        description = "force_delete"
        flag = true
        name = "-f"
    .end annotation
.end field

.field public help:Z
    .annotation runtime Lcom/reandroid/jcommand/annotations/OptionArg;
        alternates = {
            "-help",
            "--help"
        }
        description = "help_description"
        flag = true
        name = "-h"
    .end annotation
.end field

.field public inputFile:Ljava/io/File;
    .annotation runtime Lcom/reandroid/jcommand/annotations/OptionArg;
        description = "input_path"
        name = "-i"
    .end annotation
.end field

.field private mValidated:Z

.field public outputFile:Ljava/io/File;
    .annotation runtime Lcom/reandroid/jcommand/annotations/OptionArg;
        description = "output_path"
        name = "-o"
    .end annotation
.end field

.field public type:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 38
    iput-boolean v0, p0, Lcom/reandroid/apkeditor/Options;->help:Z

    return-void
.end method

.method public static getHelp(Ljava/lang/Class;)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 150
    new-instance v0, Lcom/reandroid/jcommand/CommandHelpBuilder;

    sget-object v1, Lcom/reandroid/apkeditor/ResourceStrings;->INSTANCE:Lcom/reandroid/apkeditor/ResourceStrings;

    invoke-direct {v0, v1, p0}, Lcom/reandroid/jcommand/CommandHelpBuilder;-><init>(Lcom/reandroid/jcommand/CommandStringResource;Ljava/lang/Class;)V

    const/16 p0, 0x50

    .line 151
    invoke-virtual {v0, p0}, Lcom/reandroid/jcommand/CommandHelpBuilder;->setMaxWidth(I)V

    .line 152
    invoke-virtual {v0}, Lcom/reandroid/jcommand/CommandHelpBuilder;->build()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public generateOutputFromInput(Ljava/io/File;)Ljava/io/File;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public generateOutputFromInput(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;
    .locals 2

    .line 124
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    .line 125
    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x2e

    .line 126
    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    if-lez v0, :cond_0

    const/4 v1, 0x0

    .line 128
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 131
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 132
    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p1

    if-nez p1, :cond_1

    .line 134
    new-instance p1, Ljava/io/File;

    invoke-direct {p1, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    return-object p1

    .line 136
    :cond_1
    new-instance p2, Ljava/io/File;

    invoke-direct {p2, p1, p0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object p2
.end method

.method public getHelp()Ljava/lang/String;
    .locals 2

    .line 47
    new-instance v0, Lcom/reandroid/jcommand/SubCommandHelpBuilder;

    sget-object v1, Lcom/reandroid/apkeditor/ResourceStrings;->INSTANCE:Lcom/reandroid/apkeditor/ResourceStrings;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Lcom/reandroid/jcommand/SubCommandHelpBuilder;-><init>(Lcom/reandroid/jcommand/CommandStringResource;Ljava/lang/Class;)V

    const/16 p0, 0x50

    .line 48
    invoke-virtual {v0, p0}, Lcom/reandroid/jcommand/SubCommandHelpBuilder;->setMaxWidth(I)V

    .line 49
    const-string p0, "   "

    invoke-virtual {v0, p0}, Lcom/reandroid/jcommand/SubCommandHelpBuilder;->setColumnSeparator(Ljava/lang/String;)V

    .line 50
    invoke-virtual {v0}, Lcom/reandroid/jcommand/SubCommandHelpBuilder;->build()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public newCommandExecutor()Lcom/reandroid/apkeditor/CommandExecutor;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/apkeditor/CommandExecutor<",
            "*>;"
        }
    .end annotation

    .line 62
    new-instance p0, Ljava/lang/RuntimeException;

    const-string v0, "Method not implemented"

    invoke-direct {p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public parse([Ljava/lang/String;)V
    .locals 0

    .line 53
    invoke-static {p0, p1}, Lcom/reandroid/jcommand/SubCommandParser;->parse(Ljava/lang/Object;[Ljava/lang/String;)V

    .line 54
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/Options;->validate()V

    return-void
.end method

.method public runCommand()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 57
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/Options;->newCommandExecutor()Lcom/reandroid/apkeditor/CommandExecutor;

    move-result-object v0

    .line 58
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/Options;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/reandroid/apkeditor/CommandExecutor;->logMessage(Ljava/lang/String;)V

    .line 59
    invoke-virtual {v0}, Lcom/reandroid/apkeditor/CommandExecutor;->runCommand()V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 141
    new-instance v0, Lcom/reandroid/jcommand/OptionStringBuilder;

    invoke-direct {v0, p0}, Lcom/reandroid/jcommand/OptionStringBuilder;-><init>(Ljava/lang/Object;)V

    const/16 p0, 0x50

    .line 142
    invoke-virtual {v0, p0}, Lcom/reandroid/jcommand/OptionStringBuilder;->setMaxWidth(I)V

    .line 143
    const-string p0, "      "

    invoke-virtual {v0, p0}, Lcom/reandroid/jcommand/OptionStringBuilder;->setTab2(Ljava/lang/String;)V

    .line 144
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "Using: "

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/reandroid/apkeditor/APKEditor;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " version "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-static {}, Lcom/reandroid/apkeditor/APKEditor;->getVersion()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, ", "

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 145
    invoke-static {}, Lcom/reandroid/arsc/ARSCLib;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-static {}, Lcom/reandroid/arsc/ARSCLib;->getVersion()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "\n"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 146
    invoke-virtual {v0}, Lcom/reandroid/jcommand/OptionStringBuilder;->buildTable()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public validate()V
    .locals 1

    .line 65
    iget-boolean v0, p0, Lcom/reandroid/apkeditor/Options;->help:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/reandroid/apkeditor/Options;->mValidated:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 66
    iput-boolean v0, p0, Lcom/reandroid/apkeditor/Options;->mValidated:Z

    .line 67
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/Options;->validateValues()V

    :cond_0
    return-void
.end method

.method public validateInput(ZZ)V
    .locals 1

    .line 75
    iget-object v0, p0, Lcom/reandroid/apkeditor/Options;->inputFile:Ljava/io/File;

    if-eqz v0, :cond_0

    .line 79
    invoke-virtual {p0, v0, p1, p2}, Lcom/reandroid/apkeditor/Options;->validateInputFile(Ljava/io/File;ZZ)V

    return-void

    .line 77
    :cond_0
    new-instance p0, Lcom/reandroid/jcommand/exceptions/CommandException;

    const/4 p1, 0x0

    new-array p1, p1, [Ljava/lang/Object;

    const-string p2, "missing_input_file"

    invoke-direct {p0, p2, p1}, Lcom/reandroid/jcommand/exceptions/CommandException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p0
.end method

.method public validateInputFile(Ljava/io/File;ZZ)V
    .locals 0

    if-eqz p2, :cond_0

    .line 83
    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result p0

    if-nez p0, :cond_2

    if-nez p3, :cond_0

    .line 87
    new-instance p0, Lcom/reandroid/jcommand/exceptions/CommandException;

    const-string p2, "no_such_file"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-direct {p0, p2, p1}, Lcom/reandroid/jcommand/exceptions/CommandException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p0

    :cond_0
    if-eqz p3, :cond_1

    .line 91
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result p0

    if-nez p0, :cond_2

    .line 94
    new-instance p0, Lcom/reandroid/jcommand/exceptions/CommandException;

    const-string p2, "no_such_directory"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-direct {p0, p2, p1}, Lcom/reandroid/jcommand/exceptions/CommandException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p0

    .line 96
    :cond_1
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_3

    :cond_2
    return-void

    .line 97
    :cond_3
    new-instance p0, Lcom/reandroid/jcommand/exceptions/CommandException;

    const-string p2, "no_such_file_or_directory"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-direct {p0, p2, p1}, Lcom/reandroid/jcommand/exceptions/CommandException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p0
.end method

.method public validateOutput(Z)V
    .locals 2

    .line 102
    iget-object v0, p0, Lcom/reandroid/apkeditor/Options;->outputFile:Ljava/io/File;

    if-nez v0, :cond_0

    .line 104
    iget-object v0, p0, Lcom/reandroid/apkeditor/Options;->inputFile:Ljava/io/File;

    invoke-virtual {p0, v0}, Lcom/reandroid/apkeditor/Options;->generateOutputFromInput(Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    .line 105
    iput-object v0, p0, Lcom/reandroid/apkeditor/Options;->outputFile:Ljava/io/File;

    :cond_0
    if-eqz v0, :cond_3

    .line 107
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 110
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eq p1, v1, :cond_2

    .line 111
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result p0

    if-eqz p0, :cond_1

    .line 112
    new-instance p0, Lcom/reandroid/jcommand/exceptions/CommandException;

    const-string p1, "path_is_file_expect_directory"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/reandroid/jcommand/exceptions/CommandException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p0

    .line 114
    :cond_1
    new-instance p0, Lcom/reandroid/jcommand/exceptions/CommandException;

    const-string p1, "path_is_directory_expect_file"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/reandroid/jcommand/exceptions/CommandException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p0

    .line 116
    :cond_2
    iget-boolean p0, p0, Lcom/reandroid/apkeditor/Options;->force:Z

    if-nez p0, :cond_3

    .line 117
    new-instance p0, Lcom/reandroid/jcommand/exceptions/CommandException;

    const-string p1, "path_already_exists"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/reandroid/jcommand/exceptions/CommandException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p0

    :cond_3
    return-void
.end method

.method public validateValues()V
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 71
    invoke-virtual {p0, v1, v0}, Lcom/reandroid/apkeditor/Options;->validateInput(ZZ)V

    .line 72
    invoke-virtual {p0, v1}, Lcom/reandroid/apkeditor/Options;->validateOutput(Z)V

    return-void
.end method
