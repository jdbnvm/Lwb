.class public Lorg/jf/baksmali/ListHelpCommand$ListHlepCommand;
.super Lorg/jf/baksmali/ListHelpCommand;
.source "ListHelpCommand.java"


# annotations
.annotation runtime Lcom/beust/jcommander/Parameters;
    hidden = true
.end annotation

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jf/baksmali/ListHelpCommand;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ListHlepCommand"
.end annotation

.annotation runtime Lorg/jf/util/jcommander/ExtendedParameters;
    commandName = "hlep"
.end annotation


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

    .line 89
    invoke-direct {p0, p1}, Lorg/jf/baksmali/ListHelpCommand;-><init>(Ljava/util/List;)V

    return-void
.end method
