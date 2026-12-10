.class public Lorg/jf/baksmali/ListStringsCommand;
.super Lorg/jf/baksmali/ListReferencesCommand;
.source "ListStringsCommand.java"


# annotations
.annotation runtime Lcom/beust/jcommander/Parameters;
    commandDescription = "Lists the strings in a dex file\'s string table."
.end annotation

.annotation runtime Lorg/jf/util/jcommander/ExtendedParameters;
    commandAliases = {
        "string",
        "str",
        "s"
    }
    commandName = "strings"
.end annotation


# direct methods
.method public constructor <init>(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/beust/jcommander/JCommander;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x0

    .line 48
    invoke-direct {p0, p1, v0}, Lorg/jf/baksmali/ListReferencesCommand;-><init>(Ljava/util/List;I)V

    return-void
.end method
