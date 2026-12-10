.class public Lcom/reandroid/jcommand/exceptions/DuplicateOptionException;
.super Lcom/reandroid/jcommand/exceptions/CommandException;
.source "DuplicateOptionException.java"


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    .line 23
    sget-object v0, Lcom/reandroid/jcommand/CommandStrings;->duplicate_option_exception:Ljava/lang/String;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-direct {p0, v0, p1}, Lcom/reandroid/jcommand/exceptions/CommandException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public getMessage()Ljava/lang/String;
    .locals 1

    .line 28
    const-string v0, "Duplicate option: \'%s\'"

    invoke-virtual {p0, v0}, Lcom/reandroid/jcommand/exceptions/DuplicateOptionException;->format(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
