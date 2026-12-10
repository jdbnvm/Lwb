.class public Lorg/jf/baksmali/ListFieldsCommand;
.super Lorg/jf/baksmali/ListReferencesCommand;
.source "ListFieldsCommand.java"


# annotations
.annotation runtime Lcom/beust/jcommander/Parameters;
    commandDescription = "Lists the fields in a dex file\'s field table."
.end annotation

.annotation runtime Lorg/jf/util/jcommander/ExtendedParameters;
    commandAliases = {
        "field",
        "f"
    }
    commandName = "fields"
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

    const/4 v0, 0x2

    .line 48
    invoke-direct {p0, p1, v0}, Lorg/jf/baksmali/ListReferencesCommand;-><init>(Ljava/util/List;I)V

    return-void
.end method
