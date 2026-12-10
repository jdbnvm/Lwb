.class public Lcom/reandroid/jcommand/CommandParser;
.super Ljava/lang/Object;
.source "CommandParser.java"


# instance fields
.field private final mainCommandClass:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/lang/Class;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)V"
        }
    .end annotation

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    iput-object p1, p0, Lcom/reandroid/jcommand/CommandParser;->mainCommandClass:Ljava/lang/Class;

    return-void
.end method

.method private contains(Ljava/lang/String;[Ljava/lang/String;)Z
    .locals 3

    .line 127
    array-length p0, p2

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    if-ge v1, p0, :cond_1

    aget-object v2, p2, v1

    .line 128
    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method private getOnOptionSelectedMethod(Z)Ljava/lang/reflect/Method;
    .locals 4

    .line 110
    iget-object v0, p0, Lcom/reandroid/jcommand/CommandParser;->mainCommandClass:Ljava/lang/Class;

    invoke-static {v0}, Lcom/reandroid/jcommand/utils/ReflectionUtil;->listMethods(Ljava/lang/Class;)Ljava/util/List;

    move-result-object v0

    .line 111
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/reflect/Method;

    .line 112
    invoke-virtual {v1}, Ljava/lang/reflect/Method;->getModifiers()I

    move-result v2

    const/16 v3, 0x8

    and-int/2addr v2, v3

    if-ne v2, v3, :cond_1

    const/4 v2, 0x1

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    :goto_0
    if-ne v2, p1, :cond_0

    .line 114
    const-class v2, Lcom/reandroid/jcommand/annotations/OnOptionSelected;

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Method;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v2

    check-cast v2, Lcom/reandroid/jcommand/annotations/OnOptionSelected;

    if-eqz v2, :cond_0

    return-object v1

    .line 123
    :cond_2
    iget-object p0, p0, Lcom/reandroid/jcommand/CommandParser;->mainCommandClass:Ljava/lang/Class;

    .line 120
    const-string v0, "\'"

    if-eqz p1, :cond_3

    .line 121
    new-instance p1, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "No static method annotated with OnOptionSelected in class: \'"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 123
    :cond_3
    new-instance p1, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "No instance method annotated with OnOptionSelected in class: \'"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private getOptionClass(Ljava/lang/String;)Ljava/lang/Class;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    .line 76
    iget-object p0, p0, Lcom/reandroid/jcommand/CommandParser;->mainCommandClass:Ljava/lang/Class;

    const-class v0, Lcom/reandroid/jcommand/annotations/MainCommand;

    invoke-virtual {p0, v0}, Ljava/lang/Class;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object p0

    check-cast p0, Lcom/reandroid/jcommand/annotations/MainCommand;

    .line 77
    invoke-interface {p0}, Lcom/reandroid/jcommand/annotations/MainCommand;->options()[Ljava/lang/Class;

    move-result-object p0

    .line 78
    array-length v0, p0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_3

    aget-object v3, p0, v2

    .line 79
    const-class v4, Lcom/reandroid/jcommand/annotations/CommandOptions;

    invoke-virtual {v3, v4}, Ljava/lang/Class;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v4

    check-cast v4, Lcom/reandroid/jcommand/annotations/CommandOptions;

    .line 80
    invoke-interface {v4}, Lcom/reandroid/jcommand/annotations/CommandOptions;->name()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_0

    .line 83
    invoke-interface {v4}, Lcom/reandroid/jcommand/annotations/CommandOptions;->alternates()[Ljava/lang/String;

    move-result-object v4

    .line 84
    array-length v5, v4

    move v6, v1

    :goto_1
    if-ge v6, v5, :cond_2

    aget-object v7, v4, v6

    .line 85
    invoke-virtual {v7, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1

    :cond_0
    return-object v3

    :cond_1
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    const/4 p0, 0x0

    return-object p0
.end method

.method private getOtherOptionMethod(Ljava/lang/String;Z)Ljava/lang/reflect/Method;
    .locals 4

    .line 94
    iget-object v0, p0, Lcom/reandroid/jcommand/CommandParser;->mainCommandClass:Ljava/lang/Class;

    invoke-static {v0}, Lcom/reandroid/jcommand/utils/ReflectionUtil;->listMethods(Ljava/lang/Class;)Ljava/util/List;

    move-result-object v0

    .line 95
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/reflect/Method;

    .line 96
    invoke-virtual {v1}, Ljava/lang/reflect/Method;->getModifiers()I

    move-result v2

    const/16 v3, 0x8

    and-int/2addr v2, v3

    if-ne v2, v3, :cond_1

    const/4 v2, 0x1

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    :goto_0
    if-ne v2, p2, :cond_0

    .line 98
    const-class v2, Lcom/reandroid/jcommand/annotations/OtherOption;

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Method;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v2

    check-cast v2, Lcom/reandroid/jcommand/annotations/OtherOption;

    if-eqz v2, :cond_0

    .line 100
    invoke-interface {v2}, Lcom/reandroid/jcommand/annotations/OtherOption;->names()[Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, p1, v3}, Lcom/reandroid/jcommand/CommandParser;->contains(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_2

    .line 101
    invoke-interface {v2}, Lcom/reandroid/jcommand/annotations/OtherOption;->alternates()[Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, p1, v2}, Lcom/reandroid/jcommand/CommandParser;->contains(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    :cond_2
    return-object v1

    :cond_3
    const/4 p0, 0x0

    return-object p0
.end method

.method private parseSubCommand(Ljava/lang/Object;Ljava/lang/Class;[Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/lang/Class<",
            "*>;[",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 65
    invoke-static {p2, p3}, Lcom/reandroid/jcommand/SubCommandParser;->parse(Ljava/lang/Class;[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    .line 66
    array-length p3, p3

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-nez p3, :cond_0

    move p3, v1

    goto :goto_0

    :cond_0
    move p3, v0

    :goto_0
    if-nez p1, :cond_1

    move v0, v1

    .line 67
    :cond_1
    invoke-direct {p0, v0}, Lcom/reandroid/jcommand/CommandParser;->getOnOptionSelectedMethod(Z)Ljava/lang/reflect/Method;

    move-result-object p0

    .line 69
    :try_start_0
    invoke-virtual {p0, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 70
    invoke-static {p3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p3

    filled-new-array {p2, p3}, [Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 72
    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method


# virtual methods
.method public varargs parse(Ljava/lang/Object;[Ljava/lang/String;)V
    .locals 6

    const/4 v0, 0x0

    if-eqz p2, :cond_4

    .line 38
    array-length v1, p2

    if-eqz v1, :cond_4

    .line 41
    aget-object v1, p2, v0

    const/4 v2, 0x1

    if-nez p1, :cond_0

    move v3, v2

    goto :goto_0

    :cond_0
    move v3, v0

    .line 42
    :goto_0
    invoke-direct {p0, v1, v3}, Lcom/reandroid/jcommand/CommandParser;->getOtherOptionMethod(Ljava/lang/String;Z)Ljava/lang/reflect/Method;

    move-result-object v3

    if-eqz v3, :cond_1

    .line 45
    :try_start_0
    invoke-virtual {v3, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 46
    new-array p0, v0, [Ljava/lang/Object;

    invoke-virtual {v3, p1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 49
    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p1

    .line 52
    :cond_1
    invoke-direct {p0, v1}, Lcom/reandroid/jcommand/CommandParser;->getOptionClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 54
    array-length v1, p2

    add-int/lit8 v3, v1, -0x1

    .line 55
    new-array v3, v3, [Ljava/lang/String;

    :goto_1
    if-ge v2, v1, :cond_2

    add-int/lit8 v4, v2, -0x1

    .line 57
    aget-object v5, p2, v2

    aput-object v5, v3, v4

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 59
    :cond_2
    invoke-direct {p0, p1, v0, v3}, Lcom/reandroid/jcommand/CommandParser;->parseSubCommand(Ljava/lang/Object;Ljava/lang/Class;[Ljava/lang/String;)V

    return-void

    .line 61
    :cond_3
    new-instance p0, Lcom/reandroid/jcommand/exceptions/CommandException;

    sget-object p1, Lcom/reandroid/jcommand/CommandStrings;->unknown_command_exception:Ljava/lang/String;

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/reandroid/jcommand/exceptions/CommandException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p0

    .line 39
    :cond_4
    new-instance p0, Lcom/reandroid/jcommand/exceptions/CommandException;

    sget-object p1, Lcom/reandroid/jcommand/CommandStrings;->empty_command_args_exception:Ljava/lang/String;

    new-array p2, v0, [Ljava/lang/Object;

    invoke-direct {p0, p1, p2}, Lcom/reandroid/jcommand/exceptions/CommandException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p0
.end method
