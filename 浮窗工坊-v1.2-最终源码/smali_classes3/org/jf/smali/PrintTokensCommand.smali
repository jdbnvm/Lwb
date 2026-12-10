.class public Lorg/jf/smali/PrintTokensCommand;
.super Lorg/jf/util/jcommander/Command;
.source "PrintTokensCommand.java"


# annotations
.annotation runtime Lcom/beust/jcommander/Parameters;
    commandDescription = "Lexes the given smali file(s) and prints the tokens."
    hidden = true
.end annotation

.annotation runtime Lorg/jf/util/jcommander/ExtendedParameters;
    commandName = "tokens"
.end annotation


# instance fields
.field private apiLevel:I
    .annotation runtime Lcom/beust/jcommander/Parameter;
        description = "The numeric api level to use while assembling."
        names = {
            "-a",
            "--api"
        }
    .end annotation

    .annotation runtime Lorg/jf/util/jcommander/ExtendedParameter;
        argumentNames = {
            "api"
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

.field private input:Ljava/util/List;
    .annotation runtime Lcom/beust/jcommander/Parameter;
        description = "Assembles the given files. If a directory is specified, it will be recursively searched for any files with a .smali prefix"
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
            "[<file>|<dir>]+"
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

    .line 67
    invoke-direct {p0, p1}, Lorg/jf/util/jcommander/Command;-><init>(Ljava/util/List;)V

    const/16 p1, 0xf

    .line 56
    iput p1, p0, Lorg/jf/smali/PrintTokensCommand;->apiLevel:I

    return-void
.end method


# virtual methods
.method protected getOptions()Lorg/jf/smali/SmaliOptions;
    .locals 1

    .line 85
    new-instance v0, Lorg/jf/smali/SmaliOptions;

    invoke-direct {v0}, Lorg/jf/smali/SmaliOptions;-><init>()V

    .line 87
    iget p0, p0, Lorg/jf/smali/PrintTokensCommand;->apiLevel:I

    iput p0, v0, Lorg/jf/smali/SmaliOptions;->apiLevel:I

    return-object v0
.end method

.method public run()V
    .locals 1

    .line 72
    iget-boolean v0, p0, Lorg/jf/smali/PrintTokensCommand;->help:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lorg/jf/smali/PrintTokensCommand;->input:Ljava/util/List;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 78
    :try_start_0
    invoke-virtual {p0}, Lorg/jf/smali/PrintTokensCommand;->getOptions()Lorg/jf/smali/SmaliOptions;

    move-result-object v0

    iget-object p0, p0, Lorg/jf/smali/PrintTokensCommand;->input:Ljava/util/List;

    invoke-static {v0, p0}, Lorg/jf/smali/Smali;->printTokens(Lorg/jf/smali/SmaliOptions;Ljava/util/List;)Z
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 80
    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v0

    .line 73
    :cond_0
    invoke-virtual {p0}, Lorg/jf/smali/PrintTokensCommand;->usage()V

    return-void
.end method
