.class public Lcom/reandroid/jcommand/exceptions/CommandException;
.super Ljava/lang/RuntimeException;


# instance fields
.field private final format:Ljava/lang/String;

.field private final values:[Ljava/lang/Object;


# direct methods
.method public varargs constructor <init>(Ljava/lang/String;[Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lcom/reandroid/jcommand/exceptions/CommandException;->format:Ljava/lang/String;

    iput-object p2, p0, Lcom/reandroid/jcommand/exceptions/CommandException;->values:[Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public format(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/jcommand/exceptions/CommandException;->getValues()[Ljava/lang/Object;

    move-result-object p0

    invoke-static {p1, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getFormat()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/jcommand/exceptions/CommandException;->format:Ljava/lang/String;

    return-object p0
.end method

.method public getMessage(Lcom/reandroid/jcommand/CommandStringResource;)Ljava/lang/String;
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/jcommand/exceptions/CommandException;->getFormat()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Lcom/reandroid/jcommand/CommandStringResource;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/jcommand/exceptions/CommandException;->format(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getValues()[Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/jcommand/exceptions/CommandException;->values:[Ljava/lang/Object;

    return-object p0
.end method
