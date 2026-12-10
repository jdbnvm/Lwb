.class public Lcom/reandroid/apkeditor/Main;
.super Ljava/lang/Object;
.source "Main.java"


# annotations
.annotation runtime Lcom/reandroid/jcommand/annotations/MainCommand;
    headers = {
        "title_app_name_and_version",
        "title_app_repo",
        "title_app_description"
    }
    options = {
        Lcom/reandroid/apkeditor/decompile/DecompileOptions;,
        Lcom/reandroid/apkeditor/compile/BuildOptions;,
        Lcom/reandroid/apkeditor/merge/MergerOptions;,
        Lcom/reandroid/apkeditor/refactor/RefactorOptions;,
        Lcom/reandroid/apkeditor/protect/ProtectorOptions;,
        Lcom/reandroid/apkeditor/info/InfoOptions;
    }
.end annotation


# instance fields
.field private mEmptyOption:Z

.field private mExitCode:I

.field private mOptions:Lcom/reandroid/apkeditor/Options;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static execute([Ljava/lang/String;)I
    .locals 1

    .line 71
    new-instance v0, Lcom/reandroid/apkeditor/Main;

    invoke-direct {v0}, Lcom/reandroid/apkeditor/Main;-><init>()V

    .line 72
    invoke-direct {v0, p0}, Lcom/reandroid/apkeditor/Main;->run([Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public static main([Ljava/lang/String;)V
    .locals 0

    .line 57
    invoke-static {p0}, Lcom/reandroid/apkeditor/Main;->execute([Ljava/lang/String;)I

    move-result p0

    .line 58
    invoke-static {p0}, Ljava/lang/System;->exit(I)V

    return-void
.end method

.method private run([Ljava/lang/String;)I
    .locals 3

    const/4 v0, 0x0

    .line 104
    iput-object v0, p0, Lcom/reandroid/apkeditor/Main;->mOptions:Lcom/reandroid/apkeditor/Options;

    const/4 v0, 0x0

    .line 105
    iput-boolean v0, p0, Lcom/reandroid/apkeditor/Main;->mEmptyOption:Z

    const/4 v1, 0x2

    .line 106
    iput v1, p0, Lcom/reandroid/apkeditor/Main;->mExitCode:I

    .line 107
    new-instance v1, Lcom/reandroid/jcommand/CommandParser;

    const-class v2, Lcom/reandroid/apkeditor/Main;

    invoke-direct {v1, v2}, Lcom/reandroid/jcommand/CommandParser;-><init>(Ljava/lang/Class;)V

    .line 109
    :try_start_0
    invoke-virtual {v1, p0, p1}, Lcom/reandroid/jcommand/CommandParser;->parse(Ljava/lang/Object;[Ljava/lang/String;)V
    :try_end_0
    .catch Lcom/reandroid/jcommand/exceptions/CommandException; {:try_start_0 .. :try_end_0} :catch_5

    .line 115
    iget-object p1, p0, Lcom/reandroid/apkeditor/Main;->mOptions:Lcom/reandroid/apkeditor/Options;

    if-nez p1, :cond_0

    .line 116
    iget p0, p0, Lcom/reandroid/apkeditor/Main;->mExitCode:I

    return p0

    .line 118
    :cond_0
    iget-boolean v1, p0, Lcom/reandroid/apkeditor/Main;->mEmptyOption:Z

    if-eqz v1, :cond_1

    .line 119
    sget-object p1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    sget-object v0, Lcom/reandroid/apkeditor/ResourceStrings;->INSTANCE:Lcom/reandroid/apkeditor/ResourceStrings;

    const-string v1, "empty_command_option_exception"

    invoke-virtual {v0, v1}, Lcom/reandroid/apkeditor/ResourceStrings;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 121
    iget p0, p0, Lcom/reandroid/apkeditor/Main;->mExitCode:I

    return p0

    .line 124
    :cond_1
    :try_start_1
    invoke-virtual {p1}, Lcom/reandroid/apkeditor/Options;->validate()V
    :try_end_1
    .catch Lcom/reandroid/jcommand/exceptions/CommandException; {:try_start_1 .. :try_end_1} :catch_4

    .line 130
    iget-object p1, p0, Lcom/reandroid/apkeditor/Main;->mOptions:Lcom/reandroid/apkeditor/Options;

    iget-boolean p1, p1, Lcom/reandroid/apkeditor/Options;->help:Z

    if-eqz p1, :cond_2

    .line 131
    sget-object p1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    iget-object v0, p0, Lcom/reandroid/apkeditor/Main;->mOptions:Lcom/reandroid/apkeditor/Options;

    invoke-virtual {v0}, Lcom/reandroid/apkeditor/Options;->getHelp()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 132
    iget p0, p0, Lcom/reandroid/apkeditor/Main;->mExitCode:I

    return p0

    :cond_2
    const/4 p1, 0x1

    .line 134
    iput p1, p0, Lcom/reandroid/apkeditor/Main;->mExitCode:I

    .line 136
    :try_start_2
    iget-object p1, p0, Lcom/reandroid/apkeditor/Main;->mOptions:Lcom/reandroid/apkeditor/Options;

    invoke-virtual {p1}, Lcom/reandroid/apkeditor/Options;->runCommand()V

    .line 137
    iput v0, p0, Lcom/reandroid/apkeditor/Main;->mExitCode:I
    :try_end_2
    .catch Lcom/reandroid/jcommand/exceptions/CommandException; {:try_start_2 .. :try_end_2} :catch_3
    .catch Lcom/reandroid/apk/xmlencoder/EncodeException; {:try_start_2 .. :try_end_2} :catch_2
    .catch Lcom/reandroid/arsc/coder/xml/XmlEncodeException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 145
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v0}, Ljava/io/PrintStream;->flush()V

    .line 146
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v1, "\nERROR:"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 147
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {p1, v0}, Ljava/lang/Exception;->printStackTrace(Ljava/io/PrintStream;)V

    goto :goto_1

    :catch_1
    move-exception p1

    goto :goto_0

    :catch_2
    move-exception p1

    .line 142
    :goto_0
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v0}, Ljava/io/PrintStream;->flush()V

    .line 143
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\nERROR:\n"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_1

    :catch_3
    move-exception p1

    .line 139
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v0}, Ljava/io/PrintStream;->flush()V

    .line 140
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    sget-object v1, Lcom/reandroid/apkeditor/ResourceStrings;->INSTANCE:Lcom/reandroid/apkeditor/ResourceStrings;

    invoke-virtual {p1, v1}, Lcom/reandroid/jcommand/exceptions/CommandException;->getMessage(Lcom/reandroid/jcommand/CommandStringResource;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 149
    :goto_1
    iget p0, p0, Lcom/reandroid/apkeditor/Main;->mExitCode:I

    return p0

    :catch_4
    move-exception p1

    .line 126
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v0}, Ljava/io/PrintStream;->flush()V

    .line 127
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    sget-object v1, Lcom/reandroid/apkeditor/ResourceStrings;->INSTANCE:Lcom/reandroid/apkeditor/ResourceStrings;

    invoke-virtual {p1, v1}, Lcom/reandroid/jcommand/exceptions/CommandException;->getMessage(Lcom/reandroid/jcommand/CommandStringResource;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 128
    iget p0, p0, Lcom/reandroid/apkeditor/Main;->mExitCode:I

    return p0

    :catch_5
    move-exception p1

    .line 111
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v0}, Ljava/io/PrintStream;->flush()V

    .line 112
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    sget-object v1, Lcom/reandroid/apkeditor/ResourceStrings;->INSTANCE:Lcom/reandroid/apkeditor/ResourceStrings;

    invoke-virtual {p1, v1}, Lcom/reandroid/jcommand/exceptions/CommandException;->getMessage(Lcom/reandroid/jcommand/CommandStringResource;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 113
    iget p0, p0, Lcom/reandroid/apkeditor/Main;->mExitCode:I

    return p0
.end method


# virtual methods
.method onMainHelp()V
    .locals 5
    .annotation runtime Lcom/reandroid/jcommand/annotations/OtherOption;
        alternates = {
            "--help"
        }
        description = "app_help"
        names = {
            "-h",
            "-help"
        }
    .end annotation

    const/4 v0, 0x2

    .line 80
    iput v0, p0, Lcom/reandroid/apkeditor/Main;->mExitCode:I

    .line 81
    new-instance p0, Lcom/reandroid/jcommand/CommandHelpBuilder;

    sget-object v1, Lcom/reandroid/apkeditor/ResourceStrings;->INSTANCE:Lcom/reandroid/apkeditor/ResourceStrings;

    const-class v2, Lcom/reandroid/apkeditor/Main;

    invoke-direct {p0, v1, v2}, Lcom/reandroid/jcommand/CommandHelpBuilder;-><init>(Lcom/reandroid/jcommand/CommandStringResource;Ljava/lang/Class;)V

    const/4 v1, 0x4

    .line 83
    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, ""

    aput-object v3, v1, v2

    const/4 v2, 0x1

    const-string v4, "help_main_footer"

    aput-object v4, v1, v2

    const-string v2, "<command> -h"

    aput-object v2, v1, v0

    const/4 v0, 0x3

    aput-object v3, v1, v0

    invoke-virtual {p0, v1}, Lcom/reandroid/jcommand/CommandHelpBuilder;->setFooters([Ljava/lang/String;)V

    .line 84
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {p0}, Lcom/reandroid/jcommand/CommandHelpBuilder;->build()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return-void
.end method

.method onOption(Ljava/lang/Object;Z)V
    .locals 0
    .annotation runtime Lcom/reandroid/jcommand/annotations/OnOptionSelected;
    .end annotation

    .line 99
    check-cast p1, Lcom/reandroid/apkeditor/Options;

    iput-object p1, p0, Lcom/reandroid/apkeditor/Main;->mOptions:Lcom/reandroid/apkeditor/Options;

    .line 100
    iput-boolean p2, p0, Lcom/reandroid/apkeditor/Main;->mEmptyOption:Z

    return-void
.end method

.method onPrintVersion()V
    .locals 3
    .annotation runtime Lcom/reandroid/jcommand/annotations/OtherOption;
        alternates = {
            "--version"
        }
        description = "app_version"
        names = {
            "-v",
            "-version"
        }
    .end annotation

    const/4 v0, 0x2

    .line 91
    iput v0, p0, Lcom/reandroid/apkeditor/Main;->mExitCode:I

    .line 92
    sget-object p0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/reandroid/apkeditor/APKEditor;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " version "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 93
    invoke-static {}, Lcom/reandroid/apkeditor/APKEditor;->getVersion()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 94
    invoke-static {}, Lcom/reandroid/arsc/ARSCLib;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 95
    invoke-static {}, Lcom/reandroid/arsc/ARSCLib;->getVersion()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 92
    invoke-virtual {p0, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return-void
.end method
