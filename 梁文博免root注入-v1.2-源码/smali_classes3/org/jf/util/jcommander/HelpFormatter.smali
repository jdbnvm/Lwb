.class public Lorg/jf/util/jcommander/HelpFormatter;
.super Ljava/lang/Object;


# instance fields
.field private width:I


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x50

    iput v0, p0, Lorg/jf/util/jcommander/HelpFormatter;->width:I

    return-void
.end method

.method private static getCommandAliases(Lcom/beust/jcommander/JCommander;)Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/beust/jcommander/JCommander;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    invoke-static {p0}, Lorg/jf/util/jcommander/HelpFormatter;->getExtendedParameters(Lcom/beust/jcommander/JCommander;)Lorg/jf/util/jcommander/ExtendedParameters;

    move-result-object p0

    invoke-interface {p0}, Lorg/jf/util/jcommander/ExtendedParameters;->commandAliases()[Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lorg/jf/util/collection/ListUtil;->newArrayList([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object p0

    return-object p0
.end method

.method private static getExtendedParameters(Lcom/beust/jcommander/JCommander;)Lorg/jf/util/jcommander/ExtendedParameters;
    .locals 1

    invoke-virtual {p0}, Lcom/beust/jcommander/JCommander;->getObjects()Ljava/util/List;

    move-result-object p0

    const/4 v0, 0x0

    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    const-class v0, Lorg/jf/util/jcommander/ExtendedParameters;

    invoke-virtual {p0, v0}, Ljava/lang/Class;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object p0

    check-cast p0, Lorg/jf/util/jcommander/ExtendedParameters;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "All commands should have an ExtendedParameters annotation"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private getParameterArity(Lcom/beust/jcommander/ParameterDescription;)I
    .locals 0

    invoke-virtual {p1}, Lcom/beust/jcommander/ParameterDescription;->getParameter()Lcom/beust/jcommander/WrappedParameter;

    move-result-object p0

    invoke-virtual {p0}, Lcom/beust/jcommander/WrappedParameter;->arity()I

    move-result p0

    if-lez p0, :cond_0

    invoke-virtual {p1}, Lcom/beust/jcommander/ParameterDescription;->getParameter()Lcom/beust/jcommander/WrappedParameter;

    move-result-object p0

    invoke-virtual {p0}, Lcom/beust/jcommander/WrappedParameter;->arity()I

    move-result p0

    return p0

    :cond_0
    invoke-virtual {p1}, Lcom/beust/jcommander/ParameterDescription;->getParameterized()Lcom/beust/jcommander/Parameterized;

    move-result-object p0

    invoke-virtual {p0}, Lcom/beust/jcommander/Parameterized;->getType()Ljava/lang/Class;

    move-result-object p0

    sget-object p1, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    if-eq p0, p1, :cond_1

    const-class p1, Ljava/lang/Boolean;

    if-eq p0, p1, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method private static getPostfixDescription(Lcom/beust/jcommander/JCommander;)Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lorg/jf/util/jcommander/HelpFormatter;->getExtendedParameters(Lcom/beust/jcommander/JCommander;)Lorg/jf/util/jcommander/ExtendedParameters;

    move-result-object p0

    invoke-interface {p0}, Lorg/jf/util/jcommander/ExtendedParameters;->postfixDescription()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private getSortedParameters(Lcom/beust/jcommander/JCommander;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/beust/jcommander/JCommander;",
            ")",
            "Ljava/util/List<",
            "Lcom/beust/jcommander/ParameterDescription;",
            ">;"
        }
    .end annotation

    invoke-virtual {p1}, Lcom/beust/jcommander/JCommander;->getParameters()Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Lorg/jf/util/collection/ListUtil;->newArrayList(Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object p1

    const-string v0, "^-*(.*)$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    new-instance v1, Lorg/jf/util/jcommander/HelpFormatter$1;

    invoke-direct {v1, p0, v0}, Lorg/jf/util/jcommander/HelpFormatter$1;-><init>(Lorg/jf/util/jcommander/HelpFormatter;Ljava/util/regex/Pattern;)V

    invoke-static {p1, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    return-object p1
.end method

.method private static includeParametersInUsage(Lcom/beust/jcommander/JCommander;)Z
    .locals 0

    invoke-static {p0}, Lorg/jf/util/jcommander/HelpFormatter;->getExtendedParameters(Lcom/beust/jcommander/JCommander;)Lorg/jf/util/jcommander/ExtendedParameters;

    move-result-object p0

    invoke-interface {p0}, Lorg/jf/util/jcommander/ExtendedParameters;->includeParametersInUsage()Z

    move-result p0

    return p0
.end method


# virtual methods
.method public format(Ljava/util/List;)Ljava/lang/String;
    .locals 17
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/beust/jcommander/JCommander;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    move-object/from16 v0, p0

    :try_start_0
    new-instance v1, Ljava/io/StringWriter;

    invoke-direct {v1}, Ljava/io/StringWriter;-><init>()V

    new-instance v2, Lorg/jf/util/WrappedIndentingWriter;

    iget v3, v0, Lorg/jf/util/jcommander/HelpFormatter;->width:I

    add-int/lit8 v4, v3, -0x5

    invoke-direct {v2, v1, v4, v3}, Lorg/jf/util/WrappedIndentingWriter;-><init>(Ljava/io/Writer;II)V

    invoke-static/range {p1 .. p1}, Lorg/jf/util/collection/Iterables;->getLast(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/beust/jcommander/JCommander;

    const-string v4, "usage:"

    invoke-virtual {v2, v4}, Lorg/jf/util/WrappedIndentingWriter;->write(Ljava/lang/String;)V

    const/4 v4, 0x2

    invoke-virtual {v2, v4}, Lorg/jf/util/WrappedIndentingWriter;->indent(I)V

    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v7, " "

    if-eqz v6, :cond_0

    :try_start_1
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/beust/jcommander/JCommander;

    invoke-virtual {v2, v7}, Lorg/jf/util/WrappedIndentingWriter;->write(Ljava/lang/String;)V

    invoke-static {v6}, Lorg/jf/util/jcommander/ExtendedCommands;->commandName(Lcom/beust/jcommander/JCommander;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Lorg/jf/util/WrappedIndentingWriter;->write(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    invoke-static {v3}, Lorg/jf/util/jcommander/HelpFormatter;->includeParametersInUsage(Lcom/beust/jcommander/JCommander;)Z

    move-result v5

    const/4 v6, 0x0

    if-eqz v5, :cond_2

    invoke-virtual {v3}, Lcom/beust/jcommander/JCommander;->getParameters()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_1
    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_3

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/beust/jcommander/ParameterDescription;

    invoke-virtual {v8}, Lcom/beust/jcommander/ParameterDescription;->getParameter()Lcom/beust/jcommander/WrappedParameter;

    move-result-object v9

    invoke-virtual {v9}, Lcom/beust/jcommander/WrappedParameter;->hidden()Z

    move-result v9

    if-nez v9, :cond_1

    const-string v9, " ["

    invoke-virtual {v2, v9}, Lorg/jf/util/WrappedIndentingWriter;->write(Ljava/lang/String;)V

    invoke-virtual {v8}, Lcom/beust/jcommander/ParameterDescription;->getParameter()Lcom/beust/jcommander/WrappedParameter;

    move-result-object v8

    invoke-virtual {v8}, Lcom/beust/jcommander/WrappedParameter;->getParameter()Lcom/beust/jcommander/Parameter;

    move-result-object v8

    invoke-interface {v8}, Lcom/beust/jcommander/Parameter;->names()[Ljava/lang/String;

    move-result-object v8

    aget-object v8, v8, v6

    invoke-virtual {v2, v8}, Lorg/jf/util/WrappedIndentingWriter;->write(Ljava/lang/String;)V

    const-string v8, "]"

    invoke-virtual {v2, v8}, Lorg/jf/util/WrappedIndentingWriter;->write(Ljava/lang/String;)V

    goto :goto_1

    :cond_2
    invoke-virtual {v3}, Lcom/beust/jcommander/JCommander;->getParameters()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_3

    const-string v5, " [<options>]"

    invoke-virtual {v2, v5}, Lorg/jf/util/WrappedIndentingWriter;->write(Ljava/lang/String;)V

    :cond_3
    invoke-virtual {v3}, Lcom/beust/jcommander/JCommander;->getCommands()Ljava/util/Map;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Map;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_4

    const-string v5, " [<command [<args>]]"

    invoke-virtual {v2, v5}, Lorg/jf/util/WrappedIndentingWriter;->write(Ljava/lang/String;)V

    :cond_4
    invoke-virtual {v3}, Lcom/beust/jcommander/JCommander;->getMainParameter()Lcom/beust/jcommander/ParameterDescription;

    move-result-object v5
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    const-string v8, ">"

    const-string v9, "<"

    if-eqz v5, :cond_8

    :try_start_2
    invoke-virtual {v3}, Lcom/beust/jcommander/JCommander;->getMainParameter()Lcom/beust/jcommander/ParameterDescription;

    move-result-object v5

    invoke-static {v5}, Lorg/jf/util/jcommander/ExtendedCommands;->parameterArgumentNames(Lcom/beust/jcommander/ParameterDescription;)[Ljava/lang/String;

    move-result-object v5

    array-length v10, v5

    if-nez v10, :cond_5

    const-string v5, " <args>"

    invoke-virtual {v2, v5}, Lorg/jf/util/WrappedIndentingWriter;->write(Ljava/lang/String;)V

    goto :goto_3

    :cond_5
    aget-object v10, v5, v6

    invoke-virtual {v10, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_6

    const-string v11, "["

    invoke-virtual {v10, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_6

    const/4 v10, 0x1

    goto :goto_2

    :cond_6
    move v10, v6

    :goto_2
    invoke-virtual {v2, v7}, Lorg/jf/util/WrappedIndentingWriter;->write(Ljava/lang/String;)V

    if-eqz v10, :cond_7

    invoke-virtual {v2, v9}, Lorg/jf/util/WrappedIndentingWriter;->write(Ljava/lang/String;)V

    :cond_7
    aget-object v5, v5, v6

    invoke-virtual {v2, v5}, Lorg/jf/util/WrappedIndentingWriter;->write(Ljava/lang/String;)V

    if-eqz v10, :cond_8

    invoke-virtual {v2, v8}, Lorg/jf/util/WrappedIndentingWriter;->write(Ljava/lang/String;)V

    :cond_8
    :goto_3
    invoke-virtual {v2, v4}, Lorg/jf/util/WrappedIndentingWriter;->deindent(I)V

    invoke-static {v3}, Lorg/jf/util/jcommander/ExtendedCommands;->getCommandDescription(Lcom/beust/jcommander/JCommander;)Ljava/lang/String;

    move-result-object v5
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    const-string v10, "\n"

    if-eqz v5, :cond_9

    :try_start_3
    invoke-virtual {v2, v10}, Lorg/jf/util/WrappedIndentingWriter;->write(Ljava/lang/String;)V

    invoke-virtual {v2, v5}, Lorg/jf/util/WrappedIndentingWriter;->write(Ljava/lang/String;)V

    :cond_9
    invoke-virtual {v3}, Lcom/beust/jcommander/JCommander;->getParameters()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result v5
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0

    const-string v11, ")"

    const-string v12, ","

    const-string v13, " - "

    const/4 v14, 0x4

    if-eqz v5, :cond_a

    :try_start_4
    invoke-virtual {v3}, Lcom/beust/jcommander/JCommander;->getMainParameter()Lcom/beust/jcommander/ParameterDescription;

    move-result-object v5

    if-nez v5, :cond_a

    move/from16 p1, v6

    goto/16 :goto_b

    :cond_a
    const-string v5, "\n\nOptions:"

    invoke-virtual {v2, v5}, Lorg/jf/util/WrappedIndentingWriter;->write(Ljava/lang/String;)V

    invoke-virtual {v2, v4}, Lorg/jf/util/WrappedIndentingWriter;->indent(I)V

    invoke-direct {v0, v3}, Lorg/jf/util/jcommander/HelpFormatter;->getSortedParameters(Lcom/beust/jcommander/JCommander;)Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_4
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_14

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/beust/jcommander/ParameterDescription;

    invoke-virtual {v15}, Lcom/beust/jcommander/ParameterDescription;->getParameter()Lcom/beust/jcommander/WrappedParameter;

    move-result-object v16

    invoke-virtual/range {v16 .. v16}, Lcom/beust/jcommander/WrappedParameter;->hidden()Z

    move-result v16

    if-nez v16, :cond_13

    invoke-virtual {v2, v10}, Lorg/jf/util/WrappedIndentingWriter;->write(Ljava/lang/String;)V

    invoke-virtual {v2, v14}, Lorg/jf/util/WrappedIndentingWriter;->indent(I)V

    invoke-virtual {v15}, Lcom/beust/jcommander/ParameterDescription;->getNames()Ljava/lang/String;

    move-result-object v16

    invoke-virtual/range {v16 .. v16}, Ljava/lang/String;->isEmpty()Z

    move-result v16

    if-nez v16, :cond_b

    invoke-virtual {v15}, Lcom/beust/jcommander/ParameterDescription;->getParameter()Lcom/beust/jcommander/WrappedParameter;

    move-result-object v16

    move/from16 p1, v6

    invoke-virtual/range {v16 .. v16}, Lcom/beust/jcommander/WrappedParameter;->names()[Ljava/lang/String;

    move-result-object v6

    invoke-static {v12, v6}, Lorg/jf/util/StringUtils;->join(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Lorg/jf/util/WrappedIndentingWriter;->write(Ljava/lang/String;)V

    goto :goto_5

    :cond_b
    move/from16 p1, v6

    :goto_5
    invoke-direct {v0, v15}, Lorg/jf/util/jcommander/HelpFormatter;->getParameterArity(Lcom/beust/jcommander/ParameterDescription;)I

    move-result v6

    if-lez v6, :cond_d

    invoke-static {v15}, Lorg/jf/util/jcommander/ExtendedCommands;->parameterArgumentNames(Lcom/beust/jcommander/ParameterDescription;)[Ljava/lang/String;

    move-result-object v6

    move/from16 v4, p1

    :goto_6
    invoke-direct {v0, v15}, Lorg/jf/util/jcommander/HelpFormatter;->getParameterArity(Lcom/beust/jcommander/ParameterDescription;)I

    move-result v14

    if-ge v4, v14, :cond_d

    invoke-virtual {v2, v7}, Lorg/jf/util/WrappedIndentingWriter;->write(Ljava/lang/String;)V

    array-length v14, v6

    if-ge v4, v14, :cond_c

    invoke-virtual {v2, v9}, Lorg/jf/util/WrappedIndentingWriter;->write(Ljava/lang/String;)V

    aget-object v14, v6, v4

    invoke-virtual {v2, v14}, Lorg/jf/util/WrappedIndentingWriter;->write(Ljava/lang/String;)V

    invoke-virtual {v2, v8}, Lorg/jf/util/WrappedIndentingWriter;->write(Ljava/lang/String;)V

    goto :goto_7

    :cond_c
    const-string v14, "<arg>"

    invoke-virtual {v2, v14}, Lorg/jf/util/WrappedIndentingWriter;->write(Ljava/lang/String;)V

    :goto_7
    add-int/lit8 v4, v4, 0x1

    goto :goto_6

    :cond_d
    invoke-virtual {v15}, Lcom/beust/jcommander/ParameterDescription;->getDescription()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_e

    invoke-virtual {v15}, Lcom/beust/jcommander/ParameterDescription;->getDescription()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_e

    invoke-virtual {v2, v13}, Lorg/jf/util/WrappedIndentingWriter;->write(Ljava/lang/String;)V

    invoke-virtual {v15}, Lcom/beust/jcommander/ParameterDescription;->getDescription()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Lorg/jf/util/WrappedIndentingWriter;->write(Ljava/lang/String;)V

    :cond_e
    invoke-virtual {v15}, Lcom/beust/jcommander/ParameterDescription;->getDefault()Ljava/lang/Object;

    move-result-object v4

    if-eqz v4, :cond_12

    invoke-virtual {v15}, Lcom/beust/jcommander/ParameterDescription;->getParameterized()Lcom/beust/jcommander/Parameterized;

    move-result-object v4

    invoke-virtual {v4}, Lcom/beust/jcommander/Parameterized;->getType()Ljava/lang/Class;

    move-result-object v4

    const-class v6, Ljava/lang/Boolean;

    if-eq v4, v6, :cond_10

    invoke-virtual {v15}, Lcom/beust/jcommander/ParameterDescription;->getParameterized()Lcom/beust/jcommander/Parameterized;

    move-result-object v4

    invoke-virtual {v4}, Lcom/beust/jcommander/Parameterized;->getType()Ljava/lang/Class;

    move-result-object v4

    sget-object v6, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    if-eq v4, v6, :cond_10

    const-class v4, Ljava/util/List;

    invoke-virtual {v15}, Lcom/beust/jcommander/ParameterDescription;->getParameterized()Lcom/beust/jcommander/Parameterized;

    move-result-object v6

    invoke-virtual {v6}, Lcom/beust/jcommander/Parameterized;->getType()Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v4

    if-eqz v4, :cond_f

    invoke-virtual {v15}, Lcom/beust/jcommander/ParameterDescription;->getDefault()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_11

    invoke-virtual {v15}, Lcom/beust/jcommander/ParameterDescription;->getDefault()Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_8

    :cond_f
    invoke-virtual {v15}, Lcom/beust/jcommander/ParameterDescription;->getDefault()Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_8

    :cond_10
    invoke-virtual {v15}, Lcom/beust/jcommander/ParameterDescription;->getDefault()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    if-eqz v4, :cond_11

    const-string v4, "True"

    goto :goto_8

    :cond_11
    const/4 v4, 0x0

    :goto_8
    if-eqz v4, :cond_12

    const-string v6, " (default: "

    invoke-virtual {v2, v6}, Lorg/jf/util/WrappedIndentingWriter;->write(Ljava/lang/String;)V

    invoke-virtual {v2, v4}, Lorg/jf/util/WrappedIndentingWriter;->write(Ljava/lang/String;)V

    invoke-virtual {v2, v11}, Lorg/jf/util/WrappedIndentingWriter;->write(Ljava/lang/String;)V

    :cond_12
    const/4 v4, 0x4

    invoke-virtual {v2, v4}, Lorg/jf/util/WrappedIndentingWriter;->deindent(I)V

    goto :goto_9

    :cond_13
    move/from16 p1, v6

    :goto_9
    move/from16 v6, p1

    const/4 v14, 0x4

    goto/16 :goto_4

    :cond_14
    move/from16 p1, v6

    invoke-virtual {v3}, Lcom/beust/jcommander/JCommander;->getMainParameter()Lcom/beust/jcommander/ParameterDescription;

    move-result-object v4

    if-eqz v4, :cond_17

    invoke-virtual {v3}, Lcom/beust/jcommander/JCommander;->getMainParameter()Lcom/beust/jcommander/ParameterDescription;

    move-result-object v4

    invoke-static {v4}, Lorg/jf/util/jcommander/ExtendedCommands;->parameterArgumentNames(Lcom/beust/jcommander/ParameterDescription;)[Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v10}, Lorg/jf/util/WrappedIndentingWriter;->write(Ljava/lang/String;)V

    const/4 v5, 0x4

    invoke-virtual {v2, v5}, Lorg/jf/util/WrappedIndentingWriter;->indent(I)V

    array-length v5, v4

    if-lez v5, :cond_15

    invoke-virtual {v2, v9}, Lorg/jf/util/WrappedIndentingWriter;->write(Ljava/lang/String;)V

    aget-object v4, v4, p1

    invoke-virtual {v2, v4}, Lorg/jf/util/WrappedIndentingWriter;->write(Ljava/lang/String;)V

    invoke-virtual {v2, v8}, Lorg/jf/util/WrappedIndentingWriter;->write(Ljava/lang/String;)V

    goto :goto_a

    :cond_15
    const-string v4, "<args>"

    invoke-virtual {v2, v4}, Lorg/jf/util/WrappedIndentingWriter;->write(Ljava/lang/String;)V

    :goto_a
    invoke-virtual {v3}, Lcom/beust/jcommander/JCommander;->getMainParameterDescription()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_16

    invoke-virtual {v2, v13}, Lorg/jf/util/WrappedIndentingWriter;->write(Ljava/lang/String;)V

    invoke-virtual {v3}, Lcom/beust/jcommander/JCommander;->getMainParameterDescription()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Lorg/jf/util/WrappedIndentingWriter;->write(Ljava/lang/String;)V

    :cond_16
    const/4 v4, 0x4

    invoke-virtual {v2, v4}, Lorg/jf/util/WrappedIndentingWriter;->deindent(I)V

    :cond_17
    const/4 v4, 0x2

    invoke-virtual {v2, v4}, Lorg/jf/util/WrappedIndentingWriter;->deindent(I)V

    :goto_b
    invoke-virtual {v3}, Lcom/beust/jcommander/JCommander;->getCommands()Ljava/util/Map;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Map;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_1c

    const-string v4, "\n\nCommands:"

    invoke-virtual {v2, v4}, Lorg/jf/util/WrappedIndentingWriter;->write(Ljava/lang/String;)V

    const/4 v4, 0x2

    invoke-virtual {v2, v4}, Lorg/jf/util/WrappedIndentingWriter;->indent(I)V

    invoke-virtual {v3}, Lcom/beust/jcommander/JCommander;->getCommands()Ljava/util/Map;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v4

    invoke-static {v4}, Lorg/jf/util/collection/ListUtil;->newArrayList(Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v4

    new-instance v5, Lorg/jf/util/jcommander/HelpFormatter$2;

    invoke-direct {v5, v0}, Lorg/jf/util/jcommander/HelpFormatter$2;-><init>(Lorg/jf/util/jcommander/HelpFormatter;)V

    invoke-static {v4, v5}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/beust/jcommander/JCommander;

    invoke-virtual {v4}, Lcom/beust/jcommander/JCommander;->getObjects()Ljava/util/List;

    move-result-object v6

    move/from16 v7, p1

    invoke-interface {v6, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    const-class v8, Lcom/beust/jcommander/Parameters;

    invoke-virtual {v6, v8}, Ljava/lang/Class;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v6

    check-cast v6, Lcom/beust/jcommander/Parameters;

    invoke-interface {v6}, Lcom/beust/jcommander/Parameters;->hidden()Z

    move-result v6

    if-nez v6, :cond_1a

    invoke-virtual {v2, v10}, Lorg/jf/util/WrappedIndentingWriter;->write(Ljava/lang/String;)V

    const/4 v6, 0x4

    invoke-virtual {v2, v6}, Lorg/jf/util/WrappedIndentingWriter;->indent(I)V

    invoke-virtual {v2, v5}, Lorg/jf/util/WrappedIndentingWriter;->write(Ljava/lang/String;)V

    invoke-static {v4}, Lorg/jf/util/jcommander/HelpFormatter;->getCommandAliases(Lcom/beust/jcommander/JCommander;)Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_18

    const-string v6, "("

    invoke-virtual {v2, v6}, Lorg/jf/util/WrappedIndentingWriter;->write(Ljava/lang/String;)V

    invoke-static {v12, v4}, Lorg/jf/util/StringUtils;->join(Ljava/lang/String;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Lorg/jf/util/WrappedIndentingWriter;->write(Ljava/lang/String;)V

    invoke-virtual {v2, v11}, Lorg/jf/util/WrappedIndentingWriter;->write(Ljava/lang/String;)V

    :cond_18
    invoke-virtual {v3, v5}, Lcom/beust/jcommander/JCommander;->getCommandDescription(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_19

    invoke-virtual {v2, v13}, Lorg/jf/util/WrappedIndentingWriter;->write(Ljava/lang/String;)V

    invoke-virtual {v2, v4}, Lorg/jf/util/WrappedIndentingWriter;->write(Ljava/lang/String;)V

    :cond_19
    const/4 v4, 0x4

    invoke-virtual {v2, v4}, Lorg/jf/util/WrappedIndentingWriter;->deindent(I)V

    :cond_1a
    move/from16 p1, v7

    goto :goto_c

    :cond_1b
    const/4 v4, 0x2

    invoke-virtual {v2, v4}, Lorg/jf/util/WrappedIndentingWriter;->deindent(I)V

    :cond_1c
    invoke-static {v3}, Lorg/jf/util/jcommander/HelpFormatter;->getPostfixDescription(Lcom/beust/jcommander/JCommander;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1d

    const-string v3, "\n\n"

    invoke-virtual {v2, v3}, Lorg/jf/util/WrappedIndentingWriter;->write(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Lorg/jf/util/WrappedIndentingWriter;->write(Ljava/lang/String;)V

    :cond_1d
    invoke-virtual {v2}, Lorg/jf/util/WrappedIndentingWriter;->flush()V

    invoke-virtual {v1}, Ljava/io/StringWriter;->getBuffer()Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public varargs format([Lcom/beust/jcommander/JCommander;)Ljava/lang/String;
    .locals 0

    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/jf/util/jcommander/HelpFormatter;->format(Ljava/util/List;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public width(I)Lorg/jf/util/jcommander/HelpFormatter;
    .locals 0

    iput p1, p0, Lorg/jf/util/jcommander/HelpFormatter;->width:I

    return-object p0
.end method
